# Determinant tests by decomposing the exponent vectors

The [earlier determinant test](../SparseFactorProfiles/Sections.md) enlarges a single set of monomials whenever two leading choices collide. Here we retain the entire support as separate leaves and charge only the dimension shared across a cut. Arbitrarily many independent collisions are allowed. The result also works for polynomial combinations in small characteristic.

## 1. Statements

Let $S\subseteq\{0,\ldots,d\}^n$ have $s$ points, with $d\ge1$. Consider

$$
 D(X)=\det\left(\sum_{a\in S}X^a u_a v_a^\top\right)
$$

of order $r\ge1$. Choose a prime $q>2rd$ of size $O(rd+1)$, independent of the coefficient characteristic. Use **auxiliary** columns $b_a=(1,a)\bmod q$. For a binary tree with these leaves and a subtree $A$ put

$$
 U_A=\langle b_a:a\in A\rangle_{\mathbb F_q},\qquad
 L_A=U_A\cap U_{\bar A}.
$$

The width $w$ is the largest dimension of $L_A$. For a supplied tree there is a deterministic zero test and nonzero-point algorithm in

$$
 2^{O(r)} q^{O(w)}\operatorname{poly}(n,s,d,r)
$$

field operations, using at least $rd+1$ distinct nonzero field elements for the point search. Bit costs over $\mathbb Q$ include a polynomial in the coefficient lengths. Auxiliary linear algebra is over $\mathbb F_q$ only. If a tree is unavailable, the [finite-field matroid branch-decomposition algorithm](https://doi.org/10.1137/070685920) gives fixed-parameter dependence on $q$ and the optimum width, with an absolute polynomial exponent in the input length. A conventional shift of one in the width does not affect this claim.

More generally let the expression be a polynomial of degree at most $r$ in $m$ sparse inputs on this support. Adjoin the zero exponent if needed, and replace the factor $2^{O(r)}$ by $\binom{m+1+r}{r}^{O(1)}$. Both versions admit the adaptive variant in §5. The coefficient height and extension-field conventions are those of [Compression](Compression.md).

## 2. The coefficient algebra

Use a finite-dimensional graded algebra $E$ over the coefficient field, truncated above grade $r$. In the determinant case take

$$
 E=\bigoplus_{j=0}^r\Lambda^j k^r\otimes\Lambda^j k^r
$$

with exterior multiplication in both factors. The signs cancel, so multiplication commutes. At leaf $a$ use $1+X^a(u_a\otimes v_a)$. The coefficient of the two top volume forms in the product is the determinant by Cauchy–Binet. The dimension is at most $4^r$.

For the general version homogenize the outer polynomial to degree $r$ by adding the constant input one. For a vector $z$ of $m+1$ entries let $V(z)$ have coordinates $z^\gamma$ through total degree $r$. Set

$$
 (A*B)_\gamma=\sum_{\nu\le\gamma}\binom{\gamma}{\nu}A_\nu B_{\gamma-\nu}.
$$

This is associative by the multinomial identities, with $V(z)*V(z')=V(z+z')$. Use $V(c_a X^a)$ for the input coefficient vector $c_a$ at leaf $a$. The output is the linear functional on grade $r$ given by the homogenized outer polynomial. No factorial is inverted.

Each leaf choice of grade $j$ has abstract exponent $j b_a$ and actual exponent $ja$. In any partial product surviving truncation the grade is at most $r$ and each actual coordinate lies in $[0,rd]$. The abstract exponent therefore determines grade and actual exponent by ordinary residue representatives. The coefficient field need not contain roots of unity.

## 3. Profiles on a tree

For a leaf choose a complement $K_A$ of $L_A$ in $U_A$. At children $A,B$ of $C$ one has

$$
 U_C=K_A\oplus K_B\oplus(L_A+L_B),\qquad L_C\subseteq L_A+L_B.
$$

Indeed any cancellation of an $A$ contribution by the other child and the exterior puts that contribution in $L_A$, and likewise for $B$. Choose a complement $J_C$ of $L_C$ in $L_A+L_B$ and put $K_C=K_A\oplus K_B\oplus J_C$. Thus an internal key of the parent has a unique description $(k_A,k_B,j)$ with $j\in J_C$.

Temporarily replace each actual monomial by its abstract exponent, adding exponents in the auxiliary space and collecting coefficients in $E$. For each $k\in K_A$ the profile $P_A(k)$ is the vector indexed by $\lambda\in L_A$ of coefficients at $k+\lambda$. At a parent, convolve two profiles on $L_A+L_B$ using multiplication in $E$ and take the slice $j+L_C$. This gives the exact parent profile for the specified key. The rule is bilinear and $|J_C|\le q^{2w}$. At the root the boundary is zero.

For decision alone retain a basis of actual nonzero profiles at each node. At leaves these are explicit. At each parent form the slices from retained child pairs and keep a basis. Bilinearity proves that their span is the full profile span. At the root different keys of grade $r$ correspond to different actual exponents for the specified columns $b_a=(1,a)$. Hence the output is zero exactly when the top functional kills the retained span.

## 4. Nonvanishing witnesses and cancellation

We give details also for more general auxiliary columns $b_a$ equipped with a linear map $\pi$ sending them to $(1,a)$ modulo $q$. Different root keys can then coincide in actual exponent. For each nonzero entry at boundary $\lambda$ let $e(k,\lambda)$ be its actual exponent, read from $\pi(k+\lambda)$. The entry is homogeneous because the grade is also determined.

Choose a prefix of the actual coordinates and order its exponents lexicographically. At every node group candidate profiles by their first nonzero boundary entry $\lambda_0$ in a fixed ordering. Within each group retain an actual vector basis greedily in decreasing order of the prefix of $e(k,\lambda_0)$. For ties one can refine by the key in lexicographic order or its reverse, using ordered coordinates in the recursively concatenated complements. Record an expression for each candidate in terms of the retained vectors in its group, using only equal or earlier vectors. Candidates are generated once per retained pair and slice, and once per distinct leaf key. The number retained per node is at most $(\dim E)q^{2w}$.

This finds the largest actual prefix among root keys on which the output functional is nonzero, including either desired extreme key in a tie. To see this, choose a global optimizer with the specified refinement. If a constituent profile failed to be retained, choose one lowest in the tree, so it was a candidate. At fixed exterior keys and ancestor slices the root value is linear in this profile. A retained replacement in its expansion must keep the root value nonzero. The change of the true root exponent equals the change at the common anchor $\lambda_0$. They are congruent by $\pi$, and each difference lies in $[-rd,rd]^n$, so $q>2rd$ gives equality. A strict prefix improvement contradicts optimality. In a tie, replacing one key by a preferred key improves the concatenated root key, also impossible.

To recover a point we must sum all terms tied on a prefix. Decorate every nonzero entry by multiplying it by $X^{e(k,\lambda)}$. For a stored expression $P(k)=\sum_i c_i P(k_i)$ the decorated version is exactly

$$
 \widehat P(k)=\sum_i c_i X^{e(k,\lambda_0)-e(k_i,\lambda_0)}\widehat P(k_i).
$$

For any boundary entry $\lambda$ its exponent difference from the anchor is independent of the key wherever both entries are present, by the same centered-residue argument. Thus the formula also respects cancellations at entries that vanish on the left. Decoration commutes with forming parent slices because actual exponents add on every product surviving truncation.

At each leaf sum the decorated profiles over its keys and express the sum by the stored transitions. At each higher node convolve the resulting linear combinations and sum over slices, again passing coefficients along the stored transitions. This computes the sum over all keys: the unique description by child keys and slice prevents any duplication. Each transition contributes a Laurent monomial with lexicographically nonpositive prefix. At the root each surviving basis profile contributes its actual exponent and top scalar. Consequently the sum for the largest prefix is obtained by keeping only zero-prefix transitions and the root terms of that maximal prefix. This is an evaluation algorithm using just the recorded tables at any point with nonzero coordinates.

When the full lexicographic maximum comes from a unique nonzero root key, start at all ones. Descend from the full prefix to the empty prefix. With the suffix fixed, the sum for prefix length $j$ is the part at the highest selected $X_j$ power in the sum for prefix length $j-1$. If the former is nonzero at the current point, try $rd+1$ nonzero values of $X_j$ to keep the latter nonzero. Rebuild the greedy bases for each prefix. The final point witnesses nonvanishing.

All actual profile entries are sums of products of grade at most $r$ on the original leaves, with integer structure constants of parameter-bounded size. Ordinary denominator clearing and determinant bounds give polynomial heights in the stated operation parameters and input lengths for the bases and transition coefficients. In a fully distributed evaluation term each node is used once. A product of common denominators over the nodes, including the fixed point coordinates and inverse powers, clears all these terms. Their logarithmic count is polynomial by the number of choices per node. This bounds rational intermediate bit lengths as well.

## 5. Discovering short relations only as needed

Start instead with independent auxiliary symbols indexed by the support, modulo a subspace $R$ initially zero. Map their classes to $(1,a)$ by $\pi$. At a full-prefix tie between different extreme root keys, backtrack one contribution to each. This is possible by tracing the actual profile convolutions, selecting a nonzero summand of the required grade at each split. The two choices have equal actual sum and total grade $r$. Their difference in leaf multiplicities gives a vector in the kernel of the original column map, nonzero modulo $R$. Adjoin it to $R$ and repeat, recomputing a decomposition for the new quotient. There are at most $s$ enlargements. If all abstract top coefficients vanish, the actual polynomial is zero. A unique maximum gives a witness by §4.

For a determinant every learned relation is a difference of two subset indicators. For a general composition it is a difference of two multisets. In either case the width encountered is at most the rank over $\mathbb Q$ of the corresponding integer short relations, since independence modulo $q$ implies rational independence and the intersection dimension in a quotient of a free space is at most the quotient kernel dimension. The actual width can be far smaller. One may also simply use the original column tree from §1, avoiding adaptive quotients altogether.

For example, take arbitrarily many disjoint blocks of four points, each block a parallelogram with its own tag coordinate equal to one and two private coordinates running over the Boolean square. The short relation rank grows at least linearly in the number of blocks. A tree grouping the blocks has bounded width: across whole blocks the only common contribution before homogenizing is zero, and a cut inside a block adds at most four dimensions. Appending a bounded number of arbitrary coordinates increases the width by at most that number, since projection has kernel of that dimension. This permits growing individual degrees. Conversely, independent auxiliary symbols can avoid the width of the original columns when there are no short collisions.

## 6. Consequences for factorization

Over the rationals use the scaled Jacobian minors of [the section argument](../SparseFactorProfiles/Sections.md) with $r\le4(d+1)+1$. The same support tree suffices for every minor, with zero coefficient vectors allowed. With a supplied tree and $q$ chosen for the maximum order, the bit bound is $(d+1)^{O(d+w)}\operatorname{poly}(n,s,H)$ for coefficient bit bound $H$.

For either field use [the square argument](Squares.md) and choose $q$ for the largest outer degree required there. Keep one leaf per original term even after projecting away one or two distinguished coordinates. Repeated projected exponents cause no difficulty because the input coefficient vectors add in the general composition construction. Projection increases cut width by at most two, and one extra constant leaf costs at most one. This gives deterministic fixed-parameter factorization in $d$ and that width over every fixed prime field as well. In both applications the width or the alternative support assumptions are substantive restrictions.
