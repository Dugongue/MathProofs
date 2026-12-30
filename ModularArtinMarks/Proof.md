# The six-point schemes and cubic surfaces of Lin, Shinder and Zimmermann

**Result.** The schemes of [Lin, Shinder and Zimmermann, Example 2.14](https://content.algebraicgeometry.nl/2023-6/2023-6-024.pdf#page=10) are never $\mathbb L$-equivalent for the indicated independent square classes. The same holds for their plane blowups. Both differences survive in the dimension completion.

Their rational Artin representations agree. We combine the local and global Artin viewpoint of [*gln*](https://github.com/constantterm/gln) with split cohomological realizations of motivic classes. No conjectural reciprocity result is required.

## Modular marks

Let $k$ have characteristic zero, $L=[\mathbb A^1]$, $M=K_0(\mathrm{Var}_k)[L^{-1}]$ and $\widehat M$ its dimension completion. Equality in $M$ defines $L$-equivalence.

**Proposition.** For a finite Galois extension with group a $p$-group $G$, sending a finite $G$-set to its étale scheme and $z$ to $L$ embeds the Laurent polynomial ring over the Burnside ring $B(G)$ into $M$. Even
$$
B(G)((z^{-1}))\longrightarrow\widehat M
$$
is injective.

Take the split Grothendieck ring $D$ of finite dimensional continuous $\mathbb F_p$-representations of the absolute Galois group, imposing only direct sum relations. By [Bittner's presentation, Theorem 3.1](https://arxiv.org/abs/math/0111062) the rule on smooth projective varieties
$$
X\mapsto\sum_i [H^i_{\rm et}(X_{\bar k},\mathbb F_p)]t^i
$$
defines a ring map to $D[t]$. Indeed for a smooth center of codimension $c$ the blowup adds the center's cohomology shifted by $2j$ and twisted by $-j$ for $1\le j<c$. The exceptional divisor gives the same list including $j=0$. The projective bundle and blowup formulas give actual equivariant direct sums via pullback, hyperplane classes and Gysin pushforward. Künneth gives multiplication.

The line maps to $Ut^2$ with $U=[\mathbb F_p(-1)]$ invertible. The map extends continuously to $\widehat M$ with values in $D((t^{-1}))$. Indeed a variety of dimension at most $d$ has image of degree at most $2d$ by resolution, replacing each irreducible variety by a smooth projective model and correcting by lower dimensional complements. Division by $L$ lowers the bound by two.

For an étale series cancel $U^j$ on the coefficient of $t^{2j}$. This leaves the split class of the corresponding virtual permutation module. Inflation from $G$ is injective on split groups by Krull–Schmidt since morphisms between inflated modules are unchanged.

For each $p$-subgroup $P$ take the dimension of
$$
N^P\big/\sum_{H<P}\operatorname{Tr}_H^P(N^H),
$$
where transfer sums translates over coset representatives. This is additive on direct sums. On $\mathbb F_p[S]$ it gives exactly $|S^P|$. Each nonsingleton orbit sum transfers from a point stabilizer, while proper transfers have zero coefficient on fixed points. For a $p$-group these are all marks. They distinguish virtual sets by triangularity on transitive sets $G/H$ ordered by subgroup size with diagonal $|N_G(H)/H|$, using one representative per conjugacy class. This proves the proposition.

For the biquadratic extension in Example 2.14 write $G=C_2^2$. The two sets are
$$
Y=\coprod_{|H|=2}G/H,\qquad X=G/1\ \sqcup\ 2\cdot * .
$$
Their $G$-marks are zero and two. Thus $[X]-[Y]$ survives even in the completion, as does every nonzero Laurent polynomial multiple. The plane blowups have difference $L([X]-[Y])$ independently of the embeddings. In general position this separates the smooth cubic surfaces.

For the points and lines of the Fano plane with group $\mathrm{GL}_3(\mathbb F_2)$, the subgroup
$P=\{1+aE_{12}+bE_{13}:a,b\in\mathbb F_2\}$
fixes one point and three lines. Its fixed vectors span the first coordinate axis and the invariant planes are exactly those containing that axis. The modular test at this one subgroup separates the corresponding degree-seven schemes for any realization of the action, since it recovers all $p$-subgroup marks even in a general finite group.

## Exponentially many locally identical rational varieties

For each $r\ge1$ there are $2^r$ smooth projective rational varieties over $\mathbb Q$ of dimension $6r$, isomorphic over every completion and with isomorphic rational Chow motives, whose classes in $\widehat M$ are linearly independent over $\mathbb Z((L^{-1}))$.

Choose $2r$ distinct primes successively congruent to one modulo eight times the product of all earlier primes, using Dirichlet. Their square roots generate an extension with group $G=(C_2^2)^r$ by independence of square classes, pairing the primes. Decomposition groups are cyclic. At each chosen prime all other radicals split by quadratic reciprocity and Hensel, at two and infinity all split, and elsewhere the extension is unramified.

For each factor choose $X$ or $Y$ as above and take the disjoint union $S$ of the inflated choices. For its étale algebra $E_S$ take
$$
Z_S=\operatorname{Res}_{E_S/\mathbb Q}\mathbb P^1 .
$$
It is a form of a product of projective lines with a descending ample bundle of multidegree all ones and a dense affine space by restriction of the affine chart. Every involution in a factor fixes two points on either six-set for that factor. The cyclic restrictions thus agree, proving local isomorphism.

Over the splitting field the product Tate decomposition in degree $2j$ is indexed by $j$-subsets. The permutation characters agree because all cyclic restrictions agree. Hence the rational permutation modules are isomorphic. The invariant isomorphisms of Tate sums and their inverses descend as rational correspondences by restriction and corestriction, since averaging lifts invariant cycles with rational coefficients and restriction is injective over these coefficients. This proves the motivic assertion.

Stratifying by which coordinates are finite gives
$$
[Z_S]=\sum_j [\{T\subseteq S:|T|=j\}]L^j .
$$
Each orbit of strata gives an affine space over the stabilizer field by vector space descent. Apply the proposition and take marks at products of any subset of the $r$ group factors. A fixed subset is a union of orbits. The resulting matrix is the $r$-fold tensor power of
$$
\begin{pmatrix}
(1+z)^6 &(1+z)^6\\
(1+z^4)(1+z)^2 &(1+z^2)^3
\end{pmatrix}.
$$
The bottom entries differ in degree one. The matrix is invertible over $\mathbb Q((z^{-1}))$, proving independence and giving a free module of rank $2^r-1$ of everywhere locally vanishing differences.
