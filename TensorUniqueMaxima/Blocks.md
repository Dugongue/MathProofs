# Tensor isomorphism with arbitrary block multiplicities

A permutation of blocks can leave an exponentially large nonabelian matrix group to be handled. We give two conditions under which the remaining problem has a unique polynomial-time verification of feasibility **and** its exact number of solutions. In particular, over $\mathbb F_2$, a single intrinsic decomposition into lines on one mode suffices for arbitrary three-tensors. The other two modes are unrestricted. Over larger fields we give a test using products of the slice matrices, and another using projective modules. Both allow simultaneous determinant equations.

We count smart queries in terms of the number of block labels, including their field embeddings. Multiplicities need not contribute any labels. There are GI-hard examples over each fixed field with scalar centroid and no invariant line decomposition on either of two modes even over the algebraic closure.

## 1. Model and results

Work over an explicitly presented finite field $k=\mathbb F_q$. Count all named dimensions and all entries of the dense input. A name denotes a based space with one change of basis shared over all its occurrences. Occurrences of its dual use the inverse transpose. Partition the names into two kinds.

* A **line** name has an unordered direct sum decomposition into $k$-lines.
* A **block** name $V$ has a marked commutative reduced unital algebra $E_V\subseteq\operatorname{End}_k(V)$. The algebra $kI$ is allowed. On a field factor $K$ of $E_V$ the corresponding block is an arbitrary positive-dimensional $K$-space.

A line name can equivalently be marked by its full diagonal algebra. Transporters must carry each marked algebra to the corresponding one by conjugation. These markings may be intrinsic, as explained below. Positive dimensions suffice, since a zero space has the unique empty map and tensors involving it vanish.

Each tensor has any list of line slots and either no block slots or precisely two, one primal and one dual. In particular a slice in the line coordinates in the latter case is a map $V\to W$ between block names, possibly the same name. A three-tensor with two independent primal modes fits by dualizing one name throughout and replacing its basis change by its inverse transpose. Allow any list of equations
$$
 \prod_V\det(g_V)^{c_{jV}}=1
$$
with signed binary exponents on all names. Dualizing a whole name negates its exponent. We use homogeneous determinant equations so comparisons compose and invert.

Write $N$ for the input length and
$$
 d=\sum_{\rm line}\dim_k V+\sum_{\rm block}\dim_k E_V .
$$
Here $d$ counts one point per line and one per geometric field embedding, irrespective of block multiplicity. An unambiguous computation of a function means a polynomial-time verification with exactly one passing transcript on each input, including when the output is negative. Every choice of basis in a linear calculation is fixed by coordinate order and echelon reduction unless specified otherwise.

**Theorem 1.** Fix a polynomial bound $B(N)\ge1$. The following two sufficient conditions on a system will be defined by explicit tests in Sections 3 and 4.

1. The number of residual choices of line scalars after the matrix product relations and removal of diagonal changes of basis is at most $B(N)$.
2. For the generated matrix algebra $A$ and the space $M$ on which it acts, $M$ is a direct sum of copies of $Ae$, where $e$ is the identity or the projector onto one block **name**.

Either condition suffices. The tests are unambiguous polynomial-time computations. The first condition always holds over $\mathbb F_2$, or if there are no line names. For the family given by their union the following statements hold.

* Comparison is in $\mathsf M$ in the maximum-score convention, and both outcomes are in $\mathsf M_{\rm tot}$. Ordinary and exchange stabilizer orders have certificates reporting divisors of the true order with exactly one certificate attaining the true order.
* For $d\ge1$ either decision uses at most $\lambda_d+1$ smart Unique-SAT calls with at most one affirmative answer, where
  $$
    \lambda_d=\lfloor(3d-1)/2\rfloor-b(d)
  $$
  and $b(d)$ is binary digit sum. With one fixed source, at most $\lambda_d$ preliminary calls suffice for one further call per comparison, also for adaptively chosen targets. Each bit of the exact stabilizer order costs one further call after the same preparation.
* The preliminary restriction can be made total by declaring comparisons outside the family false. If only line names occur, the usual line argument applies directly. Empty systems are immediate.

In $\mathsf M$ there is a polynomial-time witness relation with polynomially bounded nonnegative integer scores, no witnesses on negatives and a unique highest witness on positives. In $\mathsf M_{\rm tot}$ there is a unique highest witness on every input, with a polynomial-time answer function. A smart decision call asks satisfiability only of a formula with at most one satisfying assignment along the actual computation.

**Relation to earlier results.** [Intrinsic lines](../IsomorphismOracleCertificates/Lines.md) treats arbitrary splitting degree when the space over each field factor has dimension one. Here we allow nonsplit factors of arbitrary multiplicity on the two matrix slots. The remaining line slots are split. [Brooksbank, Maglione and Wilson](https://joshmaglione.com/papers/DerDensor.pdf#page=1) use the Lie algebra of derivations and densor spaces for tensor isomorphism. Our intrinsic example uses the center of that Lie algebra to produce blocks. The calculation after that uses products of matrices, scalar relations and a module isomorphism algorithm. We rely on [Brooksbank and Luks, Theorem 3.5](https://ix.cs.uoregon.edu/~luks/ModIso.pdf#page=1) for deterministic constructive module isomorphism over $k$. That theorem alone does not address simultaneous unknown rescalings of the operators, the determinant restrictions or the permutation quotient.

## 2. From a proposed permutation to scaled operators

The markings have unique polynomial verifications of their field decompositions. A commutative reduced finite algebra is a product of fields. The kernel dimension of $x\mapsto x^q-x$ counts its factors. Guess that many nonzero pairwise orthogonal idempotents summing to the identity and sorted by coordinates. They necessarily give the primitive factors, since in a product of fields each nonzero idempotent uses at least one factor. Reducedness is tested by injectivity of $q$-power Frobenius. For line names require all the field degrees and block dimensions to be one. For a field block choose a basis over that field by greedily scanning the original echelon basis, testing spans over $k$ after applying the field basis.

Within a comparison, identify all fields of a fixed degree $f$ with the first such field in a fixed order, taking the source first. Verify each identification by its matrix, linear bijectivity, unit and multiplication. Require the least among its $f$ Frobenius translates, which exhaust all $k$-isomorphisms. Thus none of these coordinates adds ambiguity. Number the $f$ embeddings of a block by a cycle of length $f$.

Conjugation on the marked algebras permutes fields of equal degrees and multiplicities within each name. Each induced field map is a Frobenius rotation in these coordinates. On a field block the remaining freedom is its entire group of field-linear automorphisms. Indeed the conjugation identity says that applying a field scalar before the map is the same as applying its field image afterwards. Thus the discrete data act on $d$ letters, and their composition is composition of permutations. On line names they are ordinary permutations. The kernel for a self-comparison fixes every block and is linear over its field.

Fix a proposed discrete map. Reject incompatible data. Take a specified lift $g^0$ in the **original bases** by matching the block bases and applying the prescribed Frobenius maps to coefficients. On lines use generators with first nonzero coordinate one. Transform the source by $g^0$ without imposing its determinants. The remaining maps on the target line coordinates are scalars $t=(t_1,\ldots,t_s)\in(k^\times)^s$. The remaining maps on block spaces are denoted by $X$ on their direct sum $M$. We must enforce commutation with block projectors and field actions.

Pure line entries give zero-pattern checks and equations $t^a=c$ with the exponent vector counting primal occurrences positively and dual occurrences negatively. For mixed tensors take every line slice and each pair of its endpoint blocks. The comparison equations for the resulting matrices are
$$
 X A_j X^{-1}=t^{w_j} B_j .                                      \tag{1}
$$
Here $A_j$ is from the transformed source and $B_j$ from the target. The weight $w_j$ is the negative of the signed line occurrence vector. Embed an arrow as a single block in $\operatorname{End}_k(M)$. Include the individual block projectors and the supported field basis actions as equal generators on both sides of weight zero. This forces exactly the required shape of $X$.

Check the ranks of corresponding arrows. If an arrow is invertible between its endpoint blocks, include its inverse arrow in the opposite direction, of opposite weight. Equation (1) for it follows from that for the original arrow. This operation adds useful products even when all original arrows point in one direction. The inverse is taken on the two blocks, never on a matrix padded with zeros. For a self-comparison all these instructions define one list of operators. Its generated unital algebra on $M$ is the algebra $A$ in Theorem 1.

The actual determinant constraints, still to be imposed, are
$$
 \prod_V\det(g^0_V)^{c_{jV}}
 \prod_{\rm line\ V}\left(\prod_{i\in V} t_i\right)^{c_{jV}}
 \prod_{\rm block\ V} \det(X|_V)^{c_{jV}}=1 .                    \tag{2}
$$
Using only the determinant of an abstract permutation could lose the determinants of the changes of frames.

## 3. The residual scalar test

### Relations from a basis of products

First ignore the pure line constraints and (2). Let $A_s,A_t$ denote the unital algebras generated by the two lists of (1), using subscripts for source and target. We can compute all $t$ for which
$$
 A_j\longmapsto t^{w_j} B_j
$$
extends to an algebra isomorphism, as a polynomial list of monomial equations.

Choose a basis of the source algebra consisting of words $P_i$ starting with the identity. Extend the current list by independent right products with generators until it stabilizes. There are at most $(\dim_k M)^2$ words, each of at most that length. Let $Q_i$ be the same words on the target list and $a_i$ their weights, obtained by addition. Unless $Q_i$ form a basis of $A_t$ there can be no such isomorphism. Write
$$
 P_i A_j=\sum_l c_{ijl}P_l,\qquad Q_i B_j=\sum_l d_{ijl}Q_l.
$$
Require identical zero patterns for the coefficients and impose
$$
 t^{a_i+w_j-a_l}=c_{ijl}/d_{ijl}
$$
for the nonzero entries. These conditions are necessary and sufficient. The linear bijection $P_i\mapsto t^{a_i}Q_i$ fixes one and intertwines all right multiplications by generators with right multiplications by their proposed images. Induction on word length proves multiplicativity.

Denote the solution set by $L$. If nonempty, it is a coset of the group $D$ obtained by the same construction on the target with itself. Indeed composing one isomorphism with the inverse of another rescales the target generators by the coordinatewise ratios, and every such automorphism can be composed with a given isomorphism. This description of $D$ is independent of the chosen word basis. The generator list in this assertion can be rearranged, and the weight-zero generating bases of the fixed field algebras can be changed, since the algebra maps fix those algebras pointwise. Thus the target's self-test applies whatever the initial discrete matching.

### Removing diagonal changes of basis

Take the fixed $k$-coordinates of the blocks of the target. Consider diagonal matrices $Y=\operatorname{diag}(y_i)$ in these coordinates. To realize the target rescaling with parameter $u$ by $Y$ it suffices and is necessary that
$$
 y_i/y_h=u^{w_j}\qquad\text{whenever } (B_j)_{ih}\ne0 .
$$
These equations include the field actions. On the undirected graph of these coordinate pairs choose a spanning forest by a fixed rule. Set each root value to one. The tree equations express every $y_i$ as a Laurent monomial in $u$. The remaining equations have the form $u^R=1$, with integer row matrix $R$ and one monomial per row. Loops and repeated edges are retained. All the exponents have polynomial bit length.

Use [integer Smith form with multipliers](https://doi.org/10.1137/0208040) on $R$. A unimodular change of multiplicative coordinates and invertible row operations give $v_i^{r_i}=1$ for $1\le i\le b=\operatorname{rank}R$, with the last $s-b$ coordinates free. Define $D_0$ by taking the **first $b$ coordinates equal to one** in the new variables. This subgroup lies in $D$ by the diagonal construction. It has order $(q-1)^{s-b}$, and the chosen matrices $Y(u)$ for $u\in D_0$ have explicitly known monomial determinants on each name. No torsion coordinate has been omitted from $D$. Those unaccounted for by $D_0$ count towards the residual index
$$
 \iota=[D:D_0]=|D|/(q-1)^{s-b}.
$$
This is the integer in condition 1 of Theorem 1. Its size can depend on the chosen coordinates. The test uses the stated fixed coordinates on the target and may conservatively exclude other presentations of the same object.

For clarity, monomial feasibility over $k^\times$ and homogeneous kernel orders are deterministic polynomial-time calculations. In Smith coordinates each nonzero integer diagonal $a$ gives $x^a=z$ with $g=\gcd(a,q-1)$ solutions if $z^{(q-1)/g}=1$ and none otherwise. A zero row requires one, and a free variable contributes $q-1$. This follows from cyclicity. Apply row multipliers to right sides by multiplication of powers. These calculations require no root choices.

If $L$ is empty, reject the proposed permutation. If $\iota\le B(N)$, there is a unique sorted list of exactly $\iota$ solutions $t_0\in L$ having last $s-b$ Smith coordinates all equal to one. Every $D_0$-coset has exactly one such representative by the unimodular coordinate change. Verify membership and strict sorting of the guessed list, including its length. This avoids selecting an arbitrary root in a large field. The test does not require the pure line or determinant rows to be invariant under $D_0$.

For each representative find a particular $X_0$ solving
$$
 X_0 A_j X_0^{-1}=t_0^{w_j}B_j
$$
or establish impossibility by constructive module isomorphism. Apply the theorem of Brooksbank and Luks to the two modules over the free associative algebra with these generator actions. Fix all implementation choices of that deterministic algorithm. If impossible, no parameter in this coset can work, since $Y(u)$ would remove the difference. Otherwise all solutions in this coset are uniquely parameterized by
$$
 t=t_0u,\qquad X=Y(u) X_0 h,\qquad
 u\in D_0,\quad h\in E^\times,\qquad E=\operatorname{End}_{A_s}(M).
 \tag{3}
$$
Indeed two intertwiners for the same parameter differ on the right by a unit of the commutant. Compute $E$ by linear equations. Section 5 handles the remaining restrictions and counts. Different representatives give disjoint ranges of $t$.

If $q=2$ every scalar equals one and $\iota=1$. This also holds for $s=0$. In the binary case with a line decomposition on just one mode of a three-tensor, one can use $E_V=kI$ for both remaining modes. The two extra letters then have trivial action and can be dropped.

## 4. A projective module alternative without an index bound

For each system let $e$ range, in order, over the identity and the projectors onto entire block names. Check whether
$$
 M\simeq (Ae)^r\quad\text{as left }A\text{-modules}
 \tag{4}
$$
for some positive integer $r$. The dimensions determine $r$ if it exists. The module on the right is built using left multiplication by the generators, so constructive module isomorphism decides the test and supplies a fixed isomorphism. This is condition 2. The left ideal is projective by the direct sum $A=Ae\oplus A(1-e)$.

For any actual comparison the generated algebras are conjugate after matching the arrows, and conjugation sends the projectors of names to their counterparts. Rescaling generators does not change the algebra. Thus (4) is invariant for each of the prescribed $e$, with the same $r$. A pair with only one system passing condition 2 cannot match. For a pair passing the test use the first successful common choice with matching $r$, rejecting different success patterns. Recompute the module identifications after the discrete lift of Section 2.

For every $t\in L$ let $\phi_t:A_s\to A_t$ be the isomorphism from Section 3. It preserves $e$. Fix the two module identifications
$$
 F_s:M\longrightarrow (A_s e)^r,\qquad F_t:M\longrightarrow (A_t e)^r.
$$
The subscript $t$ on $F_t$ indicates the target. This map is fixed independently of the parameter. One intertwiner is
$$
 X(t)=F_t^{-1}(\phi_t|_{A_s e})^{\oplus r} F_s .
$$
It satisfies (1) by multiplicativity. Conversely all intertwiners at this parameter are $X(t)h$ with $h\in E^\times$.

On each name $V$ its determinant is a known nonzero constant times a Laurent monomial in $t$. In detail, if $f$ is the name projector, choose a basis of $f A_s e$ from $fP_i e$. Since $\phi_t$ fixes $f,e$, it takes these basis vectors to $t^{a_i} fQ_i e$. If $L$ is nonempty, the latter unscaled words form a basis on the target for exactly the same indices. In the indicated bases the map is diagonal, and on $r$ copies its determinant is the product of the corresponding $t^{r a_i}$. Multiply by the determinants of the fixed coordinate maps on $V$. All constants use the actual bases. Empty summands have determinant one. This obtains every determinant in (2) without choosing even one element of $L$.

Thus one may retain all the monomial equations of Section 3 and leave all the $t_i$ as variables. Neither the size of $\iota$ nor the number of components of the diagonal group is restricted in this branch.

## 5. All determinant restrictions and the exact count

We give details because a comparison modulo the line scalars alone need not preserve determinants. In both branches the remaining matrix freedom is $h\in E^\times$, acting on each original block name $V$. It preserves each such $V$ since the endomorphisms in $E$ commute with its projector.

Let $J$ be the Jacobson radical of $E$. Write the finite semisimple algebra as
$$
 E/J\simeq\prod_{\nu=1}^a M_{m_\nu}(k_\nu),\qquad
 [k_\nu:k]=f_\nu .
$$
We use the finite-dimensional semisimple algebra structure theorem and the finite division ring theorem. The following data can be obtained with one successful polynomial verification, without guessing the matrix isomorphism in this display.

Guess the unique echelon basis of a nilpotent two-sided ideal with semisimple quotient. Nilpotence is tested by successive powers up to stabilization. A nilpotent ideal lies in the radical and semisimplicity of the quotient forces the reverse inclusion. For the quotient $C$ test semisimplicity by linear consistency for a tensor $\sum_i x_i\otimes y_i\in C\otimes_k C$ satisfying
$$
 \sum_i x_i y_i=1,\qquad
 \sum_i c x_i\otimes y_i=\sum_i x_i\otimes y_i c \quad(c\in C).
$$
Indeed such a tensor averages a linear projection $P$ onto a submodule into the module projection $v\mapsto\sum_i x_iP(y_i v)$. Conversely a semisimple algebra over a finite field splits over the algebraic closure by separability. In each matrix factor use $\sum_i E_{i1}\otimes E_{1i}$ and add these tensors. Consistency descends by linear ranks.

Compute the center of $C$ and decompose it by the unique idempotent verification of Section 2. The dimensions of the center components give $f_\nu$. The dimension of the corresponding full ideal is $f_\nu m_\nu^2$, giving $m_\nu$. This suffices to compute
$$
 |E^\times|=q^{\dim_k J}\prod_\nu |\mathrm{GL}_{m_\nu}(q^{f_\nu})|.
$$
Indeed units lift modulo a nilpotent ideal by a finite geometric series, and the kernel is $1+J$. For a field of size $Q$ the order of $\mathrm{GL}_m(Q)$ is $\prod_{i=0}^{m-1}(Q^m-Q^i)$ by counting successive independent columns.

On the successive quotients $J^i V/J^{i+1}V$ compute the dimensions of the images of the central idempotents of $C$. They act independently of the chosen representatives because $J$ kills these quotients. Sum the dimensions for a given $\nu$ and divide by $f_\nu m_\nu$ to get an integer $b_{V\nu}$, the multiplicity of its natural simple module in those layers. Every simple module of a matrix factor is its natural module. For $h$ with component images $h_\nu$ put $z_\nu=\operatorname{N}_{k_\nu/k}(\det h_\nu)$. Multiplication of determinants along the filtration gives
$$
 \det(h|_V)=\prod_\nu z_\nu^{b_{V\nu}} .
$$
Here the determinant over $k$ of a $k_\nu$-linear map is the norm of its determinant over $k_\nu$, as seen by scalar extension over all embeddings. The map $h\mapsto (z_\nu)_\nu$ is onto $(k^\times)^a$ since each determinant and finite-field norm is onto. Its fibers have the common size
$$
 H_0=|E^\times|/(q-1)^a .
$$

In (3), substitute the free Smith coordinates of $u$ into the pure line equations and (2). The factors from $Y(u)$ are monomials, those from $X_0$ are constants, and the last display of determinant characters handles $h$. In (4) use the equations for $L$, the pure line equations and (2) with the monomial determinants from Section 4. In either case solve a single monomial system in the remaining scalar variables and $z_\nu$. If feasible multiply the homogeneous kernel size by $H_0$. This is the exact number of lifts, since every parameter choice and each of its $H_0$ matrix units give distinct maps and all maps occur. In (3) add over the sorted representatives, giving zero to impossible ones. Check every representative, even if an earlier one is feasible.

All products used for numerical orders have polynomial bit length by the ambient group bound. All algebras act on spaces of polynomial dimension. The algebra bases, word lengths, exponent matrices and explicit Smith multipliers have polynomial bit length. Verification uses fixed order and unique padding, including on impossible choices of discrete data where a negative answer must be returned. This completes the promised computation of the lift count.

## 6. Certificates and smart bounds

For prescribed marks and any source, let $\Pi\le S_d$ be the image of its full stabilizer on the letters of Section 2. The identity lift count in a self-comparison gives the exact order $D_*$ of the kernel. Guess the canonical transversal table for a subgroup $U$ of $S_d$. Fix the letter order and at each point take the lexicographically least representative of each attainable image in the stabilizer of preceding points. Recompute the table from its generators, and check the generators by the unique positive lift-count tests. Thus $U\le\Pi$. All valid tables of subgroups of $\Pi$ are permitted. The reported order $D_*|U|$ divides the true stabilizer order and attains it only for $\Pi$ itself, whose table and verifications are unique.

We use the permutation subgroup scores and canonical table algorithms of [Smart, Section 3](../IsomorphismOracleCertificates/Smart.md#3-one-source-group-many-comparisons-and-the-exact-order). Specifically, the score $\rho(U)$ lies between zero and $\lambda_d$, is polynomial-time computable and strictly increases on proper subgroup inclusions. The elementary alternative $\lfloor\log_2 |U|\rfloor$ suffices with $\lfloor\log_2(d!)\rfloor$ in place of $\lambda_d$. Coset minimization successively minimizes each point image and continues with its stabilizer.

When the comparison has a solution, the feasible discrete maps are one left coset of $\Pi$, since one comparison identifies every other by composition with a source automorphism. Append a feasible discrete map $\tau$ least in $\tau U$. The comparison test is by the unique computation, without guessing a matrix lift. Keep score $\rho(U)$. There are no positive records on a negative input, and on a positive input the maximum is achieved only at $U=\Pi$, with exactly one appended map. To obtain total records shift scores up by one and give a single default record at zero. Either answer is a predicate of the total winner.

For exchange of a pair of systems with the same format, permit a product of ordinary divisor records or a source record with the comparison certificate just described. Report the product of the two orders in the first case and twice the square of the source report in the second. Without a comparison the exchange group is the product of the two stabilizers. With a comparison the nonexchanging subgroup has index two and the individual orders agree. This proves divisibility and uniqueness at full order in both cases.

To decide a comparison, ask for existence of a comparison record at each exact score in descending order, stopping at the first yes. Every query made is empty or unique. Replacing a polynomial verifier by clauses with uniquely forced gate variables preserves this property. For repeated use of the source, first run the same descent on the source table alone, inferring score zero if all higher levels fail. At that score the table is unique. Attach the comparison certificate or test an order bit in a single further query. A formula for an out-of-family input requires a successful family check, and the numerical score bound uses just the marked dimensions. With only line names the calculation is the split case of [Lines, Sections 2–3](../IsomorphismOracleCertificates/Lines.md#2-testing-the-permutation-part-of-a-transporter), or directly the monomial system (2) together with the pure line entries. This proves Theorem 1.

A useful refinement is to keep only a subset of the letters if on both inputs a proposed bijection of the retained letters determines at most one possible discrete map and that extension can be tested and computed on a unique path. Require the retained letters to be preserved by all comparisons. The kernel order is unchanged, and all the preceding arguments then use the smaller degree. The last example below realizes this reduction with many discarded letters.

## 7. Intrinsic examples and graph hardness

### Independent of a supplied decomposition

For tensors without marks one may choose a rule commuting with every transporter. One such rule takes the infinitesimal stabilizer of the tensor entries, ignoring determinant restrictions. It is the solution of the linear equations obtained by summing all single-slot actions, with negative transpose on dual slots. Compute its center for componentwise brackets. On each name generate the unital algebra of the projected center by taking linear spans of products to stabilization. This is a commutative algebra. Take the stable image of $q$-power Frobenius, which is linear and multiplicative. Frobenius there is injective, so this algebra is reduced. All steps commute with transport and use polynomial time. On selected names one may instead take $kI$. Require a line name to have full dimension of the algebra and Frobenius equal to the identity. Since field factors act faithfully, this is exactly the split line condition. The preceding tests can therefore be applied without supplying the decompositions.

### A graph of blocks

Let $G$ be a connected simple undirected graph of minimum degree at least two, with vertex set $I$ and edge set $J$. Use its bipartite incidence graph with parts $I,J$. It has no isolated points and the neighborhoods on each side are pairwise incomparable. On the edge side they are distinct pairs. On the vertex side each vertex has an incident edge avoiding any specified other vertex.

For a positive integer $m$ put
$$
 U=\bigoplus_{i\in I} k^m,\qquad
 W=\bigoplus_{j\in J} k^m,\qquad
 Z=\bigoplus_{i\in j} k z_{ij}.
$$
Let $P_{ij}:W\to U$ be the identity matrix from block $j$ to block $i$, zero elsewhere, and put
$$
 T_G=\sum_{i\in j}P_{ij}\otimes z_{ij}\ \in U\otimes W^*\otimes Z .
$$
Arbitrary changes of bases may hide all these coordinates. The tensor is concise. The slices are independent, and their images span $U$ while their common kernel is zero.

**Intrinsic algebras.** An infinitesimal pair $X,Y$ on $U,W$ extends to a triple precisely when $XP_{ij}-P_{ij}Y$ belongs to the slice space for every incidence. The third entry is then forced. For $i'\ne i$ choose $j$ incident to $i$ but not $i'$. The $(i',j)$ block forces $X_{i'i}=0$. In the same way choose $i$ incident to $j$ but not $j'$ to get $Y_{jj'}=0$. Within each incidence, $X_i-Y_j$ is scalar. Connectivity gives
$$
 X_i=R+a_i I_m,\qquad Y_j=R+b_j I_m
$$
with common $R$ and arbitrary scalars. The induced entry on $z_{ij}$ is $b_j-a_i$. All these triples occur. Commuting with the triples for all common $R$ forces scalar blocks in the center, and all such triples are central. Thus the first two algebras of the intrinsic rule are precisely the block scalars. On $Z$ the coordinate functionals $b_j-a_i$ are pairwise different in every characteristic. The generated algebra is the full split diagonal algebra. Indeed, for one desired coordinate and each other coordinate separately take a diagonal element separating the pair, normalize to one on the desired coordinate and zero on the other, then multiply. The algebras are already reduced.

The centroid is scalar. For a centroid triple the single-slot actions agree. Subtracting the action on $Z$ from the first gives an infinitesimal triple with $Y=0$, so the first entry is scalar on each block. Subtracting the second single-slot action from the first gives an infinitesimal pair with zero action on $Z$, forcing equality of the scalars across each incidence. Connectivity and conciseness finish the claim. A direct sum into two nonzero tensors would give a nonscalar idempotent in the centroid.

**The residual index is one.** We show $D=D_0$ directly. Each nonzero arrow comes with its inverse. Following a closed walk in the incidence graph gives the projector onto its starting block by multiplication of these arrows. Any algebra automorphism in Section 3 fixes that projector. Hence the product of edge multipliers along every closed walk, using inverses on reverse traversals, is one. The edge multipliers here are the inverses of the corresponding line scalars. Fix a base vertex and multiply along paths. Path independence gives precisely a ratio of vertex scalars at the two endpoints of every arrow. Conversely these ratios are realized by the respective block scalar matrices in any block bases.

In fact all these parameters belong to $D_0$. Assign independent formal multiplicative variables to the vertices of the incidence graph and act on every coordinate of a block by its vertex variable. The resulting line parameters satisfy the diagonal equations of Section 3 as Laurent monomial identities, so their integer exponent columns lie in the integer kernel of $R$ there. In Smith coordinates their first $b$ entries are therefore identically one. Specializing the variables gives the required inclusion over $k$. This argument survives all hidden basis changes, even when the arrow matrices between the computed block bases are no longer identity matrices.

**Exact symmetry and comparison.** Any transporter must now permute blocks on each side and the incidence lines. The support of each line identifies its endpoints, so these permutations give a graph isomorphism. Conversely any graph isomorphism acts by the induced index maps with identity matrices in the displayed block coordinates. For automorphisms fixing the indices the block matrices $X_i,Y_j$ satisfy $X_iY_j^{-1}\in k^\times I_m$ on all incidences, and the action on $Z$ is then forced. By connectivity all these matrices are scalar multiples of one common invertible matrix. Consequently for ordinary basis changes
$$
 |\operatorname{Aut}(T_G)|
  =|\mathrm{GL}_m(k)|(q-1)^{|I|+|J|-1}|\operatorname{Aut}(G)|.
$$
The scalar redundancy can be removed by fixing one vertex multiplier to one. The action on the $|I|$ vertex blocks already determines the permutations of the edges and incidences. Thus with $r=|I|$ only $\lambda_r+1$ smart queries suffice for comparison, regardless of $m$. In hidden bases the required incidence graph is read from the nonzero block supports of the line slices. More generally the reduction of the permutation degree is valid whenever those supports are the incidences of a simple graph, each incidence line having a single pair of endpoints and each pair occurring just once.

**Outside the invariant-line setting.** Choose $m=8(|I|+|J|+1)$. Inside the simultaneous common $\mathrm{GL}_m(k)$ take the subgroup of matrices
$$
 \begin{pmatrix}I_a & B\\0&I_{m-a}\end{pmatrix},
 \qquad a=\lfloor m/2\rfloor ,
$$
with arbitrary $B$. This is a $p$-group of order $q^{a(m-a)}$, where $p$ is the characteristic. It acts faithfully on each of $U$ and $W$. An invariant unordered decomposition into lines over the algebraic closure would inject it into the symmetric group on the dimension of that space, since a diagonal group in characteristic $p$ has no nonidentity element of $p$-power order. But
$$
 v_p(D!)=\sum_{j\ge1}\lfloor D/p^j\rfloor\le D/(p-1)
$$
for either dimension $D=m|I|,m|J|$, strictly below $a(m-a)$. This excludes even a geometric system of lines. The same witness matrices have determinant one. The obstruction persists on the dual of $W$.

**Hardness.** For any graph on $r\ge3$ vertices adjoin one isolate and join the result to a new clique of $r+1$ vertices. The resulting graph is connected of minimum degree at least two. Exactly the clique vertices are universal, so removing them and cancelling one isolate recovers the original isomorphism type. The tensor construction on this graph has polynomial dense size even for the displayed growing $m$. Different vertex or edge counts can be handled by a fixed negative pair, and bounded inputs by fixed outputs. For example one can use a triangle plus an isolate versus a four-vertex path as the starting negative pair before augmentation, so the output formats agree.

The same reduction works for special-linear comparisons. The chosen $m$ is even, so the vertex and edge block permutations have determinant one. If the incidence permutation has sign $-1$, multiply the target vertex block at a single universal vertex by $-I_m$ and multiply each incident line there by $-1$. This fixes the target tensor. It preserves the vertex determinant and multiplies the incidence determinant by $(-1)^{2r+1}=-1$, since the augmented graph has $2r+2$ vertices. In characteristic two no correction is needed. This proves GI-hardness by polynomial-time many-one reductions for both ordinary and special-linear comparison over every fixed finite field.

Every permutation of the clique lifts by the same argument. Restriction to these universal vertices therefore makes both stabilizers map onto $S_{r+1}$. For $r\ge4$ this group has trivial normal $p$-core by simplicity of $A_{r+1}$ and its trivial centralizer. Hence this quotient survives removal of the normal $p$-core. Any abelian subgroup of $S_{r+1}$ embeds into the product of its orbit images, which are regular by transitivity and commutativity. Its order is therefore at most $2^{r+1}$. The abelian index of the quotient and hence of the stabilizer modulo its normal $p$-core is superpolynomial in the input length.

### The second condition can handle exponentially many residual parameters

Over a fixed field with $q>2$, use a single block name $V$ of dimension $r+1$ marked by $kI$, and a split line name of dimension $r$ with its coordinate decomposition. A tensor in $V\otimes V^*\otimes k^r$ has slices $A_i=E_{i0}$ for $1\le i\le r$, in indices starting at zero. The generated algebra has basis $1,A_1,\ldots,A_r$ with all products of two $A_i$ zero. Evaluation at the zeroth basis vector identifies the left regular module with $V$. Conjugate the slices by the matrix fixing the zeroth vector and sending each other vector $e_i$ to $e_i+e_0$. This preserves condition 2, and in the original coordinates of the sole block every resulting slice has $(0,0)$ entry one. For the scalar algebra choose the standard coordinate basis as in Section 2. The diagonal equations now force every line parameter to be one. Yet the multiplication table permits all independent rescalings, so $D_0=1$ and $|D|=(q-1)^r$. Condition 2 thus allows the entire exponential set of choices in (1) while retaining the determinant constraints.
