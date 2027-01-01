# Which field extensions make two tensors isomorphic?

Let $k=\mathbb F_q$ be fixed. The arrays have entries in $k$, while their change-of-basis matrices may have entries in **any** extension field $K/k$. Define

$$
D_k(K)=\{d\ge 1:\ \mathbb F_{q^d}\text{ embeds in }K\text{ over }k\}.
$$

Consider three independent general linear groups in ordered slots, three independent special linear groups, or on symmetric trilinear forms one simultaneous general or special linear substitution. Symmetric refers to the three arguments, including in characteristics two and three.

**Theorem 1.** For each input pair one can compute a unique finite antichain $D$ of positive integers under divisibility such that, for every $K/k$,

$$
\text{the pair is equivalent over }K
\quad\Longleftrightarrow\quad D\cap D_k(K)\ne\varnothing .
$$

Conversely every such antichain occurs. One can realize it by the **same pair** for all four comparisons. The two arrays can be symmetric concise cubes that stay indecomposable over the algebraic closure. For nonempty $D$ they are in the same geometric orbit even under simultaneous special linear substitution.

Thus for $K=\mathbb F_{q^t}$ the possible sets of successful degrees $t$ are exactly the finite unions of sets of multiples. One can have equivalence over the quadratic and cubic extensions, and failure over every degree coprime to six. There is no requirement that $K$ be perfect or algebraic. Only its algebraic constants affect the answer.

The proof extends the single-prime test in [Algebraic fields](../TensorFieldDegrees/Algebraic.md). Related work on coprime extension degrees for curves appears in [Goldstein, Guralnick, Howe and Zieve](https://arxiv.org/abs/0801.4614). The translations here are computable with no polynomial time bound asserted.

## Necessity and an effective list

Use the affine variety $X$ of transporters, with the equations for the action, variables for inverse matrices and determinant-one equations when needed. Over $\bar k$ a nonempty $X$ is a translate of the stabilizer of the target. Its connected components are translates of the identity component of that stabilizer, working throughout on reduced geometric sets. Indeed, translation by an element in any given group component takes the component of the identity onto it. Let $\sigma$ be $q$-power Frobenius.

Take a component with Frobenius orbit of length $c$. This component is defined over $k_c=\mathbb F_{q^c}$, for instance by invariance of the unique reduced Gröbner basis of its ideal for a fixed term order. The reduced identity component of the stabilizer descends to $k$ by the same argument. It is a connected algebraic group acting transitively on the geometric points of the chosen component. Reduction causes no problem here since the base fields are perfect. By [Lang's theorem, in Conrad, Theorem A.1.1](https://math.stanford.edu/~conrad/249BW16Page/handouts/AMSalggroups2.pdf#page=137) this component has a $k_c$-point. No further enlargement of the degree is needed, even for finite $K$.

Conversely take a $K$-point and work in an algebraic closure of $K$ containing $\bar k$. The point belongs to exactly one of the extended pieces in this finite disjoint closed partition. All partition and permutation identities remain true after extension, by polynomial ideal membership up to radical. Take a common finite Galois field of definition $E/k$ for all the pieces. The image of $\operatorname{Gal}(KE/K)$ on $E$ has fixed field $E\cap K$, since $KE/K$ is Galois. It fixes the piece containing the point. For a piece of period $c$ its stabilizer in $\operatorname{Gal}(E/k)$ has fixed field $k_c$. Thus $k_c\subseteq E\cap K$.

This gives an effective procedure avoiding any assumed decomposition algorithm. Enumerate finite lists of closed subsets defined over finite extensions, with a proposed Frobenius permutation. Check that they are nonempty, disjoint and cover exactly $X$ geometrically, and that Frobenius acts as proposed. Allow the empty list for empty $X$. These finite checks are effective by the Nullstellensatz, introducing an inverse variable for an inequation. For each cycle of length $c$, require a point over $k_c$ on a representative piece, which can be checked by finite enumeration. The true components pass by Lang's theorem. Any passing partition gives the correct answer by the preceding Galois argument and the required points.

Remove repetitions and multiples of smaller listed degrees. The remaining degrees are uniquely determined as the divisibility-minimal successful finite extension degrees. This proof works unchanged for any algebraic group action over $k$ with effective affine transporter equations and the same torsor description.

## Realizing a disjunction

Write $[a]$ for a cycle of length $a$. Take disjoint union as addition and Cartesian product with simultaneous permutation as multiplication. Allow formal differences, as in the [cyclic Burnside ring of Dress and Siebeneicher](https://www.math.uni-bielefeld.de/~sieben/lothar/burnside_ring_of_cyclic_group.pdf). The number of fixed points of the $t$-th power is additive and multiplicative. For a nonempty list $d_1,\ldots,d_r$ form

$$
Z=\prod_{i=1}^r(d_i[1]-[d_i])=P-Q .
$$

Expanding by parity gives two actual permutations on sets of the same size $2^{r-1}\prod_i d_i$. The difference in their counts of fixed points of the $t$-th power is

$$
\prod_{i=1}^r \left(d_i-d_i\mathbf 1_{d_i\mid t}\right).
$$

If some $d_i$ divides $t$, this difference vanishes at every multiple of $t$. Thus $P^t$ and $Q^t$ have identical cycle counts, since the fixed counts of all powers recover the number of cycles of length $j$ successively from the formula $\sum_{a\mid j} a\,m_a$. Otherwise even their fixed point counts differ.

For a permutation $P$ let $E_P$ be the product of one copy of $k_a$ per $a$-cycle. Over $k_t$ each such factor becomes $\gcd(a,t)$ copies of the field of degree $a/\gcd(a,t)$ over $k_t$. This follows by factoring the separable defining polynomial into orbits of $q^t$-power Frobenius on its roots. The factors are intrinsic by the primitive idempotents. Consequently $E_P$ and $E_Q$ become isomorphic over $k_t$ exactly at the required degrees.

On $V=E_P$ take $T_P(x,y,z)=\operatorname{Tr}_{E_P/k}(xyz)$. The trace pairing is nonsingular, as is seen after splitting the product into copies of the algebraic closure. Since $E_P$ has a unit, $T_P$ is concise, meaning it has zero kernel in each argument.

We will use an elementary observation twice. For a commutative associative unital algebra $R$ with nonsingular pairing $(x,y)\mapsto\lambda(xy)$, the tensor $\lambda(xyz)$ is the multiplication map followed by an invertible identification with its dual. Independent equivalence of two such tensors yields bijections $f,g,h$ with $h(xy)=f(x)g(y)$. Both $f(1)$ and $g(1)$ are units by surjectivity of $h$. Hence $h(x)h(y)=h(1)h(xy)$ and $h/h(1)$ is a unital algebra isomorphism. This applies also to an equivalence up to a nonzero scalar. In the trace case, conversely, every algebra isomorphism preserves the trace by conjugacy of the multiplication operators.

## Making the tensors absolutely indecomposable

For each $T=T_P$ construct a commutative graded algebra

$$
R_T=k\oplus V\oplus V^*\oplus ks,\qquad
vw=T(v,w,-),\qquad v\phi=\phi(v)s .
$$

The first summand contains the unit and products of degree greater than three vanish. Associativity in positive degrees reduces to the symmetry of $T$. This is a socle-degree-three Gorenstein construction. For related characteristic-zero theory see [Elias and Rossi](https://arxiv.org/abs/0911.3565). We use trilinear forms directly, so no polarization denominators arise.

Over any extension the positive-degree ideal $\mathfrak m$ is nilpotent with field quotient. It is the unique maximal ideal. Conciseness implies that the products of vectors span $V^*$ by duality. Hence $\mathfrak m^2=V^*\oplus ks$, $\mathfrak m^3=ks$, and the triple product on $\mathfrak m/\mathfrak m^2$ with values in $\mathfrak m^3$ recovers $T$ up to scale. Let $\lambda$ select the coefficient of $s$. The pairing $\lambda(xy)$ is nonsingular since it pairs complementary degrees perfectly. Use the cube

$$
S_T(x,y,z)=\lambda(xyz).
$$

It is symmetric and concise. Independent general linear equivalence recovers an algebra isomorphism of the $R_T$ by the observation above, hence equivalence of the $T$ up to scalar, and thus an isomorphism of the original étale algebras. Conversely a trace-preserving algebra isomorphism $U$ lifts to

$$
1\oplus U\oplus(U^{-1})^{\mathsf T}\oplus 1 .
$$

This is a graded algebra isomorphism preserving $\lambda$ and has determinant one. It works in all three slots simultaneously.

A direct sum decomposition into two nonzero tensors gives projection operators $A,B,C$ in the three arguments satisfying $S_T(Ax,y,z)=S_T(x,By,z)=S_T(x,y,Cz)$. Nonsingularity implies $(Ax)y=x(By)$, so setting arguments equal to the unit shows that $A,B$ are multiplication by the same element. The same holds for $C$. The element is idempotent and a local algebra has only the two trivial idempotents. This rules out such a decomposition over every extension.

For an empty list choose $N\ge2$, take a split $V=k^N$ in this construction, and compare its cube with the analogous top-coefficient cube of $k[u]/(u^{2N+2})$. Both algebras are local with nonsingular pairings. Their radical nilpotency indices are four and $2N+2$, so there is no geometric equivalence. For a list containing one, simply use two identical split constructions. This completes Theorem 1 by its necessity part, since equality at all finite extensions determines the answer at every extension.

## A sharp size bound within the étale construction

**Proposition.** If $d_i=p_i^{e_i}$ are positive powers of distinct primes and $r\ge1$, then the minimum common dimension of a pair of finite étale algebras realizing these successful degrees by algebra isomorphism is exactly

$$
2^{r-1}\prod_i d_i .
$$

This also gives the minimum side in the ordinary general linear comparison of their unlifted trace tensors. We make no claim of minimality among arbitrary tensors.

The construction gives the upper bound. For the lower bound let $P,Q$ be the two permutations of geometric factors. Put $b=\prod_i p_i^{e_i-1}$ and $L=\prod_i p_i$. In the signed cycle difference of $P^b,Q^b$ write $a_j$ for the coefficient at length $j$. This vector is nonzero because no $d_i$ divides $b$. For every prime $p\mid L$, taking the $p$-th power kills this difference. A cycle of length divisible by $p$ breaks into $p$ cycles of length divided by $p$, while any other cycle retains its length. Therefore

$$
a_{p^2u}=0\quad(u\ge1),\qquad a_u=-p a_{pu}\quad(p\nmid u).
$$

There is some $u$ coprime to $L$ with $a_{Lu}\ne0$. Indeed the identities give, for each $v\mid L$,

$$
a_{vu}=(-1)^{\omega(L/v)}(L/v)a_{Lu},
$$

where $\omega$ counts distinct prime factors. Every original cycle giving length $Lu$ after taking the $b$-th power splits into exactly $b$ cycles. To see this, for each $p_i$ the resulting length still has a factor $p_i$, so the original length contained the entire $p_i$-part of $b$. Hence $b$ divides $a_{Lu}$. There are $2^{r-1}$ positive coefficients in this block and each contributes $Lu|a_{Lu}|$ points. The common size is at least $2^{r-1}Lb$, as asserted.

## Uniform computable permutations

**Corollary.** There is a single computable permutation of finite binary strings converting ordinary general linear TI into special linear TI on $k$-arrays **simultaneously for all extension fields** $K/k$. The same holds between any two of the four comparisons, with the usual explicit encodings and malformed inputs counted as negative.

Indeed, compute the antichain and realize it in the target comparison. The realization can be made injective and strictly length increasing. One can add arbitrarily many common fixed points to $P,Q$ before the local algebra construction since the extra cycles cancel in every signed cycle difference. In the empty and always-true cases choose $N$ freely as above. Encode the source string by a positive integer $a$ injectively, then choose the dimension $N$ of the intermediate étale algebra large enough and with exact two-adic valuation $a$. The output side $2N+2$ recovers $a$. All outputs are symmetric concise and absolutely indecomposable.

Make such maps in both directions and draw their arrows between two copies of the strings. Every vertex has one outgoing edge and at most one incoming edge, with a computable predecessor test by finite search on shorter strings. Every backward chain terminates. Pair successive vertices along each resulting ray starting at its initial vertex. This is the desired computable bijection with computable inverse, since each edge preserves the answer for every $K$. The proof gives no feasible running time guarantee.
