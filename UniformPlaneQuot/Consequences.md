# What the line splittings and cohomology table cannot detect

Use the [plane realization theorem](Plane.md) with the polynomial $P_{n-r}$ there. All the bundles below are geometrically simple, uniform, slope semistable Steiner bundles of slope $2/3$ with natural cohomology. Each construction also applies to the determinantal scheme of $2r$-planes whose three images span at most $5r$ dimensions. Throughout, the rank of every nonzero matrix in the three-dimensional space is $2n$ over an algebraic closure.

## 1. Fixed size and an arbitrary parameter scheme

Fix $d,c\ge1$. There is a **single affine-linear family over the integers** of these presentations, parametrized by the coefficients of $c$ quadrics in $d$ variables, whose relative Quot scheme is the universal incidence of their common projective zeros. The integers $r,n$, all splitting types on lines, the entire cohomology table and the geometric stable factors are independent of the coefficients. This follows by applying the proof over the polynomial ring in those coefficients, including the framing projection there. The cohomology table follows from natural cohomology and the common Hilbert polynomial.

For example take $d=c=1$, $m=3$, $t=8$. The first two blocks have total size $3\cdot2+2=8$, so $n=16$ and $r=5$. For the quadric $s x^2$ the resulting rank-$48$ bundle on the relative plane has full Quot scheme of polynomial $P_{11}$ equal to the closed subscheme $s=0$ of the parameter base. Substituting $s=p^a$ over the integers gives **exactly** $\operatorname{Spec}(\mathbf Z/p^a)$ for any prime $p$ and any $a\ge1$. In particular the quotient in characteristic $p$ lifts modulo $p^j$ precisely for $1\le j\le a$. The sizes, all the geometric line restrictions and all the cohomology dimensions stay fixed while the lifting threshold grows without bound.

In arbitrary size, take any finitely generated homogeneous ideal over a noetherian affine base and any base change. The plane theorem identifies its projective solution functor with the full quotient functor. For example an embedded projective family with nonflat fibres retains those fibres with their entire scheme structures.

## 2. Simultaneous local existence and quadratic towers

For every $h\ge1$ there is such a bundle on $\mathbf P^2_{\mathbf Q}$ with the following property. Its indicated Quot scheme is finite étale of degree

$$
 3(1+3+\cdots+3^h).
$$

For any $h$ places of $\mathbf Q$, **one and the same closed point** has a representative over every chosen completion. But no quotient of that polynomial exists over any tower of quadratic extensions of $\mathbf Q$.

For a proof choose $h+1$ different primes $\ell_i\equiv1\bmod 3$, requiring each new prime to split completely in the compositum of $\mathbf Q(\zeta_3)$ and the fields $\mathbf Q(\zeta_{\ell_j})$, $\mathbf Q(\zeta_3,\sqrt[3]{\ell_j})$ for $j<i$. The Chebotarev theorem supplies these primes. In each $\mathbf Q(\zeta_{\ell_i})$ take its cubic subfield. Their compositum $L$ has group $G=\mathbf F_3^{h+1}$ by independence at distinct primes. At each chosen prime all the other cubic fields split, by the congruences in one direction and the cubic residue conditions in the other. All decomposition groups are therefore cyclic, including those at unramified places and infinity.

Use the projective zero-dimensional scheme

$$
 X=\coprod_{H\text{ hyperplane in }G}\operatorname{Spec}(L^H).
$$

Any $h$ decomposition groups span a subspace contained in one hyperplane. Its cubic field embeds into each corresponding completion. On the other hand a field of degree a power of two cannot contain a cubic subfield. Counting the hyperplanes gives the formula, and the plane theorem gives the asserted examples.

The quadratic-tower question is motivated by Xuda Ye's [*Straightedge and Compass*](https://github.com/xuda-ye-math/Straightedge-and-Compass/blob/4d751cde12c000e1e30440bd91e4374273d0f166/README.md) on Gaussian periods. The finite Galois-set construction follows the earlier argument for simultaneous local lines in this collection. The additional assertion here concerns the full set of quotients of a bundle on the fixed plane, with all the restrictions above.

## 3. Exact finite schemes for Boolean predicates

Given a Boolean circuit over AND and NOT with $s$ inputs and gates in total, there is a presentation with $n=O(s^2)$ over the integers such that the entire indicated Quot scheme is a disjoint union of copies of $\operatorname{Spec}\mathbf Z$, one per accepting input. Gate values are uniquely determined, so the correspondence is parsimonious. The same assertion holds for the determinantal scheme.

Indeed, introduce a coordinate $x_i$ for each input and gate value and a homogenizing coordinate $z$. Impose $x_i^2=zx_i$ on every coordinate. Use AND and NOT gates with equations $zx_k=x_i x_j$ and $zx_k=z(z-x_i)$, and require $zx_{\rm out}=z^2$. There are no geometric points with $z=0$, so the entire projective scheme lies in the chart $z=1$. The idempotent equations split this affine algebra as a product of copies of $\mathbf Z$ by the Chinese remainder theorem. Each further relation deletes exactly the factors with an incorrect value, since each nonzero discrepancy is a unit. Apply Section 1.

In particular over each fixed finite field, deciding existence of such a subspace is NP-hard and counting them is #P-hard under parsimonious reductions even with the stated promises. For the unrestricted matrix input and rank bound, the corresponding problems are in NP and #P by giving the unique reduced row echelon representative of a subspace and checking the image rank. On these promised presentations the scheme correspondence gives the same counts for rational points of the Quot scheme. This concerns subspaces inside one tensor, a different question from comparing two tensor orbits.

### Domination thresholds within one S-equivalence class

Let $G$ have $N\ge1$ vertices. There is an affine-linear coefficient family over $\mathbf Z$ containing $N+1$ bundles $E_j$, $0\le j\le N$, of the same format with the same stable factors and a single quotient polynomial. The finite étale degrees of their Quot schemes are exactly the coefficients of the domination polynomial of $G$.

Use a bit for each vertex and evaluate the conjunction over all vertices of the disjunction on its closed neighbourhood. Track exact cardinalities by a Boolean table. Start with only size zero true. For the next bit $x$, the next entry at $k$ is the disjunction of the previous entry at $k$ with $\neg x$ required and the previous entry at $k-1$ with $x$ required. Out-of-range entries are false. Require domination and that the final entry at $j$ be true. Only the selected final equation changes. OR can be expressed by AND and NOT. Thus the family has a common quadratic format with $O(N^2)$ wires and gates, and Section 1 applies with $n=O(N^4)$. This proves the coefficient identity over every field simultaneously.

In particular the first nonempty index is $\gamma(G)$. For Cartesian products of finite simple graphs with uniformly bounded factor maximum degree and total average degree $\bar d\to\infty$, the theorem of [Xuda Ye on asymptotic domination](https://hexagonmath.org/2612.03402v2) consequently gives the first nonempty index as

$$
 (1+o(1))\frac{N}{1+\bar d}.
$$

Only this asymptotic estimate uses that external result. The exact coefficient identity is independent of it.

These applications are written proofs.
