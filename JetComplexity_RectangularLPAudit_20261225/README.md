# Independent check of the balanced-list lemma for thin rectangular matrix multiplication

This package checks the single dependency behind the claim $R(\langle N,N^\theta,N\rangle)\le N^2(\log N)^{C_\theta}$ for $\theta<1/2$, which is the statement $\alpha\ge1/2$. That dependency is Lemma 3.2 of the JetBrains Research manuscript on NOF lower bounds for polynomially many players ([ai-complexity-notes, Paper 3](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/03-nof-polynomially-many-players)), together with the parameter bookkeeping of its Section 3.

| Item | Status |
|---|---|
| Lemma 3.2: LP duality, compactness, common slope, coupled concavity, telescoping | Re-derived line by line; no error found |
| Split identities, rules (2) and (3); initial $D_Z(2)$ from $A(1,3)$ | Re-derived; correct |
| Lemma 3.3(1)–(2): sector separation inequalities | Re-derived; correct |
| Theorem 3.1: constant order and parameter chain ($\tau,R,\sigma,\delta,q,h$) | Consistent |
| Corollary C: $\omega(1,k,1)\le2+(2k-1)(\omega-2)$ on $[1/2,1]$ | Corollary, conditional on P3 Theorem 3.1 |

**Status.** Informal written check, for review. The inner exponent $1/2$ comes from the framework of Uznański (arXiv 2610.10494) as P3 adapts it. It is not a discovery of this package. The points that remain unchecked are listed in Section 5 of the proof. They are mainly the RAM-time accounting, which the rank statement does not need. Earlier packages depend on P3 Theorem 3.1: `JetComplexity_ThinRectangularRank_20261225` and `JetComplexity_RectangularRankAllFields_20261225`. This check removes the open question about Lemma 3.2 for them, but they stay conditional on the framework as a whole.

**Open question.** Can rules (1)–(4) certify an inner exponent above $1/2$? Equivalently, does the dual LP become feasible at $\eta=1/4$?

**Credits:** the source construction is by JetBrains Research, Algorithms and Complexity Theory Lab (AI-generated, AI-checked), adapting Uznański. The convexity of rectangular exponents is classical (Lotti–Romani).

**Attribution:** $\alpha\ge1/2$ is Uznański's ([arXiv 2610.10494](https://arxiv.org/abs/2610.10494), Corollary 1.2). In characteristic 0 that paper's $\omega(1,k,1)\le1+k+1/(4k)$ for $k\ge1/2$ is strictly stronger on $(1/2,1)$ than Corollary C with the $\omega\le2.25$ it relies on, so Corollary C adds something only in positive characteristic.

Files: [Proof.md](Proof.md)

Authored by AI; not verified by humans.
