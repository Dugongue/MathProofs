# Reduced periods for rational Euler systems in degree one

## Statement

Work with finite direct sums of first cohomologies of abelian varieties over $\mathbb Q$, allowing extension of coefficients to a number field $E$ and projectors from rational endomorphisms with coefficients. Call such an object $M$ trace-rational if its traces of geometric Frobenius at good primes outside a density-zero set are rational and independent of the embedding of $E$.

**Theorem.** Assume the rank and leading coefficient theorem of OpenAI, [The Birch and Swinnerton-Dyer conjecture for abelian varieties over number fields](https://github.com/openai/math/blob/main/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/paper.pdf), Theorem 1.1, and the continuation for summands in [Artin twists and the equivariant Birch and Swinnerton-Dyer conjecture](https://github.com/openai/math/blob/main/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/paper.pdf), Theorem 7.2. Both references are the December 25, 2026 preprints. Every trace-rational $M$ satisfies the simultaneous coefficient assertion

$$
\frac{L(M,1)}{(2\pi i)^{d_-}c^-(M)}\in E\subset E\otimes_{\mathbb Q}\mathbb C ,
\qquad d_-=\dim_E M_B^- .
$$

We use all finite Euler factors. This is the critical value in weight one for these Hodge types. The usual shift gives the same conclusion for Tate twists. In particular the assertion holds under the stated inputs for **every rational-character Artin twist of the first cohomology of any abelian variety over the rationals**. No condition on polarization type, reduction, decomposition groups or Schur indices is needed.

The proof separates one copy of each split constituent even when the collection does not descend to a rational projector. The main step is to keep the same maximal order on the Betti lattice, Néron Lie lattice and every finite arithmetic group. Taking a root of an ordinary BSD identity without checking the rational factors would only give algebraicity.

## An integral divisibility lemma

Let $D$ be a division algebra with number field center $H$ and $[D:H]=d^2$. Let $\mathcal O$ be a maximal order. Every finite unital left or right $\mathcal O$-module has order a perfect $d$-th power. At a finite place $v$ the completed order is a matrix ring of size $a$ over the maximal order of a local division algebra of degree $b$, where $ab=d$. The residue division field has degree $b$ over the residue field of $H_v$. Thus the simple module has size $(N v)^{ab}$, and composition series give the result. We use the classical local structure theorem for maximal orders over nonarchimedean local fields with finite residue field (Reiner, *Maximal Orders*, §§12–18). The argument includes ramified places. Consequently any two full stable lattices in the same rational module have covolume ratio in $\mathbb Q_{>0}^{\times d}$, by intersecting them.

For a simple abelian variety $B/\mathbb Q$ put $D=\operatorname{End}^0_{\mathbb Q}B$. One may arrange an integral action of $\mathcal O$ by isogeny. Indeed choose a $\mathbb Z$-basis $o_i$ of $\mathcal O$ and clear denominators by $N$. Take the image of $x\mapsto (No_i x)_i$ in a power of $B$. This map has finite kernel since the identity is an integral combination of the $o_i$. Right multiplication $o_i a=\sum_j m_{ij}(a)o_j$ gives integral matrices on the ambient power that preserve the image and act there as $a$ up to the isogeny. These matrices multiply in the correct order since the coordinate vector is a column. Replace $B$ by this image. The dual carries the opposite order.

## One copy from each embedding of the center

Work first over a sufficiently large normal coefficient field $L$ splitting all algebras and containing $E$. Thus

$$
D\otimes_{\mathbb Q}L\simeq\prod_{\sigma:H\hookrightarrow L}M_d(L).
$$

Take one rank-one idempotent in every factor and sum them to $e$. Work covariantly on $H_1(B)$, identified with $H^1(B)(1)$ via a rational polarization. Use the transported projector on the latter, accounting for the opposite algebra under duality. Let $U$ be the corresponding summand before Tate twist. Matrix units give $H^1(B)_L\simeq U^{\oplus d}$. Every conjugate projector is conjugate under an invertible element of the split algebra. In particular the finite functions of $U$ are the same in every embedding, including at bad primes, and their common $d$-th power is $L(B,s)$.

Put $V=H_1(B(\mathbb C),\mathbb Q)^+$ and $W=\operatorname{Lie}(B/\mathbb Q)$. These left $D$-spaces have equal rational dimension $\dim B$ and hence equal $D$-rank $r$. Choose rational $D$-bases. The real comparison map

$$
P:V_{\mathbb R}\longrightarrow W_{\mathbb R}
$$

is integration of invariant differentials on cycles, equivalently the inclusion of periods extended to real scalars. It is $D$-linear. The bases identify it with an invertible matrix over the real extension of $D^{\mathrm{op}}$. Define

$$
p_B=N_{H\otimes\mathbb R/\mathbb R}\operatorname{Nrd}(P)\in\mathbb R^\times .
$$

Here the reduced norm is on the endomorphism algebra of the free module. Then $\det_{\mathbb R}P=p_B^d$ in matching rational bases obtained by expanding both $D$-bases in the same order basis.

More precisely, $p_B$ represents the **entire** period vector $c^+(U(1))$ modulo diagonal $L^\times$. Use the two chosen free-module identifications and the same $L$-basis of $e(D\otimes L)^r$ for source and target. Over a splitting field the map on a single selected row of each matrix factor has determinant the reduced norm in that factor. The product uses each embedding of $H$ once. At another embedding of $L$ the rows can change, but their determinants do not, and the product only permutes its factors. The full map has $d$ identical row determinants in each block, proving the preceding determinant formula too. The de Rham quotient of homology is the Lie space and $c^+(U(1))$ gives the denominator in the theorem by [Deligne, §§1–2](https://publications.ias.edu/node/379).

## Integral comparison at every place

Let $\Lambda$ be the plus integral homology lattice in $V$, and let $\mathcal L$ be the Lie lattice of the Néron model over $\mathbb Z$ in $W$. Both are $\mathcal O$-stable, the latter by the Néron mapping property. Relative to the $\mathcal O^r$ lattices in the chosen coordinates, both covolumes are positive rational $d$-th powers by the lemma. Normalize a rational top differential to give volume one on $\mathcal L$. It is then a Néron generator at every finite prime. The connected real group is $W_{\mathbb R}/P\Lambda$ by real uniformization. Consequently the full BSD volume is

$$
\Omega(B)=|\pi_0(B(\mathbb R))|\;|p_B|^d
\frac{\operatorname{covol}(\Lambda)}{\operatorname{covol}(\mathcal L)}.
$$

The component group here is a finite $\mathcal O$-module. So are each group of residue-rational Néron components, the rational torsion and, by the assumed finiteness, the Tate–Shafarevich group. The dual rational torsion uses $\mathcal O^{\mathrm{op}}$. Every one of their orders is therefore a $d$-th power. This argument does not require a principal polarization or a local splitting of the variety.

At positive rank, holomorphy and $L(U,s)^d=L(B,s)$ give zero at one in all embeddings. At rank zero, the BSD regulator is one, and we obtain

$$
L(U,1)^d=|p_B|^d q^d,\qquad q\in\mathbb Q_{>0}.
$$

The common scalar $L(U,1)$ is real. Indeed the Euler function is fixed under complex conjugation by conjugacy of the projectors, and continuation preserves that equality on the real axis. Hence $L(U,1)/p_B$ equals $q$ or $-q$. This is the step that excludes a residual nonrational root of unity. We have obtained the simultaneous claim for $U$.


## A leading-term refinement

The same integral argument separates the regulator even when $B$ has positive rank. Let $X=B(\mathbb Q)\otimes\mathbb Q$ and $Y=B^\vee(\mathbb Q)\otimes\mathbb Q$, the latter a right $D$-module. The rational dual $Y^*$ is a left $D$-module by precomposition with right multiplication. These two left spaces $X,Y^*$ have the same $D$-rank $s$ since $B$ and its dual are isogenous. The Poincaré height map $h:X_{\mathbb R}\to Y^*_{\mathbb R}$ is $D$-linear by functoriality. In rational $D$-bases put
$$
r_B=N_{H\otimes\mathbb R/\mathbb R}\operatorname{Nrd}(h),
$$
with empty determinant one. Then
$$
\operatorname{ord}_{1} L(U,s')=s\,d[H : \mathbb Q],\qquad
\frac{L^*(U,1)}{p_B r_B}\in\mathbb Q^\times ,
$$
where $L^*$ is the first nonzero Taylor coefficient in $s'-1$.

Indeed the rank of $B$ is $s\,d^2[H : \mathbb Q]$. For the regulator compare the free Mordell–Weil lattice in $X$ and the integral dual of the free dual-variety point lattice in $Y^*$ with the respective $\mathcal O^s$. Both are stable, so their relative covolumes are rational $d$-th powers. Between the two reference lattices the absolute determinant is $|r_B|^d$ by the same row computation as for $P$. Consequently the regulator is $|r_B|^d$ times a rational $d$-th power. Apply BSD to the first nonzero coefficient, then use reality as before. The changes of rational $D$-basis alter each reduced determinant only by a rational factor.

## Detecting the multiplicities

By Poincaré reducibility take pairwise nonisogenous simple varieties $B_i$ and decompose the ambient power up to isogeny. Over $L$ the simple labels in the resulting endomorphism category are $(i,\sigma)$ with $\sigma$ running through embeddings of the center of $D_i$. For one fixed auxiliary prime and one embedding into $\overline{\mathbb Q}_\ell$, their Tate realizations are irreducible and pairwise inequivalent. Indeed Faltings' semisimplicity and isogeny theorems identify the full commutant with the scalar extension of the endomorphism algebra (or its opposite). After splitting this algebra, the assertion follows from the matrix blocks and the commutant of a semisimple representation. See also the argument in *Artin twists*, Proposition 26.4.

Compare any two coefficient conjugates of $M_L$ inside this same split algebra. Trace-rationality gives equal Frobenius traces on a density-one set, so Chebotarev, continuity and Brauer–Nesbitt give identical multiplicities. Here one uses that the compatible traces of the conjugated projectors are the conjugate traces, as in *Artin twists*, §7. The action on the embeddings of each center is transitive. Thus for each $i$ the multiplicity is constant across all $\sigma$. The object is a direct sum of copies of the $U_i$ above. Isomorphism at the level of split projectors ensures equality at the bad Euler factors too.

Period determinants multiply in direct sums up to a diagonal coefficient unit, and the same holds for the normalized value statement, including vanishing. Finally the original vector belongs to $E\otimes\mathbb C$. If its extension to $L\otimes\mathbb C$ is a diagonal element of $L$, that element is fixed by $\operatorname{Gal}(L/E)$ because its coordinates agree above each embedding of $E$. It therefore belongs to $E$. This proves the theorem.

For the Artin application use a finite Galois extension cutting out the representation. The regular twist is first cohomology of the Weil restriction of the base change, and the Artin summand is cut out using group algebra matrices in enough copies of the regular representation. Its good traces are products of rational traces. This includes the quaternionic representation of *Artin twists*, Example 6.2, even at full dyadic decomposition and unrestricted bad reduction.

## What survives for arbitrary coefficients

For any $M$ in the stated degree-one category the product over all embeddings of $E$ of its normalized values is rational. To see this forget the coefficient field, using the regular matrix action of $E$ over $\mathbb Q$ on each coefficient of the projector. The resulting rational projector splits into all the conjugates over $L$. Its critical period agrees with the product up to $\mathbb Q^\times$: choose the same rational basis of $E$ to expand both comparison spaces of equal $E$-dimension, so that the two embedding determinants cancel. The theorem applies to this rational object. Moreover either all values vanish or none does, by *Artin twists*, Theorem 7.2 and Corollary 7.3 on conjugate ranks. In the vanishing case Deligne's assertion holds immediately.

For a nonzero value with genuinely different conjugate traces, the norm identity alone cannot force diagonal membership. Even a pair of reciprocal positive transcendental numbers has product one. The argument therefore leaves the general coefficient problem and motives beyond the indicated category open.

## Exact remaining test in degree one

For each rational simple $B$ keep the chosen $D$-bases. For $\sigma:H\hookrightarrow\mathbb C$ let $P_\sigma$ be the corresponding component of $\operatorname{Nrd}(P)$. Let $U_\sigma$ denote one row in just the $\sigma$-block, using a splitting field to define the projector. Define

$$
z_\sigma=L(U_\sigma,1)/P_\sigma .
$$

The value is independent of the row, since all rank-one projectors in that block are conjugate. The notation indexes analytic components without presupposing that an automorphism of $\mathbb C$ carries their numerical values into each other. The preceding proof gives $\prod_\sigma z_\sigma\in\mathbb Q$, with all entries zero or all nonzero.

Deligne's assertion throughout this degree-one category is equivalent to requiring $z=(z_\sigma)_\sigma$ to belong to diagonal $H$ for every such $B$. Indeed for a projector onto one row over a chosen embedding of $H$ in $L$, the normalized vector in the induced bases is the list $z_\sigma$ repeated over embeddings extending $\sigma$. If it belongs to diagonal $L$, its element is fixed by the subgroup over that copy of $H$. Conversely all projectors split into such rows and products descend as before.

The ordinary $H$-coefficient assertion for the whole of $B$, taking the central action on homology, only requires $z^d\in H$. This follows by taking all $d$ rows in the selected block, with the same basis argument. Thus if this latter assertion is known with nonzero element $a$, the additional test is finite in its choice of candidates. Among the at most $d$ roots in $H$ of $X^d-a$, one must have all the specified complex values $z_\sigma$. When $H$ is totally real this amounts to checking a root in $H$ and, for even $d$, its signs. Indeed the row functions are real by conjugacy within each real block and positive on the real ray $s>1$ by zero-freeness and the limit one at infinity. Nonzero central values are therefore positive, so the required signs are exactly those of $P_\sigma$. For odd $d$ each real root is unique. This identifies the extra issue even after passage from rational coefficients to the center.
