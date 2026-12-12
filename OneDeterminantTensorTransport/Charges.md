# Which determinant information can be recovered?

Use the [word algebra and reference matrix](Algebra.md). All results below are informal and deterministic over a fixed finite field. Let $N$ be input length, $d\ge2$ fixed, and $b=\lceil C\log_2(N+2)\rceil$ for a fixed positive constant $C$. Begin by testing ordinary TI. Assume the answer is yes.

## 1. Coordinates and relations

Write $m=q-1$ and identify $k^\times$ with $\mathbb Z/m$ using any generator. This takes constant cost for a fixed field. For an actual transporter $\rho(g)=P r$ write $z_j$ for the logarithm of
$$
 N_{E_j/k}(\det_{E_j} r_j),
$$
where $r_j$ is the image of $r$ in the $j$th matrix factor of the radical quotient. These are latent coordinates. We do not assume all unit tuples are attainable by transporters.

For an $R$-module $U$ let $v_U$ be its row of simple composition multiplicities. Compute it by the filtration by the powers of the radical, taking the dimension over $E_j$ of the image of $e_{11}$ on each graded piece. On a simple module $E_j^{t_j}$ the rational determinant is the norm of the field determinant, as seen by splitting the field into its embeddings. Multiplicativity along the filtration gives the log determinant $v_U z$ on $U$. In particular the three desired logs are
$$
 y=c+D z,\qquad c_i=\log\det P_{V_i},\quad D_{i,-}=v_{V_i}.
$$
The same formula $y_U=c_U+v_U z$ holds on each whole word using its own block of $P$. Impose the following linear relations on these affine expressions, for all words within the length bound.
$$
 y_k=0,\qquad y_{V_i^*}=-y_{V_i},\qquad
 y_{U\otimes V}=(\dim V)y_U+(\dim U)y_V .
$$
Here $k$ denotes the empty word. The constants are essential because $P$ need not respect word products. All these equations hold on genuine transporters.

One may include the following additional relations at polynomial cost. For each word take an $R$-composition series by refining the radical filtration with matrix units. Also include the whole word as an interval. For subquotients $U=U_1/U_0$ and $V=V_1/V_0$ of two words whose lengths sum to at most $d$, take the subquotient
$$
 Q=(U_1\otimes V_1)/(U_0\otimes V_1+U_1\otimes V_0)
$$
in their concatenation. These are $R$-submodules in the indicated numerator and denominator positions. Indeed the restriction to the concatenation of any member of $R$ belongs to the tensor product of the two restricted operator spaces. To see this, any linear form vanishing on the first restricted operator space corresponds to an entry combination in $J_{AA}$, of degree at most the first word length. Multiplying by any entry of the second word stays in $J_{AA}$. This proves the required containment for the first factor by annihilators, and likewise for the second. Their intersection is the tensor product.

For a source subquotient use the target subquotient obtained by transporting both its subspaces by the corresponding block of $P$. This agrees with transport by every genuine $g$ because $r$ is a unit. In particular the target of $Q$ is the tensor product of the two targets. Choose bases for source and target of $U,V$ separately and their product bases for $Q$. Compute each $c$ as the log determinant of the corresponding induced $P$ in these bases. Impose
$$
 c_Q+v_Q z=(\dim V)(c_U+v_U z)+(\dim U)(c_V+v_V z).
$$
Indeed the actual induced map is the tensor product. These equations allow cancellations involving constituents of different words. A composition series and its intervals have polynomial size for fixed $d$.

## 2. Reading all the small components with ordinary TI

Let $J=\{j:t_j\le b\}$. The extension degrees $[E_j:k]$ need not be bounded. We compute the **actual joint set** of $z_J$ as an affine subgroup. First we show how to ask a single ordinary TI query prescribing any subset of these coordinates simultaneously.

Impose the original tensor equation. Require the dual actions by evaluation pairings, the unit action on $k$ by pinning one vector, and the other word actions by tensor product maps. For a matched pair, all these maps are forced by the original three. We describe further linear and bilinear structure maps, each used as an isomorphism constraint between a source and a target system.

1. In a direct sum of $\dim W$ copies of $W$, embed $R$ by its lists of columns in a fixed basis. On the target embed $R$ as the columns of $P R$ using that same basis for the column indices. The direct sum action is the word action repeated, forced by the inclusions of the copies and the word summands. The injection into this sum forces the action on $R$ to be left multiplication by $r=P^{-1}\rho(g)$. Conversely the injection condition gives $rR=R$, hence $r\in R^\times$ since $1\in R$. Every genuine transporter already obeys this.
2. For each desired $j$, map $R$ onto $E_j^{t_j}$ by reduction to that block and taking the first column. The map is surjective and forces the induced action to be $r_j$. Pin the field $E_j$ as a $k$-space by a basis. Its multiplication and module actions can then be used as fixed bilinear maps.
3. Use the exterior spaces over $E_j$ and the maps $E_j^{t_j}\times\bigwedge^a E_j^{t_j}\to\bigwedge^{a+1} E_j^{t_j}$ given by the wedge product, regarded as $k$-bilinear maps. Start with the pinned zeroth power. The images span each next space, forcing precisely the exterior actions. The top action in a fixed basis is multiplication by $\delta_j=\det_{E_j} r_j$. The total dimension per factor is $[E_j:k]2^{t_j}$.
4. On copies of the field line, a multiplication map from two previous lines onto a new one forces the product of their multipliers. By repeated squaring and multiplication force the multiplier $\delta_j^{(q^{[E_j:k]}-1)/(q-1)}$. The exponent has polynomial bit length. Mark $1$ on the source of the resulting line and the required norm on the target. The imposed condition is exactly the desired coordinate.

For clarity, the number of maps in this description can grow. Here is a packing into a constant number of tensors of order at most three, avoiding any assumption of a compiler uniform in the number of maps. Start with one slot per space, add separate slots for every input and output occurrence of every map, and link these to their parent slots by identities. Bundle all slots in one direct sum $H$. Pin a coordinate algebra $k^s$ of slot indices by the first vector and forward shift. A bilinear action of the coordinate idempotents on $H$ forces precisely blockwise maps. One linear map with blocks from parent slots to their occurrence slots imposes all links. One linear map on occurrence slots imposes all unary maps. One bilinear map on occurrence slots imposes all binary maps, placing the result in the designated output occurrence. Use a single vector with the required entries in separate occurrences for pins. The original tensor can be given as a bilinear map on the first two dual spaces into the third, with evaluation pairings into a pinned copy of $k$. This proves the claimed packing. Apply [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135) to this fixed signature. The cost is polynomial in $N$ for fixed $d,C$.

Choose one realized profile by testing the at most $q-1$ values of each successive coordinate with the prefix fixed. For the source self-comparison use $P=1$ and the same algebra. The profile of automorphisms is a subgroup. At each coordinate set all previous ones to zero, try every value, and complete each feasible choice by fixing further coordinates greedily. These lifts generate the whole subgroup by descending through the successive kernels. Adding that subgroup to the base profile gives the exact set $S$ of possible $z_J$, because $P^{-1}\rho(g s)=r\rho(s)$ for every source automorphism $s$. This uses polynomially many ordinary TI queries and does not require finding an original tensor isomorphism.

## 3. Lower and upper subgroups

Solve the relations from Section 1 with $z_J\in S$, using the generators of $S$ and linear congruences. The image under $c+D z$ is a nonempty affine subgroup $a+U$ of $K=(\mathbb Z/m)^3$. These computations use ordinary linear congruence solving, for example by splitting the fixed modulus into prime powers and eliminating a pivot of least valuation in each subsystem. All genuine determinant triples lie in $a+U$. Its elements have not yet been shown attainable.

There is a complementary subgroup $L$ of **realized** self determinants. For each choice of one mode held fixed, express the tensor as an ordered matrix tuple $A_i:X\to Y$ on the two remaining modes, dualizing one. The pairs $(s,t)$ satisfying $tA_i=A_i s$ form a unital algebra. Its units are exactly the self comparisons fixing that mode, in the dualized convention. The determinant subgroup on the other two modes is generated by the columns of the two multiplicity rows from Section 1 for this algebra, negating the row of the dualized mode. Indeed the quotient units lift through the nilpotent radical, and each finite-field norm is surjective. Insert zero for the fixed mode and sum the three resulting subgroups to obtain $L$. One may freely enlarge $L$ by determinants of any further verified self maps. This does not need tensor search.

Let the true answer set be $y_0+H$, where $H$ is the self determinant subgroup. The simultaneous bounds are
$$
 L\subseteq H\subseteq U,\qquad y_0+L\subseteq y_0+H\subseteq a+U .
$$
The first inclusion in $U$ follows by taking differences of genuine triples. Thus **if $U=L$ the answer is exactly $a+U$**. More generally any requested triple outside the upper coset is excluded. Every trial uses the original three determinants simultaneously.

There is another sufficient case which can be stronger than equality of these bounds. If the rows of $D$ are supported on $J$, then mapping the exact profile $S$ by $c+D z$ already gives the exact answer. In fact this holds whenever the congruences determine $c+D z$ uniquely for each feasible fixed $z_J$, **modulo $L$**. Each profile is realized and adding $L$ is allowed. Test the condition by setting the small coordinates to zero in the homogeneous difference equations and testing whether the output lies in $L$. If so the whole computed upper coset is exact, even when $U$ is larger than $L$.

## 4. The residual and an exact test of this method

Denote by $B$ the image under $D$ of the homogeneous relation solutions with $z_J=0$. Put
$$
 F=(B+L)/L .
$$
This is the remaining ambiguity in the prescribed linear inference, after fixing the entire small profile. It is computed on the actual input. If $F=0$, Section 3 finishes. Equivalently, for every character of $K$ trivial on $L$, its pullback along $D$ is a linear combination modulo $m$ of the relation rows and the small coordinate rows. This equivalence holds also for composite $m$. For a matrix $M$ the annihilator of its kernel is its row span over $\mathbb Z/m$, by diagonalizing over each prime-power ring and checking a single diagonal entry. Characters of $K/L$ separate points by finite abelian duality.

The precise converse is about **formal inference**. If $F\ne0$, add a homogeneous solution witnessing this fact to any feasible formal tuple. The two tuples have identical recorded small coordinates, satisfy every recorded relation, and differ in output modulo $L$. No function of just that profile which is required to be correct for every formal solution can recover the output modulo $L$. This says nothing about realizability of the second tuple. Even a positive-dimensional space of formal solutions can contain only one genuine determinant value.

For an additional list of deterministic character readings on $z$, append their rows to the small coordinate rows. The identical kernel test is necessary and sufficient for unique recovery modulo $L$ from such readings in the formal model. If each extra reading is scalar in $\mathbb Z/m$, at least
$$
 \max_{\ell\mid m}\dim_{\mathbb F_\ell}(F/\ell F)
$$
are required. Indeed on the old homogeneous kernel the output must factor through the image of the new readings, a subgroup of $(\mathbb Z/m)^s$ for $s$ readings. Every quotient of this subgroup has at most $s$ generators. This is an information count for these linear readings only. It is not a lower bound for TI oracle queries.

There is a useful refinement for **decision**, which need not recover individual profile outputs. If a proposed triple $y$ lies in $a+U$, write its difference from $a$ modulo $L$ in $U/L$. The true answer is an unknown affine subgroup of $U/L$. It is fully determined by its projections under cyclic characters of prime-power order. To prove this, decompose the finite abelian group into primary components. Any point outside an affine subgroup differs from a point inside by an element nonzero in the quotient by its direction subgroup. In some primary component a cyclic coordinate of this quotient separates them. Pull back that character. Its value at the proposed point is absent from the projected answer. Conversely a genuine point passes all projections.

Thus the remaining decision tasks can be taken to be single prime-power character image tests on the original transporter set, confined to unresolved inputs. The group size is bounded by $(q-1)^3$, so listing the characters and their possible values costs only a field-dependent constant. Conversely each such image test reduces to ordinary special-linear decision by enumerating the constant number of prescribed triples with that value. To test one triple, change the target by three explicit diagonal matrices with the inverse requested determinants. This yields an equivalence for polynomial-time Turing reductions, not a claim that a single query suffices. It does not charge a hidden character oracle to ordinary TI.
