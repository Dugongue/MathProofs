# Optimal factor images and the growth law for nilpotent actions

For a finite matrix group $G$ on an $n$-dimensional space $V$ over $\mathbb F_q$, consider
$$
 \mu_G(V)=\min_{\mathcal F}\max_{U\in\operatorname{gr}\mathcal F}
                          |\operatorname{im}(G\to\mathrm{GL}(U))|.
$$
Here $\mathcal F$ ranges over all invariant flags from zero to $V$, and $U$ ranges over their successive quotients. Set the empty maximum to one. This controls the cost of [filtered tensor and subspace operations](../LocalAlgebrasWithoutIndex/README.md). The group may have a large kernel on the combined quotients.

We give a deterministic construction of an optimal flag using only linear algebra and determinant coefficients. We then determine the worst asymptotic growth of this parameter at each fixed nilpotency class, with bounded exponent away from the field characteristic. Our bounds also apply to compressed subquotients of arbitrarily high tensor powers using their actual dimensions.

## 1. An optimal flag without a composition series algorithm

**Theorem 1.** The parameter equals the largest group image order on a simple composition factor of $V$. An optimal flag can be chosen deterministically in time polynomial in $q$ and the explicit input length, from generators of $G$. With fixed coordinates and field ordering the output depends only on the group. This does not require an enumeration of any group image.

*Proof.* Every flag refines to a composition series and image orders cannot increase under taking subquotients. Jordan–Hölder gives the equality. For the construction put $A=\operatorname{span}_{\mathbb F_q}G\subseteq\operatorname{End}(V)$ by closing the span of the identity under generator multiplication. Write $\ell$ for the characteristic. The zero-dimensional case is immediate.

**Radical extraction.** We use a refinement of the left ideal test in [canonical minimal complexes](../MinimalComplexDiagrams/README.md). Start with the left ideal $L=A$. At any stage take a basis of $L$ and the polynomials
$$
       \det(1+t x\mid V)
$$
on its basis members. If all are constant, stop. Otherwise take the smallest positive exponent $a$ with a nonzero coefficient anywhere on this list, and put
$$
 f(x)=[t^a]\det(1+t x\mid V).
$$
Replace $L$ by the solutions inside $L$ of $f(yx)=0$ for all $y$ in a basis of $A$.

Here is why these are linear conditions after inverse Frobenius, and why the process ends exactly at the radical. Extend to an algebraic closure and write $\bar A,\bar L,\bar V$ for the extensions. The semisimple quotient of $\bar A$ is a product of matrix algebras. Let $m_j$ be the multiplicity in $\bar V$ of the natural simple module from component $j$. Each $m_j$ is positive since the ideal killing every composition factor acts strictly along a composition series, hence is nilpotent by faithfulness. By triangularity
$$
 \det(1+t x\mid\bar V)=\prod_j\det(1+t x_j)^{m_j}.
$$
Call a component active when the projection of $\bar L$ there is nonzero. The image of $\bar L$ is the product of its projections, by multiplication with the central idempotents. A nonzero left ideal of a matrix algebra contains a matrix of nonzero trace by left multiplication with a matrix unit.

If any component is active put $h=\min_{\text{active }j}v_\ell(m_j)$. By Frobenius the first possible positive coefficient has degree $\ell^h$, and it equals
$$
 \sum_{\substack{\text{active }j\\ v_\ell(m_j)=h}}
       (m_j/\ell^h)\operatorname{tr}(x_j)^{\ell^h}.
$$
This is nonzero as a function on $\bar L$ by independent choice of the components. It is additive and scales by the $\ell^h$ power, so it is nonzero on some member of the extended basis. Thus $a=\ell^h$ is detected by the stated procedure. All earlier positive coefficients vanish on the entire ideal. If there is no active component all the polynomials are constant.

Taking inverse Frobenius on the ground field turns $f(yx)$ into a linear form in $x$ for fixed $y$, and likewise in $y$ for fixed $x$. Their common kernel tests all $y\in A$ and is a left ideal, properly smaller since $y=1$ detects a nonzero value. Every step retains $\operatorname{rad} A$ because multiplying any radical element by $y$ gives a nilpotent. At termination the extended left ideal is inside $\operatorname{rad}\bar A$. For $x$ in the final ideal and any $y\in A$, the element $yx$ is nilpotent and $1-yx$ is invertible already in $A$ by a finite geometric sum. The radical criterion proves equality. There are at most $\dim A$ strict steps. Polynomial determinants in one variable of degree at most $n$ have deterministic polynomial cost, for example by fraction-free elimination.

**Isotypic refinement.** Write $J=\operatorname{rad} A$ and $D=A/J$. Refine the $J^iV$ flag as follows. Compute the center of $D$ by linear equations and in it the subspace $z^q=z$ by the linear Frobenius map over $\mathbb F_q$. By Artin–Wedderburn the center is a product of finite field extensions, so this subspace is a copy of $\mathbb F_q$ in each component with independent values. On each $J^iV/J^{i+1}V$ split into simultaneous eigenspaces for a reduced basis of that subspace. They are exactly the nonzero isotypic components. The common eigenvalues distinguish different simple algebra factors, and each simple algebra has only one simple module up to equivalence.

Each isotypic component is a direct sum of isomorphic simple modules and has the same image order as one copy. This gives the optimal flag by ordering the summands by their eigenvalue lists and lifting the flag of partial sums. Use reduced bases at every step to make all choices deterministic from the subspaces. The construction uses polynomially many subspaces and tests at most $q$ eigenvalues per split. $\square$

A useful consequence is that a bound proved for absolutely irreducible images suffices. Indeed, on a simple module over the ground field the span of the group image is a simple algebra. After extending the module to an algebraic closure take any nonzero simple constituent. The original simple algebra still acts faithfully on that constituent, since its annihilator is a proper two-sided ideal. Thus the group image order is unchanged and the dimension cannot increase.

## 2. A bound for nilpotent irreducible images

For $t\ge1$ put $m_t=\lfloor\log_2 t\rfloor$ and $P_j(m)=1+m+\cdots+m^j$ for $j\ge0$, with $P_{-1}=0$.

**Theorem 2.** Let $G$ be a finite group with $\gamma_{c+1}(G)$ an $\ell$-group for some $c\ge1$, where $\gamma_1(G)=G$ and $\gamma_{i+1}(G)=[\gamma_i(G),G]$. Suppose the prime-to-$\ell$ part of every element order divides $e$. On every $n$-dimensional representation in characteristic $\ell$, $n\ge1$, one has
$$
 \mu_G(V)\le e^{P_{c-1}(m_n)}\,n^{P_{c-2}(m_n)} .
$$
For finite ground fields Theorem 1 constructs the flag. For $c=1$ this is $e$. For $c=2$ one can sharpen the bound to $e n^2$.

*Proof.* It suffices to bound the order of a faithful absolutely irreducible image over an algebraic closure. For the passage from simple modules over other fields the simple-algebra argument above is the same. A normal $\ell$-subgroup acts trivially on any simple module in characteristic $\ell$. For example a central element of order $\ell$ in the subgroup has a nonzero fixed space, stable under that subgroup. Induction on its order gives nonzero subgroup-fixed vectors, and normality gives the whole simple module. Thus $\gamma_{c+1}$ dies, and the resulting finite nilpotent image has trivial Sylow $\ell$-subgroup since it too is normal. Denote this image by $D$. It has class at most $c$ and exponent dividing $e$.

Choose a maximal abelian normal subgroup $A$ of $D$. It equals its centralizer. Indeed if $C_D(A)/A$ were a nontrivial normal subgroup of $D/A$, it would meet the center nontrivially by nilpotence, as is seen by taking successive commutators with the whole group until the last nonzero one. Lifting a central coset from this intersection would enlarge $A$ to an abelian normal subgroup.

Split the representation into weight spaces for $A$. The weights form a single orbit $\Omega$ by irreducibility, of size $t\le n$. They separate elements of $A$ by faithfulness. Thus the kernel of the action on $\Omega$ centralizes $A$ and equals $A$. Write $H=D/A$. Its permutation action is faithful transitive and its nilpotency class is at most $c-1$ since $A$ contains the center of $D$.

There exists a transitive subgroup $L\le H$ generated by $m\le m_t$ elements. Take an inclusion-minimal transitive subgroup $L$, with a point stabilizer $B$. Every maximal proper subgroup $U$ of $L$ is normal by finite nilpotence. For completeness, a proper subgroup in a nilpotent group is properly contained in its normalizer, by taking the first term of the upper central series not contained in the subgroup. Hence a maximal subgroup is normal. If $B$ were not contained in $U$ we would have $UB=L$ and $U$ transitive. Therefore $B$ lies in the intersection of the maximal subgroups. Starting with $B$, adjoining at most $\lfloor\log_2 [L:B]\rfloor$ elements generates $L$ together with $B$, by doubling. The adjoined elements already generate $L$ since otherwise a maximal subgroup would contain them and $B$.

Write $g_1,\ldots,g_m$ for these permutation generators. For each $j\ge1$ an element $h\in\gamma_j(H)$ is determined by its value at one fixed point and its commutators with all $g_i$. Indeed equal conjugates $h g_i h^{-1}$ and equal values at the point imply equality on the full $L$-orbit. Consequently
$$
 |\gamma_j(H)|\le t\,|\gamma_{j+1}(H)|^m,
 \qquad |H|\le t^{P_{c-2}(m)} .
$$
For $c=1$ the permutation group is trivial.

To bound $A$, use additive notation on its character group. All products of $c$ operators $g_i-1$ vanish on this character group. In fact the corresponding iterated differences on $A$ itself are iterated commutators with lifts of the permutations, starting in $A\subseteq D$ and ending in $\gamma_{c+1}(D)=1$. Duality reverses the products and takes inverse permutations, for which the same statement holds. Starting from one weight, products of fewer than $c$ differences on it therefore generate a subgroup containing every weight, by expanding the generators as $1+(g_i-1)$. Positive words suffice since the group is finite. There are at most $P_{c-1}(m)$ such products including the identity. Since the weights separate $A$, evaluation on the resulting characters embeds $A$ in a product of at most that many groups of $e$th roots of unity. This gives the desired bound after multiplying by $|H|$.

When $c=2$ the commutators are central and hence scalar by absolute irreducibility. Distinct cosets of the center give distinct simultaneous conjugation weights in the endomorphism space, so there are at most $n^2$ of them. The center itself has order at most $e$. This proves the sharper claim, as in [commutator image flags](../CommutatorImageFlags/README.md). $\square$


## 3. Sharp growth at every fixed class

**Theorem 3.** For each fixed $c\ge2$ and prime $p>c$ there are representations over one fixed finite field of characteristic different from $p$, of dimensions $n=p^r$ for every $r\ge1$, with class exactly $c$, exponent $p$ and
$$
 \mu_G(V)=p^{r+\binom{r+c-1}{c-1}}.
$$
Thus for fixed class and bounded exponent the order of growth of $\log\mu$ in the worst case is $(\log n)^{c-1}$, up to constant factors for suitable fixed exponent and field.

*Proof.* Fix a field containing a primitive $p$th root $\zeta$, for example $\mathbb F_{2^{p-1}}$. Index a basis by the points of $\mathbb F_p^r$. Generate the group by their regular translations and all diagonal actions
$$
 D_f e_x=\zeta^{f(x)}e_x
$$
where $f$ is a polynomial of total degree at most $c-1$. Translation preserves this polynomial space. Since every individual degree is below $p$, evaluation is injective by repeated univariate interpolation. Thus the diagonal group has rank $\binom{r+c-1}{c-1}$ over $\mathbb F_p$ and intersects the translations trivially. The representation is absolutely irreducible because the diagonal weights are distinct by linear polynomials, and translations act transitively. Its entire order is necessary on any flag.

Commuting with a translation takes a finite difference and lowers polynomial degree by at least one. The diagonal and translation subgroups are abelian, so $\gamma_j$ for $j\ge2$ consists of diagonals of degree at most $c-j$. The $(c-1)$st difference of $x_1^{c-1}$ in the first coordinate is a nonzero constant, giving class exactly $c$. The $p$th power of a diagonal times a translation by $v$ has diagonal exponents
$$
 \sum_{a\in\mathbb F_p} f(x+a v)=0,
$$
since the summand has degree at most $c-1<p-1$ in $a$ and each such power sums to zero in $\mathbb F_p$. Thus the exponent is $p$. Combining this order with Theorem 2 proves sharp growth. $\square$

## 4. Consequences for compressed actions

Suppose a succession of steps restricts the current group to a subgroup and obtains new spaces as subquotients of direct sums, duals and tensor products of previous spaces. Require each step to give explicit matrices on the new spaces, and let $N$ bound their total written size, including the initial faithful representation and the descriptions of the steps. If the original group satisfies Theorem 2, **every subgroup and every image** satisfies its hypotheses with the same $c,e$. In particular one can rebuild optimal flags on each new space in polynomial time in $qN$ without choosing flags on full formal tensor powers.

As a concrete application take the shallow quotient problem of [commutator image flags, Theorem 3](../CommutatorImageFlags/README.md), with a split basic algebra, a canonical quotient by $J^k$ for $k\ge2$, and the simultaneous group on vertices and arrows obtained from that quotient. Suppose this simultaneous group satisfies Theorem 2. Write $T_0$ for quotient preparation cost, $n$ for the algebra dimension and $M$ for the bound in Theorem 2 with that $n$. Then canonical multiplication, witnesses and generators of the full automorphism group cost
$$
 T_0+(qNM)^{O(1)}.
$$
Indeed apply Theorem 1 initially on vertices and arrows. At each stage normalize the kernel of the product from the preceding radical layer tensored with the arrow layer onto the next radical layer. The action on the new based quotient is forced under the residual group. Rebuild its flag by Theorem 1 with factor order at most $M$. This flag depends only on the current group image in the normalized coordinates, so differences between generating lists are immaterial. The next kernel uses a tensor flag with bound $M^2$. Finally adjoin all strictly power-raising endpoint corrections to the diagonal group and normalize the multiplication using factor bound $M^3$ as in the cited argument. Hence for bounded exponent the additional cost is polynomial for class two and quasipolynomial for every larger fixed class.

Theorem 3 lower-bounds the best possible **flag image parameter**. It gives no comparable lower bound on the running time of canonization by other means.
