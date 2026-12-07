# Exact levels for sequence rings coupled by a shift

Status: **written proof, not independently audited.**

The question is: given polynomial equations linking $x_k,x_{k+1},\dots,x_{k+r}$, is there a sequence in $A^{\mathbb N}$ satisfying them at every $k$? In other words, Hilbert's tenth problem for $(A^{\mathbb N},+,\cdot,\text{shift})$. A companion package proved the following upper bounds:

* $\Sigma^1_1$-complete over $\mathbb Z$;
* at most $\Pi^0_1$ for compact or saturated $A$ with decidable existential theory;
* decidable for finite fields.

It left $\mathbb C$, $\mathbb Z_p$, Witt vectors over $\mathbb Z_p$ and $\mathbb R$ unresolved. This package settles all four.

## Results

| Coefficients $A$ | Level | Status |
|---|---|---|
| $\mathbb F_q$ | decidable | companion package |
| $\mathbb C$ (any algebraically closed field) | decidable | KNOWN (Ovchinnikov–Pogudin–Scanlon 2020); kills the guess "$\Pi^0_1$-complete" |
| $\mathbb Z_p$ | $\Pi^0_1$-complete | PROVED (new): a Turing tape fits in one $p$-adic coordinate, and the immortality problem (Hooper) is $\Pi^0_1$-hard |
| $W_{p^\infty}(\mathbb Z_p)$ with $F,V$; $W(\mathbb Z_p)$ with $F_p,V_p$ | $\Pi^0_1$-complete | PROVED (new): $\mathbb Z_p^{\mathbb N}$ is interpreted via $N^*\cdot\mathbb Z_p^{\mathbb N}=\mathrm{im}(F-1)$ |
| $\mathbb R$, $\mathbb Q$, real algebraic numbers | $\Sigma^1_1$-complete | PROVED (exact level new; undecidability KNOWN, Pogudin–Scanlon–Wibmer 2020) |
| any subfield of $\mathbb R$ | $\Sigma^1_1$-hard | PROVED |

Lesson: compactness caps the level at $\Pi^0_1$ but does not decide where in that range it falls. With digits, as in $\mathbb Z_p$, the problem is $\Pi^0_1$-complete. With algebraic closure, as in $\mathbb C$, it is decidable. With an Archimedean order, as in $\mathbb R$, a four-squares countdown forces integers and the level jumps to $\Sigma^1_1$.

## Open

* $\mathbb Q_p^{\mathbb N}$ with shift.
* $\aleph_1$-saturated real closed fields: in $\Pi^0_1$, lower bound open. Infinite elements make the countdown run forever, so the $\Sigma^1_1$ proof breaks exactly here.
* The exact level for $\mathbb C^{\mathbb N^2}$ with two shifts.

## Credits

A. Ovchinnikov, G. Pogudin, T. Scanlon (effective difference Nullstellensatz); G. Pogudin, T. Scanlon, M. Wibmer (undecidability over real sequences, four-squares gadget); P. K. Hooper, J. Kari, N. Ollinger, E. Jeandel (immortality); J. Ax, S. Kochen, Yu. Ershov; S. C. Kleene; M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich.

Files: [Proof.md](Proof.md).
