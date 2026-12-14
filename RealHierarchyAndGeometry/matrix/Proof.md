# Closed cubes suffice at every fixed level of the real hierarchy

## Statement and sources

We use the bit model with polynomial-time many-one reductions and the syntax of Schaefer and Štefankovič, [Beyond the Existential Theory of the Reals](https://arxiv.org/pdf/2210.00571). Blocks contain polynomially many real variables. The level $k$ is fixed. Write $I=[-1,1]$ and $J=(-1,1)$. The superscript $<$ restricts comparisons to strict inequalities with positive Boolean connectives. The prefix bc restricts quantification to closed cubes. Integers are encoded in binary.

**Theorem.** For each $k\ge1$,

$$
\Sigma_k\mathbb R=\mathrm{bc}\text{-}\Sigma_k^{<}\mathbb R .
$$

In fact the truth problem on closed cubes with an alternating $k$-block prefix ending in an existential block and a single quartic equation is complete for the corresponding unrestricted level (odd $\Sigma$, even $\Pi$). Degree bounds mean at most the specified degree.

This gives a proposed resolution of Conjecture 1.5 in the corrected text. The first two levels are already known there. We use its Proposition 2.12 for the **open** cube starting problem and Lemma 2.15 for bounded arithmetic at the end. We include the last conversion to strict inequalities independently. No claim about the separation of levels, variable alternation depth or arbitrary real input coefficients is involved.

The issue is genuine even for a compact closed relation. On the open interval, $yz=y(1-y^2)$ has an interior solution $z$ at every $y$, including zero. No fixed positive margin from the endpoints works near zero. The proof tests approximate coverage in $y$ at several successively finer scales while demanding an exact relation at the nearby point.

## Effective facts used in the reduction

Use [Basu, Algorithms in Real Algebraic Geometry, Theorem 2.27](https://www.math.purdue.edu/~sbasu/raag_survey2011_final-sep4-2014.pdf#page=16) on fixed-block formulas, including any free parameters as free variables. For length $N$ with polynomially many variables and atomic polynomials of bounded degree and polynomial coefficient bit size, there is a quantifier-free description of degree and coefficient **bit size** at most $2^{p(N)}$ for a fixed polynomial $p$. Indeed the exponents in that theorem are bounded by products of a fixed number of linear factors in the block sizes and free dimension. Cube restrictions use linear tests. Rational denominators can be cleared. Throughout we can take any fixed polynomial majorants for these bounds, increased to cover small inputs. We use the bounds alone. The reduction never computes a quantifier-free description. Different calls can use different majorants.

Here are two consequences with the order of limits made explicit.

1. Fix the free parameters arbitrarily. For a predicate on positive $s_1,\ldots,s_m$ of eliminated degree $<D$, its eventual truth as $s_1$ tends to zero, then $s_2$ tends to zero with $s_1$ fixed, and so on, equals its eventual truth on

$$
s_i=t^{D^{i-1}},\qquad t\downarrow0 .
$$

Formally, with $E_s$ meaning “for all sufficiently small positive $s$”, the first expression is $E_{s_1}\cdots E_{s_m}$ applied to the predicate. For each nonzero specialized polynomial, choose the term minimizing the exponent of $s_m$, breaking ties by that of $s_{m-1}$ and continuing backwards. Its coefficient gives the iterated eventual sign by successive univariate leading terms at zero. On the curve the exponent is the base-$D$ encoding of the same ordering, without collisions. Identically zero polynomials stay zero. There are finitely many signs, so the assertion follows for every Boolean combination. This argument gives no parameter-independent threshold for $t$.

2. For a formula with a single free variable $t$ and integer data we can sample its eventual truth at

$$
\delta=2^{-2^h}
$$

for polynomially bounded $h$ computable from length. Indeed, after factoring out a power of $t$ from each nonzero eliminated polynomial, the constant term has magnitude at least one. For coefficient bit bound $B$ the remaining tail is bounded by $2^B t/(1-t)$ on $(0,1)$. Take $2^h>B+2$. The entire interval $(0,\delta]$ has the same signs. A chain starting at $1/2$ with $h$ squarings specifies $\delta$ exactly inside a cube.

## Finite-scale covering lemma

Let $Y=I^d$, $d\ge1$. For fixed parameters let $C_s\subseteq Y$, $0<s\le1$, be a semialgebraic family of nonempty compact sets with $C_s\subseteq C_r$ when $r\le s$. Write $N_a(C)$ for the closed sup-norm $a$-neighborhood relative to $Y$.

**Lemma.** If the $C_s$ cover $Y$, then for *every* positive integer $K$, setting $m=d+1$ gives

$$
E_{s_1}\cdots E_{s_m}
\left[\,Y=\bigcup_{i=1}^m N_{s_i^K}(C_{s_i})\,\right].
$$

**Proof.** For compact semialgebraic $A\subseteq Y$ put

$$
L(A)=\bigcap_{0<r\le1}\overline{A\setminus C_r}.
$$

This is compact and semialgebraic by first-order definability, including the closure test. When $A$ is nonempty, $L(A)$ has strictly smaller dimension. Otherwise $L(A)$ contains a nonempty relatively open subset $U$ of $A$ by semialgebraic cell decomposition (equivalently, the frontier of $A\setminus L(A)$ has smaller dimension than $A$). But the relatively closed sets $U\cap C_{1/j}$ cover $U$. The locally compact space $U$ is Baire, so some nonempty relatively open part of $A$ inside $U$ misses $A\setminus C_{1/j}$ and its closure. This contradicts the definition of $L$.

Set $A_0=Y$, $A_{j+1}=L(A_j)$. Thus $A_m$ is empty. Negating the asserted iterated statement gives arbitrarily small $s_1$, then arbitrarily small $s_2$ depending on $s_1$, and so forth, with a missed point. Fix all but the last scale and pass to a convergent subsequence of missed points as the last scale tends to zero. The limit lies in $A_1$ since for each fixed $r>0$ these points eventually avoid $C_r$ by nesting. For every earlier fixed scale the distance of the limit from $C_{s_i}$ is at least $s_i^K>0$. Repeat, dropping one last scale at a time. At step $j$ the points are in compact $A_j$, outside the set for the scale being dropped, and have distances at least $s_i^K$ for all retained scales. Hence the next limit lies in $A_{j+1}$ and keeps the retained bounds. This produces a point of $A_m$, a contradiction. $\square$


## Replacing one open pair

Suppose the subformula is

$$
\forall y\in J^d\ \exists z\in J^e\ R(x,y,z).
$$

Here $x$ collects the earlier parameters. On closed cubes $R$ is a closed semialgebraic relation given by a positive formula of equalities and weak inequalities, possibly with a suffix of closed cube quantifiers. Closedness follows recursively by compact projection at existential steps and intersection of closed slices at universal steps. Empty blocks can be padded. Write $\mu(z)=1-\max_j|z_j|$. Use

$$
C_s(x)=\partial Y\ \cup\
\{v\in Y : \exists z\in I^e,\ \mu(z)\ge s,\ R(x,v,z)\}.
$$

These sets have the hypotheses of the lemma except possibly coverage. Coverage is exactly the truth of the open pair. In particular no condition on the face values of $R$ is imposed by the original pair.

**Choosing the exponents.** First bound the eliminated degree of

$$
P(x,y,s,r):\quad \exists v\in C_s(x),\quad \|v-y\|_\infty\le r .
$$

Choose a power of two $K$ strictly above that bound. If the pair fails, fix a missed $y_*$ for the entire family. For each $s>0$ up to one, compactness implies failure of $P(x,y_*,s,r)$ for all sufficiently small positive $r$. Consequence 1 with two scales and base $K$ gives failure at $r=s^K$ for all sufficiently small positive $s$. Crucially, the first degree estimate was made with $r$ free.

Next form the single predicate

$$
G(x,s_1,\ldots,s_m):\quad
\forall y\in Y\ \bigvee_{i=1}^{m} P(x,y,s_i,s_i^K).
$$

Here and below, in a displayed disjunction with common witnesses, use just one existential choice of $v,z$ following $y$. The boundary disjunct requires only $v\in\partial Y$ and the distance test. Otherwise require $R(x,v,z)$ and the margin and distance tests at the same index. Thus one copy of the suffix suffices. Encode all powers by repeated squaring in the existential block following $y$. The size remains polynomial and the number of blocks stays bounded. Now choose a power of two $D$ strictly larger than the eliminated degree for $G$ with the scales free. Write

$$
H(x,t)=G(x,t,t^D,\ldots,t^{D^{m-1}}).
$$

We have proved for **every fixed** $x$ that

$$
(\forall y\in J^d\ \exists z\in J^e\ R(x,y,z))
\quad\Longleftrightarrow\quad E_t H(x,t).
$$

For a true pair this is the covering lemma followed by Consequence 1. For a false pair the same $y_*$ defeats all the finitely many scales simultaneously for every sufficiently small positive $t$. In this second case $H$ is eventually false. The logarithms of $K,D$ are polynomially bounded and the power chains for $H$ have length $O(m(\log K+\log D))$. In particular no effective estimates on the complexity of the iterated sets $A_j$ are needed.

## Preserving the prefix

Start from the complete open-cube single-equation problem of Proposition 2.12 for a prefix ending existentially. Process open universal-existential pairs from the inside out. At each step the part already processed has the closed form required for $R$.

* If an open existential block precedes the pair, adjoin to it $a\in J$ and put $c=(1+a)/2$. Adjoin $u\in[0,1]$ to the universal block, now over closed cubes, and use the matrix of $H(x,cu)$ with the extra alternative $cu=0$. The universal block of $H$ is the very same $y$ block, now closed. The following existential block chooses the nearby point, witness and gates, followed by the old suffix. For fixed $x$, existence of $0<c<1$ with the test true for all $0<u\le1$ is precisely eventual truth. This choice is allowed to depend on all the preceding parameters. The coordinate $a$ itself stays open until its own block is processed. For all closed values of the parameters, including $a=-1$, the new suffix is closed. This is why the next iteration applies.
* If the leading block is universal and the pair is the last to process, there is no outer parameter. Apply Consequence 2 to $H(t)$, including its gate description, and use $H(\delta)$ with the constant chain in the following existential block. This avoids adding a leading existential choice.
* If one leading open existential block remains, use Consequence 2 on $\exists x\in I^b,\ \mu(x)\ge t,\ R(x)$. This holds eventually exactly when there is an interior witness. At $t=\delta$ put the constant chain in the leading block.

All interval changes from $[0,1]$ to $I$ are affine. Distance and margin bounds are conjunctions of linear inequalities in coordinates and gate outputs. Faces are tested by disjunctions of equalities. In moving suffixes out through connectives we use only independence of their bound variables from the other operand and nonemptiness of the domains. All intermediate powers and products used here have magnitude at most one. There are at most $k$ rounds of polynomial growth, with $k$ fixed. The resulting positive weak matrix becomes one quartic equation by Lemma 2.15, putting the existential auxiliary variables in the last block and summing squares. This proves the claimed completeness. The reverse containment uses ordinary domain guards.

## Strict signatures

For odd $k$, let $F=0$ be the closed-cube output. Apply Consequence 2 to the same sentence with $|F|\le t$ in place of equality. Truth for arbitrarily small $t>0$ implies truth at zero by closedness of the parameter relation. Conversely equality implies truth at every positive tolerance. In the last existential block require

$$
0<b_0<1/2,\qquad 0<b_{i+1}<b_i^2\ (0\le i<h),\qquad -b_h<F<b_h.
$$

These strict tests imply the weak test at $\delta$, and an exact solution admits such a chain. Thus they preserve truth with the same blocks. For even $k$ first reduce the complement to a closed $\Pi_k$ equation, then dualize the prefix and use $F<0\lor -F<0$. This proves the theorem. The final conversions are consistent with the restricted-signature equivalences in Proposition 2.14 of the cited work.

## Scope of the argument

The finite-scale lemma works for any nested semialgebraic compact exhaustion as above. The polynomial size assertion depends on fixed-block quantitative elimination. A direct replacement of every open domain by a uniformly shrunken closed cube would fail on the example in the introduction. Nor does the proof choose a uniform cutoff in parameters that still vary. The two single-variable samplings occur only after all other free parameters have disappeared. See [the sharp example](Sharpness.md) and [geometric applications](Matching.md) for the third-level reductions.
