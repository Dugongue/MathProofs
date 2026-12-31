# Canonical forms from commuting tuples

Let $G$ have class two and exponent three with $Z(G)=G'$ of order $3^k$. Put $V=G/Z(G)$, $W=Z(G)$ and $d=\dim V$. The hard group family in [Liston, Theorem A](https://doi.org/10.5281/zenodo.23579874) has $k=3$. We give an all-input construction in this class. The parameter controlling it is the length of a commuting tuple whose common centralizer is abelian. This gives a different guarantee from the generic estimates in [canonical forms for almost all class-two groups](../CanonicalFormsForAlmostAllClassTwoGroups/README.md).

**Theorem 4.** Let $\sigma$ be the least length of such a tuple. Then

$$
\frac{d}{k(k+1)}\le\sigma\le\lfloor d/2\rfloor .
$$

A canonical group table and the entire set of maps to it are specified by at most

$$
3^{\,d\sigma-\binom{\sigma}{2}+k^2+O(\log(d+2))}
\ \le\ 3^{\,3d^2/8+k^2+O(d)}
$$

candidate frames, each with linear equations for the remaining choices. The count includes branches examined before the first successful length. It counts frames, not the potentially much larger number of maps. For $k=3$ the upper bound on tuple length is attained to within two on an infinite family. The construction also gives a canonical graph and all maps for the graphs $U(G)$ of [Theorem 3](Transfer.md).

## The alternating map

Write the commutator as $\beta:V\times V\to W$ with convention $[g,h]=g^{-1}h^{-1}gh$. Centrality makes it alternating and bilinear. Its values span $W$ and its common radical is zero. Use additive coordinates on both spaces. The model

$$
(v,w)(v',w')=(v+v',w+w'+\tfrac12\beta(v,v'))
$$

is a group by bilinearity and has the given commutator. To see that it represents $G$, choose lifts of a basis of $V$ and a basis of $W$. In either group, commutation and centrality put every word into the same ordered normal form with exponents zero, one or two. Uniqueness follows by projecting to $V$ and then comparing in $W$. Identifying the generators thus gives an isomorphism. Any equivalence of the alternating maps gives an isomorphism in the model. Two lifts of the same equivalence differ by a linear shear $V\to W$, since their central difference is additive and vanishes on $W$.

## Finding a small frame

For a subspace $S$ write $S^\perp$ for the common kernel of $\beta(-,x)$ for $x\in S$. A commuting tuple spans an isotropic subspace $S$. Its centralizer is abelian precisely when $X=S^\perp$ is isotropic. In this case $S\subseteq X$ implies $X^\perp\subseteq S^\perp=X$, so $X=X^\perp$.

Take any maximal isotropic space $X_0$, which is self-perpendicular by adjoining one vector if possible. Starting with the empty tuple, append a vector of $X_0$ decreasing the common kernel until it equals $X_0$. Such a vector exists as long as the kernel is larger. Each step adds an independent vector and decreases dimension. This uses at most $\min(\dim X_0,d-\dim X_0)$ vectors. Conversely if $r=\operatorname{codim}X$, then $r\le k\sigma$. The map $X\to\operatorname{Hom}(V/X,W)$ induced by $\beta$ is injective by the radical condition. Thus $d-r\le kr$, giving the lower bound.

Examine commuting tuples in increasing length, requiring the common kernel to shrink strictly at every step. A shortest successful tuple passes the test since a redundant equation can be deleted. After $j$ choices the next vector belongs to a space of dimension at most $d-j$. Hence the number at length $s$ is at most $3^{ds-\binom{s}{2}}$. Sum through the first successful length, keeping all successes there. Also allow every ordered basis of $W$, at cost at most $3^{k^2}$. No ordered basis of $V$ or of the entire centralizer needs to be guessed.

## Encoding a successful frame

Fix the tuple $x_1,\ldots,x_\sigma$ and the chosen basis of $W$. The map

$$
V/X\longrightarrow W^\sigma,\qquad
\bar u\mapsto(\beta(u,x_j))_j
$$

is injective by definition of $X$. The reduced row echelon basis of its numerical image specifies an ordered basis of $V/X$. Choose any representatives $u_1,\ldots,u_r$. Encode $X$ as the subspace

$$
L=\{(\beta(u_i,x))_{i=1}^r:x\in X\}\subseteq W^r.
$$

The encoding is injective since $X$ is isotropic and the radical is zero. It is unchanged by replacing representatives. Put $A_{ij}=\beta(u_i,u_j)$ for $i<j$. Shifting $u_i$ by the element encoded by $\ell_i\in L$ adds

$$
\delta(\ell)_{ij}=\ell_j[i]-\ell_i[j].
$$

In particular all ambiguity is a single linear image, with correlations between different pairs retained. Represent $L$ in reduced echelon form and reduce $A$ modulo the image of $\delta$ by clearing the pivot positions of its reduced echelon basis in fixed coordinate order. Call the result $A_0$, extended by alternation.

The data $r,L,A_0$ reconstruct the map on $\mathbb F_3^r\oplus L$ by

$$
\beta_0((a,\ell),(b,h))=
A_0(a,b)+\sum_i(a_i h[i]-b_i\ell[i]).
$$

Indeed any solution of $\delta(\ell)=A_0-A$ supplies representatives giving exactly these coordinates. Such solutions exist by reduction. This proves reconstruction independently of any minimization.

## Why all maps survive

Order the numerical descriptions by fixed length and lexicographic conventions and take the least one. An isomorphism carries the whole family of candidate tuples and central bases bijectively to the corresponding family, leaving the reduced data unchanged. The minimum is invariant and reconstruction proves completeness. Enumerate the elements of its model in lexicographic coordinates using the echelon basis of $L$.

Keep every frame realizing the minimum, every solution of its representative equations and all central shears. Each produces a map to the same table. Conversely these maps form a nonempty subset of the maps to that table closed under precomposition by every input automorphism. To check closure, transport the tuple, the central basis and the corrected representatives back by that automorphism. The representative differences from any initially chosen lifts solve the same correction problem, and the shears account for the remaining central choices. Since any two maps to the table differ by an input automorphism, the subset is the entire transporter. This uses the equivariance principle in [Liston, Appendix B §2.2](https://doi.org/10.5281/zenodo.24024501) directly, without invoking the general canonization time bound.

From $U(G)$ recover the pair graph, lines and a group table as in [Theorem 3](Transfer.md). Apply the frame construction and rebuild the graph on its ordered output. To recover all graph maps include the six role permutations and the two translations from Theorem 3. Omitting them would lose graph maps even with a complete group transporter. The frame estimate concerns the group stage. The argument makes no polynomial-time claim for unrestricted graph isomorphism.

## Sharpness of the length scale

Take an orthogonal sum of nonsingular alternating spaces of dimensions $2a,2,2$ with values in three separate central coordinates, $a\ge1$. Its radical is zero and its values span the centre, so its group model has the required properties. For any successful tuple, the perpendicular of its projection to the first summand is the intersection of the common kernel with that summand. This perpendicular is isotropic, hence has dimension at most $a$. At least $a$ vectors are necessary. Take a Lagrangian basis of the first summand and add one nonzero vector from each small summand to its first member. The common perpendicular is the sum of that Lagrangian and the two chosen lines, since the three centre coordinates impose separate equations. It is isotropic. Thus $\sigma=a=d/2-2$. $\square$
