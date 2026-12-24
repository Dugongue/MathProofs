# Stable domination, rational curves and the cost of approximating incidence tensors

We study two geometric tests on tuples. One asks whether a pair of points can be joined by a chain of rational curves over a compositum of fields. The other asks whether a fixed variety dominates a member of a family after stabilization. We construct common incidence tensors for these tests and prove a conditional entropy threshold when part of the field label is known. The parameter of the family will be an effective function of the tuple. We do not assert that this function is a morphism.

The arguments use the following preprint results as external inputs, without independently certifying them.

* [Barez, R-Equivalence and the Turing Jump on a Fixed Ninefold, Theorem 2](https://hexagonmath.org/pdf/2612.06928v1#page=2), following the fixed-variety question of [Ganz](https://hexagonmath.org/2612.00539v1).
* [Barez, Undecidability of Birational Equivalence in a Smooth Projective Family, Theorem 1](https://hexagonmath.org/pdf/2612.06989v1), related to the isomorphism problem of [Ganz](https://hexagonmath.org/2612.04003v1).
* [Barez, All cuts at once, Theorem 3](https://hexagonmath.org/pdf/2612.06905v1#page=11), for a bound on approximation across arbitrary cuts.
* [Long, The conditional entropy threshold, Theorem 1](https://hexagonmath.org/pdf/2612.06955v1), with the conditioning of [Ganz](https://hexagonmath.org/2612.04713v1).

## Theorem 1. Stability under multiplication by a variety of general type

Work over the complex numbers. Let $B$ be any smooth connected projective variety of general type and $Y_s$ the birational family of the second input with its associated abelian variety $A$ and distinguished member $Y_*$ birational to $A\times\mathbb P^d$. For the algebraic parameters of that theorem the following are equivalent.

1. $B\times Y_s$ is birational to $B\times Y_*$.
2. These products are stably birational.
3. For some $l\ge0$ there is a dominant rational map from $B\times Y_*\times\mathbb P^l$ to $B\times Y_s$.
4. $Y_s$ is birational to $Y_*$.

In particular for **every** such fixed $B$, even test 3 is complete for computably enumerable sets on the algebraic parameter codes of the second input. The family of products has mutually diffeomorphic complex fibers.

**Proof.** Only the implication from 3 to 4 needs proof. Absorb the projective factors into an abelian variety $C$ by domination. Indeed an elliptic curve maps onto a projective line and products of lines are rational. We now have a dominant rational map

$$
B\times C\dashrightarrow B\times Y_s .
$$

Its first projection $f$ factors rationally through $B$. To see this let $b=\dim B>0$, with the point case immediate. Choose a pluricanonical system $|mK_B|$ giving a generically finite map, possible by general type. Pull each section back by the differential of $f$ into $(\bigwedge^b\Omega^1_{B\times C})^{\otimes m}$. These sections extend over codimension two by smoothness, since the rational map to a proper target is defined at all codimension-one points. Dominance in characteristic zero makes the differential pullback on top forms generically injective. The receiving bundle is pulled back from $B$ by triviality of the cotangent bundle of $C$. Since $C$ is projective and connected, every global section of that bundle comes from $B$. Ratios of the pulled-back sections, computed in any common nonzero component in a rational frame, therefore lie in $\mathbb C(B)$. The composite with the pluricanonical map is constant on a general $C$-fiber. Its finite general fiber and irreducibility of $C$ give the assertion about $f$.

The induced self-map of $B$ is dominant and generically finite. Over a general target point the images of finitely many copies of $C$ must therefore cover a dense open of $Y_s$, by constructibility and dominance on a suitable open. One copy dominates. The equivalence between abelian domination and birationality to $Y_*$ in the second input finishes the proof. The complexity assertion follows by the same parameter reduction and the converse equivalence, and the diffeomorphisms extend by the identity. ∎

## Theorem 2. A single pair realizing all enumerable incidence tables

For every arity $k\ge2$ and every computably enumerable relation $U\subseteq\mathbb N^k$ one can choose a separate list of quadratic fields for each leg and a computable assignment of algebraic parameters to tuples. The following three zero-one tensors on the tuples are identical to the indicator of $U$.

* Connectivity of **one fixed rational pair** on a single smooth projective ninefold $X$ by chains of rational curves over the compositum of the $k$ fields.
* Birationality of $X\times Y_s$ to $X\times Y_*$.
* Domination of $X\times Y_s$ from the fixed product after allowing arbitrary projective stabilization of the source.

The pair, varieties, family and comparison fiber are independent even of $k,U$. One may use disjoint field lists across all programs and arities, all finite subcollections jointly linearly disjoint. Every tested compositum has degree $2^k$. Every proper subtuple fails the connectivity test. The points have equal integral zero-cycle classes and lies on a smooth conic over each completion of the rationals.

**Proof.** Use the first input. It supplies $X$ with very ample canonical bundle, independent rational square classes $13,17,d_0,d_1,\ldots$ and rational pairs $P_e,Q$. For an enumeration $W_e$ of finite sets of indices, connectivity occurs precisely when one of $13,17,221$ is a square or the field contains all square roots from one printed set. We use a single enumeration.

Reserve distinct indices for every quadruple (arity, program, leg, label) by a computable injection. Run every enumerator in parallel and for each tuple printed by a program print its set of leg indices into $W_e$. Use $\mathbb Q(\sqrt{d_i})$ at index $i$. A finite compositum contains precisely the listed square roots among this independent collection and none of the three exceptions. Indeed the multiquadratic sign action has one-dimensional character spaces spanned by square-root monomials, and a square root of a nonzero rational belongs to one such space. Induction using independence gives the full sign action at each stage. A printed set contained in a test set must thus agree in program, arity and every leg, proving the connectivity claims. The local and Chow assertions are part of the first input.

A program waiting for that tuple to appear halts exactly on success. Use its index in the second input and apply Theorem 1 with $B=X$. This realizes both remaining tests without needing to decide any negative case. ∎

## Theorem 3. Exact entropy threshold with partial label information

Take any union-closed family $\mathcal F$ of $m\ge2$ distinct subsets of a finite set. Use its members as integer labels in the equality relation of Theorem 2 on $k\ge2$ legs. Reveal the membership bits whose frequencies in $\mathcal F$ are at most $u$. Choose a uniform member and let $Y$ be the revealed string. Write $b_y$ for the size of its fiber, $p_y=b_y/m$ and $H_u=\sum_y p_y\log b_y$, with natural logarithms.

In each geometric test restrict every leg to the same fiber and normalize the resulting tensor to unit Frobenius norm. For $n$ independent revelations, take the tensor product of these conditional tensors grouping corresponding legs. After seeing the revelations one may choose any unit tensor of partition rank at most $r$. Let $S_n(r)$ be the expected supremum of the squared overlap. Partition rank counts summands factoring across a nontrivial cut, allowing the cut to change between summands.


For fixed $0<\alpha<1$ let $r_n$ be the least rank budget with $S_n(r_n)\ge\alpha$. Write $V=\operatorname{Var}(\log b_Y)$ and let $\Phi$ denote the standard normal distribution function. Then

$$
\log r_n=nH_u+\sqrt{nV}\,\Phi^{-1}(\alpha)+O(\log(n+1)).
$$

In particular, for $0\le u\le1$ the infimum over families of the limiting rate divided by $\log m$ is positive exactly for $u<c$, where $c$ is the infimum over such families of their largest element frequency. This last assertion follows from Long's threshold theorem.

**Proof.** Given the strings, both constructions produce a normalized diagonal tensor of side $N=\prod_{i=1}^n b_{Y_i}$. Across every cut its nonzero squared Schmidt coefficients are all $1/N$. Retaining up to $r$ diagonal terms and renormalizing attains squared overlap $\min(1,r/N)$. By the third input the optimal squared overlap is at most

$$
\min(1,P(n)r/N),\qquad
P(n)=1+C_k(2^{k-1}-1)\log^{k-2}(2+m^{nk}),
$$

enlarging the constant if needed. Thus for $L=\log N$,

$$
\Pr(L\le\log r)\le S_n(r)\le
\Pr(L\le\log r+\log(nP(n)))+1/n.
$$

When $V>0$, Berry–Esseen bounds the error of the standardized distribution function by $C/\sqrt n$ since the alphabet is finite. The normal density is bounded below near its $\alpha$ quantile. Thus taking $\log r$ at the stated normal approximation plus a sufficiently large constant and rounding the budget upwards suffices. Taking it below that approximation by $\log(nP(n))$ plus a sufficiently large constant fails for large $n$. When $V=0$ the two overlap bounds directly give $\alpha e^{nH_u}/P(n)\le r_n\le e^{nH_u}$. ∎

## Theorem 4. Exact exponent below the threshold

For the same experiments and any $R\ge0$,

$$
\lim_{n\to\infty}-\frac1n\log S_n(\lfloor e^{nR}\rfloor)
=\max_{0\le t\le1}\left(-tR-\log\sum_y p_y b_y^{-t}\right).
$$

The exponent is positive precisely when $R<H_u$.

**Proof.** By the preceding estimates it suffices to find the exponent of $\mathbb E\min(1,e^{nR-L})$ since rounding costs at most a factor two and $P$ grows polynomially. Group strings by empirical distribution $q$ on the positive-probability alphabet. By the multinomial formula and Stirling's bounds each group has probability $\exp(-nD(q\Vert p)+O(\log(n+1)))$ uniformly, where $D$ denotes relative entropy. There are polynomially many groups and every distribution can be approximated by such types as $n$ grows. By continuity the exponent is

$$
\min_q\left[D(q\Vert p)+\left(\sum_y q_y\log b_y-R\right)_+\right].
$$

Replacing the positive part by $t$ times its argument gives a lower bound for each admissible $t$. Its minimum over $q$ is the displayed dual objective by nonnegativity of relative entropy against $q_t(y)\propto p_y b_y^{-t}$. At a maximizing $t$ the derivative $\sum_y q_t(y)\log b_y-R$ is zero in the interior, nonpositive at a left endpoint maximum and nonnegative at a right endpoint maximum. Thus $q_t$ makes the replacement exact. The objective is concave with value zero and derivative $H_u-R$ at zero, proving the last claim. ∎

## Corollary. Prescribed limiting density of exact ranks

For each real $a\in[0,1]$ that is a limit of an increasing computable sequence of rationals, the fixed geometric tests of Theorem 2 admit lists for which the exact complex partition rank of the first $M$ labels on every leg, divided by $M$, tends to $a$. This includes noncomputable limits.

**Proof.** For a nonnegative integer $j$, read its binary digits from least significant to most significant as the successive digits after a binary point, obtaining $x_j$. In every aligned block of length $2^h$ these numbers visit each dyadic interval of length $2^{-h}$ exactly once, since the lowest $h$ bits run over every word. Sandwiching an interval by dyadic unions thus gives limiting frequency equal to length. Enumerate the diagonal tuples $(j,\ldots,j)$ for which $x_j<a$, recognizable by the rational approximants. Theorem 2 gives the required lists.

With $d$ accepted labels among the first $M$, the multilinear polynomial of the tensor is a sum of $d$ monomials in disjoint groups of $k$ variables. Its gradient vanishes exactly when at least two variables vanish in each group, a locus of codimension $2d$. In any partition decomposition of length $r$, the common zero set of the $2r$ homogeneous factors is nonempty since it contains the origin, and has codimension at most $2r$ by the height theorem. It lies in the gradient locus by the product rule. Thus $r\ge d$, with equality by the diagonal expansion. The frequency assertion finishes the proof. For instance one may take $a=\sum_{j\in H}4^{-j-1}$ for the halting set $H$. Each digit is recoverable successively from arbitrarily good approximations since the entire following tail is at most a third of that digit's weight. ∎
