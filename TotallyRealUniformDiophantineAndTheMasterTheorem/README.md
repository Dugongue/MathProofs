# A uniform degree-four Diophantine model of $\mathbb Z$ over totally real fields and the master theorem

**Status: written proof, not independently audited.**

Bhargava–Burungale (arXiv:2612.08971) prove that $\mathbb Z$ is Diophantine in **any** totally real number field $K$ by a polynomial of total degree $\le 4$, and that for fixed $K$ the *same* polynomial works over every subring of $K$ containing $1$. We cross this with the bilinear **master theorem** (arXiv:2612.00484), which equates a Manin-type geometric decision problem with Hilbert's tenth problem over $O_K$.

Result: the geometric decision problem becomes **uniform down the subring lattice of each totally real field** — one degree-$\le4$ reduction, one bilinear template, covering $O_K$ and every $S$-integer ring at once — but the uniformity **stops at the field**: the polynomial depends on $K$, so no single instance is known to work across different totally real fields (that would need $\mathbb Z$ Diophantine in the field of all totally real numbers). An abc-conditional route to inter-field uniformity is given.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For a fixed totally real $K$: one bilinear template, instantiated by the structure tensor of $R$, gives an undecidable solvability problem for **every** ring $\mathbb Z\subseteq R\subseteq K$; one reduction from H10$(\mathbb Z)$ for all of them. | proved |
| 1.1 | The master equivalence (QBLIN $\equiv$ H10$(O_K)$) extends uniformly from $O_K$ to the whole subring lattice of $K$, no new arithmetic input. | proved |
| 2 | The uniformity is **intra-$K$** only: $P_K$ (and the template) depends on $K$; no unconditional inter-field-uniform polynomial follows. | proved |
| 3 | Under abc over $K$ + a fixed positive-rank $E/\mathbb Q$ keeping its rank across a family $\mathcal F$ (Pasten–Vidaux), one bilinear template works across $\mathcal F$. | conditional (abc + rank, data independent of $K$) |

## Open questions

1. One integer polynomial defining $\mathbb Z$ over **all** totally real number fields at once (unconditionally)?
2. Bounded bilinear complexity (fixed gate count) uniform down the subring lattice?
3. A single $E/\mathbb Q$ realising the abc-conditional model across an infinite family of totally real $K$?

See `Proof.md` for proofs, the [M, Thm A] compilation step, and the scope discussion.

## Credits

Bhargava–Burungale (arXiv:2612.08971); Pasten–Vidaux (arXiv:2611.24748); Kozachinskiy–Pasten–Vidaux (arXiv:2611.17124); J. Denef (classical); the bilinear master theorem (arXiv:2612.00484, companion work).
