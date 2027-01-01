# The exact cost of approximate agreement

A canonical form must be correct and it must agree across a class. Allow **both** requirements to have error. Allow the answers to lie outside the class and even outside the set of finite excitations. How much fidelity to the true fiber and how much agreement between answers can be obtained simultaneously?

Use the single list of fields and the observation relation (1) of [One observation and the fundamental group](Continuum.md). The list is fixed before the decision oracle $A$. For a nonempty finite excitation $S$ let $M_S$ be its fiber of real directions. Write $x_S=|S|^{-1/2}\mathbf1_S$. For any unit vector $y$ define

$$
F(y,S)=\sup_{z\in M_S}|\langle y,z\rangle|^2,
\qquad
G(y,y')=|\langle y,y'\rangle|.
$$

These numbers can equivalently be measured using the normalized initial velocities themselves in $L^2$ by the isometry of the realization. Signs do not matter. In particular fidelity is the fraction of squared norm captured by a best fiber line, using a supremum when necessary. Agreement is absolute correlation.

An answer may be any unit vector given by an explicit finite list of positions and real algebraic entries, for instance by integer polynomials and rational isolating intervals. One may use rational entries followed by normalization when applicable. The proof of hardness needs only an explicit polynomial-size list covering the support. It never reads the magnitudes.

**Theorem.** Fix rational $0\le f,g\le1$. Ask for an answer $Y_S$ in polynomial time relative to $A$, with

$$
F(Y_S,S)\ge f,\qquad
G(Y_S,Y_T)\ge g\quad\text{whenever }S\sim T .
\tag{1}
$$

For a randomized procedure use a worst-case polynomial clock, require well-formed unit answers on every run, and impose both bounds **in expectation**, using independent randomness on the two inputs, including when they coincide.

| Region | Deterministic existence | Randomized existence |
| --- | --- | --- |
| $f+g\le1$ | Always | Always |
| $f+g>1$, $g<1$ | $\mathsf P^A=\mathsf{NP}^A$ | $\mathsf{RP}^A=\mathsf{NP}^A$ |
| $f>0$, $g=1$ | $\mathsf P^A=\mathsf{NP}^A$ | $\mathsf P^A=\mathsf{NP}^A$ |

All the hard implications still hold under the promise that the input lies in one of the designated compact path-connected one-dimensional fibers of §5 of the linked proof. In the other direction the procedures work on **all** finite inputs. Thus the threshold already applies where any two exact representatives can be joined by a continuous path of exact representatives. The same results hold with any one of the arbitrarily slow relative length bounds there.

## 1. The unconditional region

Take one always available field with unit coordinate vector $e$. Normalize

$$
\sqrt f\,x_S+\sqrt{1-f}\,e.
$$

Its inner product with $x_S$ is at least $\sqrt f$. Indeed the vector before normalization has norm at least one and its component perpendicular to $x_S$ has norm at most $\sqrt{1-f}$. Likewise its projection on $e$ has length at least $\sqrt{1-f}$. All coefficients are nonnegative, so the inner product of any two answers is at least $1-f$. These fixed-degree algebraic coefficients have polynomial-length descriptions. For example only the size of $S$ and membership of the distinguished position enter the square-root formulas. This part works for any equivalence relation on positive finite excitations.

## 2. Two almost orthogonal requirements

Use the accepting-history blocks of [§5](Continuum.md) on an input $x$ of length $n$, with a fixed large $d$ and two unconditional vertices of size $D=(n+2)^d$. Call them the long vertices. All other retained vertices are short. Write $U$ for the span of the two normalized long vertices, $V$ for the coordinate subspace of **all positions in retained short vertices**, and $W=(U\oplus V)^\perp$. These are mutually orthogonal. They depend on the input and the oracle. We never need to enumerate $V$.

Every unit representative $z$ in the marked fiber satisfies

$$
\|P_W z\|\le \eta_n,\qquad \eta_n\longrightarrow0 .
\tag{2}
$$

For this assertion use the following choice in the list of [§5](Continuum.md). Each short vertex has $n$ unconditional genuine positions, in addition to the oracle positions. This only adds a linear number of positions per vertex and leaves every polynomial length estimate and the comparison proof intact. Now all primary coordinates of $z$ are constant within their groups. They therefore lie in $U\oplus V$. In the interior of any edge the remaining squared norm is

$$
\frac{C t(1-t)}{m_v(1-t)^2+m_wt^2+C t(1-t)}
\le \frac{C}{2n},
$$

by (4) of that proof, with $C=4/9$. At a vertex it is zero. We may take $\eta_n=\sqrt{C/(2n)}$.

Suppose $x$ is accepted and choose any one short vertex $S$. Let $T$ be the first long vertex. These two excitations are equivalent. Although we need not know $S$, the running time on $S$ bounds the number of positions in every answer to it by $K(n+2)^a$ with constants independent of $d$ for $d\le n$. Choose $d>a+2$ once and for all. For all sufficiently large $n$ its block is available even with the optional relative length restriction. Every possible answer $Y_S$ satisfies

$$
\|P_U Y_S\|\le \sqrt{K(n+2)^a/D}=o(1).
\tag{3}
$$

Indeed the two long vertices are flat on disjoint supports of size $D$. Apply Cauchy–Schwarz separately on the reported positions in each.

Write $\mathcal E$ for the event that the position list in the answer to $T$ contains **some** position in $V$. This event can be tested in polynomial time in $n$ for the fixed $d$. Each candidate position carries its entire short history. Check it and all its oracle replies. A positive test gives a true accepting history. In particular no rejecting input can pass.

## 3. An expectation bound with the sharp constant

For any unit answer $y$, (2) gives

$$
F(y,S)\le 1-\|P_W y\|^2+2\eta_n+\eta_n^2.
$$

The same bound holds for $T$. Thus each expected squared $W$ norm is at most $1-f+o(1)$. On $\mathcal E^c$ the answer to $T$ has zero $V$ projection. By (3) the $U$ contribution to the inner product is uniformly $o(1)$. The $V$ contribution in absolute value is always at most the indicator of $\mathcal E$. Cauchy–Schwarz on the remaining contribution gives

$$
\begin{aligned}
g&\le \mathbb E|\langle Y_S,Y_T\rangle|\\
 &\le o(1)+\Pr(\mathcal E)
 +\sqrt{\mathbb E\|P_W Y_S\|^2\,\mathbb E\|P_W Y_T\|^2}\\
 &\le 1-f+\Pr(\mathcal E)+o(1).
\end{aligned}
$$

In particular a strict improvement over the unconditional line forces the algorithm on the **known long vertex** to expose an accepting history with probability at least $f+g-1-o(1)$. No answer on a short vertex is needed to run the decision procedure.

For deterministic answers this gives a polynomial-time decision algorithm. For random answers, repeat a constant number of times to obtain one-sided error at most $1/2$. All small lengths excluded by the estimates can use exhaustive history tests. This gives the stated reverse implications since the acceptance language is complete and $\mathsf{RP}^A\subseteq\mathsf{NP}^A$ by guessing successful coins.

If $g=1$, two independent answers on the same input have absolute inner product one almost surely. The polynomial clock gives a finite distribution, so all outcomes are identical up to sign. One fixed random tape, say all zeros, gives the same fidelity and agreement. This proves the stronger deterministic implication at that boundary.

## 4. Attaining the upper region under the class equalities

If $\mathsf P^A=\mathsf{NP}^A$, return the exact finite canonical representative of [§5](Continuum.md). If $\mathsf{RP}^A=\mathsf{NP}^A$, use amplified one-sided tests in the same minimum-size, minimum-length and prefix search. The size and length bounds in that proof are polynomial. At any prescribed constant $\epsilon>0$ a union bound over the polynomially many adaptive tests gives the exact same canonical answer with probability at least $1-\epsilon$ on each input. Use a polynomial clock and reject malformed output or a failed equivalence check, returning the original input in either case. This makes fidelity one on every run. Two independent runs on equivalent inputs agree at least with probability $(1-\epsilon)^2$. This suffices for every fixed $g<1$.

The boundary separates unconditional constructions from equivalences of complexity statements. It gives no unconditional separation of the classes.
