# Recovering global determinant signs by parity of local sign spaces

Here is a direct version of the [coset count](twentyone-modular.md) for the special-linear question. It uses **ordinary comparisons only** inside the local problems, with a fixed ambient two-group. The final aggregation is a parity computation. In particular this does not give an ordinary TI algorithm for that aggregation.

Let $G=\prod_i \mathrm{GL}_{n_i}(3)$ and let $\sigma$ be the list of vertex determinant bits, or any polynomial list of their binary linear combinations. For $x,y$ put $X=\operatorname{Iso}(x,y)$ with no sign conditions. Choose the explicit Sylow two-subgroup $P\le G$ built out of two-dimensional blocks and block permutations in the coset proof. Put $\Omega=G/P$. For each pair $A=aP,B=bP$ keep the local set
$$
L(A,B)=\sigma(X\cap bPa^{-1}).
$$
The local proof finds a comparison and subgroup generators in polynomial time whenever feasible. Thus one obtains this affine space by binary linear algebra, without enumerating its elements. Use a unique code, for instance a reduced row basis of the direction and a translation reduced modulo that basis. Ignore empty sets.

**Parity theorem.** If $X$ is nonempty, the full affine space $\sigma(X)$ is the unique nonempty local sign space occurring an odd number of times among all pairs. Every proper local sign space occurs an even number of times. If $X$ is empty there are no contributions. Equivalently for **any** statistic $f$ of a nonempty affine space with values in a binary vector space,
$$
\bigoplus_{(A,B)\mid L(A,B)\ne\varnothing} f(L(A,B))
=
\begin{cases}
 f(\sigma(X))&X\ne\varnothing,\\
 0&X=\varnothing .
\end{cases}
$$
Here $\bigoplus$ denotes bitwise addition modulo two. In particular one can recover the entire canonical code in parallel using one parity query per bit and a presence bit. One may instead take the single bit testing containment of zero.

**Proof.** Write $X=gH$ and $S_A=H\cap aPa^{-1}$. For fixed $A$ the accepted targets are indexed by $hS_A$ in $H/S_A$. The local spaces are
$$
\sigma(g)+\sigma(h)+\sigma(S_A).
$$
Each coset of $\sigma(S_A)$ in $\sigma(H)$ occurs equally often before translation by $\sigma(g)$, since the map from cosets in $H/S_A$ is equivariant for left translation by $H$. This statement needs no normality of $S_A$. The entire multiset at $A$ is unchanged on replacing $A$ by $h_0 A$ for $h_0\in H$, since the subgroup becomes a conjugate and the image is abelian.

An even $H$-orbit of source points therefore contributes even multiplicity for every local space. In an odd orbit, $S_A$ has odd index in $H$, so $\sigma(S_A)=\sigma(H)$ by the two-power order of the image. At each such $A$ there are an odd number of targets and every local space is the full space. The total number of points in odd orbits is odd since $|\Omega|$ is odd. This proves the identity.

The same proof works with an abelian $\ell$-group quotient and an ambient Sylow $\ell$-subgroup using residues modulo $\ell$. On the surviving points the multiplicity of the full image is $[G:P]\,|H|_{\ell'}$ modulo $\ell$, where the last factor is the part of $|H|$ prime to $\ell$. No proper image contributes nontrivially.

## A common set of coordinates for the decision and search problems

A single source coset $A$ at which $S_A$ is Sylow in $H$ suffices for all determinant tests. Choose **any** successful $B$ for it. The entire global affine space then comes from this one local comparison. Equivalently it suffices to maximize the order of $S_A$ over source cosets and find one matching target. The maximization concerns the source only. The proof by parity carries out neither optimization nor search explicitly.

For a fixed sign across $X$, even an arbitrary successful pair gives its value. On a rigid instance every source point has exactly one matching target. The number of source points is odd, so parity recovers the unique comparison entry by entry using the local witnesses. The ordinary global oracle tests whether some pair succeeds. The proof does not make that oracle return a successful pair.

## An exact scalar formulation over the ternary field

For an alternative description take the upper unitriangular $P$ in characteristic three. Define $R_{AB}$ to be one for an ordinary successful pair and zero otherwise. For nonempty $X$ put
$$
C_\chi(x,y)=
\frac{\sum_{A,B} R_{AB}\chi(b)\chi(a)^{-1}}
     {\sum_{A,B} R_{AB}}\in\mathbb F_3
$$
for a product $\chi$ of the vertex determinants. The signs of the representatives are independent of the choices inside the cosets. The denominator is a unit by the coset count. The projection formula gives $+1$ or $-1$ for a constant sign and zero for both signs. In fact multiplication by a sign-reversing target automorphism permutes the pairs and negates their weights.

For the ordinary three-slot tensor problem this yields a precise equivalence. With ordinary TI available, evaluating the seven scalars on positive pairs suffices to decide special-linear comparison. Conversely an oracle for three-slot special-linear comparison evaluates all these scalars by at most eight calls. Apply a known diagonal sign change on the target in each slot of positive dimension as required by each requested triple, and ask for an all-special-linear comparison. A zero-dimensional slot always has positive sign. The successful triples give the entire sign set. Thus it would suffice to evaluate these normalized correlations of the **ordinary** unitriangular comparison relation. This reformulation leaves their efficient evaluation unresolved.
