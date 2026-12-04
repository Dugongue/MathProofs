# One-way puzzles: sampling advantage without decision advantage forces Microcrypt

If quantum computers cannot decide promise problems faster than classical randomised ones, can they still sample faster? This manuscript shows that the gap between the two is filled exactly by cryptography. Under $\mathsf{PromiseBPP}=\mathsf{PromiseBQP}$, a quantum advantage sampler yields one-way puzzles, and hence quantum commitments and EFI pairs; classically secure and quantum-secure one-way puzzles coincide; and inefficient-verifier proofs of quantumness exist iff one-way puzzles do. A worst-case version gives a conditional partial answer to the question of Khurana and Tomer of building Microcrypt primitives from $\mathsf{SampBQP}\ne\mathsf{SampBPP}$.

The proofs are short corollaries of the amplification theorem of Chung, Goldin and Gray (arXiv:2402.17715, Theorem 33) and a standard hybrid argument. The novelty is the observation, not the technique.

## Hypotheses and conventions

- **(L)**: $\mathsf P=\mathsf{BQP}$ for languages.
- **(Pr)**: $\mathsf{PromiseP}=\mathsf{PromiseBQP}$.
- **(Pr′)**: $\mathsf{PromiseBPP}=\mathsf{PromiseBQP}$. It is implied by (Pr) and suffices for everything below.
- **(S)**: every quantum polynomial-time sampler can be classically sampled.

Status: **written proof, not independently audited.** Two gaps are named: GAP-u and GAP-ai (§5).

## 0. Results

| # | Result | Hypothesis | Status |
| --- | --- | --- | --- |
| T1(a) | If the canonical puzzle built from a quantum sampler $D$ can be inverted by an adversary whose acceptance probability is classically estimable, then $D$ is classically samplable infinitely often | none | Written proof, not independently audited |
| T1.i | A quantum advantage sampler gives one-way puzzles, or an average-case decision advantage over a quantum-samplable input distribution | none (modulo GAP-u) | Written proof, not independently audited |
| T1.ii–iii | Under (Pr′): QAS ⇒ OWPuzz ⇒ EFI and quantum commitments; ¬OWPuzz ⇒ every QPT sampler is classically samplable infinitely often | (Pr′) | Written proof, not independently audited (modulo GAP-u) |
| T1.iv | Under (Pr′): classically secure OWPuzz ⇔ OWPuzz; IV-PoQ ⇔ OWPuzz | (Pr′) | Written proof, not independently audited (modulo GAP-u) |
| T2 | $\mathsf{SampBQP}\ne\mathsf{SampBPP}$ ⇒ $\mathsf{PromiseBQP}\ne\mathsf{PromiseBPP}$ or a $1/n$-secure auxiliary-input distributional one-way puzzle exists | none (modulo GAP-ai) | Written proof, not independently audited |

## 1. Definitions (as in the cited papers)

- A **QPT sampler family** $D=\{D_n\}$ is a uniform QPT algorithm on $1^n$ that outputs $m=m(n)$ classical bits.
- **QAS** (Morimae–Shirakawa–Yamakawa, arXiv:2410.00499): a QPT sampler $D$ and a polynomial $p$ such that for every PPT $B$ and all sufficiently large $n$, $\mathrm{SD}(D_n,B(1^n))\ge1/p(n)$.
- **distOWPuzz** (Chung–Goldin–Gray, arXiv:2402.17715; restated in arXiv:2410.04984, Def. 2.2): a QPT $\mathrm{Samp}(1^n)\to(\mathrm{key},\mathrm{puzzle})$ is $\delta$-secure if for every QPT $A$ and all large $n$, $\mathrm{SD}\bigl((\mathrm{key},\mathrm{puzzle}),(A(\mathrm{puzzle}),\mathrm{puzzle})\bigr)>\delta(n)$. Its negation: some QPT $A$ achieves $\mathrm{SD}\le\delta(n)$ for infinitely many $n$.
- **AI-distOWPuzz**: $\mathrm{Samp}$ takes an auxiliary input $x$; $\delta$-secure if for every QPT $A$ there is an infinite set $I_A$ with $\mathrm{SD}_x(A)>\delta(|x|)$ for all $x\in I_A$. Negation: some $A$ has $\mathrm{SD}_x(A)\le\delta(|x|)$ for all but finitely many $x$.
- **Known facts used.** Chung–Goldin–Gray Thm 33: an $n^{-c}$-secure distOWPuzz for some $c$ gives a OWPuzz. Khurana–Tomer (arXiv:2409.15248): OWPuzz ⇒ EFI ⇒ quantum commitments. Morimae–Shirakawa–Yamakawa: IV-PoQ ⇔ classically secure OWPuzz.

## 2. Two lemmas

**Lemma E (estimation under (Pr′)).** Let $A$ be a uniform QPT algorithm with one output bit and $q(z)=\Pr[A(z)=1]$. Under (Pr′) there is a PPT algorithm $F$ with $|F(z,1^t)-q(z)|\le2/t$ with probability at least $1-2^{-|z|}$, for every $z$.

*Proof.* $\Pi=\{(z,\theta,1^t):\ \text{YES if }q(z)\ge\theta+1/t;\ \text{NO if }q(z)\le\theta\}$ is in PromiseBQP (repeat $A$ $O(t^2|z|)$ times). By (Pr′) a PPT $M$ decides $\Pi$ on promise inputs with error $2^{-|z|-\log t-2}$ after amplification. Put $F=\max\{\theta\in\{0,1/t,\dots,1\}:M(z,\theta,1^t)=\mathrm{YES}\}$ (0 if none). If $M$ says YES at $\theta$, then $(z,\theta)$ is not a NO instance, so $\theta<q$. The largest grid point $\theta\le q-1/t$ is at least $q-2/t$ and is a YES instance. Union bound over $t+1$ thresholds. ∎ Under (Pr), $F$ is deterministic.

**Lemma C (chain rule; standard).** For distributions $P,Q$ on $\{0,1\}^m$,
$$\mathrm{SD}(P,Q)\le\sum_{k=1}^m\mathbb E_{y\sim P_{<k}}\mathrm{SD}\bigl(P(\cdot\mid y),Q(\cdot\mid y)\bigr),$$
where $P_{<k}$ is the law of the first $k-1$ bits (hybrid argument over the bit-by-bit coupling).

## 3. Theorem T1 (average case)

**(a) Unconditional form.** Let $D$ be any QPT sampler family. Define the QPT puzzle sampler $\mathrm{Samp}_D(1^n)$: draw $x\leftarrow D_n$ and $k\leftarrow[m]$ uniformly; $\mathrm{key}:=x_k$ (one bit) and $\mathrm{puzzle}:=(k,x_{<k})$. If $\mathrm{Samp}_D$ is not $(\varepsilon/2m)$-secure as a distOWPuzz, with inverter $A$, and $A$'s acceptance probability is PPT-estimable (for example under (Pr′)), then there is a PPT $B$ with $\mathrm{SD}(D_n,B(1^n))\le\varepsilon$ for infinitely many $n$.

*Proof.* The puzzle marginals agree, so
$$\mathrm{SD}\bigl((\mathrm{key},\mathrm{puzzle}),(A(\mathrm{puzzle}),\mathrm{puzzle})\bigr)=\frac1m\sum_k\mathbb E_{y\sim P_{k-1}}\bigl|P(1\mid y)-q_A(k,y)\bigr|,$$
where $P=D_n$ and $P(1\mid y)=\Pr[x_k=1\mid x_{<k}=y]$. On the infinitely many $n$ where this is at most $\varepsilon/2m$, $\sum_k\mathbb E_y|P(1\mid y)-q_A(k,y)|\le\varepsilon/2$. $B$ builds $x$ bit by bit: $x_k\leftarrow\mathrm{Bernoulli}\bigl(F((k,x_{<k}),1^t)\bigr)$ with $F$ from Lemma E and $t=8m/\varepsilon$, with failure probability at most $m2^{-n}$. By Lemma C, $\mathrm{SD}(P,B)\le\sum_k\mathbb E_y|P(1\mid y)-F|\le\varepsilon/2+2m/t+m2^{-n}\le\varepsilon$ for large $n$. ∎

**(b) Corollaries.**
- **T1.i.** QAS ⇒ OWPuzz or ¬(Pr′). More precisely, QAS ∧ ¬OWPuzz ⇒ there is a QPT one-bit algorithm $A$ whose acceptance probability is not PPT-estimable to $\pm\varepsilon/8m$ on average over the quantum-samplable input distribution $(k,x_{<k})$: an *average-case* decision advantage over a quantum-samplable distribution. This uses ¬OWPuzz ⇒ ¬($n^{-c}$-secure distOWPuzz) for every $c$, which is Chung–Goldin–Gray Thm 33.
- **T1.ii.** Under (Pr′): QAS ⇒ OWPuzz ⇒ EFI pairs and quantum commitments (Khurana–Tomer). A sampling advantage without a decision advantage forces Microcrypt.
- **T1.iii.** Under (Pr′): ¬OWPuzz ⇒ every QPT sampler family is PPT-samplable to any $1/\mathrm{poly}$ accuracy infinitely often ("average-case (S), infinitely often"). So the gap between (Pr) and (S) is filled exactly by one-way puzzles: (Pr) ∧ ¬OWPuzz ⇒ average-case (S), infinitely often.
- **T1.iv (classical versus quantum security).** Under (Pr′): classically secure OWPuzz ⇔ OWPuzz. *Proof.* If no OWPuzz exists, apply (a) to $\mathrm{Samp}'=[(\mathrm{key},\mathrm{puz})\leftarrow\mathrm{Samp};\ j\leftarrow[|\mathrm{key}|];\ \text{key-bit }\mathrm{key}_j;\ \text{puzzle }(j,\mathrm{puz},\mathrm{key}_{<j})]$. Lemmas E and C give a PPT $B$ with $\mathrm{SD}((\mathrm{key},\mathrm{puz}),(B(\mathrm{puz}),\mathrm{puz}))\le\varepsilon$ infinitely often, hence $\Pr[\mathrm{Ver}(B(\mathrm{puz}),\mathrm{puz})=1]\ge1-\mathrm{negl}-\varepsilon$ infinitely often, which breaks classical security. ∎ With Morimae–Shirakawa–Yamakawa: under (Pr′), **IV-PoQ ⇔ OWPuzz**, i.e. quantum advantage in the broadest (inefficient-verifier) sense exists iff quantum one-way puzzles exist.

*Relation to Tomer–Zhandry* (arXiv:2510.05082). They prove a trivial-versus-cryptographic dichotomy for constant-round proofs of quantumness: IV-PoQ with a black-box reduction to a quantum-secure falsifiable assumption gives quantum-secure OWPuzz, and they stress that upgrading classical to quantum security is not minor. T1.iv makes that upgrade under (Pr′) with no reduction hypothesis, but only for uniform security: their adversaries carry quantum advice (GAP-u).

## 4. Theorem T2 (worst case)

**Theorem T2.** Unconditionally, if $\mathsf{SampBQP}\ne\mathsf{SampBPP}$ then $\mathsf{PromiseBQP}\ne\mathsf{PromiseBPP}$ or a $1/n$-secure AI-distOWPuzz exists.

*Proof.* Let $(D_x)\in\mathsf{SampBQP}$ be witnessed by a QPT $S(x,1^{1/\varepsilon})$. AI sampler: on auxiliary input $x'=(x,1^s)$, run $S(x,1^s)$ to get $z$ ($m$ bits), draw $k\leftarrow[m]$, and output key $z_k$ and puzzle $(k,z_{<k})$. If there is no $1/n$-secure AI-distOWPuzz, one QPT $A$ has $\mathrm{SD}_{x'}\le1/|x'|$ for all $x'$ with $|x'|\ge N_0$. Given $(x,\varepsilon)$, choose $s\ge\max(N_0,4m/\varepsilon,1/\varepsilon)$. The output of $S$ is $\varepsilon/4$-close to $D_x$; the inversion error sum is at most $m/|x'|\le\varepsilon/4$; and Lemma E (which needs (Pr′)) with $t=8m/\varepsilon$ costs $\varepsilon/4$. Total at most $\varepsilon$ for every $x$, so $(D_x)\in\mathsf{SampBPP}$. ∎

*Meaning.* Khurana and Tomer (arXiv:2409.15248, §1.1.2) note that it is not known how to build Microcrypt primitives generically from $\mathsf{SampBQP}\ne\mathsf{SampBPP}$. T2 does so (up to GAP-ai) in every world where $\mathsf{PromiseBQP}=\mathsf{PromiseBPP}$; a counterexample world must also have a decision-problem quantum advantage. It also bears on the remark in arXiv:2608.29493 (§1.2) that no relation is known between IV-PoQ and $\mathsf{SampBQP}\ne\mathsf{SampBPP}$.

## 5. Gaps and caveats

- **GAP-u (adversary model).** One-way puzzle security is usually defined against non-uniform QPT adversaries (arXiv:2410.04984). If the advice may be quantum, ¬OWPuzz yields inverters with quantum advice, which (Pr′) cannot dequantize. Everything above is therefore stated for **uniform** adversaries (or classical advice, where (Pr′) still applies input by input). What is needed is that Chung–Goldin–Gray Thm 33 holds uniform-to-uniform at the same security parameter. Their proof (Pinsker: $\mathrm{SD}\ge\lambda^{-c}$ ⇒ $\mathrm{KL}\ge2\lambda^{-2c}/\ln2$, then a black-box KL-hard-to-sample amplification) uses the same $\lambda$ throughout, and black-box reductions of this type normally preserve uniformity, but this was not checked line by line.
- **GAP-ai.** Upgrading an AI-distOWPuzz to an auxiliary-input OWPuzz needs the auxiliary-input analogue of Chung–Goldin–Gray Thm 33. It is expected to hold by the same proof; not checked.
- **Infinitely-often bookkeeping.** QAS is almost-everywhere hardness, so an infinitely-often classical sampler suffices for T1.i–ii. A statement "OWPuzz ⇔ OWF ∨ QAS" would need the infinitely-often sets of two different breakers to meet; it is not claimed.
- **Alternative derivation.** Khurana–Tomer Thm 1.3 (no pseudo-deterministic quantum sampler ⇒ OWPuzz), together with the fact that under (Pr) a pseudo-deterministic uniform QPT sampler is a classical sampler, gives T1.ii directly if their samplers are uniform.

## 6. Related observations (known)

- Under (S), IV-PoQ ⇔ OWF and OWPuzz ⇔ OWF: known (Morimae–Shirakawa–Yamakawa, arXiv:2410.00499, Thm 1.2: IV-PoQ ⇒ a one-way-function variant (qs-OWF in their notation) or $\mathsf{SampBPP}\ne\mathsf{SampBQP}$).
- Under (Pr), quantum PAC learning from classical examples is classical (Occam hold-out verification plus PromiseBPP search): known in substance (Gyurik–Dunjko, arXiv:2208.06339 and arXiv:2306.16028).
- Under (Pr), quantum circuit size is polynomially related to classical circuit size, and $\mathsf{BQE}=\mathsf E$ under (L) by padding: folklore.
- Kretschmer (arXiv:2103.09320) and Kretschmer–Qian–Sinha–Tal (arXiv:2212.00879) show, relative to oracles, that quantum cryptographic primitives can exist even when classical or quantum complexity collapses. Theorem T is consistent with this picture: under (Pr′), the residual quantum advantage, if any, lives in Microcrypt (cited from memory).

## 7. Novelty searches

arXiv searches for one-way puzzles, $\mathsf{SampBQP}$ with $\mathsf{SampBPP}$, distributional one-way puzzles, sampling advantage with cryptography, and quantum advantage with "BPP = BQP"; full-text searches for BPP = BQP and PromiseBQP in arXiv:2410.00499, 2410.01369, 2409.15248, 2608.29493, 2507.01292, 2410.04984 and 2611.05303; and the newest preprints in the area (arXiv:2608.29493, 2609.02687, 2609.11901, 2609.15842, 2610.03711, 2611.05303). None states the (Pr′) corollary.

## 8. Open questions

1. Close GAP-u: does Chung–Goldin–Gray Thm 33 hold uniform-to-uniform at the same security parameter?
2. Close GAP-ai: the auxiliary-input amplification theorem.
3. Can T1.iv be extended to adversaries with quantum advice under any classical-world hypothesis?
4. The polynomial-time quantum coding theorem (the load-bearing conjecture of arXiv:2609.02687): (Pr) gives no seed for quantum samplers, so a domination-type (S) hypothesis seems needed (OPEN).

## References

- K.-M. Chung, E. Goldin, M. Gray, [arXiv:2402.17715](https://arxiv.org/abs/2402.17715): distributional one-way puzzles, Def. 17 and Thm 33 (§10.2).
- D. Khurana, K. Tomer, [arXiv:2409.15248](https://arxiv.org/abs/2409.15248): one-way puzzles ⇒ EFI ⇒ commitments; Thm 1.3; §1.1.2.
- T. Morimae, Y. Shirakawa, T. Yamakawa, [arXiv:2410.00499](https://arxiv.org/abs/2410.00499): QAS, IV-PoQ ⇔ classically secure OWPuzz, Thm 1.2.
- K. Tomer, M. Zhandry, [arXiv:2510.05082](https://arxiv.org/abs/2510.05082).
- W. Kretschmer, [arXiv:2103.09320](https://arxiv.org/abs/2103.09320); W. Kretschmer, L. Qian, M. Sinha, A. Tal, [arXiv:2212.00879](https://arxiv.org/abs/2212.00879).
- [arXiv:2410.04984](https://arxiv.org/abs/2410.04984) (restated definitions, Def. 2.2, Thm 2.3); [arXiv:2608.29493](https://arxiv.org/abs/2608.29493) (Quantum Pessiland).
- C. Gyurik, V. Dunjko, [arXiv:2208.06339](https://arxiv.org/abs/2208.06339), [arXiv:2306.16028](https://arxiv.org/abs/2306.16028).
