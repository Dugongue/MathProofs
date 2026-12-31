# Abstract group isomorphism from tensor stabilizer counts

Let $H$ be the stabilizer of a dense tensor system in the model of [Maximum](Maximum.md), represented faithfully on the direct sum $V$ of its named spaces. The input consists only of the tensor system and the field and action specifications. It need not contain a single generator of $H$. Two inputs may be over different fields.

**Theorem.** Fix a polynomial bound $b$ in the combined input length. Consider the group property
$$
 \exists\, N\triangleleft H,\qquad N\text{ abelian},\qquad
 m=[H:N]\le b,\quad \gcd(|N|,m)=1,\qquad C_H(N)=N.
 \tag{1}
$$
Recognition and the following total decision belong to $M_{\rm tot}$ of [Consequences](Consequences.md). Accept if the two groups satisfy (1) and are abstractly isomorphic. In particular the decision has a smart reduction to Unique-SAT with at most one affirmative answer and belongs to globally unambiguous alternating polynomial time and to $\mathsf{SPP}$.

The theorem includes every abelian group, by taking $m=1$. It allows non-elementary abelian kernels, noncyclic and even nonabelian quotients, and a kernel with order exponential in the input length. No bound on the number of generators of the quotient is needed. The order of $N$ can be divisible by the field characteristic. For example the groups $(\mathbb Z/25)^a\rtimes S_3$ with faithful permutation action on the first three coordinates, $a\ge3$, satisfy (1) with $m=6$. They can be realized with polynomial size as automorphism groups of systems over $\mathbb F_2$. Use the faithful permutation action on $a$ disjoint 25-cycles with independent rotations, permuting the first three cycles, fixing each other cycle setwise. Mark directed successor and the indicated unary colors. To realize permutations by matrices, mark also the diagonal copying map $e_i\mapsto e_i\otimes e_i$. Its nonzero solutions to $\Delta v=v\otimes v$ are exactly the basis vectors. Unary colors use sums of vectors and directed successor uses the sum of ordered pair tensors on its edges.

We use the full-order theorem and its dependencies for the $M_{\rm tot}$ assertion. The $\mathsf{SPP}$ assertion has a second proof from just the signed order and comparison results of [PW Theorem 1.4](https://hexagonmath.org/pdf/2612.11552v1#page=3) as explained in Section 6. In particular no step assumes a polynomial-size presentation of an implicit stabilizer.

## 1. Marking algebras

Write $k$ for the tensor field. For $A\subseteq\operatorname{End}_k(V)$ given by an echelon basis, we can require that $h\in H$ preserve $A$ under conjugation. Mark the inclusion of a new space with that basis into the endomorphisms. It forces the new matrix to be the restriction of conjugation whenever the subspace is preserved. Use one tensor per block of the inclusion. A prescribed matrix of that conjugation can also be required in a comparison by fixing the images of its basis vectors. An identity mark in a stabilizer uses all the individual basis vectors as fixed tensors.

For unital subalgebras $A$ we can instead restrict to
$$
 K_A=H\cap A^\times
$$
by the same inclusion using **left multiplication** on endomorphisms, a copy of the action on $V$ for each column. Indeed $hA=A$ implies $h=h1\in A$, with inverse also in $A$. This mark forces the new matrix on $A$ to be $L_h$, multiplication on the left by $h$. All these marks preserve the underlying counts because the new maps are unique. This is the inclusion construction of [Order, Section 2](../IsomorphismOracleCertificates/Order.md).

## 2. Detecting the normal Hall subgroup

First compute the factored order $h=|H|$. Use every $1\le m\le b$ dividing $h$ with $a=h/m$ coprime to $m$. All these tests may be done in parallel. We describe the unique-maximum construction for each fixed $m$, given the correct $h$.

Guess a commutative unital subalgebra $A$ in echelon form. Check by linear algebra. Require an order record of value $h$ on the conjugation mark and an order record with value divisible by $a$ on the left multiplication mark. The first forces invariance under $H$ by divisibility. The second forces $a\mid |K_A|$. Thus $K_A$ is abelian and normal, and its subgroup of elements of order supported on the primes of $a$ has order exactly $a$. It is characteristic there, hence normal in $H$. Any normal Hall subgroup $N$ of order $a$ contains every element supported on these primes, by projection to the quotient. Thus it is unique.

Conversely if an abelian normal Hall subgroup $N$ of this order exists, $A_*=k[N]$ passes with full records. Every passing algebra contains $A_*$, so the least dimension forces $A=A_*$. First minimize dimension and then maximize the integer part of the log of the left-mark report, ensuring a unique full record for the resulting algebra. Put a default failure word below every success. This gives an unconditional total optimum even when no such subgroup exists.

## 3. Recovering the finite quotient and power equations

On $A_*$ the conjugation image of $H$ has kernel $C_H(N)$ and at most $m$ elements. Supply a sorted list of distinct matrices on $A_*$, each with a certificate of realization by comparison using Section 1. Use the same source mark and source record for all entries, prescribing the columns only on the target. Maximize the source order score first, then the list length capped at $m$. At maximum the list is complete, with a unique certificate per entry. Its cardinality equals $m$ precisely for $C_H(N)=N$. Discard this $m$ if it fails. Otherwise $K_{A_*}=N$, because $K_{A_*}$ is abelian and contains $N$. The list with ordinary multiplication gives the full table of $Q=H/N$ with its action on $A_*$, hence on $N$. We no longer need any lifts of quotient elements into $H$.

Here is the count used below. For $x\in N$ and known group ring elements $u=\sum_{g\in Q}c_g g$ with nonnegative binary coefficients, put
$$
 u(x)=\prod_{g\in Q}g(x)^{c_g}
$$
using the recovered conjugation maps. We can compute the number of $x\in N$ satisfying any polynomial list of equations $u(x)=1$ by one tensor stabilizer order.

Begin with the left mark of Section 1 giving $L_x$. All variables in the following construction are matrices on fresh copies of $A_*$.

* A fixed linear isomorphism $g$ from the starting copy to another forces its matrix to be $gL_xg^{-1}=L_{g(x)}$, by marking that isomorphism as a tensor.
* For two matrices $L_y,L_z$ already forced, mark the multiplication tensor $A_*\times A_*\to A_*$ with a fresh output. Equivariance forces the output to be $L_{yz}$. Indeed multiplication is onto, and the asserted map works by commutativity. This includes the case of two identical input names.
* Use binary powering and products, with a basis-fixed identity copy for an empty product. Fix the last copy pointwise by its basis. Then $L_{u(x)}=I$ is equivalent to $u(x)=1$.

This uses polynomial dimensions, dense tables and number of marks. There is exactly one extension of each successful $x$ and none of any other element. The construction works in the modular tensor characteristic as well. No exponent coordinates on $N$ are required.

## 4. Recovering the action on the abelian group

For each prime $\ell\mid a$ write $B=N_\ell$ additively. For $1\le i\le v_\ell(a)$ consider the $\mathbb F_\ell Q$-modules
$$
 U_i=\ell^{i-1}B[\ell^i]\ \subseteq B[\ell].
$$
They form a descending filtration, with the next term zero after the last index. Since $\ell\nmid m$, the algebra $\mathbb F_\ell Q$ is semisimple by averaging. Compute the primitive central idempotents of this **explicit** group algebra. For example, solve linearly for its center, a product of finite fields. Guess an ordered list, sorted in fixed coordinates, of nonzero orthogonal idempotents summing to one. Require on each summand that the subspace fixed by $\ell$-power Frobenius have dimension one over $\mathbb F_\ell$. This counts exactly the number of field factors there, hence gives a unique complete list. Computations in this group algebra are separate from tensor-field arithmetic.

For every such idempotent $e$ take its coefficient representatives between zero and $\ell-1$, giving an integral element $\widetilde e$. By Section 3 count
$$
 D_i=\#\{x\in N:x^{\ell^i}=1\},\qquad
 D_{i,e}=\#\{x\in N:x^{\ell^i}=1,\ \widetilde e(x)^{\ell^{i-1}}=1\}.
$$
The first constraint restricts $x$ exactly to $B[\ell^i]$. The extra constraint kills its image under $e$ after mapping onto $U_i$. Therefore
$$
 \dim_{\mathbb F_\ell} eU_i =\log_\ell(D_i/D_{i,e}).
$$
This dimension for each primitive central idempotent determines the module up to isomorphism, since each simple algebra factor has a single simple module up to isomorphism. It is important to use the whole group algebra when $Q$ is nonabelian. The coefficients of $e$ mark which simple type the dimension concerns.

Suppose the quotient groups have been identified by an isomorphism. Equality of these dimensions on corresponding idempotents for two actions implies equivariant isomorphisms on all layers $U_i/U_{i+1}$ by semisimplicity and subtraction. We show these lift to an equivariant group isomorphism $B\to B'$.

In any cyclic decomposition of $B$, the layer $U_i/U_{i+1}$ has basis the order-$\ell$ multiples of generators of the summands of length exactly $i$ (order $\ell^i$). This follows summand by summand from the definition. Lift the given layer maps to a homomorphism $f:B\to B'$ using arbitrary integer lifts of their matrices between equal-length summands only. Average the maps $g^{-1}fg$ over $Q$, where the two actions are understood, multiplying their sum by the inverse of $m$ modulo $\ell^{v_\ell(a)}$. The result is equivariant and still induces all the prescribed layer maps since they already intertwine. It is injective on $B[\ell]$ by the filtration, hence injective on $B$ since every nontrivial kernel would meet $B[\ell]$. Equal orders give the isomorphism. Doing this for each prime proves that the entire integral action on $N$ is determined.

Every such extension splits. To see this, take any section and write its multiplicative discrepancy in additive notation on $N$ as $f(g,t)$. Associativity gives
$$
 f(g,t)+f(gt,u)=g f(t,u)+f(g,tu).
$$
Average over $u$, using invertibility of $m$ on $N$. For $v(g)$ the average of $f(g,u)$ this gives $f(g,t)=v(g)+g v(t)-v(gt)$. Correcting the section on the left by $-v(g)$ makes it multiplicative. Thus an isomorphism of quotients matching all the dimensions suffices for abstract isomorphism. Conversely an isomorphism of the full groups must carry a normal Hall subgroup of this prescribed order to its counterpart by uniqueness, and therefore matches all these data.

## 5. Checking quotient identifications

If the group orders differ, reject. Otherwise use corresponding values of $m$ on the two sides. For each common success of Sections 2–3 form a colored relational structure with the elements of $Q$, the ternary multiplication relation, and one separately typed vertex for each pair $(\ell,e)$. Color this vertex by $\ell$ and its vector of dimensions from Section 4. Color the incidence between this vertex and $g\in Q$ by the coefficient of $g$ in $e$. Use common color names on both sides.

An isomorphism must induce a group isomorphism and match the idempotents under the resulting group algebra map, by the coefficients. Conversely any such group isomorphism matching the dimensions extends. This is a polynomial-size colored graph isomorphism instance. For each relation tuple use a new vertex colored by the relation and any tuple color, connected to its entries through separately colored position vertices. This encoding preserves and reflects isomorphism even on repeated entries. Test all these instances and take the disjunction. Section 4 proves correctness in both directions.

## 6. Complexity and two routes to signed indicators

There are a constant number of stages. At each stage the earlier correct record fixes the new inputs. Each stage has a polynomially bounded score with exactly one maximizing word. This includes computations that merely have one transcript, and parallel lists using sums of scores. Use the total graph construction of Consequences at the end. Use fixed defaults when a previous stage fails a test and polynomial clocks, lengths and score ranges even after false guesses. Mixed radices in chronological order give a polynomial bound and force a unique optimum by induction. This proves the $M_{\rm tot}$ assertion. The smart and alternating statements follow by Section 1 of Consequences. If $u_i$ counts the words on level $i$ and $v_i$ counts those reporting acceptance, the indicator is
$$
 \sum_i v_i\prod_{j>i}(1-u_j).
$$
The factor at the maximum kills all lower terms. This is a GapP expression by independent guesses with sign multiplication, proving $\mathsf{SPP}$.

Alternatively assume just the signed numerical and decision results in PW Theorem 1.4 for tensor systems. The following argument bypasses the frame selection and full-order results in this package. Use signed point indicators for exact outputs as in [Order, Section 1](../IsomorphismOracleCertificates/Order.md). Guess numerical outputs and multiply their exact equality indicators. A decision with signed indicator $d$ gives the indicators $d,1-d$ of its two answers. Summing over transcripts thus retains exactly the correct one with total weight one. In Section 2, for each guessed echelon algebra use the exact signed indicator of the two order conditions, now on actual orders. At minimum passing dimension the algebra is unique, so the same displayed formula in reversed order selects its point indicator, with a lower-priority dummy in case of failure. In Section 3 use exact comparison indicators on sorted lists of distinct matrices and maximize their length. Again the optimal list is unique. Section 4 uses numerical indicators and unique idempotent lists, and Section 5 uses graph indicators from canonical tables. The number of nested row selections is constant, so their polynomial-size signed expressions expand into polynomial-time signed computations. This proves the second assertion independently of the unsigned normalization. $\square$
