"""Serial E46 queue. Run from repo root via unit.sh queue python3 -u .../queue.py."""
import calendar
import csv
import fcntl
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import time

W = Path("_local/tmp/e46").resolve()
GUARD = Path.home()/".config/bvs-hq/owls"
CG = Path("/sys/fs/cgroup"+Path("/proc/self/cgroup").read_text().strip().split("::")[1])
APP = CG.parent
G = 2**30
PAGE = os.sysconf("SC_PAGE_SIZE")
FINAL_TWO = {"grid-H-4000-2","grid-H-4000-3"}
MIB = 2**20
LIMITS = {"memory.high":3*G, "memory.max":4*G, "memory.swap.max":0}
GRID = {250:(35,5,3),500:(23,3,3),1000:(10,2,3),2000:(4,1,2),4000:(3,1,1)}
JOBS = W/"jobs"
JOBS.mkdir(exist_ok=True)
lock = (W/"lock").open("w")
fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)


def utc():
    return time.strftime("%Y-%m-%dT%H:%M:%SZ",time.gmtime())


def number(p):
    return int(p.read_text().strip())


def pairs(p):
    return dict(line.split()[:2] for line in p.read_text().splitlines() if len(line.split()) >= 2)


def verify():
    assert CG.name=="e46-owls-queue.service" and APP.name=="app.slice"
    assert number(APP/"memory.high")==56*G
    assert {k:number(CG/k) for k in LIMITS}==LIMITS
    assert len(os.sched_getaffinity(0))==1 and os.nice(0)==19
    assert all(os.environ[k]=="1" for k in ("OWLS_JOB_CORES","OMP_NUM_THREADS",
               "OPENBLAS_NUM_THREADS","MKL_NUM_THREADS","FLEXIBLAS_NUM_THREADS"))
    assert "PASS cap enforced" in (W/"e46-owls-probe.log").read_text()


def sample():
    d = dict(utc=utc(),load=os.getloadavg()[0],
             available=int(pairs(Path("/proc/meminfo"))["MemAvailable:"])*1024)
    for key,cg in (("unit",CG),("app",APP)):
        d[key+"_bytes"] = number(cg/"memory.current")
        d[key+"_swap"] = number(cg/"memory.swap.current")
        ev,stat = pairs(cg/"memory.events"),pairs(cg/"memory.stat")
        for f in ("high","max","oom","oom_kill"):
            d[key+"_"+f]=int(ev[f])
        for f in ("pgscan_direct","pgsteal_direct","pgmajfault","pgscan","pgsteal"):
            d[key+"_"+f]=int(stat.get(f,0))
        d[key+"_stall"] = sum(int(v) for k,v in stat.items() if "stall" in k)
    d["host_stall"] = sum(int(v) for k,v in pairs(Path("/proc/vmstat")).items() if k.startswith("allocstall"))
    try:
        s=json.loads((GUARD/"status.json").read_text())
        d.update(state=s["state"],age=int(time.time()-s["epoch"]),cores=s["compute_cores"],
                 stopped=bool(s["stopped"] or (GUARD/"STOPPED").exists() and (GUARD/"STOPPED").stat().st_size))
    except (OSError,KeyError,ValueError):
        d.update(state="unknown",age=999,cores=99,stopped=True)
    return d


def clear(d,ceiling):
    return (d["available"]>=16*G and d["app_bytes"]<=48*G and d["state"]=="OK"
            and not d["stopped"] and 0<=d["age"]<=150 and d["cores"]<=18
            and d["load"]<64 and not d["unit_swap"] and d["app_swap"]<ceiling*MIB)


def gate(key,history,ceiling):
    high_since=None
    last_log=-1000
    while True:
        verify()
        d=sample()
        now=time.monotonic()
        ready=True
        if key in FINAL_TWO:
            history.append((now,d["utc"],d["app_swap"]))
            while len(history)>1 and now-history[1][0]>=600:
                history.pop(0)
            rise=sum(max(0,b[2]-a[2]) for a,b in zip(history,history[1:]))
            ready=now-history[0][0]>=600 and rise<=4*MIB
            if d["app_swap"]<ceiling*MIB:
                high_since=None
            elif high_since is None:
                high_since=now
            elif now-high_since>=10800 and not (W/"pause").exists():
                (W/"pause").touch()
                with (W/"alerts").open("a") as log:
                    print(utc(),"PAUSE after 3 hours at or above 512 MiB",key,file=log)
                high_since=None
        if ready and clear(d,ceiling) and not (W/"pause").exists():
            return d
        if now-last_log>=600:
            print(utc(),"WAIT",key,d)
            last_log=now
        time.sleep(10 if key in FINAL_TWO else 600)


def atomic(path,value):
    tmp=path.with_suffix(".part")
    tmp.write_text(json.dumps(value,indent=2)+"\n")
    tmp.replace(path)


def swap_violations(d,step,growth,ceiling):
    flags=[]
    if d["unit_swap"]:
        flags.append("unit swap")
    if d["app_swap"]>=ceiling*MIB:
        flags.append(f"app swap >={ceiling} MiB")
    if step>16*MIB:
        flags.append("app swap step >16 MiB")
    if growth>64*MIB:
        flags.append("app swap growth >64 MiB")
    return flags


def record_swap(flags,job):
    path=W/"swap-streak.json"
    count=json.loads(path.read_text())["count"] if path.exists() else 0
    count=count+1 if flags else 0
    if count>=3:
        (W/"pause").touch()
        with (W/"alerts").open("a") as log:
            print(utc(),"PAUSE after three swap violations",job,file=log)
        count=0
    atomic(path,dict(count=count,last=job))


def execute(mode,method,n,rep,iters,burn):
    key=f"{mode}-{method}-{n}-{rep}"
    ceiling,rule=(512,"v5-stable") if key in FINAL_TWO else (256,"v4-swap")
    checkpoint=JOBS/(key+".json")
    if checkpoint.exists():
        return json.loads(checkpoint.read_text())["status"]
    previous = [json.loads(p.read_text()) for p in JOBS.glob(key+"-*/result.json")]
    retries = [p for p in previous if p["status"]=="retry"]
    if retries:
        end = max(p["finished"] for p in retries)
        remaining = calendar.timegm(time.strptime(end,"%Y-%m-%dT%H:%M:%SZ"))+600-time.time()
        if remaining>0:
            print(utc(),"COOLDOWN",key,round(remaining))
            time.sleep(remaining)
    for attempt in range(1+len(retries),4):
        history=[]
        before=gate(key,history,ceiling)
        start_time=time.monotonic()
        dest=JOBS/(key+"-"+str(time.time_ns()))
        dest.mkdir()
        print(utc(),"START",dest.name,iters,burn)
        command=["Rscript","--vanilla",str(W/"fit.R"),method,n,rep,iters,burn,mode,dest]
        observations=[before]
        growth=0
        swap=[]
        started=False
        with (dest/"R.log").open("w") as log,(dest/"load.csv").open("w") as out:
            writer=csv.DictWriter(out,fieldnames=list(before))
            writer.writeheader()
            writer.writerow(before)
            proc=subprocess.Popen(list(map(str,command)),stdout=log,stderr=subprocess.STDOUT)
            while True:
                d=sample()
                writer.writerow(d)
                out.flush()
                step=max(0,d["app_swap"]-observations[-1]["app_swap"])
                growth+=step
                swap=swap_violations(d,step,growth,ceiling)
                if not started and key in FINAL_TWO:
                    history.append((time.monotonic(),d["utc"],d["app_swap"]))
                observations.append(d)
                if proc.poll() is not None:
                    break
                if swap or d["unit_high"]>before["unit_high"] or d["unit_max"]>before["unit_max"]:
                    proc.kill()
                    proc.wait()
                    break
                if not started and (dest/"ready").exists():
                    assert number(dest/"ready")==proc.pid and os.sched_getaffinity(proc.pid)==os.sched_getaffinity(0)
                    assert os.getpriority(os.PRIO_PROCESS,proc.pid)==19
                    assert int(pairs(Path(f"/proc/{proc.pid}/status"))["Threads:"])==1
                    d=gate(key,history,ceiling)
                    if history:
                        with (dest/"prestart.csv").open("w") as fp:
                            csv.writer(fp).writerows([("monotonic","utc","app_swap")]+history)
                    writer.writerow(d)
                    out.flush()
                    step=max(0,d["app_swap"]-observations[-1]["app_swap"])
                    growth+=step
                    swap=swap_violations(d,step,growth,ceiling)
                    observations.append(d)
                    if swap:
                        proc.kill()
                        proc.wait()
                        break
                    (dest/"go").touch()
                    started=True
                try:
                    proc.wait(timeout=10 if started else .25)
                except subprocess.TimeoutExpired:
                    pass
        delta={k:d[k]-before[k] for k in d if isinstance(d[k],int)}
        noisy=swap.copy()
        if any(not clear(x,ceiling) for x in observations):
            noisy.append("gate")
        for k in ("app_high","app_max","app_oom","app_oom_kill","app_stall","unit_stall"):
            if delta[k]>0:
                noisy.append(k)
        # Compare consecutive samples, including the final partial interval.
        for scope,mb in (("app",64),("unit",16)):
            k=scope+"_pgscan_direct"
            if any((b[k]-a[k])*PAGE>mb*MIB for a,b in zip(observations,observations[1:])):
                noisy.append(k)
        if delta["host_stall"]>100*max(time.monotonic()-start_time,1):
            noisy.append("host reclaim")
        if any(delta["unit_"+k]>0 for k in ("high","max","oom","oom_kill")):
            status="cap"
        elif swap:
            status="retry" if attempt<3 else "deferred"
        elif proc.returncode or not (dest/"done").exists():
            status="error"
        else:
            if mode=="reference":
                shutil.copyfile(dest/"reference.rds",W/f"reference-{method}.rds")
            else:
                with (dest/"fit.csv").open() as inp:
                    f=next(csv.DictReader(inp))
                if float(f["cpu"])/float(f["wall"])<.97:
                    noisy.append("cpu/wall")
            status="accepted" if not noisy else ("retry" if attempt<3 else "deferred")
        rec=dict(status=status,job=dest.name,attempt=attempt,reason=noisy,rc=proc.returncode,rule=rule,
                 started=before["utc"],finished=d["utc"],cpu=next(iter(os.sched_getaffinity(0))),
                 wrapper=os.environ["OWLS_JOB_ID"],pid=proc.pid,mode=mode,method=method,n=n,rep=rep)
        atomic(dest/"result.json",rec)
        record_swap(swap,dest.name)
        print(utc(),status,dest.name,noisy,"exit",proc.returncode)
        if status=="error":
            raise RuntimeError((dest/"R.log").read_text()[-1800:])
        if status!="retry":
            atomic(checkpoint,rec)
            if status=="cap":
                (W/"alerts").open("a").write(utc()+" CAP "+dest.name+"\n")
            if swap:
                time.sleep(600)
            return status
        time.sleep(600)


verify()
show=subprocess.check_output(["systemctl","--user","show",CG.name,"-p","MemoryHigh","-p","MemoryMax","-p","MemorySwapMax"],text=True)
assert set(show.splitlines())=={"MemoryHigh=3221225472","MemoryMax=4294967296","MemorySwapMax=0"}
print(utc(),show,CG,LIMITS)
with (W/"limits.txt").open("a") as fp:
    print(utc(),os.environ["OWLS_JOB_ID"],CG.name,show,sep="\n",file=fp)
    for k in LIMITS:
        print(k,number(CG/k),file=fp)
    print("affinity",os.sched_getaffinity(0),"nice",os.nice(0),"ionice",
          subprocess.check_output(["ionice","-p",str(os.getpid())],text=True).strip(),file=fp)
    print("fit.R",hashlib.sha256((W/"fit.R").read_bytes()).hexdigest(),file=fp)
for method in ("H","Lap","HS"):
    for mode in ("reference","pilot"):
        iters,burn=(650,500) if method=="H" else (12,3)
        if execute(mode,method,250,1,iters,burn)!="accepted":
            raise RuntimeError("validation deferred")
print(utc(),"PILOT PASSED")
for n,(iters,burn,reps) in GRID.items():
    for rep in range(1,4):
        execute("grid","H",n,rep,30000,10000)
        if rep<=reps:
            for method in ("Lap","HS"):
                execute("grid",method,n,rep,iters,burn)
print(utc(),"GRID FINISHED")
