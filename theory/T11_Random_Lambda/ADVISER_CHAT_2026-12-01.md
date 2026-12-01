# Felipe ↔ Dr Meng Li (adviser), chat of 2026-12-01: verbatim

Pasted by Felipe into HQ on 2026-12-01 and copied here unedited, typos included. "Meng" and "Dr Li" are the same person.

Scope:
- The first exchange is about Felipe's separate SMC-BVS project. It is kept for context only and is out of scope for T-11.
- From 13:38 onward the subject is BQTF and Theorem 1.
- The SMC BVS Report.pdf that Felipe attached is not part of this repo.

---

09:30:03 Felipe: I also finished my report on SMC - BVS, I compressed it as much as possible. It contains: 1) specs of the simulation experiment and where I got it from, properly cited and checked for accuracy. 2) Performance of our method and 5 benchmarks and the rationale for choosing those 5 competing methods, some can be added / dropped if wanted 3) Brief report on the 1 million scale experiment, it uses many processors at goes end to end in 2-3 hours per fit. Accuracy can be improved later if needed, for now, the engine is built and streamlined 4) Discussion on the assumptions made for the theory section, I took long enough to make sure no assumption was too stringent or unrealistic, I also took Song 2015 as reference - and its supplement - for some proof techniques and assumptions as well. 5) List of theorems, all are already proved and the first one has Lean code that compiled with no issues. Proofs are not included in the document, they are a bit long and once they all have lean code I will find ways to reduce the size of the programs and then regenerate the paper proofs, the proof of consistency wrt number of particles of SMC driven estimates in not in this report but it will be also included if needed (normalizing constant, PIP, etc). The theorems here have a counterpart to Song's paper, although our results are more general in some senses, specially the misspecification ones.
Files: SMC BVS Report.pdf (ID: F0CN8HDMJ3V, application/pdf, 408.1 KB)

13:33:12 Meng: great.

13:34:10 Meng: looks like this report mainly contains theory using the ideal posterior; this is useful but there is just a too rich literature on this. Next please add in SMC algorithm (the main method in this work) and their theoretical guarantee

13:34:50 Felipe: It does for now, im thinking of 2 extra theorems to loop in SMC into the story

13:35:14 Felipe: So im thinking 5 to 6 theorems total, Dr Li

13:36:26 Meng: This is awesome!

13:37:18 Felipe: Glad you liked it, I'll update Dr Chi as well

13:37:26 Meng: hold on

13:38:13 Meng: a key feature of our method is adaptivity via random lambda. However, the theory (theorem 1 in particular) works with deterministic lambda

13:38:54 Meng: I look at that lambda sequence and find that it doesn't depend on any tuning parameter, so no oracle information is used there which means it can be used in practice

13:39:02 Felipe: Correct. So far that's what I have been able to prove

13:39:11 Felipe: We put a prior on lambda

13:39:15 Meng: However, this creates a gap and also puzzle: do we need random lambda in practice?

13:39:29 Felipe: The order of the posterior mean is about the same order as the optimal lambda

13:39:43 Felipe: We dont need random lambda

13:39:59 Felipe: However we would need a default choice for the constant

13:40:11 Felipe: As optimal lambda is known only order wise

13:44:05 Felipe: There are some possibilities here. Our method is turning free all the hyperparameters are predefined and the posterior of lambda drwas values close to n^2.5 which is the optimal order for r=2. In practice the penalty used at each step has about that order. We can show the theorem and acknowledge that for practical purposes and to avoid turning or eBIC we just put a prior

13:45:10 Felipe: The other option is try to extend this theorem to lambda learned, although I don't know how such a proof would work but I can try. In practice both tell the same story

13:45:25 Meng: this helps a bit

13:46:27 Felipe: The other options is fixed lambda altogether

13:46:36 Felipe: To n^2.5

13:46:45 Felipe: We set default 1 as constant

13:46:50 Meng: the assumption that V* <= \bar{V} indirectly implies conditions on the true theta, which depends on k; i feel this can be a place that oracle information (about theta) factors in

13:46:54 Felipe: But user can change it if needed

13:47:43 Meng: the current V* condition effectively uses k as sort of oracle information

13:49:15 Meng: 1. what if we mis-specify k (say larger than the value that is needed, or smaller) 
2. does random lambda show advantages for such misspecified k cases

13:51:24 Felipe: Let think carefully, currently the posterior mean is close to n / L1 norm of D*theta which is in general small and the latter could adapt and help in mispeficifed cases

13:51:39 Felipe: But I have to look into it more carefully

13:52:09 Felipe: Asume it does, then should we let it be random? Or what would be the implication?

14:14:09 Meng: this would possibly mean that the current deterministic lambda in the draft relies on some oracle information (via k as encoded in the V* condition). Then we show that random lambda can achieve adaptivity without relying on such oracle information

14:14:27 Felipe: Ok

14:14:37 Felipe: I'll work on it

14:14:49 Meng: Then this can be a JASA paper

14:15:03 Meng: or AoS

14:15:15 Felipe: Cool then I'll get to it, I'll update you this Friday
