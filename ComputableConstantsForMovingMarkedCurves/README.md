# Computable moving-curve constants with discriminant coefficient one

The discussion on [page 4 of OpenAI, *The abc conjecture*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf#page=4) leaves the error constants in its moving binary form and moving marked curve theorems ineffective, with a parameter-dependent coefficient on the logarithmic root discriminant. We obtain computable constants and coefficient **one** on that term by applying [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf) to the total spaces of incidence families.

This is a written implication of the latter theorem. The procedure is a terminating search with no claimed practical time bound.

## Uniform statements

Use absolute logarithmic heights and write $\delta_K=\log|\operatorname{Disc}K|/[K : \mathbb Q]$. Fix bounds on the number field degree, ambient dimension $m$, curve degree $N$, number and degrees of equations and number of marks. Fix rational $\eta>0$.

Let $C\subseteq\mathbb P^m_K$ be a smooth geometrically integral projective curve of genus $g$ and degree $N$, cut out scheme-theoretically by nonzero forms $F_i$ over $K$, with the empty list allowed. Let $D$ be a Galois-stable set of $s$ distinct geometric marks. For $P\in C(K)\setminus D$ let $N^{(1)}_{D,K}(P)$ count each finite prime of $K$ where $P$ and some mark have the same projective reduction over a splitting field, with weight $\log N\mathfrak p/[K : \mathbb Q]$. Then there is a **computable integer** $M$ depending only on the fixed bounds and $\eta$ such that

$$
\left(\frac{2g-2+s}{N}-\eta\right)h(P)
\le N^{(1)}_{D,K}(P)+\delta_K
+M\left(1+\sum_i h(F_i)+\sum_{Q\in D}h(Q)\right). \tag{1}
$$

In particular for every squarefree binary form $F$ of fixed degree $r\ge3$ over $K$ and $P\in\mathbb P^1(K)$ off its zeros,

$$
(r-2-\eta)h(P)\le N^{(1)}_K(F,P)+\delta_K+M'(1+h(F)) \tag{2}
$$

with computable $M'$ depending only on the field degree bound, $r,\eta$. The count in (2) uses locally primitive coefficients and point coordinates.

## A height comparison with a computable error

Let $X$ be integral projective over $\mathbb Q$ with maps to projective spaces giving globally generated bundles $A,B$ and their specified coordinate heights. Let $L$ be a line bundle. Suppose we have a nonzero section $s_0$ of

$$
q L+cB-aA,\qquad q>0,\quad a,c\ge0
$$

in additive notation, with integers $q,a,c$. We can choose a presentation of $h_L$ and compute $C_0$ with

$$
qh_L\ge a h_A-c h_B-C_0 \tag{3}
$$

at every algebraic point off the zeros of $s_0$.

Choose a sufficiently high very ample twist $U$ with $U,U+L$ globally generated and the following mixed multiplication surjective.

$$
H^0(U+L)^{\otimes q}\otimes H^0(B)^{\otimes c}
\longrightarrow H^0(q(U+L)+cB).
$$

Use just the given coordinate generators of $B$ in the last $c$ slots. First apply Serre vanishing to the ideal of the small diagonal in $X^q$ with the exterior product of $q$ copies of $U+L$ as the twist, obtaining surjectivity onto $H^0(q(U+L))$. Then twist the kernel of the evaluation of the generating monomials of $cB$ by $q(U+L)$ and apply Serre vanishing again. All conditions can be checked by increasing the twist and linear algebra. Take the difference of the two basis heights for $U+L,U$ as $h_L$.

The products of $s_0$ with the $a$th powers of the $A$ coordinates and $q$th powers of the $U$ basis sections are therefore polynomials in the $U+L$ basis and $B$ coordinates, of bidegree $(q,c)$. Their projective height off $s_0=0$ is $a h_A+q h_U$. The polynomial height upper bound is $q h_{U+L}+c h_B+C_0$ with a computable coefficient and monomial count error, by the local maximum norm inequalities. This proves (3) uniformly in the evaluation field.

## The parameter spaces

It suffices to treat each fixed choice of discrete sizes. Order the marks temporarily. A parameter $t$ consists of the projective coefficient vectors of all equations and the $s$ projective point coordinates of the ordered marks. Give the product the Segre embedding, so

$$
h(t)=\sum_i h(F_i)+\sum_{Q\in D}h(Q).
$$

The incidence family in this parameter space times $\mathbb P^m$ is cut out by the given forms in the last coordinate. Impose that the marks are distinct points of the fiber. Stratify the eligible parameter locus over $\mathbb Q$ into smooth integral locally closed bases $T$ with a smooth projective family of geometrically integral curves of fixed degree and genus. Each mark is now a section, disjoint from the others.

These operations are effective in characteristic zero. For example on each irreducible parameter component compute a generic Gröbner basis of the homogeneous fiber ideal and shrink to an open where the Hilbert polynomial is constant and the family flat. The degree and arithmetic genus follow from that polynomial. The nonsmooth locus on the family has closed image by projectivity. On the smooth curve locus geometric connectedness is equivalent to the dimension of global functions being one, detectable by coherent cohomology and base change after stratification. A smooth connected geometric curve is integral. The marked incidence and distinctness conditions are closed and open tests respectively. Computing the generic data and the open charts where they specialize, then recursing on the proper complements, suffices. This same procedure applies whenever a new lower-dimensional parameter locus occurs below.

Fix one such base $T$. Write $H=(2g-2+s)/N$, ignoring strata with $H\le\eta$ since (1) is then automatic. Take the projective closure of the incidence family over $\overline T$ and a smooth projective resolution $X$ on which the reduced union $D_X$ of the strict transforms of the mark sections has simple normal crossings. Resolve without changing the smooth family over $T$. Indeed the family there is smooth over a smooth base and the sections are disjoint. The total space is integral by flatness and geometric integrality of the generic fiber. Write $A,B$ for the pullbacks of the last projective coordinate and the Segre parameter coordinate. The bundle $A+B$ is big since the product map is birational onto the incidence closure.

## The horizontal estimate

Put $L=K_X+D_X$, $\beta=H-\eta/2$ and $\epsilon=\eta/2$. Over the generic point of $T$ the restriction of $L$ has degree $2g-2+s$. Indeed the canonical bundle of the base restricts to a constant line there. Thus $L-\beta A$ has positive degree on the generic curve. We can **find** integers $q>0,c\ge0$ with $q\beta$ integral and a nonzero section of

$$
q(L-\beta A)+cB. \tag{4}
$$

For large divisible $q$ Riemann–Roch gives sections on the generic curve. The direct image of the corresponding line bundle on $X$ to $\overline T$ is coherent and has positive generic rank. Twisting by a sufficiently high power of the ample parameter bundle gives a nonzero global section. Search pairs $(q,c)$ diagonally and compute sections. This argument includes a zero-dimensional base.

Use (3) with $a=q\beta$. Apply the assumed Theorem A on $X$ over $\mathbb Q$ with reduced boundary $D_X$, big bundle $A+B$ presented by product coordinates, tolerance $\epsilon$ and degree bound $d\,s!$, where $d$ bounds $[K : \mathbb Q]$. Off a computable proper closed set, including the zeros in (4), one obtains for a lift $x$ of $(t,P)$

$$
(H-\eta)h(P)\le
N^{(1)}(D_X,x)+\delta_{\mathbb Q(x)}
+\left(c/q+\epsilon\right)h(t)+C_1. \tag{5}
$$

All constants are computable. The contact comparison is particularly simple with the ordered marks. The image of $D_X$ in the parameter product times $\mathbb P^m$ lies in the union of the closed equalities that the last coordinate equals the corresponding marked coordinate. This holds even over the complement of $T$ by taking closures. Spread out the maps, the boundary and these inclusions after inverting a computable integer. The inclusions of supports can be certified by radical ideal membership and clearing denominators. Exclude the corresponding finite model primes in Theorem A. At every remaining contact the image point and some mark coincide in reduction. No smoothness test on the reduced parameter is required.

## Returning to the ground field

Let $E=K(D)$ be the splitting field of the marked points over $K$. Then $[E:K]\le s!$ and the lift over $T$ is defined over $E$. Passing from $\mathbb Q(x)$ to $E$ cannot decrease the sum of normalized discriminant and truncated model contact count. For each prime of contact the loss under extension has weights $(e_{w/v}-1)\log Nw/[E : \mathbb Q]$ and these are paid by the relative different. The model inclusion above then bounds the count over $E$ by $N^{(1)}_{D,K}(P)$, by the local degree formula.

For the discriminant cost of ordering the marks use

$$
\delta_E-\delta_K\le 2(s!-1)\sum_{Q\in D}h(Q)+\log(s!). \tag{6}
$$

Indeed a simple extension $L'/K'$ of degree $e$ generated by $z$ satisfies

$$
\delta_{L'}-\delta_{K'}\le 2(e-1)h(z)+\log e.
$$

This is the relative discriminant estimate from the Vandermonde determinant. Locally make the homogeneous minimal form primitive. Its discriminant is divisible by the relative discriminant ideal, since after unramified extension a unimodular substitution makes the leading coefficient a unit and the corresponding monic order has discriminant divisible by that of the maximal order. For the monic minimal form the nonarchimedean scaling cost is $2(e-1)$ times its local log Gauss norm, given by the sum of the positive log moduli of its roots. At infinity the squared Vandermonde determinant is bounded by $e^e$ times the product of $\max(1,|z_i|)^{2(e-1)}$ over the conjugates. The product formula and normalization by $[L':\mathbb Q]$ give the inequality. Adjoin affine ratios of the marked coordinates successively, each of height at most the corresponding marked height. The relative degrees multiply to $[E:K]$ and the sum of their decrements $e-1$ is at most $[E:K]-1$. This proves (6).

It follows that (5) gives (1) on the good open with coefficient exactly one on $\delta_K$, even when the marked divisor is nonsplit. For no marks use $E=K$.

## Removing every exceptional fiber

The essential dimensional fact is $\dim X=\dim T+1$. Each component $W$ of the proper closed exception in (5) either has image in a proper closed subset of $\overline T$, or is generically finite over $\overline T$. In the latter case there is a computable nonempty base open over which every image point $(t,P)$ from $W$ satisfies

$$
h(P)\le C_W(1+h(t)).
$$

For example, in each chart $P_j\ne0$ meeting $W$, each $P_i/P_j$ satisfies a nonzero polynomial over the function field of $\overline T$ by generic finiteness. Find it by elimination and clear denominators on a parameter chart. The identity after homogenizing in $P$ holds on the closure of $W$ in the product image. Remove the base loci of the parameter denominators and leading coefficients. The ordinary root height bound gives a computable linear bound for every ratio, hence for the point. There are only finitely many charts. Such points satisfy (1) just by increasing the parameter constant.

On the remaining proper closed parameter sets intersected with $T$, repeat the entire construction on smooth integral strata of smaller dimension. On a base point a proper exception upstairs is finite, already covered by the generically finite argument. No step requires rational points on a positive-dimensional exceptional variety to be found. This induction terminates and taking the maximum of the resulting constants proves (1).

## Binary forms

Use $C=\mathbb P^1$, $N=1$, no defining equations and the $r$ distinct roots of $F$ as marks. The root contact test agrees at every prime with the locally primitive form test by multiplicativity of the nonarchimedean Gauss norm and reduction of the linear factors over a splitting field. Their sum of heights is at most $h(F)+\log(r+1)$ by the archimedean Mahler measure bound and the same finite-place norm identity, also allowing a root at infinity. Equation (1) gives (2).
