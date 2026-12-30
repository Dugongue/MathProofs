# A one-entry tensor pencil with an arbitrary arithmetic rank spectrum

All tensors here have three modes. Rank is ordinary tensor rank over the indicated field. A degeneration over a field means a family over its rational function field in a new parameter with the specified limit at zero.

**Theorem 1.** Fix $D\ge2$. Let $\mathcal S$ be any computably enumerable set of number fields of degree at most $D$, invariant under isomorphism and upward closed for embeddings within this range. There exist a rational array $T_0$, a single coordinate tensor $E$, and an integer $r$ such that $T(t)=T_0+tE$ satisfies all of the following.

1. Its first flattening has rank $r$, the full first dimension. All but one of the slices are constant rank-one matrices. Its border rank is $r$ even using a degeneration over $\mathbb Q(t)$.
2. For every number field $L$ of degree at most $D$,
$$
 R_{L(t)}(T)=r+\mathbf 1_{L\notin\mathcal S}.
$$
3. For **every** number field $L$, the rank is $r$ over every completion of $L(t)$ and over $L_v(t)$ for every place $v$ of $L$. For every algebraic number $a$, the rank of $T(a)$ is $r$ already over $\mathbb Q(a)$.
4. Over any extension $F$ of $\mathbb Q(t)$, the asymptotic rank is $r$. Equality $R_F(T^{\otimes m})=r^m$ at even one positive power is equivalent to $R_F(T)=r$. Here powers group corresponding modes.

Conversely the rank-$r$ locus among the indicated fields for any such pencil is computably enumerable and upward closed, by enumeration of rational-function decompositions and extension of scalars. Thus the classification is exact.

In particular a single fixed pencil can have a complete computably enumerable minimum-rank problem with only the quadratic constant field as input. Every algebraic specialization and every local test above gives the lower rank, regardless of the answer. We give a degree obstruction for exact optimal decompositions below.

## 1. An affine construction with a rank-one boundary basis

For general existential universality see [Schaefer and Štefankovič](https://arxiv.org/abs/1612.04338). The use of product charts is motivated by Alter's [incidence constructions](https://hexagonmath.org/2612.12331v3) and [Theorem 3 on optimizer geometry](https://hexagonmath.org/2612.12537v1). The next argument is independent of their approximation results.

Consider any finite system of polynomial equations with rational coefficients and a parameter $t$. Using variables for intermediate operations, including a variable equated to $t$, write it as quadratic equations, with $t$ occurring only once as a constant term. Copy the unknowns to both sides of a product and impose equality of copies. Homogenizing separately with coordinates $x_0,y_0$ gives bilinear equations
$$
                    f_i(x,y)=0,\qquad 1\le i\le m
$$
on the chart $x_0=y_0=1$. In one equation the coefficient of $x_0y_0$ is $-t$ and all other coefficients throughout are rational constants. Solutions recover original witnesses by coordinate projection. Finite disjunctions are allowed before this conversion, using idempotent selectors.

Add rows $a_i,c_i$ and columns $b_i,d_i$. Let $U$ be the space of matrices cut out by the following linear forms, written on products of extended vectors,
$$
             a_i y_0=0,\qquad x_0 d_i=0,\qquad
             f_i(x,y)+a_i b_i+c_i d_i=0 .
$$
Thus on the chart the last two products vanish. Put $H=U\cap\{M_{00}=0\}$, independent of $t$.

**Claim.** $H$ has a basis of rational rank-one matrices. Write $E_{jk}$ for a matrix unit. All units involving a new index are in $H$ except those at the four types of positions $a_i0,0d_i,a_ib_i,c_id_i$.

The differences $E_{a_ib_i}-E_{c_id_i}$ are spanned modulo the allowed units by $(e_{a_i}+e_{c_i})(e_{b_i}-e_{d_i})^t$, which belong to $H$. For each original position $(j,k)\ne(0,0)$ extend $x=e_j,y=e_k$ as follows.

* If $k\ne0$, set $a_i=1,b_i=-f_i(e_j,e_k)$ and $c_i=d_i=0$.
* Otherwise $j\ne0$. Set $c_i=1,d_i=-f_i(e_j,e_k)$ and $a_i=b_i=0$.

These products belong to $H$ and project to all required original units. The kernel of this projection is exactly the span of the allowed units and the differences above. This proves the claim.

Write $g_i=-f_i(e_0,e_0)$ and set
$$
               P=E_{00}+\sum_i g_i E_{a_i b_i}.
$$
Take as slices a rank-one basis of $H$ and $P$. They span $U$ and are independent for every parameter value. Put $r=1+\dim H$. Tensor rank equals the minimum size of a rank-one spanning list for the slice space, since the coefficients expressing each slice supply the first factors. Thus rank $r$ is equivalent to a rank-one matrix in $U$ outside $H$, exactly feasibility by normalizing the two factors and conversely by setting the new variables to zero.

For nonzero $z$, the product
$$
  (e_0+z\sum_i e_{a_i})(e_0+z^{-1}\sum_i g_i e_{b_i})^t
$$
equals $P+z\sum_i E_{a_i0}$ modulo $H$. Changing the final slice to this latter sum with $P$ gives rank $r$, and changing it back costs at most one rank. This proves the two-level assertion and supplies a linear degeneration with only a simple pole in the spanning formula.

The $m$-fold power of this changed tensor has polynomial degree at most $m$ in $z$. Interpolation at $m+1$ nonzero values yields rank at most $(m+1)r^m$, while flattening gives $r^m$ as a lower bound. If equality with the lower bound holds, $U^{\otimes m}$ is spanned by rank-one matrices. Apply independent row and column coordinate evaluations in the last $m-1$ positions, chosen to read entry $00$ in each. The image is $U$ since $P_{00}=1$, and products go to products or zero. This proves assertion 4.

## 2. Making every algebraic specialization soluble

Use [Yangcheng Li, Sections over Constant Field Extensions and Local Solubility, Corollary 6.1](https://hexagonmath.org/pdf/2612.12118v1#page=13) as a preprint input. It supplies a projective $Y/\mathbb Q(t)$ with the prescribed $L(t)$-point spectrum and all the local points of assertion 3. Use a finite system for its points by clearing denominators and taking the disjunction of affine charts. We need no guarantees about bad fibres of these equations.

Choose a central division algebra $B/\mathbb Q$ of odd prime degree $p>D$, for instance with invariants $1/p,-1/p$ at two finite primes and zero elsewhere by the Brauer–Hasse–Noether theorem. Add the alternative
$$
                           \operatorname{Nrd}_B(w)=t .
$$
For every algebraic $a$, this alternative is soluble at $t=a$ over $\mathbb Q(a)$. Zero is immediate and the Hasse–Schilling–Maass norm theorem gives every nonzero scalar because the odd degree precludes real ramification.

For $[L: \mathbb Q]\le D$ the algebra remains division by the index divisibility law and primality. A nonzero rational-function vector $w$ has a least coordinate order $h$ at $t=0$. The leading vector after division by $t^h$ has nonzero norm over $L$, so the norm has order $ph$, never one. Thus the alternative does not affect the desired spectrum. Section 1 now proves Theorem 1.

There are two useful refinements.

* We can require the rank $r$ decomposition to lift over $\mathbb Q(a)[[z]]$ at **every** algebraic parameter $t=a+z$. Add also the alternative $\operatorname{Nrd}_B(w)=t-1$, excluded by the same valuation argument at 1. At least one right side is nonzero at $a$. Multiply a constant solution for that right side by the formal $p$-th root of its ratio to the constant term, with root congruent to one. The chart construction uses no divisions by nonunits. Indeed the boundary basis extends over the power series ring, so replacing $P$ by a normalized product with entry $00$ equal to one is an invertible basis change. This gives length $r$ even modulo every power of $z$, minimal by reduction.
* Use the [index-one construction](Sections38.md) with $b=1$ in place of Li's input, making the same Weil restriction from $\mathbb Q(C)$ to $\mathbb Q(t)$ as in his Corollary 6.1. Take $B=\Delta$. Now the **full** number-field spectrum for rank $r$ is precisely the disjunction in (1) of that construction. Indeed each norm alternative is impossible whenever $\Delta_L$ is division and otherwise redundant. Consequently two coprime degrees of constant extension always suffice separately to attain rank $r$, even if rank $r$ fails over the ground field. For the Weil restriction, tensoring $\mathbb Q(C)$ over $\mathbb Q(t)$ with $L(t)$ gives $L(C)$ by geometric integrality and finiteness. At completions it gives the corresponding product of completed fields, and similarly for completed constants one obtains $L_v(C)$.

## 3. No computable degree bound for optimal lists

In the quadratic case choose Li's Theorem 1.1 example from Corollary 6.2 and apply the same Weil restriction. Use the height of a rational function in $L(t)$ given by the larger degree of reduced numerator and denominator, with zero of height zero.

**Theorem 2.** There is no total computable function of $|d|$ bounding the least possible maximum coordinate height in rank-$r$ lists over $\mathbb Q(\sqrt d)(t)$ on the successful positive squarefree-radicand instances of this pencil. This remains true if one may choose an arbitrary positive power and exhibit a list at its flattening bound, with no charge for the power. In contrast a list of length $r+1$ for the pencil has uniformly bounded height everywhere.

Indeed, given any such optimal power list with heights at most $H$, the projection in §1 yields rank-one matrices spanning $U$. Some matrix has nonzero entry $00$. Both its factors are coordinate subvectors of the original factors. Normalizing each by its initial coordinate yields chart variables of height at most $2H$. The norm alternatives are impossible, so the original point of $Y$ is recovered. We use the restriction of scalars of the projective variety with the evaluation morphism to the generic fibre of Li's family after extending to $\mathbb Q(C)$. This yields a section by properness.

For clarity, choose a fixed projective embedding of the total space of Li's morphism to $C$. In finitely many charts the evaluation followed by this embedding is given by tuples of polynomials in the point coordinates with fixed coefficients in $\mathbb Q(C)$, by clearing denominators locally and quasi-compactness. Each input coordinate pulls back to a function on $C_L$ with pole degree at most $2H\deg(t)$. Bounding poles of products by addition and using a common pole divisor for the finitely many outputs gives a bound $c(H+1)$ on the degree of the section in this embedding, with fixed integer $c$. Common zeros can only decrease it. This contradicts Li's Corollary 6.2 for any proposed computable bound, using its set of positive primes. The longer list follows from §1 at $z=1$ and uses only fixed polynomials.

## 4. More than two ranks

For a fixed finite range $0,\ldots,k$, every integer function $h$ on the bounded-degree fields with c.e. upward-closed sublevel sets is realized as the rank minus first flattening rank of a direct sum of pencils.
 Use Theorem 1 for $h\le j$ for $0\le j<k$. The first flattening ranks add. The ordinary ranks add by [Buczyński, Postinghel and Rupniewski, Theorem 4.17](https://arxiv.org/pdf/1902.06582#page=14), applied one summand at a time. Indeed one can restrict each summand to its minimal supporting spaces by projection without changing rank. It is then concise, with rank at most its first dimension plus one. This proves the assertion since precisely $h$ tests fail. The local and specialization properties persist, with the sum of the lower ranks. This last construction allows several varying entries.

Finally, the [sparse matroid theorem](Fields38.md) gives a version without even one varying tensor entry. Write representability by vanishing of the dependent minors and invertibility of the basis minors of the labelled three-row representation matrix, using inverse variables. Apply §1 without a parameter. The resulting **constant rational tensor** has the prescribed two ranks over $L(C)$, has the lower rank over the local fields in that theorem and has the higher rank over every number field of degree at most $D$. No claim of this kind over the purely transcendental $L(t)$ for constant tensors is possible, since one can specialize a decomposition away from finitely many poles in the infinite field $L$.

## 5. Two entries and comparison over all number fields

**Theorem 3.** There is a fixed rational three-way array with just two designated entries replaced by $s,t$ such that, for integer inputs $s_1,s_2$, inclusion and equality of the sets
$$
       \{ L\text{ a number field} : R_{L(t)}(T(s_i,t))=r\}
$$
are both $\Pi^0_2$-complete. The same holds with just quadratic fields. The hardness examples all satisfy the local, specialization and power conclusions above.

Use the fixed family in the final section of [the index-one construction](Sections38.md). Write the point equations of its Weil restriction with the parameter $s$ as an unknown pinned to its input, exactly as for $t$. Clearing denominators uses finitely many affine charts with inverse variables for required open conditions. In §1 only the slice $P$ changes, in two distinct entries, since the two pinning equations use separate slack pairs. Its boundary basis remains fixed. Add the two norm alternatives of §2 before conversion, with $B=\Delta$. Thus for the valid integer parameters the spectra agree exactly with those in the cited comparison proof. That proof gives the hardness. Even at excluded parameters the flattening has rank $r$ and exact length-$r$ lists can be enumerated uniformly, giving the universal-existential upper bound on all inputs.

In particular, using singleton lists of distinct quadratic fields gives infinitely many pencils in this format incomparable under tensor restriction over $\mathbb Q(t)$ at **each** common positive power, even after tensoring both powers with any common nonzero tensor of rank equal to its first flattening rank. Indeed over a separating field the lower-rank side attains the product flattening bound. The other side cannot attain it, since a rank-one spanning basis of the product slice space would project to rank-one generators for the original space by evaluating the auxiliary modes at entries nonzero on suitable slices. Rank cannot increase under linear maps in the three modes. The field separating in the reverse direction excludes reverse restriction. All have the same asymptotic rank.
