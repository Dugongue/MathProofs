# JetComplexity_BranchingProgramCompositionClosure_20261225

This package shows that Paper 1's lower bound for near-linear-width branching programs also covers composed models: formulas whose leaves are branching programs, and branching programs whose queries are branching programs or formulas. Paper 1 is from [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes) (Theorem 1.2 there: an $\mathsf E^{\mathsf{NP}}$ language with correlation at most $2^{-N^{1-o(1)}}$ against such programs).

**Status:** informal written proof, not independently audited. The simulations are elementary or classical. Every lower bound is **conditional on Paper 1**, which is AI-generated and unverified. This is a stopped-early write-up, and the open items are listed below.

Let $\lambda=\log\log N/\log\log\log N$, and let $\kappa$ be Spira's balancing constant.

| Result | Statement |
| --- | --- |
| Lemma 1 | A De Morgan formula of depth $D$ over leaves in $\mathrm{BP}_{\det}(w,\ell)$ (negations allowed) lies in $\mathrm{BP}_{\det}(w+D+3,\;s(\ell+1))$. |
| Lemma 2 | A full-binary-basis formula with $s$ leaves over $\mathrm{BP}_{\det}(w,\ell)$ lies in $\mathrm{BP}_{\det}((w+1)s,\;s(\ell+1))$, using heavier-child-first stack evaluation. |
| Lemma 3 | A full-binary-basis formula of depth $D$ over $\mathrm{BP}_\oplus(w,\ell)$ leaves lies in $\mathrm{BP}_\oplus(w+2D+3,\;s(\ell+1))$. |
| Lemma 4 | A monotone formula of depth $D$ over $\mathrm{BP}_{\mathrm{nd}}(w,\ell)$ leaves lies in $\mathrm{BP}_{\mathrm{nd}}(w+D+2,\;s(\ell+1))$. |
| Lemma 5 | A deterministic BP of width $W$ and length $L$ that queries $\mathrm{BP}_{\det}(w,\ell)$ functions lies in $\mathrm{BP}_{\det}(W(w+1),\;L(\ell+1))$. |
| Lemma 6 | A parity switching network that queries parity BPs lies in $\mathrm{BP}_\oplus(W(w+5),\;L(\ell+2))$. This is a nonuniform form of $\oplus\mathsf L^{\oplus\mathsf L}=\oplus\mathsf L$. |
| Cor. A | Conditional on Paper 1, De Morgan formulas with $N^{c\varepsilon\lambda/(2\kappa)}$ leaves, each leaf a deterministic BP of width $N^{1-\varepsilon}/2$ and length $N^{c\varepsilon\lambda/2}/2$, have correlation $\le 2^{-N^{1-\varepsilon'}}$ with Paper 1's language. |
| Cor. C | The same holds for full-basis formulas with $N^{c\varepsilon\lambda/\kappa}$ leaves over parity BPs of width $N^{1/2-\varepsilon}/2$ and length $N^{c\varepsilon\lambda}/2$. |
| Cor. D | The same holds for monotone formulas over nondeterministic BPs, with the parameters of Cor. C. |
| Cor. B, E | Full-basis formulas over deterministic BPs, and BPs with BP or formula queries, with the parameters given in [Proof.md](Proof.md). |

See [Proof.md](Proof.md) for the proofs.

## Honesty and credit

- The formula-to-branching-program simulation and the heavier-first stack are folklore.
- Balancing is due to Spira (1971).
- Lemma 6 is the nonuniform analogue of Hertrampf, Reith and Vollmer (2000), $\oplus\mathsf L^{\oplus\mathsf L}=\oplus\mathsf L$.
- The only new content is the width and length accounting against Paper 1's regime. In that regime, length may be superpolynomial and width nearly linear, so polynomial blow-ups in length are absorbed.
- Every lower bound is a corollary of Paper 1, Theorem 1.2. These are compositions, not direct sums.

## Open

- Nondeterministic BPs that query nondeterministic BPs. This needs complementation with only small width blow-up.
- Formulas over Paper 1's oblivious programs. Paper 1's oblivious theorems have a length budget of $N^{1+o(1)}$, so the factor-$s$ length blow-up does not fit.
- A PRG for wide oblivious BPs. The Nisan–Wigderson route fails for the same length-budget reason.

Authored by AI; not verified by humans.
