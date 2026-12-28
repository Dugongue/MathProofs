# Three entries per slice, exact tensor rank and witness prefixes

## 1. The threshold

Consider a tensor in the displayed basis
$$
 T=\sum_{i=1}^{m}(g_i\otimes f_i+h_i\otimes z)\otimes c_i
 \quad\text{in}\quad K^n\otimes K^{m+1}\otimes K^m .
$$
Here $f_1,\ldots,f_m,z$ and $c_1,\ldots,c_m$ are coordinate bases and $g_i\ne0$. The width is the maximum of $|\operatorname{supp}g_i|+|\operatorname{supp}h_i|$. The entries of the constructed tensors are zero and one as integers. Sparsity is asserted in the $c_i$ direction.

**Theorem 1.** At width at most two, ordinary rank in this binary family is computable in deterministic polynomial time over every field. At width at most three, a polynomial-time construction takes integer polynomial equations given by division-free circuits to a single tensor $T$ and integer $r$ with the following properties.

1. All three flattenings have full mode rank over every field. Over any nonzero commutative unital ring $R$, the minimum length of a list of pure tensors for $T$ is $r$ if the equations have a solution in $R$ and $r+1$ otherwise. An integral list of length $r+1$ is supplied.
2. The solution scheme is isomorphic over the integers to the normalized quotient chart specified below. It is a retract of the scheme of ordered length-$r$ decompositions. In fact a list over a field determines the same optimal quotient no matter which private basis is used to read it.
3. A formal degeneration with $r$ terms is supplied over every field. Only an upper bound on border rank is asserted.
4. Over every fixed finite field, the rank threshold is NP-complete. Counting feasible kernels of the prescribed dimension is #P-complete under parsimonious reductions. An NP witness can occur literally as the initial bits of a uniquely completed normalized certificate. Theorem 2 also counts all ordered length-$r$ decompositions up to an explicit factor independent of the solution.

This addresses the ordinary rank, sparsity and recovery parts of [D. Ganz, *Changing the Domain of a Mathematical Problem*, Section 28.6, problem 1](https://hexagonmath.org/pdf/2612.03193v1#page=127). The four-entry construction, its kernel count and its retraction appear in [Theorem 8.1, Corollary 8.4 and Theorem 8.5](https://hexagonmath.org/pdf/2612.03193v1#page=34). We use its private rows, spare coordinates, arithmetic normalization and localization argument. The new steps are the three-entry replacement of mixed directions, a successor with a separate enable wire, and duplication of every wire to force all local quotient maps to agree. Matching the geometric lower bound at width three remains a separate question.

## 2. The rank formula and width two

Call a quotient $\pi$ of $K^n$ feasible if every $\pi h_i$ is in $K\pi g_i$, including the condition $\pi h_i=0$ when $\pi g_i=0$. Identify quotients with the same kernel. For maximum feasible dimension $a$,
$$
 \operatorname{rank}(T)=m+n-a .
$$
Indeed write $\pi h_i=\lambda_i\pi g_i$. Use the $m$ terms $g_i\otimes(f_i+\lambda_i z)\otimes c_i$, and collect the errors $h_i-\lambda_i g_i$ in a basis of the kernel, costing at most $n-a$ terms. Conversely in any list of length $l$, the second factors span modulo $z$ because the private rows $g_i\otimes c_i$ are independent. Choose $m$ forming a basis there. The functional killing these factors and taking $z$ to one gives columns $h_i+\mu_i g_i$ in the span of the other $l-m$ first factors. Killing that span gives a feasible quotient of dimension at least $n-(l-m)$.

At width two ignore all pairs with $h_i=0$. Every remaining pair is $(e_u,e_v)$ on coordinate vectors. Put the arrow $u\to v$ in a directed graph on all $n$ vertices. Every surviving vertex forces every predecessor on a directed path to survive on its line. All vertices in a strongly connected component therefore share at most one direction. Every surviving direction occurs in a source component of the condensation graph. The bound is attained by giving the source components independent directions, using the same vector throughout each component and killing all other vertices. Thus $a$ is exactly the number of source components.

## 3. Three-entry relations

Write $(g,h)$ for a new slice with its own $f_i,c_i$. Its meaning on the quotient is that $h$ is a scalar multiple of $g$. All named vectors before projection denote distinct basis vectors unless explicitly reused. We use minus signs as shorthand and remove them below.

Partition the initial vectors into groups with anchors $A$ and local vectors $V$. Include $(A,V)$ for every local vector. Give each group a spare $D$ among its local vectors, and include $(A',D)$ with a different anchor. There are at least two groups. At full anchor dimension, normalize the anchors to a coordinate basis. Every local vector lies on its designated axis, and every spare is zero.

**Mixed directions.** For vectors $a,b$ belonging to different groups with respective anchors $A,B$, each either an anchor or a local vector other than a spare, and at least one itself an anchor, introduce a new coordinate $P$ with
$$
 (a-b,P),\qquad (A,P+b),\qquad (B,P-a).
$$
These three pairs have width three. In any feasible quotient over a field the first pair places $P$ in the span of the anchors. On the normalized chart over any ring the other two imply $P=a-b$ by comparing the two groups' coordinates, even at zero coefficients. Conversely the prescribed value works with multipliers $1,\alpha,-\beta$ when $a=\alpha A$ and $b=\beta B$. Thus a test $(a-b,u-v)$ can now use $(P,u-v)$ with a single direction coordinate. Each occurrence may have its own $P$.

**Binary entries.** For each vector $v$ whose negative is used, include one additional coordinate $\bar v$ representing $-v$. Impose
$$
 (A_0,v+\bar v),\qquad (A_1,v+\bar v)
$$
for two specified distinct anchors. These enforce $\bar v=-v$ in the normalized chart by coefficient comparison. Even before normalization every $\bar v$ lies in the span of all anchors and the original coordinates, since the first relation gives $\bar v\in K A_0+Kv$. In this assertion a mixed direction can involve a negative local coordinate. To avoid any dependence on an ordering, note first that the only mixed directions defined above involve original group vectors, whose negatives already lie in the anchor span. Next the mixed directions lie there by their first relation. Finally their negatives lie there too. All support sums used below contain distinct named coordinates within each individual vector. Use fresh directions rather than identifying different tests. Omit reflexive wire equalities. Thus all entries are binary.

Consequently every feasible quotient over a field has dimension at most the number $b$ of anchors. At dimension $b$ the anchors form a basis. This dimension bound uses the asymmetric implication when the first member of a pair is zero.

## 4. Arithmetic relations and a list without a solution

Use multiplication, successor, equality, zero and one. For clarity the normalization for addition $z=x+y$ uses
$$
 (zx+1)(zy+1)-\big(z^2(xy+1)+1\big)=z(x+y-z).
$$
Test equality of the two terms on the left, then repeat at $(x+1,y,z+1)$. Subtracting the residuals gives $x+y-z$, also over rings with zero divisors. All the intermediate calculations are forward operations for given $(x,y,z)$. This realizes addition with a unique output and unique intermediate values. Negation uses addition with target zero. Integer constants and binary powers use repeated doubling and squaring. Use a separate wire $e$ pinned to one.

Give each wire $u$ its own anchor $A_u$ and local vector $U_u=u A_u$ in normalized coordinates. The auxiliary anchor $A_0$ is distinct from every wire anchor. The following displayed tests use the mixed-direction replacement whenever the support would otherwise exceed three.

* Copy a coefficient between local vectors $V$ and $W$ of distinct anchor groups $A,B$ by $(A-B,V-W)$. Comparing coordinates forces equality. This also tests equality of distinct wires.
* Pin $u$ to zero by $(A_0,U_u)$ and to one by $(A_0-A_u,A_0-U_u)$.
* For $u=vw$ take a fresh group $B$ with local $X,Y$. Copy $v,u$ into $X,Y$ respectively. Use $(X-A_w,Y-U_w)$. Its multiplier is $w$ by the $A_w$ coordinate, so $u=vw$. Coincident input wires cause no difficulty.
* To implement $y=x+1$, add a private wire $t$ and a fresh group $B$ with local $X,Y$. Copy $t,x$ into $X,Y$. Form the mixed direction $P=X-A_0$. Impose
$$
 (B-A_0,P-Y).
$$
The $A_0$ coordinate forces multiplier one and the $B$ coordinate gives $t-x=1$. Finally impose $y=e t$ by the multiplication test. In this last test use $e$ as $v$ and $t$ as $w$.

Use three copies of each wire including the private wires, with distinct anchor groups and equality of the two new copies to the original. All copies have unique values once one is known. All these tests have explicit polynomial multipliers on solutions. In particular the replaced mixed direction in each final test is exactly the desired vector by the three defining pairs.

On the normalized chart the projection columns are now uniquely determined by the original solution, and all original solutions work. Both maps are polynomial in coordinates with integer coefficients and inverse over every commutative unital ring. Multipliers express existence and are not recorded in the chart. Equivalently take the graph of these polynomial assignments to describe the chart as an affine scheme.

**The fallback.** Kill $A_0$ alone among the anchors. Set all wire values to zero, except that each private successor wire $t$ and its copies take value one. Local copies inherit the same values. Assign every mixed direction its prescribed difference, set spares to zero and negatives to actual negatives. The unit pins now have zero output. In the successor group $P=B$ and $Y=0$ give the required relation. In its final multiplication the direction is $-A_t$ and the output is $-A_t$, so the relation holds despite $e=0$. All other multiplication tests have zero output, and each of their wire operands is zero. Only the designated copies and final multiplications use the private $t$ wires. The enlarged arithmetic circuit therefore has a feasible quotient onto the remaining $b-1$ axes with integral multipliers. This explains the separate wire $t$ even though it equals $y$ on every solution.

Put $r=m+n-b$. The rank formula proves the asserted dichotomy over fields. The integral fallback gives a list of length $r+1$ by using the graph basis of the kernel in the upper bound. Each private row distinguishes its own third slice. The anchor-spare pairs and the other pairs expose every first coordinate in the first flattening, since anchors and local vectors occur individually, each mixed direction occurs individually and each negative coordinate can then be recovered from $v+\bar v$. In the second flattening a dependence has equations $\lambda_i g_i+\mu h_i=0$ for all $i$. One anchor-spare pair forces $\mu=0$ and then every $\lambda_i=0$. This proves conciseness. All numbers of coordinates and slices are linear in normalized circuit size.

**Degeneration.** Whenever a spare is the output, use the private term
$$
 (g_i+s h_i)\otimes(f_i+s^{-1}z)\otimes c_i .
$$
Use $g_i\otimes f_i\otimes c_i$ otherwise. The corrections at $z$ have first coordinates $-s^{-1}g_i$ in the spare-output case and $h_i$ otherwise. All lie in the $n-b$ nonspare directions. Collect them into $n-b$ terms. The sum has constant term $T$ and no pole. This is a length-$r$ degeneration, uniform in the characteristic. A projective dependence condition would permit an arbitrary output at a zero direction. The proof of the ordinary lower bound cannot be used unchanged there.

**Why the supplied degeneration need not be optimal.** In fact the particular three-entry replacement above leaves additional directions available for a degeneration. Use a fresh mixed coordinate for each test. Select $t$ of the coordinates used to copy coefficients between different axes, for example those giving equality between the three copies of each wire. Quotient onto $b+t$ independent directions by retaining all $b$ spares and the $t$ selected coordinates and killing every other original coordinate. Send each negative coordinate to the negative of its partner. In every slice either the direction $g_i$ or the output $h_i$ now projects to zero. Indeed the directions in the definitions of the selected coordinates project to zero, and their one use as the direction of a copy test has both output vectors killed. The sign checks also have zero projected output. No selected coordinate is used in a successor output.

Where the output projects to zero, take the private term with no pole and correct by $h_i$ in the kernel. Else the direction projects to zero, so take the private term with the pole displayed above and correct by $-s^{-1}g_i$ in the kernel. Collect the corrections in a kernel basis. This gives a degeneration of length $m+n-b-t=r-t$ over every field. Hence for these tensors the gap between ordinary rank and geometric border rank can grow without bound. A construction retaining **optimality** of the prescribed length $r$ would require an additional argument and a change to this family.

## 5. Reading the same quotient on every chart

Let $H$ be the span of the anchors, $N$ the span of the other coordinates, $k=n-b$, and $\mathcal L$ the affine scheme of ordered length-$r$ lists of three-factor vectors summing as pure tensors to $T$. The solution scheme maps to $\mathcal L$ by the upper bound in Section 2. For the $k$ correcting terms use the graph basis $v-\pi v$ for coordinate vectors $v$ of $N$. Their coefficients are the $N$ coordinates of $h_i-\lambda_i g_i$. This is a polynomial section once the inverse map below is given.

We detail the local argument, following [the localization proof of Theorem 8.5](https://hexagonmath.org/pdf/2612.03193v1#page=40). In the coordinate ring of $\mathcal L$, the determinants of $m$ selected second factors modulo $z$ generate the unit ideal. Otherwise reduction modulo a maximal ideal containing all of them contradicts the private rows. On the open set of a given invertible determinant with index set $I$, the complementary $k$ first factors project to a basis of $N$. Indeed over any residue field their span has dimension $k$ by the contraction in Section 2 and the upper bound $b$ on feasible quotient dimension. The anchors form a basis modulo that span. So the determinant on $N$ avoids every maximal ideal of the localization and is a unit.

There is a unique map $\pi_I$ fixing $H$ and killing the complementary factors. The contraction in Section 2 works over this localization, since the chosen second factors together with $z$ form a basis. It proves feasibility over the ring itself. Thus $\pi_I$ determines a solution on the normalized chart.

On an overlap, localize at any maximal ideal there. Over the residue field two selected bases can be joined by single-element basis exchanges. To add a target basis element, express it in the current basis. A nonzero coefficient outside the intersection exists by independence of the target basis. Each intervening determinant lifts to a unit in the local ring. For consecutive choices the complementary lists share $k-1$ first factors. On $N$ the difference between the two projections kills their $k-1$ projected vectors, part of a basis. Hence the difference is $v\phi$ with $\phi$ a row of an invertible matrix. Some coordinate of $\phi$ is a unit, so the image is generated by one actual column.

For any changing wire the three copies would give columns $\delta A_i,\delta A_j,\delta A_l$ for the same nonzero change $\delta$ on three distinct axes. Every column of a difference of normalized projections is supported on at most two anchor axes. This holds for all local vectors, mixed directions and their negatives by their defining formulas. A single actual column cannot generate three nonzero axial differences on distinct axes, even over a ring with zero divisors. No wire changes. All columns are determined by the wires, so the projections agree along every exchange.

Agreement in all maximal localizations implies agreement on the overlap, by applying the annihilator criterion to each entry. These local maps therefore glue to a morphism from $\mathcal L$ to the solution scheme. On the given section the first $m$ second factors form a basis modulo $z$, and that chart recovers the input by construction. This proves the retraction over the integers and the independence of basis choices over fields. The morphism argument does not bound the size of a formula listing all minors.

For a nonzero ring the field lower bound applied in a residue field excludes shorter lists than $r$. Any length-$r$ list gives a solution by the retraction, and the section and fallback give the upper bounds. This proves the ring assertion.

## 6. The exact number of ordered decompositions

The anchor-directed checks in Section 3 give more than a retraction. On every normalized solution over a field, **every** $G_i=\pi g_i$ is nonzero. For a mixed direction at least one input is an anchor on an independent axis, so its difference survives even if its other input is zero. The two further checks have anchors as directions. All remaining directions are anchors or the indicated mixed directions.

Group the original $g_i$ by proportionality before taking any quotient. Write $d_1,\ldots,d_s$ for the sizes of these classes. Since entries are binary, two nonzero directions are proportional exactly when equal, in every characteristic. Write $X$ for the original solution scheme.

**Theorem 2.** Over $\mathbb F_q$ the number of ordered length-$r$ lists of triples of vectors summing as pure tensors to $T$, with no rescaling or permutation identified, is exactly
$$
 \#X(\mathbb F_q)\,
 \frac{r!}{k!\prod_{j=1}^s d_j!}\,
 (q-1)^r\,|\mathrm{GL}_k(q)|\prod_{j=1}^s|\mathrm{GL}_{d_j}(q)|.
$$
All factors after the point count have polynomial bit length and are computable in deterministic polynomial time given the construction and the field order.

**Proof.** Fix a list giving a solution with kernel $K_0=\ker\pi$. For every choice of a basis among its second factors modulo $z$, the complementary first factors form a basis of $K_0$ by Section 5. Every term with first vector outside $K_0$ must therefore belong to every such basis. There are at most $m$ such terms. Projecting the first mode by $\pi$ and the second modulo $z$ leaves
$$
 \sum_i G_i\otimes f_i\otimes c_i.
$$
Its second flattening has rank $m$ since every $G_i$ survives. Hence exactly $m$ terms have first vector outside $K_0$ and they form the unique basis in the second factor modulo $z$. Every other second vector is zero modulo $z$, since any nonzero column can be extended to a basis.

Choose the $m$ private positions in $\binom rm$ ways. By reducing only the second factor modulo $z$, the ordered first-third products in those positions form a rank-one basis of
$$
 W=\operatorname{span}\{g_i\otimes c_i\mid 1\le i\le m\}.
$$
A nonzero element of $W$ has rank one exactly when its nonzero columns belong to one proportionality class. Thus the number of ordered rank-one bases is
$$
 \frac{m!}{\prod_j d_j!}\prod_j|\mathrm{GL}_{d_j}(q)|.
$$
Each product has $q-1$ splittings into two vectors. The second vectors modulo $z$ are forced by the chosen basis. The map $\pi\otimes 1$ is injective on $W$ because its distinguished generators have independent images. The projected $z$ row lies in its image by feasibility. Hence the $z$ coefficients of the private second vectors are uniquely determined by that row.

What remains is a matrix with columns $h_i-\lambda_i g_i$ tensored with $z$ in the second position, where $G_i\lambda_i=\pi h_i$. These columns span $K_0$. Otherwise killing their smaller span would produce a feasible quotient of dimension greater than $b$. In the $k$ remaining positions choose any ordered basis of $K_0$ as first factors and arbitrary nonzero scalar multiples of $z$ as second factors. The third factors are then uniquely forced by the matrix. This contributes $|\mathrm{GL}_k(q)|(q-1)^k$. Conversely these choices always give a list inducing the prescribed quotient. Multiplication gives the formula. $\square$

In particular, the count of **all** ordered decompositions on the constructed family is #P-hard under a reduction with one count and division by an explicitly known integer, even over the binary field. Membership in #P uses direct checking. No division closure of #P is needed for this reduction. Over a fixed finite field, for two Boolean verifier circuits of the same shape differing only in pinned input bits one can arrange the very same multiplier by using a common circuit and encoding each pin with the same slice pattern, as detailed next.

**A common multiplier for changing input bits.** Introduce two reference wires pinned to zero and one. A pin on a data wire is an equality to the selected reference wire, both references distinct from the data wire. The choice could change multiplicities of the raw anchor directions used inside mixed checks. To avoid that, for each bit use two fresh data wires and impose equality of one to the zero reference and the other to the one reference, swapping the choices when the bit changes. Use only the first wire as input to the circuit. All anchors now occur with fixed multiplicities as directions. Each mixed check is given a fresh coordinate $P$, and the only direction involving the pair of endpoint vectors is $a-b$ itself. Use data wires with no other comparisons to the two reference anchors. Then the two mixed endpoint directions are singletons before and after the swap. Include the negative coordinate of every nonspare original group vector from the outset, whether used or not. Any further negative coordinates for mixed directions are introduced in the same positions for both choices. This keeps all sizes and proportionality multiplicities fixed. In particular the same normalization applies simultaneously to all hardwired inputs of a verifier family at one length.

## 7. Exact counts and literal prefixes

For any polynomial-time Boolean verifier on fixed-length binary witnesses, unroll its clock into a circuit and use multiplication for AND and $x+y=1$ for complementation. Impose $x^2=x$ on every input witness bit and require the output to be one. A field has exactly the two idempotents zero and one. All internal wires are determined by the input. Over each fixed finite field the accepting words thus correspond bijectively to feasible kernels of dimension $n-b$. Each kernel determines a unique normalized projection because the anchors are a quotient basis. This counts kernels, whereas all ordered lists carry the multiplier of Theorem 2. A unique reduced basis for each kernel and elementary linear algebra establish the #P upper bound. The rank decision lies in NP by guessing a list. This proves the stated completeness results.

Use the certificate consisting first of the original witness bits, followed by the normalized projection in canonical field coordinates. Require agreement with the wire coordinates and all tests. The bits are redundant and introduce no multiplicity. Every prefix shorter than or equal to the original witness length has exactly as many completions as in the original verifier. Beyond that length the unique possible continuation can be computed and checked directly. Alternatively force any specified original prefix by pinning its wires to zero or one before constructing the tensor. This also preserves its exact number of completions.

In particular, for the universal circuit evaluation family, the language of extendible certificate prefixes is NP-complete already at width three. Its membership in SPP is equivalent to $\mathsf{NP}\subseteq\mathsf{SPP}$, by closure under polynomial-time many-one reductions and the NP upper bound. Here SPP means exact representation of the characteristic bit by a difference of two #P counts. For this particular verifier a deterministic polynomial-time next-bit rule correct whenever just one child has an extension would imply $\mathsf P=\mathsf{NP}$. Starting at a live prefix, either choice is safe if both are live, and otherwise the rule keeps the prefix live. Check the resulting leaf on every input to handle a dead root. The converse follows by testing child extendibility in NP.

**A width-two distinction.** Even at width two over the binary field, counting maximum-dimensional feasible kernels is #P-complete under polynomial-time Turing reductions. This holds for a directed acyclic graph with a unique source and paths of length at most two. Its maximum quotient has dimension one. A kernel is uniquely specified by the set of vertices with image one, a predecessor-closed set containing the source. Use the source, one layer for minimal elements of a height-two poset and one layer for maximal elements. Include arrows from the source to every other vertex and the order arrows. The count is exactly the number of ideals. Isolated poset elements can go in either layer. In this encoding, extending any partial assignment of image bits is decidable in polynomial time by taking the predecessor closure of the required ones together with the source and checking for a forbidden vertex.

For completeness the hardness argument is elementary. For a graph $G$, take a height-two poset with its vertices below $j$ incomparable copies of each edge, above precisely its endpoints. The number of ideals is
$$
 \sum_{S\subseteq V(G)}(2^j)^{|E(G[S])|}.
$$
Interpolation at $j=1,\ldots,|E(G)|+1$ recovers the constant coefficient, the number of independent sets. To count independent sets of a specified size in a graph, replace each vertex by $j$ nonadjacent twins and each edge by all cross edges. Interpolation at $2^j-1$ of the resulting total counts recovers the size coefficients. All these graphs and interpolation bit lengths are polynomial in the original size. Finally a Boolean circuit gives a graph with one clique of locally satisfying assignments per gate constraint, one clique for the output pin and a binary choice clique for every variable. Join choices in different cliques that give inconsistent values to any shared variable. An independent set of size the number of cliques is exactly a consistent accepting assignment, with unique gate values. This proves the hardness claim from the definition of #P.

## 8. Limits of the transfer

The Diophantine class in [*NP = D with polynomial witnesses*](https://hexagonmath.org/pdf/2612.01309v1#page=10) concerns a fixed integer polynomial and polynomial-bit witnesses. The supported signed class $\mathcal D$ in the [counting notes](../PowerCountsAndWitnessSeparation/counting.md#4-two-rows-against-adaptive-listed-counts) instead requires two counts $a,b$ both zero on negatives and $a-b=1$ on positives. Replacing this difference by $ab=1$ gives exactly UP, since both counts must then be one on positives and either one suffices. Conversely a UP count can be used twice. The names alone give no collapse.

The construction concerns ordinary tensor rank. Isomorphism of two tensors is a different predicate. A group action preserves the closure of each of its orbits, as each group element acts by a homeomorphism taking the orbit to itself. Stabilizers can change on the boundary. The complex affine-section theorem of [*Universal Affine Sections and Unique Minimal Spanning Schemes for Cubic Border Rank*](https://hexagonmath.org/2612.06199v1) does not by itself give a finite-field count for ordered decompositions or an obstruction to invariant-theoretic lower bounds. Likewise an oracle separation of verifier classes gives no unrelativized separation. The prefix transfer here retains the entire NP difficulty in a sparse representation.
