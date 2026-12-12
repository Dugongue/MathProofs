# What joint prime observations recover

Two degree-six polynomials can have identical counts of roots over every good finite field and yet have different numbers of rational roots. A stronger measurement asks how many **of the same geometric roots** reduce to rational roots at several primes simultaneously. Over a multiquadratic field, two primes suffice to rule out all such coincidences below degree 30. At degree 30 there are examples invisible to all pairs, distinguishable by a triple.

**Status.** The exact degree threshold, geometric realizations and reduction of prime selection to a binary Sidon problem are unconditional written results. The explicit cutoff for the primes uses the Dedekind extended Riemann hypothesis (ERH) asserted in [OpenAI, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf).

## The measurement

Fix a multiquadratic number field $K$ with Galois group $V\simeq\mathbb F_2^r$, $r\ge1$. Let $f\in\mathbb Z[t]$ be monic and separable, split by $K$, and let $X$ be its set of roots with the $V$-action. The field $K$ can be larger than the splitting field. For a list of polynomials take a positive integer $M$ divisible by their absolute discriminants and the absolute discriminants of the quadratic subfields of $K$. Additional exclusions are allowed. Write good for primes not dividing $M$.

A good prime $p$ is unramified in $K$ since its inertia group is killed by every quadratic character. Its Frobenius element $g_p\in V$ is independent of the prime chosen above $p$ since $V$ is abelian. For each $x\in X$ ask if its reduction at a prime above $p$ belongs to $\mathbb F_p$. This holds exactly when $g_p x=x$. Indeed distinct roots have distinct reductions since $p$ avoids the polynomial discriminant, and Frobenius acts on reductions by the $p$th power.

For a tuple of good primes, count the roots passing all its tests. Thus with $m_A(X)=|X^A|$ for a subspace $A\le V$, the count is

$$
 J_X(p_1,\ldots,p_j)=m_{\langle g_{p_1},\ldots,g_{p_j}\rangle}(X).
$$

The empty observation is the degree. The observer knows the Frobenius labels of the primes and receives just the joint counts. Forming a joint count requires correspondence of geometric parameters across primes. Separate unlabelled local counts do not supply this correspondence.

## The exact threshold

**Theorem 1.** Tuples of length at most $r$ determine $X$ up to equivariant bijection. For $0\le k<r$, the least common degree of two nonisomorphic root sets agreeing for every tuple of length at most $k$ is

$$
 N(k)=\prod_{i=0}^k(1+2^i).
$$

By Chebotarev, all elements occur as Frobenius elements away from any fixed finite exclusions. Thus the available observations are precisely the marks at subspaces of dimension at most $k$. In particular, for a full set of observations we know

$$
 m_A(X)=\sum_{H\supseteq A}[V:H]c_H,
$$

where $c_H$ is the number of orbits isomorphic to $V/H$. This triangular system determines every multiplicity. The single-prime comparison is the classical permutation-character comparison, studied for example by [Webster](https://arxiv.org/abs/math/0610205). Indeed extension-field counts at a single prime only replace $g_p$ by its powers, which here are the identity or $g_p$.

Suppose two sets agree through rank $k$ but are inequivalent. Choose a smallest-dimensional subspace $A$ where the marks differ, of dimension $\ell>k$. On restriction to $A$ the mark difference is zero on every proper subspace and has some value $m\ne0$ at $A$. If $H\le A$ has codimension $j$, inversion in the displayed triangular system for $A$ gives the signed orbit multiplicity

$$
 c_H(X|_A)-c_H(Y|_A)=2^{-j}\mu(H,A)m,
 \qquad \mu(H,A)=(-1)^j2^{j(j-1)/2}.
$$

For completeness let $b_{s,j}$ count codimension-$j$ subspaces of a binary space of dimension $s$. Comparing subspaces contained in a fixed hyperplane with the others gives $b_{s,j}=b_{s-1,j-1}+2^j b_{s-1,j}$, with out-of-range entries zero. In the second case fix the intersection with the hyperplane and choose the outside vector modulo that intersection. Induction then gives

$$
 \sum_{j=0}^s b_{s,j}2^{j(j-1)/2}t^j
 =\prod_{i=0}^{s-1}(1+2^i t).
$$

Setting $t=-1$ verifies the Möbius inversion identity on every positive-dimensional interval. Hyperplanes force $m$ even. Summing absolute multiplicity differences weighted by orbit size and applying the identity at $t=1$ gives

$$
 |X|+|Y|\ \ge\ |m|\prod_{i=0}^{\ell-1}(1+2^i)\ \ge\ 2N(k).
$$

For equality take a quotient of $V$ of rank $k+1$ and use the displayed signed orbit multiplicities there with $m=2$. They are integral since $1+j(j-1)/2-j\ge0$ for every nonnegative integer $j$. Split positive and negative coefficients into two actual sets. Their sizes agree by the mark at the zero subspace, and their total size is $2N(k)$. Pull the actions back to $V$. Every subspace of dimension at most $k$ has proper image, while a complementary subspace to the quotient kernel detects the difference. In fact the two numbers of globally fixed points differ by two.

Each orbit $V/H$ is the root set of the minimal polynomial of a primitive algebraic integer of the fixed field $K^H$. Use distinct integer translates avoiding the finitely many collisions with previous roots. Taking products realizes both sets by monic separable polynomials. This proves sharpness without requiring either action to be faithful.

## An explicit common supply of primes

**Theorem 2 (ERH).** Put $H_0=1+\lfloor\log_2 M\rfloor$. One can use only good primes up to

$$
 x=\big(1024\cdot 2^r(H_0+4)\big)^2
$$

to obtain every mark in Theorem 1. ERH is used only for the rationals and quadratic subfields. The bound is exponential in $r$.

Write $w(p)=2(1-p/x)\log p$ for $p\le x$. For a field $E$ of degree $n$ and absolute discriminant $\Delta$, let $a_E(p)$ count its degree-one primes over $p$. Then

$$
 \left|x^{-1}\sum_{p\le x,\ p\nmid M}w(p)a_E(p)-1\right|
 \le \frac{80(n+\log\Delta)}{\sqrt x}+\frac{2n\log M}{x}.
$$

Indeed [Grenié and Molteni, Theorem 1.1](https://arxiv.org/pdf/1312.4465#page=3) bounds the first integrated prime-ideal sum after multiplication by $2/x^2$ by the main term one with error at most $40(n+\log\Delta)/\sqrt x$. This follows by dropping negative terms and using $\log x\le\sqrt x$ in their estimates, including the separate rational bound. For the terms with ideal power norm $p^a$, $a\ge2$, each prime ideal above $p$ contributes for at most one exponent at fixed $a$, and its logarithmic weight is at most $2f\log(p)/x$ with $f$ its residue degree. The residue degrees sum to at most $n$. The bound $\theta(y)=\sum_{p\le y}\log p\le4y$ follows by applying the central binomial coefficient bound on dyadic intervals. Hence

$$
 \sum_{a=2}^{\lfloor\log_2 x\rfloor}\theta(x^{1/a})
 \le4(\sqrt x+x^{1/3}\log_2x)\le20\sqrt x,
$$

since $\sup_{x\ge1}x^{-1/6}\log_2 x=6/(\exp(1)\log 2)<4$. Removing these terms costs at most $40n/\sqrt x$. Removing degree-one terms at excluded primes costs at most $2n\log M/x$.

For a nontrivial character $\chi$ of $V$ let $E$ be the quadratic field fixed by its kernel. At good primes $a_E(p)=1+\chi(g_p)$. Subtract the rational-field estimate to see that the normalized weighted character sum has absolute value at most

$$
 \varepsilon=80(3+H_0)/\sqrt x+6H_0/x.
$$

For the trivial character this bounds the error from one. By character orthogonality the normalized weighted sum for $g_p=g$ differs from $2^{-r}$ by at most $\varepsilon<2^{-r}$. Positivity supplies the desired prime for each $g$. Taking bases of the subspaces now suffices.

## Geometric realizations

For $k\ge1$ the extremal polynomials have degree $d\ge6$. Enlarge $M$ to exclude primes dividing $d$. In the spirit of [Ganz’s realization of schemes by lines](https://hexagonmath.org/2612.00619v1), on the surface

$$
 Y^d f(X/Y)=U^d-V_0^d
$$

take the pencil through $[0:0:1:1]$. The binary form is squarefree with no root at infinity. Its two partial derivatives cannot vanish together at a projective point, by Euler's formula and separability. Together with the derivatives on the right this gives smoothness. The tangent plane at the marked point is $U=V_0$, and the lines there through that point are indexed on the surface by $[X:Y]=[x:1]$ with $f(x)=0$. Joint observations count the same geometric lines rational after reduction at all the chosen primes. The extremal pencils have different numbers of rational lines through the mark over $\mathbb Q$.

There is also a [Manin-style extension model](https://arxiv.org/abs/2007.10632). For a coefficient field $E$ take the homotopy fibre of the cup product map $K(E,2)^2\to K(E,4)$ using field multiplication. Its homotopy groups in degrees two, three and four are $E^2,E,0$. With a choice of output sign the Whitehead pairing is $[(u,v),(u',v')]=uv'+u'v$, obtained by evaluating the cup product on the top cell of $S^2\times S^2$.

Mark two wedged 2-spheres by $a=(1,0)$ and $b=(0,1)$. For each circuit wire add 2-spheres $P,Q$ and attach 4-cells imposing $[a,P]=[Q,b]=0$ and $[P,b]=[a,Q]$. These give $P=(z,0)$ and $Q=(0,z)$ for its value $z$. Additions use sums of $[P,b]$, products use $[P_i,Q_j]$, and constants use integer multiples of $[a,b]$. Equate each to its output bracket by attaching along the difference. Impose zero at the final wire computing $f$. Each root fixes the entire assignment, and since the fourth homotopy group vanishes, each successful attaching equation has a unique filling up to relative homotopy. Homotopies on the wedge extend by cofibration. Hence the relative classes are indexed by roots. Joint reduction means following the integral input and wire values of a geometric class through all reductions. This extra identification uses the wire coordinates.

## The minimum number of primes for triple observations

Assume $r\ge3$ and that all marks through dimension two have already been supplied as numbers. Choose a fresh set of good primes, and allow joint triples only from this set. For universal recovery of all dimension-three marks, over finite sets of unrestricted size, the least number of primes is

$$
 2^r-1-s(r),
$$

where $s(r)$ is the maximum size of a binary Sidon set in $\mathbb F_2^r$, a set containing no four distinct elements with zero sum.

To prove this, discard repeated or zero labels. In each three-space the selected labels lying there must span it. Otherwise no triple gives its mark. That mark can vary alone by inverting the full triangular mark system over the rationals on a vector supported at the missing space, clearing denominators and splitting the signs as in Theorem 1. Conversely any basis in the selected labels suffices to read the mark.

Spanning fails precisely when some three-space has all its selected labels in a plane through zero. Its complementary affine plane of four points then consists of omitted labels. Conversely four distinct nonzero labels summing to zero form an affine plane avoiding zero. Their linear span has dimension three and they are the complement of a linear plane there. Thus the omitted labels must form a Sidon set. A maximum Sidon set can be translated off zero because it is a proper subset of $V$. Theorem 2 supplies bounded primes for the resulting selection.

For even $r=2m$ one may omit at least $2^m$ labels. In $\mathbb F_{2^m}^2$ the graph of $z\mapsto z^3$ is Sidon because for nonzero $a$ the equation $(z+a)^3+z^3=b$ has at most two solutions, precisely one unordered pair if soluble. Translate the graph off zero. In the other direction distinct unordered pairs of a Sidon set have distinct nonzero sums, giving $\binom{s(r)}2\le2^r-1$. Sharper results on binary Sidon sets transfer directly to this selection problem. See [*On large Sidon sets*](https://www.sciencedirect.com/science/article/pii/S0097316525001244) and [a recent upper bound](https://arxiv.org/abs/2609.27731).
