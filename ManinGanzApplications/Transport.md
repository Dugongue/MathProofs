# The sharp gap between cyclic monotonicity and optimal transport

## Catalogue 453 · A negative answer

For three marginals, a coupling can pass every finite rearrangement test at cost **one half**, even though another coupling costs **zero**. The cost function takes values in $[0,1]$ and is lower semicontinuous. The three marginals can be equal with a smooth compactly supported density on $\mathbb R^4$. The gap of one half is the largest possible for costs in $[0,1]$.

This answers the question following Theorem 4.1 of [De Pascale, Kausamo and Wyczesany](https://arxiv.org/pdf/2308.07682#page=18) and both existence questions in [Petrache, §2.2](https://www.numdam.org/item/10.1051/cocv/2020050.pdf#page=6). Petrache's example uses infinite costs. [Griessler, Theorem 1.2](https://arxiv.org/pdf/1601.05608#page=2) assumes continuity. The discontinuities in the example below are essential.

The proof uses the difference between finite and global witnesses. In a free group action, every finite set expands under a short list of translations. A probability distribution can nevertheless be invariant under all those translations. Section 5 transfers the marked quadratic systems of the Manin/Ganz program to this example. With all finite tests promised to pass, deciding global optimality from controlled approximations to closed cost sublevels can still encode integral solvability.

## 1. The universal bound

Let $N\ge2$. Give each Polish space $X_i$ a Borel probability $\mu_i$. For a coupling $\pi$ of these probabilities write $C(\pi)=\int c\,d\pi$, and let $C_*$ be the infimum over all couplings. Assume $c$ is Borel and

$$
0\le c(x_1,\ldots,x_N)\le\sum_{i=1}^N f_i(x_i),
\qquad f_i\in L^1(\mu_i),
\qquad B=\sum_i\int f_i\,d\mu_i.
$$

Call a set cyclically monotone through size $M$ if, given any list of at most $M$ rows from it, repetitions allowed, the total cost cannot decrease by permuting each column independently. Fixing column one gives the same definition by relabelling rows. Cyclic monotonicity means this holds for every finite $M$.

**Theorem 1.** If the topological support of $\gamma$ is cyclically monotone, then

$$
(N-1)C(\gamma)\le (N-2)B+C_*.
$$

More precisely, if the tests hold through size $M\ge1$, write $p=\lfloor(M-1)/(N-1)\rfloor$. Then

$$
B-C(\gamma)\ \ge\ \frac{p}{(N-1)p+1}(B-C_*).
\tag{1}
$$

Both constants are sharp. For $0\le c\le1$ take $B=1$, so the largest possible gap under all tests is $(N-2)/(N-1)$.

**Proof.** Use the nonnegative reward $h=\sum_i f_i-c$. The column sums of the $f_i$ are unchanged under rearrangement. Thus total reward on the original rows is at least that after rearrangement. We can discard marginal null sets on which some $f_i$ is nonfinite throughout the sampling argument.

Fix a competing coupling $\pi$ and $p\ge1$. We construct a joint sample of $L=(N-1)p+1$ source rows of law $\gamma$ each and $p$ target rows of law $\pi$ each. No independence between rows is required. Each entry of each target row will occupy a different source cell in its own column.

1. Draw a target row $Y^1$ of law $\pi$. For each column $i$, draw a fresh source row using $\gamma$ conditioned on its $i$th coordinate being $Y_i^1$. Assign its cell in column $i$ to this target. There are now $N$ source rows.
2. To make target $Y^{k+1}$, use the source row just added for column two of $Y^k$. Its first cell is still unused. Draw $Y^{k+1}$ from $\pi$ conditioned on having this cell as first coordinate. Assign this cell to the new target, then draw fresh source rows for its columns $2,\ldots,N$ as in step 1.

The conditional laws exist by [disintegration on standard Borel spaces, Theorem 2.3](https://arxiv.org/pdf/1703.08853#page=3). Every conditioning value in column $i$ has law $\mu_i$, so integrating the appropriate kernel gives the asserted unconditional row laws inductively. The required equalities of cells hold almost surely. Each step after the first adds $N-1$ rows, and every source row lies in the support of $\gamma$ almost surely.

Permute the source columns to assemble the $p$ targets as the first $p$ output rows. Each column has $L-p$ unused entries, which fill the remaining rows arbitrarily. If $L\le M$, cyclic monotonicity and nonnegativity of the remaining rewards give, upon taking expectations,

$$
L(B-C(\gamma))\ \ge\ p(B-C(\pi)).
$$

Taking the supremum of the right side gives (1). For $p=0$ the bound is immediate. With all tests available, send $p$ to infinity. $\square$

## 2. A forest prevents finite improvements

Let $K$ be a compact metric space with a probability $\mu$ of full support. Suppose $T_2,\ldots,T_N$ are measure-preserving homeomorphisms acting freely as free generators. Explicitly, no nonempty reduced word in them and their inverses fixes any point of $K$. Put $T_1=\mathrm{id}$.

For every finite nonempty $Y\subseteq K$ we have

$$
\left|\bigcup_{i=1}^N T_i Y\right|\ \ge\ (N-1)|Y|+1.
\tag{2}
$$

Indeed draw the undirected edges $\{y,T_i y\}$ for $y\in Y$ and $i\ge2$. The edges are distinct and there are no loops or cycles. Any such failure would yield a nonempty reduced word fixing a vertex. This forest has $(N-1)|Y|$ edges and at least one component.

Use the compact sets

$$
D=\{(x,\ldots,x):x\in K\},\qquad
G=\{(T_1x,\ldots,T_Nx):x\in K\}.
$$

They are disjoint. For $N\ge3$ put $\alpha=(N-2)/(N-1)$ and define

$$
c(z)=
\begin{cases}
0 & z\in G,\\
\alpha & z\in D,\\
1 & \text{otherwise}.
\end{cases}
\tag{3}
$$

This cost is lower semicontinuous, since the only proper nonempty sublevels are $G$ and $G\cup D$. The coupling $\gamma$ induced by the diagonal has support $D$ and cost $\alpha$. The coupling induced by $x\mapsto (T_i x)_i$ costs zero and has the same marginals.

**Theorem 2.** $D$ is cyclically monotone. For each finite $M$, replacing $\alpha$ in (3) by $1-p/((N-1)p+1)$ gives monotonicity through size $M$ and equality in (1).

**Proof.** In any finite column rearrangement of diagonal rows, cancel each diagonal output against one matching diagonal input. This is possible by the counts in column one and preserves the equality of input and output multisets in each column. Let $h(x)$ be the remaining input multiplicity at $x$, and $g(x)$ the multiplicity of the graph output based at $x$. Set $L=\sum h(x)$, $q=\sum g(x)$. For every $y$ and every column $i$,

$$
h(y)\ge g(T_i^{-1} y).
$$

For $Y_k=\{x:g(x)\ge k\}$ this yields

$$
L\ \ge\ \sum_{k\ge1}\left|\bigcup_i T_iY_k\right|
\ \ge\ (N-1)q+1\qquad(q>0),
$$

using (2) on each nonempty level. Thus the remaining output costs $L-q\ge\alpha L$, the cost of the remaining input. If $q=0$ the conclusion is immediate.

When $L\le M$ and $q>0$, we have $q\le p$ and

$$
\frac qL\le\frac q{(N-1)q+1}\le\frac p{(N-1)p+1}.
$$

This proves the finite claim as well. The same argument gives finite sharpness for $N=2$ with one freely acting generator, while the infinite bound for $N=2$ is optimality. $\square$

Consequently there cannot be measurable real functions $\phi_i$ on $K$ with $\sum_i\phi_i\le c$ everywhere and equality on $D$ for the counterexample. Holding the other arguments fixed bounds each $\phi_i$ above. Diagonal equality then bounds each below. Integration against the two couplings would give $\alpha\le0$.

## 3. Explicit Euclidean realization

Identify $\mathbb R^4$ with the quaternions and put $K=\{x:1\le |x|\le2\}$. Use the probability density proportional to

$$
\exp\left(-\frac1{(|x|^2-1)(4-|x|^2)}\right)
$$

on the interior of $K$, zero elsewhere. It is radial, smooth and supported on $K$. Left multiplication by each of the unit quaternions

$$
a=(-3+4\mathbf i)/5,\qquad b=(-3+4\mathbf j)/5
$$

preserves this measure.

**Freeness check.** Reduce integral quaternions modulo five by sending

$$
\mathbf i\mapsto\begin{pmatrix}2&0\\0&-2\end{pmatrix},
\qquad
\mathbf j\mapsto\begin{pmatrix}0&1\\-1&0\end{pmatrix}
$$

over $\mathbb F_5$. These matrices square to $-I$ and anticommute. The numerators of $a,a^{-1},b,b^{-1}$ reduce to twice the images of $1\pm2\mathbf i,1\pm2\mathbf j$, respectively. The four images have rank one. The two for $\mathbf i$ are the diagonal matrices with entries $0,2$ in either order, and the two for $\mathbf j$ have no zero entries. Each squares to twice itself, and within either pair the product of opposite signs is zero. Hence the product of two is nonzero exactly when the letters do not cancel. Writing a rank-one matrix as a column times a row shows that a product is nonzero whenever all adjacent products are nonzero.

If a nonempty reduced word of length $\ell$ were the identity, its product of numerators would be $5^\ell$, contradicting this reduction. No nonidentity quaternion acting by left multiplication fixes a nonzero point. For $N=3$ take $a,b$ directly. For any $N\ge2$ use $a^jba^{-j}$ for $0\le j\le N-2$. In a reduced word, combining successive equal indices gives nonzero powers of $b$ separated by nonzero powers of $a$, so the word stays nontrivial.

Use (3) on all of $(\mathbb R^4)^N$ with the default value $1$ outside the two compact sets. This is a semialgebraic cost with rational data. In particular, the example has equal absolutely continuous marginals as requested in Petrache's second question.

**One-dimensional marginals.** In fact one may prescribe any atomless common marginal $\nu$ on $\mathbb R$, including the uniform distribution on $[0,1]$. The compact, connected, locally connected metric space $K$ with its full-support probability admits a continuous measure-preserving map from the uniform interval by [Schoenfeld, Theorem 1](https://msp.org/pjm/1975/58-2/pjm-v58-n2-p34-s.pdf#page=2). Precompose with the continuous distribution function of $\nu$, which sends $\nu$ to the uniform law. Denote the resulting continuous map by $P$.

Pull (3) back by applying $P$ in each column. Lower semicontinuity persists. The diagonal coupling of $\nu$ has cost $\alpha$ and passes every finite test because the image of each rearrangement is a rearrangement of the images. To lift the zero-cost coupling, disintegrate $\nu$ along $P$. Draw a graph tuple on $K$ and in each column independently draw from the conditional law above that coordinate. The resulting marginals are $\nu$ and the cost is zero almost surely. This version makes no semialgebraicity claim.

## 4. Symmetry is possible

For a permutation-invariant version, translate $K$ to disjoint copies $K_i$ by $e_i(x)=x+(6i,0,0,0)$. Give each coordinate the same marginal $N^{-1}\sum_i(e_i)_\#\mu$. Form a coupling by uniformly permuting the entries of $(e_i(x))_{i=1}^N$ with $x$ drawn from $\mu$. Do likewise for $(e_i(T_i x))_{i=1}^N$ to form its competitor. Define the two cost sets by taking all permutations of the corresponding translated tuples. The cost and both couplings are now symmetric, and the marginals still have smooth compactly supported densities.

Every entry is identified by its copy label and its point in $K$. Rearrangement preserves the total count of each labelled point across all columns. Each output of the first type at $x$ consumes one copy of $(i,x)$ for every $i$, so it can be cancelled against an input at $x$ regardless of the order of its labels. Counting the remaining uses of $(i,y)$ gives $h(y)\ge g(T_i^{-1}y)$ exactly as before. This proves both sharpness statements for symmetric data.

## 5. Which global optima can a finite calculation recognize?

Here is a separate decidability consequence using the three-mark construction. The input model matters. Work on the fixed compact $K^N$ of Section 3, for $N\ge3$, with the same fixed marginals and diagonal coupling. The values of the cost belong to $\{0,\alpha,1\}$. The two proper sublevel sets are supplied by algorithms returning finite rational sets within Hausdorff distance $2^{-s}$ at precision $s$ in the maximum of the column Euclidean distances.

**Theorem 3.** There is a uniformly computable family of such descriptions indexed by $n\ge0$. Every diagonal support passes all finite tests. Yet the optimal value is either $0$ or $\alpha$, and deciding whether the diagonal is optimal is undecidable. Each individual cost is semialgebraic. The input consists of approximation algorithms, with no uniform list of defining semialgebraic formulas supplied.

In fact for every total computable yes/no predictor there is a constant $A$ such that for every $H\ge0$ both a run of entirely correct predictions and a run of entirely wrong predictions start in $[H,H+A(\lfloor\sqrt H\rfloor+1)]$. Each run has length at least $2\lfloor\sqrt H\rfloor+1$.

**Proof.** Enumerate the computably enumerable sets $W_e$. For $n\ge1$ let $e(n)$ be the exponent of two in $\lfloor\sqrt n\rfloor$, and define $V$ by $n\in V$ exactly when $n\in W_{e(n)}$. Exclude zero. This set is computably enumerable. For each fixed $e$ every block $[t^2,(t+1)^2-1]$ with $t=2^e(2k+1)$ copies $W_e$ exactly. There is such a $t$ strictly above $\lfloor\sqrt H\rfloor$ within $2^{e+1}$ of it. Squaring gives the asserted starting window with a constant depending on $e$. Use indices for the predictor's yes set and its complement to obtain both runs once the truth predicate is $V$. In particular $V$ is undecidable.

**The marked system.** By [the Davis–Putnam–Robinson–Matiyasevich theorem](https://www.scholarpedia.org/article/Matiyasevich_theorem), replacing nonnegative variables by sums of four squares, fix an integral polynomial $F$ with

$$
n\in V \quad\Longleftrightarrow\quad \exists u\in\mathbb Z^d\quad F(n,u)=0.
$$

Introduce coordinates $t,b,d_0$ and impose three linear marks

$$
d_0-2rb+r^2t=1+(r-n)^2,\qquad r=0,1,2.
$$

By polynomial interpolation they force $(t,b,d_0)=(1,n,1+n^2)$. Use a fixed arithmetic circuit to impose

$$
F(b,u)(z^2-13)(z^2-17)(z^2-221)=0.
$$

Homogenize each gate to degree two using $t$. For example multiplication becomes $xy=tw$, addition becomes $t(x+y-w)=0$, and the last output times $t$ must vanish. Thus just one fixed homogeneous quadratic system is used, with $n$ entering only through the prescribed mark values. Since none of $13,17,221$ is an integer square, integral solvability is precisely $n\in V$.

Every parameter nevertheless admits compatible modular witnesses with the marks exact. At odd primes away from $13,17$, one of $13,17,221$ is a nonzero square modulo the prime and lifts to all powers by a simple root. At $13$ use $17\equiv4$, and at $17$ use $13\equiv8^2$. At two use $17\equiv1\bmod8$, hence a square in $\mathbb Z_2$. Choose one such local root per prime, combine their residues by the Chinese remainder theorem, set $u=0$ and evaluate all circuit gates. Keep $t,b,d_0$ at their exact values. These choices are compatible under reduction.

**Passing to transport.** Fix computable finite rational $2^{-s}$-nets $E_s\subset K$ for $s\ge0$. For example, round to a grid of mesh $2^{-s-3}$ after moving the radius into $[1+2^{-s-2},2-2^{-s-2}]$ and use all grid points in $K$. Enumerate the candidate integral witnesses of the marked system by stages. If the first witness is found at stage $k$, retain only the part of $G$ based on $E_k$ as the zero-cost set. If none is found, retain all of $G$. Keep the cost $\alpha$ on $D$ and $1$ elsewhere.

To produce precision $s$, search through stage $s$. If a witness has appeared, the finite zero set is known exactly. Otherwise return the graph on $E_s$. Both this graph and any eventual graph on $E_k$ with $k>s$ are subsets of $G$ and $2^{-s}$-nets in it, because the maps are isometries. Hence their mutual Hausdorff distance is at most $2^{-s}$. Adjoining the diagonal on $E_s$ handles the second sublevel. All coordinates returned are rational.

Removing cheap outputs only increases the rearranged costs and leaves the diagonal unchanged. If a witness exists, the remaining cheap set is finite, and every coupling gives it zero mass by atomlessness of its first marginal. The diagonal is then optimal. If no witness exists, the graph coupling costs zero. Thus diagonal optimality is exactly membership in $V$, proving the theorem and ruling out even a uniform value approximation of absolute error strictly below $\alpha/2$. $\square$

The free action supplies the counterexample without any undecidability hypothesis. The marked system supplies the additional computational obstruction. Neither conclusion requires an oracle, a conjecture on rational points, or a formal verification claim.
