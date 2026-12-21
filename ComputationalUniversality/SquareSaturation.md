# Saturation of ordinary squares and the first infinitesimal neighborhood

Let $X$ be a smooth projective variety over a field of arbitrary characteristic, $L$ an ample line bundle and $B=L^m$. Use the complete embedding by $B$ for $m$ large. Put $V=H^0(X,B)$ and let $I\subset\operatorname{Sym}V$ and $\mathcal I$ be the homogeneous and sheaf ideals of this embedding. Write $2X$ for the subscheme defined by $\mathcal I^2$.

**Theorem.** For all sufficiently large $m$, simultaneously in the stated ranges,
$$
 H^1(\mathbb P,\mathcal I^2(d))=0\quad(d\ge3),\qquad
 (I^2)_d=H^0(\mathbb P,\mathcal I^2(d))\quad(d\ge4).
\tag{1}
$$
Here $\mathbb P=\mathbb P(V^*)$. In particular the ordinary square is saturated from degree four onward. The first vanishing is the high-embedding conclusion of [J. Wahl, *On Cohomology of the Square of an Ideal Sheaf*](https://arxiv.org/abs/alg-geom/9601027). The proof below uses the same integral calculation for both assertions. No averaging over permutations or division by the degree will be needed.

It suffices to prove this over an algebraic closure. Fix a very ample power $A=L^a$ for the auxiliary embedding. Write $m=aq+r$ with $0\le r<a$ and fix one residue $r$. We first treat any fixed $d\ge3$ as $q$ tends to infinity.

## 1. A value and a derivative

A section on $2X$ of degree $d$ has a restriction
$F\in H^0(X,B^d)$ and an ambient derivative on $X$, a section of $V\otimes B^{d-1}$. Indeed on the punctured affine cone one differentiates local homogeneous lifts of degree $d$. Different lifts differ by the square of the ideal, whose derivative vanishes along the cone. The components of the differential have degree $d-1$. Equivalently one may homogenize a local representative in a projective coordinate chart by multiplying by the corresponding coordinate to power $d$.

Regard the derivative as a section $G$ of $B\boxtimes B^{d-1}$ on $X^2$, with its first variable the direction of differentiation. Together $F,G$ determine the original section. If both vanish then the class in the twisted conormal bundle has zero differential in the ambient cotangent bundle, hence is zero by the conormal sequence for the smooth embedding. Here vanishing of $G$ gives vanishing of all ambient derivative components by the product formula and the complete system.

Using the same local frame of $B$ on both factors one has, in local functions,
$$
 G(y,y)=d F(y),\qquad
 \left.d_xG(x,y)\right|_{x=y}=d_{\rm ext}F(y)
\tag{2}
$$
where $d_{\rm ext}$ denotes the exterior differential. The first identity is Euler's identity on the cone. The second follows by differentiating the local lift of the point in the direction slot and applying the chain rule to the local representative of $F$. For a product of sections $s_1\cdots s_d$, the pair is
$$
 F(y)=\prod_i s_i(y),\qquad
 G(x,y)=\sum_i s_i(x)\prod_{j\ne i}s_j(y).
\tag{3}
$$

## 2. The image sheaf

Use the auxiliary embedding by $A$ to define a finite map $\pi:X^d\to P$ by multiplying $d$ linear forms, as in [the degree-four argument](EmbeddingSquare.md). Thus $\pi^*\mathcal O_P(1)=A^{\boxtimes d}$. Let $\delta:X\to P$ be the restriction to all entries equal and $\tau:X^2\to P$ the restriction to $(x,y,\ldots,y)$. These maps are finite. Formula (3) gives a fixed morphism
$$
 \pi_*(M^{\boxtimes d})\longrightarrow
 \delta_* M^d\ \oplus\ \tau_*(M\boxtimes M^{d-1}),\qquad M=L^r.
\tag{4}
$$
In the second component sum the restrictions with each possible direction slot. Twisting (4) by $\mathcal O_P(q)$ gives the same morphism for $B$. Its image contains every pair from §1 in the sheaf sense, as we now check. At twists $q$ use local frames of $M,A$ induced consistently on the factors. A frame of $\mathcal O_P(1)$ given by evaluation at a fixed vector pulls back to the product of the corresponding linear frames of $A$ near the finite orbit under consideration.

Outside the image of $\delta$ the target is either zero or supported at a pattern of $d-1$ coincident entries and one distinct entry. There is only one ordered pair $(x,y)$ giving this pattern, since $d\ge3$. On completing at a closed point of $P$ the finite direct image splits over the ordered tuples upstairs. A single such summand surjects onto the target by restriction to the coincident entries.

At a point of the full diagonal choose common formal smooth coordinates in all factors, as in the degree-four argument. In total multidegree $\alpha$ a tuple of row exponents $a_1,\ldots,a_d$ with sum $\alpha$ maps to
$$
        \left(1,\sum_{i=1}^d E_{a_i}\right),
 \qquad E_u=x^u y^{\alpha-u}\quad(0\le u\le\alpha)
\tag{5}
$$
where the first component is the coefficient of $y^\alpha$. For a general pair $(f,\sum c_u E_u)$, conditions (2) become
$$
          \sum c_u=df,\qquad \sum u c_u=\alpha f .
\tag{6}
$$
The image of (5) spans this entire subspace. Take first the tuple $(\alpha,0,\ldots,0)$. Differences of tuples obtained by replacing $a,b$ by $a+b,0$ give all vectors
$$
       (0,E_a+E_b-E_{a+b}-E_0),\qquad a+b\le\alpha,
$$
since a third slot holds the remainder. By successively splitting off unit vectors these eliminate all $E_u$ of total degree at least two. With the first component also removed, (6) forces the coefficients of the individual unit vectors and then of $E_0$ to vanish. This applies as well to degree zero and degree one. The lifts in each multidegree assemble into formal series. Since completion is faithfully flat and membership in the image can be tested at closed points, this proves the assertion about the image sheaf.

By Serre vanishing on the fixed kernel of (4), all global sections of the twisted image lift for $q$ large. Sections upstairs are $V^{\otimes d}$. Thus every section on $2X$ is induced by a homogeneous polynomial, by the injectivity in §1. This proves the first assertion of (1) for fixed $d$.

## 3. The kernel for $d\ge4$

We claim that the kernel of (4) is generated as a sum of images by permutation differences and the direct images of
$$
        I_{ij} I_{\ell h}\otimes M^{\boxtimes d}
         \qquad(i,j,\ell,h\text{ distinct}),
$$
where $I_{ij}$ is the pair diagonal ideal. These images are killed by both components. At any pattern other than $d$ or $d-1$ coincident entries, some two disjoint pairs are both separated, and the corresponding product ideal is the unit ideal. At $d-1$ coincident entries the sum of products is the ideal of equality of these entries, since each pair among them can be completed by a separated pair. The permutation quotient then retains one copy of the pair space and (4) identifies this copy with the target, without multiplying by the number of orderings.

At the full diagonal, after imposing the proposed relations, the class of a tuple of exponents is symmetric. The difference $g(a,b)$ from merging two entries $a,b$ into $a+b,0$ is independent of the splitting of the remainder among the other slots. Indeed reassigning the exponents between any two other slots preserves the difference by the disjoint-pair relation, and these moves connect all splittings. Merging three entries in two orders gives the cocycle identity in [§2 of the degree-four argument](EmbeddingSquare.md), the fourth slot holding the remainder. The same unit-step recursion gives generators consisting of the tuple $(\alpha,0,\ldots,0)$ and one $h(u)$ per $u\le\alpha$ with $|u|\ge2$. Their number is exactly the dimension of (6), since the coefficients at $0$ and at each unit vector occurring in the box are uniquely determined by the other coefficients and $f$. Surjectivity in §2 therefore proves injectivity on this quotient. This proves the kernel claim.

By Serre vanishing, the fixed presentation of this kernel gives the corresponding generators on sections for $q$ large. The permutation quotient is $\operatorname{Sym}^d V$. Sections of each twisted product ideal are the tensor product of the two spaces of pair-diagonal equations with $V^{\otimes(d-4)}$, by disjointness of the factor sets and the product formula. Their images are $I_2 I_2(\operatorname{Sym}V)_{d-4}$. By §1 the kernel on symmetric tensors is precisely $H^0(\mathcal I^2(d))$. The images just computed lie in the ordinary ideal square, proving equality.

## 4. Uniformity in the degree

Put $t=\dim X+4$. For large $m$ the sheaf $\mathcal I^2$ is $t$-regular. For cohomology index one this follows from §2 at $d=t-1$. For index $i\ge2$, use the sequence defining $2X$ and $H^i(\mathbb P,\mathcal O(t-i))=0$. It suffices to kill $H^{i-1}(2X,\mathcal O_{2X}(t-i))$. Only $i\le\dim X+1$ matters, so $d=t-i\ge3$ ranges over a fixed finite set.

For each such $d$, $B^d$ has no higher cohomology. The twisted conormal bundle also has none. Indeed the twisted restricted Euler sequence gives vanishing of higher cohomology of $\Omega_{\mathbb P}|_X(d)$ by surjectivity of multiplication $V\otimes H^0(B^{d-1})\to H^0(B^d)$, which follows from Serre vanishing on the diagonal ideal on $X^2$ twisted by $(L\boxtimes L^{d-1})^m$. In the twisted conormal sequence the map onto $H^0(\Omega_X\otimes B^d)$ is surjective by the identical argument on the square of that diagonal ideal. Explicitly a sum of products vanishing on the diagonal maps to its first differential in the first factor, precisely the restriction of the Euler kernel to the cotangent bundle of $X$. The higher cohomology of $\Omega_X\otimes B^d$ vanishes by Serre. The conormal sequence proves the stated vanishing, hence also the required vanishing on $2X$.

Castelnuovo–Mumford regularity now gives the first assertion of (1) in degrees at least $t-1$ and generation of the sections of $\mathcal I^2$ from degree $t$ onward by multiplication. Applying §§2–3 in the finitely many degrees through $t$ and taking the maximum over the finitely many residues $r$ proves (1). $\square$
