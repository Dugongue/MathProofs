# The same obstruction to lifting lines and Galois subspaces

Fix a nonempty finite set $\Lambda$ of rational primes. Let $R$ be the localization of $\mathbb Z$ obtained by inverting every prime outside $\Lambda$. For each $p\in\Lambda$ prescribe a projective scheme $X_p$ over $\mathbb Z/p^{k_p}$ with $k_p\ge1$. It may have nilpotents and need not be flat. Put $X=\coprod_p X_p$ over $R$.

**Theorem.** For any $j\ge1$ there is a fixed projective space over $R$ and, for every sufficiently large $d$, a smooth hypersurface $H$ of degree $d$ in that space with

$$
F_j(H/R)\simeq X,\qquad F_{j+1}(H/R)=\varnothing .
\tag{1}
$$

Here $F_j$ is the relative scheme of projective $j$-planes. In particular the generic fiber has no geometric $j$-planes. Given any $B,L\ge1$, one may simultaneously require every special fiber to contain every ambient closed point of degree at most $B$, with prescribed common hypersurface jets through order $L$ as specified below. A finite list of prescriptions for $X$ can share the same ambient space, degree and special-fiber jets.

**Joint realization.** Fix a format of at most $c$ degree-$a$ equations in $\mathbb P^{n-1}$ with $n,a\ge2$, and a positive degree bound $D$. Outside a fixed finite set of primes depending on the format and bounds, the same $X$ also occurs in one smooth rational factorial affine cubic $C/\mathbb Q$. More precisely, if each $X_p$ has this format and $\Lambda$ avoids those exceptional primes, there are common ranks $i,r$ such that for every number field $F$ of degree at most $D$,

$$
F_j(H/R)_{\mathbb Z_p}\simeq
\operatorname{Gr}_r
\big(H^i_{\mathrm{et}}(C_{\overline{\mathbb Q}},\mathbb Z_p)\big)^{G_F}
\quad(p\in\Lambda).
\tag{2}
$$

The right side denotes the closed invariant-subspace scheme. The identification holds over $\mathbb Z_p$ and hence over **every** $\mathbb Z/p^s$ and every test algebra over it. As the prescriptions vary, the integral representations on the right remain locally isomorphic at every place, including $p$, and the special-fiber jets on the left can remain identical. The equality is by identification with the same parameter scheme. No correspondence between the two ambient varieties is asserted.

For instance choose $X_p=\operatorname{Spec}(\mathbb Z/p^{k_p})$ at every listed prime. A line for $j=1$ and a global invariant direct summand of rank $r$ both exist modulo $p^s$ exactly for $s\le k_p$. The stopping levels can vary independently. No bound on the order of the common special-fiber jets or on the tested residue degrees is needed in advance of choosing the construction.

## 1. A vertical center and common jets

Embed $X$ in a projective space over $R$ using its given embeddings on the disjoint closed bases, enlarging the space as needed. Apply a Veronese of degree at least two and then the Segre embedding to obtain

$$
S=X\times_R\mathbb P^j_R\subset\mathbb P^m_R\subset\mathbb P^N_R,
\qquad N\ge\max(3,2m+1).
$$

The argument of [Corollary 6 of the curve construction](Curves.md) works over this base. On every geometric fiber a positive-dimensional plane projects to a point in $X$, since the hyperplane bundle on that factor is a proper power. In families the two-coordinate minor calculation there supplies the factorization over the base ring. Thus $F_j(S/R)=X$ and $F_{j+1}(S/R)$ is empty.

Fix a hyperplane through $\mathbb P^m_R$. On each special fiber and at each ambient closed point $P$ of degree at most $B$, choose a local parameter $h_P$ of the smooth ambient fiber. Use the hyperplane equation whenever $P$ is on it. Let $T$ be the disjoint union of the finite schemes in the special fibers with ideals $(h_P)+\mathfrak m_P^{L+1}$ there. Use the same choices for every prescription. Put $Z=S\cup T$ as a scheme-theoretic union over $R$.

The fiber $Z_p$ agrees with $S_p$ off the finite list of points. At a listed point its embedding dimension is exactly $N-1$. Indeed $T$ is contained in the fiber and gives the lower bound. At points on the hyperplane its equation vanishes on the union locally, and away from the hyperplane $S$ is absent. This argument requires no commutation of scheme-theoretic union with residue base change.

Adding $T$ does not change any positive-dimensional plane scheme. Locally at a point of the universal plane parameter scheme for $Z$, choose a homogeneous equation of $T$ nonzero on the residue plane, possible by its positive dimension. The restriction of that equation is a non-zero-divisor on the polynomial ring in plane coordinates over the Noetherian local parameter ring. Indeed it is injective by multiplication on each graded piece of the maximal-ideal filtration by the assertion over the residue field and the filtration is separated coefficientwise. Its product with every equation of $S$ vanishes on the plane. Cancellation proves factorization through $S$ at every stalk.

## 2. Keeping the vertical equations

Take a finite homogeneous list $Q_1,\ldots,Q_u$ of one positive degree $a_0$ generating the ideal sheaf of $Z$ in $\mathbb P^N_R$. Such a list exists by global generation after twisting over the affine base. In a finite collection of constructions take the same degree and pad with zeros. Consider forms

$$
G=\sum_{\alpha=1}^u Q_\alpha H_\alpha,\qquad \deg H_\alpha=d-a_0 .
$$

The reduced coefficient lists modulo $p$ generate the ideal sheaf of $Z_p$ by right exactness. Some generators can reduce to zero. **Keep their slots** when choosing the $H_\alpha$.

At each $p\in\Lambda$ choose the reductions of the $H_\alpha$ so that $G$ gives a smooth hypersurface and the following implication holds on every geometric line $\lambda$ of the special ambient space.

$$
\sum_\alpha s_\alpha H_\alpha|_\lambda=0,\qquad
s_\alpha\in H^0(\lambda,\mathcal O(a_0))
\quad\Longrightarrow\quad
s_\alpha=0\ \text{for all }\alpha .
\tag{3}
$$

This is possible for every sufficiently large $d$. The relation estimate of [Sections 2–5](Curves.md) for image degree one applies to the whole fixed list independently of the $Q_\alpha$. The smoothness probability is bounded below by the finite-field Bertini theorem used there. Indeed for each embedding-dimension stratum the dimension plus embedding dimension is at most $\max(2m,N-1)<N$, using Section 1. The tuple-to-form map is surjective in large degrees over each residue field by Serre vanishing. Since the list of primes is finite we can lift all the chosen coefficients simultaneously by the Chinese remainder theorem.

The resulting hypersurface is smooth over $R$. The closed locus where the form and its relative derivatives vanish is projective over $R$ and meets no closed fiber, hence is empty. The relative hypersurface Jacobian criterion applies. In each listed fiber the equation at $P$ modulo $\mathfrak m_P^{L+1}$ is a multiple of $h_P$ and the multiplier is a unit by smoothness. This gives precisely the promised common jets.

## 3. Why this controls all lifts at once

On the relative scheme of lines of $H$ take any closed point. It lies over a listed prime by properness. Trivialize the universal rank-two bundle over the local ring at that point and use binary forms on the associated line. The linear map

$$
\bigoplus_{\alpha=1}^u \mathcal O^{a_0+1}
\longrightarrow \mathcal O^{d+1},\qquad
(s_\alpha)\longmapsto\sum_\alpha s_\alpha H_\alpha|_\lambda
$$

on coefficients is injective modulo the maximal ideal by (3). It therefore has a unit maximal minor and is split injective over the entire local ring. Taking $s_\alpha=Q_\alpha|_\lambda$ gives zero on the right. Hence every $Q_\alpha$ vanishes on the whole local family, including those equations whose reductions were identically zero.

The failure locus for these coefficient vanishings is detected by the support of the ideal they generate on the line scheme. This closed support is empty because it contains no closed point. Thus $F_1(H/R)=F_1(Z/R)$ as schemes. Every family of larger planes is covered faithfully flatly by the incidence of its points and lines, so the same equality holds in every positive dimension. Section 1 proves (1). Finally [Section 9 of the cubic construction](Cubics.md) with $M=\prod_{p\in\Lambda}p^{k_p}$ gives (2) and the complete local comparisons. The hypersurface part (1) permits every prime, including two.
