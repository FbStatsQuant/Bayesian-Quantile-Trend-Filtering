# Recover the curves of an R/ggplot growth figure: polylines with > 20 points, mapped to (age, cm) by the panel gridlines.
import re, zlib, sys, csv
def streams(path):
    data = open(path, 'rb').read()
    for m in re.finditer(rb'stream\r?\n', data):
        s = m.end(); e = data.find(b'endstream', s)
        try: yield zlib.decompress(data[s:e]).decode('latin-1')
        except Exception: pass
txt = max(streams(sys.argv[1]), key=len).split('\n')
col = None; cur = []; polys = []; hl = []; vl = []
for t in (x.strip() for x in txt):
    p = t.split()
    if t.endswith(' SCN'): col = t[:-4]
    elif len(p) == 3 and p[2] == 'm': cur = [(float(p[0]), float(p[1]))]
    elif len(p) == 3 and p[2] == 'l': cur.append((float(p[0]), float(p[1])))
    elif t == 'S':
        if len(cur) > 20: polys.append((col, cur))
        elif len(cur) == 2 and col == '0.902 0.902 0.902':     # panel gridlines (ggplot theme_bw grey)
            (x1, y1), (x2, y2) = cur
            if y1 == y2: hl.append(y1)
            elif x1 == x2: vl.append(x1)
        cur = []
hl = sorted(set(hl)); vl = sorted(set(vl))
print('gridlines y', hl, 'x', vl[:4], '...', len(vl), file=sys.stderr)
ybreaks = [float(v) for v in sys.argv[3].split(',')]; xstep = float(sys.argv[4])
# major y gridlines are the ones at the label positions: take every other if minor present
maj = hl if len(hl) == len(ybreaks) else hl[::2][:len(ybreaks)]
sy = (maj[-1] - maj[0]) / (ybreaks[-1] - ybreaks[0]); y0 = maj[0] - sy * ybreaks[0]
sx = (vl[-1] - vl[0]) / ((len(vl) - 1) * xstep); x0 = vl[0]
polys.sort(key=lambda p: sum(q[1] for q in p[1]))
w = csv.writer(open(sys.argv[2], 'w', newline='')); w.writerow(['curve', 'colour', 'age', 'cm'])
for k, (c, pts) in enumerate(polys):
    for X, Y in pts: w.writerow([k + 1, c, round((X - x0) / sx, 4), round((Y - y0) / sy, 4)])
print(len(polys), 'curves', [len(p[1]) for p in polys], 'sx', sx, 'sy', sy, file=sys.stderr)
