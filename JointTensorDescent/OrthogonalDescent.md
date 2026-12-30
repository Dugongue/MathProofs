# Variable targets for simultaneous isometry and determinant tests

Let $k=\mathbf F_q$ be a fixed finite field of odd characteristic $p$. A comparison of based systems uses one invertible matrix per named role, carrying all the given tensors to their counterparts, with the contragredient action on duals. We allow repetitions of a role. In the ternary case the determinant characters are signs.

We give a variable-target test for arbitrary systems of order at most two. It handles nonsymmetric and degenerate bilinear forms, simultaneous conjugacy, arrows between different spaces, and products of determinants on the **same** comparison. We then apply it when removing some roles from a high-order system leaves at most two indices in each tensor. The removed roles can be specified by ordinary comparison tests. In particular a measured orthogonal role can be left entirely among the remaining indices.

## 1. The variable-target theorem

An arithmetic branching program over $k$ has a start and finish in a directed acyclic graph. Its value is the sum over paths between them of the products of edge labels, which are field constants or input entries. All identities with variable entries below are required on $k$-valued inputs.

**Theorem 1.** Given a fixed source system of tensors of order at most two, there is a deterministic polynomial-time construction of polynomial-size arithmetic branching programs taking the entries of a target of the same format as inputs. They give the indicator of existence of a comparison and, on positive inputs, a representative of its joint determinant profile on all roles. Generators for the direction subgroup are fixed in preprocessing. One can test any polynomial list of simultaneous determinant products against prescribed values. The representative is a list of determinant values. The claim does not require an isometry matrix as output.

This extends [Variable targets in quiver isomorphism by arithmetic branching programs](../ClassicalTensorDeterminants/VariableQuiver.md). For the constant-data isometry method see [Ivanyos and Qiao, Theorem 7 and Corollary 9](https://arxiv.org/pdf/1708.03495#page=6). For determinant images see also *One-instance determinant tests from tuples of bilinear forms* and [One determinant on commutative local algebras of fixed socle dimension, §6](../IntermediateTensorClasses/SocleDimension.md). Here all decomposition and involution calculations take place on the source.

### Doubling the diagram

Add a scalar role $k$ on which we will require determinant one at the end. Each vector or covector is now a linear arrow from that role to the appropriate space or dual. Scalar entries can be compared directly. Use separate vertices $X_i$ and $X_i^*$ for each role, including the scalar. A tensor in $A\otimes B$ with $A,B$ among the vertices is a linear arrow $A^*\to B$. For every arrow also use its dual in the reverse direction on the dual vertices. Use the natural identification with the double dual. The target arrows have entries linear in the input.

On the direct sum of the vertices take the symmetric form which pairs each role with its dual by evaluation, with all other pairings zero. Use the identical coordinate form on the target. Denote adjoint by $*$. Regard each arrow as an endomorphism extended by zero and include all vertex projections. Adjoints interchange dual arrows and interchange the projections for dual vertices. Thus if $T$ intertwines the diagram with the target, $T^*$ intertwines in reverse. An invertible intertwiner preserving this form is exactly a simultaneous comparison with maps on dual vertices forced to be the inverse transposes, subject still to the scalar requirement.

Use the cited variable quiver theorem to test for an ordinary diagram isomorphism and obtain an isomorphism $T$ by branching programs when one exists. In the negative case the final indicator is zero. Let $A$ be the fixed source diagram endomorphism algebra, the commutant of the arrows and projections. It is closed under $*$. On an ordinary positive input
$$
                 b=T^*T\in A^\times,\qquad b^*=b .
$$
Every diagram isomorphism is $Ta$ for a unique $a\in A^\times$. The required isometry equation is exactly
$$
                              a^* b a=1.                        \tag{1}
$$
It is important here that $T$ was allowed unrelated maps on a space and its dual. The equation couples them on every role at once.

## 2. Correcting on the source algebra

In preprocessing write
$$
           J=\operatorname{rad} A,\qquad
           A/J=\prod_i M_{n_i}(E_i),\qquad e_i=[E_i:k].
$$
Use the fixed-characteristic decomposition and identification of involutions in [Ivanyos and Qiao, Theorem 18 and Proposition 21](https://arxiv.org/pdf/1708.03495#page=18). The radical is stable under the involution. For each vertex $v$ let $m_{vi}$ be the number of copies of the natural simple module $E_i^{n_i}$ in the layers $J^j X_v/J^{j+1}X_v$, totaled over $j$. These are computed by the dimensions of the corresponding central summands divided by $e_i n_i$. For residues $a_i$ put $z_i=N_{E_i/k}(\det a_i)$. Then
$$
                  \det (Ta)_v=\det T_v\prod_i z_i^{m_{vi}}.       \tag{2}
$$
Indeed the filtration is preserved by $a$, and restriction of scalars gives the determinant norm on each copy.

We can work entirely on the quotient for (1). Lift any solution on the quotient to an element $a_0\in A$, necessarily a unit by nilpotence of $J$. Then $c=a_0^* b a_0$ is self-adjoint in $1+J$. It has odd order, since $c^{p^u}=1$ once $p^u$ exceeds the nilpotence index. Choose a power $v$ of $c$ with $v^2=c^{-1}$. Then $a=a_0 v$ solves (1) with unchanged residues. This proves sufficiency of the quotient test without a variable choice of lift in the branching program.

Write $b_i$ for the residues of $b$ and $D_i=\det b_i$. Examine the following independent involution orbits.

**Exchanged factors.** If $i,j$ are exchanged, the anti-isomorphism from $j$ to $i$ will be denoted by $\tau$. The equation is $\tau(a_j)b_i a_i=1$ and its adjoint. Choose any $a_i$ and solve uniquely for $a_j$. The transpose, field identification and inner conjugation making up $\tau$ preserve the determinant norm. Thus
$$
             z_i z_j=N_{E_i/k}(D_i)^{-1},
$$
and $z_i$ is arbitrary by norm surjectivity. Take $z_i=1$ for a representative and include all paired directions $(z,z^{-1})$.

**Fixed factor.** Suppress $i$ and put $n=n_i$, $E=E_i$, $D=D_i$. The involution has the form $a^*=H^{-1}\bar a^{\mathsf T}H$. The bar acts by an automorphism of $E$ of order at most two fixing $k$. For nontrivial bar take $H$ Hermitian, and for trivial bar take it symmetric or alternating. Since $b_i^*=b_i$, the matrix $H b_i$ has the same symmetry as $H$. The equation is
$$
                  \bar a^{\mathsf T} H b_i a=H .
$$

* For nontrivial bar, nonsingular Hermitian forms of a given dimension are all congruent by orthogonalization and norm surjectivity. With $E_0$ the fixed field, the determinant equation gives $D\in E_0^\times$ and $z_i=N_{E_0/k}(D^{-1})$.
* In the symmetric case congruence holds precisely if $D$ is a square in $E^\times$, by the finite-field classification by dimension and discriminant. Indeed diagonal entries normalize to $1$ or a fixed nonsquare, and a pair of equal nonsquares can be replaced by two ones. Every element is a sum of two squares by intersecting the squares with a translate of their negatives, so a binary dot product represents that nonsquare and the perpendicular companion has the same norm.

  Both roots of $(\det a)^2=D^{-1}$ occur by composing with a reflection. If $e_i$ is odd, take either square root of $N_{E/k}(D^{-1})$ in $k$, with direction $\{1,-1\}$. If $e_i$ is even, the two roots have the same norm, namely $D^{-(|E|-1)/(2(q-1))}$, because $(|E|-1)/(q-1)$ is even.
* In the alternating case existence is automatic and
  $$
                      z_i=N_{E/k}\left(\frac{\operatorname{Pf}(H)}
                                                 {\operatorname{Pf}(H b_i)}\right)
  $$
  by the Pfaffian change-of-basis identity.

Taking all independent choices and applying (2) gives a representative and the fixed directions of the entire profile before requiring the scalar vertex to act by one.

## 3. Polynomial size of the programs

We give the implementation details since $|E|$ may be exponential and $b$ depends on the target. The coordinates of $b$ are quadratic in the entries of $T$, and the projections to residues are fixed linear functions, extended arbitrarily off $A$. All further calculations can take arbitrary values on the inputs on which the ordinary isomorphism test has failed. Include that test in the final indicator.

Use the arithmetic branching programs for determinants and polynomial coefficient extraction in [Variable targets, §1](../ClassicalTensorDeterminants/VariableQuiver.md). A program over $E$ with labels linear over $k$ in the inputs gives programs for its $k$-coordinates by replacing every edge weight by its multiplication matrix on a fixed field basis. Start with the coordinate vector for one. All Frobenius maps $x\mapsto x^{q^j}$ are fixed $k$-linear operations. In particular powers with exponents below $|E|$ can be taken by multiplying $O(q e_i)$ such terms according to base-$q$ digits. This implements norms, inverses on nonzero elements, and square tests. Branches choosing a square root in $k$ can use equality indicators $1-(x-y)^{q-1}$ and any fixed lookup table.


For the alternating residue formula form the polynomial
$$
                d(t)=\det(I+t(b_i-I)).
$$
It has constant term one and equals $P(t)^2$ where
$$
      P(t)=\operatorname{Pf}(H+t(H b_i-H))/\operatorname{Pf}(H).
$$
Take the smallest $p^u>n$. Then
$$
             d(t)^{(p^u+1)/2}=P(t)^{p^u}P(t)
                         \equiv P(t)\pmod {t^{n+1}},
$$
because $P(0)=1$. Thus the desired ratio is $1/P(1)$, obtained by summing the first $n+1$ coefficients and inverting. This uses $O(pn)$ concatenated determinant programs with a degree counter, and no variable normal form of $H b_i$.

To impose the scalar condition, consider the fixed direction subgroup on all vertices before that condition. For each of the constantly many scalar values in its projection choose one preimage. Correct the representative to scalar one if possible, using the preimage of the inverse scalar. The new directions are those with scalar coordinate one, then restricted to the original roles. The computations on fixed directions, including taking images under lists of determinant products, use linear congruences modulo $q-1$, for instance by Smith normal form. The resulting membership conditions can be expressed as products of powers equal to prescribed constants, by using generators of the annihilator of a subgroup of $(\mathbf Z/(q-1))^m$ under the dot product. Indeed Smith form reduces this duality to the cyclic case. Thus the tests themselves use just fixed powers, products and equality indicators. The prescribed values may also be inputs.

All sums and products of polynomial length use parallel paths and concatenation. Substituting programs for edge labels increases size polynomially through a bounded number of such stages, as used here. Together with the fixed source preprocessing this proves Theorem 1. $\square$

## 4. Exposing projective roles

We now work over $k=\mathbf F_3$. The input consists of two named systems of bounded-order tensors. Partition the roles into front roles and residual roles. The following are the basic hypotheses.

* On each front role there is an explicit spanning list of projective points, tracked by labels. Require comparison of these lists up to a label bijection, allowing colors and bounded-arity relations on the labels. One can also use lists extracted in polynomial time if all original comparisons and automorphisms extend to the markings.
* Some tuple of at most a fixed $b$ source labels has the following property. Every ordinary automorphism fixing that tuple fixes every label. This is a condition on the label action only. No tuple with that property need be given.
* Each tensor has at most two occurrences of residual roles, counting duals and repeats. Tensors supported just on front roles are allowed.

The data apart from the label system are the named tensors. Call the combined input length $L\ge2$. In each source front space choose a basis from its labeled points, taking a nonzero representative at each selected position. Write $R$ for the total length of these bases. The signs on their vectors are indexed by $x\in\mathbf F_2^R$. Let $H$ be the image on signs of all ordinary source automorphisms fixing every label. It is a binary linear space. We give an explicit linear space $\Lambda_0$ containing $H$.

For the construction it is useful to allow any fixed matching of the labels known to arise from some ordinary comparison. Use the corresponding points to choose target bases, with any fixed representatives. A front map must send the selected basis vectors to the corresponding target basis vectors times $(-1)^{x_i}$. Requiring all the other line matches gives affine binary equations. In coordinates, the two point representatives must have identical supports, and on each support the ratio of corresponding nonzero coordinates times the corresponding sign must be constant. Check label relations as well.

Expand every tensor in these bases in its front positions, using dual bases on duals. Compare the remaining coefficient tensors. For a front multi-index $j$, denote by $\eta_j$ the binary vector counting the chosen front positions modulo two. The target coefficient to compare with the unchanged source coefficient is the original target coefficient times
$$
                         (-1)^{\eta_j\cdot x}.
$$
This holds on duals too. Scalar coefficients give affine constraints or direct zero checks. The other coefficients are an order-at-most-two system of the kind in Theorem 1. The source of this residual system is independent of the front matching.

Double this system as in Section 1, including any scalar vertex required there. Let $W$ be its total space and $\mathcal B\subseteq\operatorname{End}_k(W)$ the unital source algebra generated by the vertex projections and the doubled arrows. Index these generators by $j$, denoting them $M_j$. Use $M'_j$ for their target versions before signing. Projections have $\eta_j=0$ and dual arrows carry the sign of their originals. Choose a word basis $w$ for $\mathcal B$ including the empty word. Start from the identity and close successively under left multiplication by generators, keeping independent words. Word lengths are at most $\dim\mathcal B$. Give each word the weight $\eta_w$ equal to the sum of its letter weights.

Write $M_j w=\sum_u a_{jwu}u$. Form the target words $w'$ in the unsigned generators and require independence and expansions $M'_j w'=\sum_u a'_{jwu}u'$. Impose the equalities
$$
             a_{jwu}= a'_{jwu}(-1)^{(\eta_j+\eta_w+\eta_u)\cdot x}.
                                                         \tag{3}
$$
These again give affine binary equations and zero tests. They say exactly that sending each source generator to its signed target induces an algebra isomorphism. Indeed the map on the basis intertwines all left multiplications by the generators, sends one to one, and the closure tests imply that its image is the whole target algebra. Conversely these conditions follow from any such isomorphism, in particular conjugation by an ordinary isomorphism of the doubled diagrams.

Use $\Lambda$ for the solution set of all the affine equations above. With identical source and target, identical representatives and the identity matching this gives $\Lambda_0$. It is computed entirely on the source. In every matched comparison the homogeneous rows are the same, since the supports in all checks agree. Thus $\Lambda$ is a translate of $\Lambda_0$, and the subset actually realized is a translate of $H$, by taking differences with one actual comparison. Define
$$
                           h=\dim\Lambda_0-\dim H.
$$

**Theorem 2.** Under the basic hypotheses, suppose $h\le C\log_2 L$ for a fixed $C$. Then comparison subject to any fixed number of simultaneous determinant products is deterministically polynomial-time many-one reducible to ordinary three-tensor isomorphism over the same field. Neither $H$ nor $h$ needs to be supplied.

This includes the sign of a single orthogonal role carrying other arbitrary couplings within the indicated index bounds. For example that role can occupy both residual positions of a tensor with several front positions. The sign equations can also involve the front roles.

## 5. A structural bound for the missing signs

We give criteria for the numerical hypothesis in Theorem 2. Retain the involution on $A=\operatorname{End}_{\mathcal B}(W)$ of Section 1. Let $t$ be the number of simple factors of $\mathcal B/\operatorname{rad}\mathcal B$, and let $u$ be the number of **fixed symmetric** factors of $A/\operatorname{rad}A$ in the classification of Section 2. For $z\in\Lambda_0$, denote the corresponding automorphism of $\mathcal B$ by $\alpha_z$. It acts on each generator by the prescribed sign, so $\alpha_z\alpha_{z'}=\alpha_{z+z'}$.

Let $K\le\Lambda_0$ consist of the $z$ such that $W$ twisted by $\alpha_z$ is isomorphic to $W$ as a module. Put $r=\operatorname{codim}_{\Lambda_0}K$. Then
$$
                              h\le r+u+1 .                 \tag{4}
$$
If $W$ is projective as a $\mathcal B$-module, then $r\le v_2(t!)$ and $u\le t$, so in particular $t=O(\log L)$ suffices. This includes every semisimple $\mathcal B$ with this bound on $t$, without restrictions on simple degrees or multiplicities.

**Proof.** For each $z\in K$ take an ordinary intertwiner $T_z$ from the doubled system to its version signed by $z$. The self-adjoint elements $b_z=T_z^*T_z$ split into at most $2^u$ classes under congruence in $A^\times$. Indeed the quotient proof of Section 2 compares any two such elements. On fixed symmetric factors one needs equality of determinant square classes, on all other factors there is no obstruction. To lift $a_0^*b_y a_0=b_z$ modulo the radical, use the involution $v\mapsto b_z^{-1}v^* b_z$ and the odd-order correction applied to $b_z^{-1}a_0^* b_y a_0$.

If $a^*b_y a=b_z$, then $T_y aT_z^{-1}$ is an isometry of the two signed diagrams from $z$ to $y$. It also works from zero to $y+z$, because the same sign on both sides of any one arrow equation cancels. Thus the subgroup of signs realizable in $K$ by isometries has index at most $2^u$. The pairs consisting of a realizable sign and the corresponding action on the scalar vertex form a subgroup of $K\times k^\times$, by the same cancellation. Requiring the scalar action to be one costs at most a factor two and gives exactly $H$. This proves (4).

If $W$ is projective, it is determined among projectives by its top $W/IW$, where $I=\operatorname{rad}\mathcal B$. In fact an isomorphism of tops lifts by projectivity to maps both ways, necessarily surjective by nilpotence, hence invertible. The kernel of the permutation on the $t$ factors preserves the top up to isomorphism because each factor has only one simple module type. Therefore the index of $K$ is at most the order of a two-subgroup of the symmetric group on $t$ letters. Projectivity also gives a surjection from $A$ to the endomorphism algebra of the top over $\mathcal B/I$. Its kernel acts trivially on all the successive layers for $I$, so is nilpotent. Its target is a product of at most $t$ simple factors, proving $u\le t$. $\square$

For a family with many possible signs, use a front space with basis $e_{ij}$ for $1\le i,j\le n$ and individually colored basis lines. Give the residual space $V=k^n\otimes k^s$ its dot product and include the tensor
$$
                     \sum_{i,j} e_{ij}\otimes(E_{ij}\otimes I_s)
                  \quad\text{in the front space tensored with }\operatorname{End}(V).
$$
Include the inverse form too, which every isometry automatically preserves. The two arrows for the form and its inverse identify $V$ and its dual and provide both off-diagonal matrix units. Thus the image algebra on those two vertices is $M_{2n}(k)$ acting with multiplicity $s$. The two unused scalar vertices would contribute just two extra field factors. There are at least $2^{n-1}$ possible front signs, from conjugation by $\operatorname{diag}(\epsilon_i)\otimes I_s$, with signs $\epsilon_i\epsilon_j$. Word equations take account of their dependencies without enumerating these possibilities.

## 6. Proof of Theorem 2

### Covering affine spaces

Write $m$ for the number of determinant conditions and put $D=\lceil C\log_2 L\rceil +m$. Within a realized front matching, if the set of solutions to the determinant conditions is nonempty then its projection to the sign coordinates is an affine subspace of $\Lambda$ of codimension at most $D$. Indeed take one solution and the image of the label-fixing source automorphisms in $H\times\mathbf F_2^m$ under their front signs and determinant products. Its kernel on the last $m$ coordinates projects to a subspace of codimension at most $m$ in $H$.

Use the following explicit polynomial-size list meeting every affine subspace of $\mathbf F_2^R$ of codimension at most $D$. For $R=0$ take the empty vector. Otherwise use a binary extension field of size $Q$ the first power of two greater than $(R+1)2^D$, and take all vectors
$$
             y(a,c)_j=\operatorname{Tr}_{\mathbf F_Q/\mathbf F_2}(c a^j),
                  \qquad 0\le j<R,\qquad a,c\in\mathbf F_Q .
$$
An irreducible polynomial of the required degree can be found by enumeration and trial division since $Q$ is polynomially bounded. For every nontrivial binary character the average on this list is at most $(R-1)/Q$ in absolute value. Indeed averaging over $c$ gives zero unless $a$ is a root of the nonzero polynomial of degree less than $R$ specified by the character. For an affine space of codimension $d\le D$, expand its indicator as the signed average of its $2^d$ annihilating characters. Its average over the list is at least $2^{-d}(1-(2^d-1)(R-1)/Q)>0$.

The equation matrix of $\Lambda$ is the same as for $\Lambda_0$ on the source, indexing the equations by the nonzero source coefficients and line supports. The right hand side $\rho$ depends on the matched target. Fix a linear right inverse $P$ on the image of the equation matrix, extended linearly to the ambient space. Choose a fixed surjection $J_0:\mathbf F_2^R\to\Lambda_0$. For consistent equations the list
$$
                              x=P\rho+J_0 y(a,c)
$$
hits all the required spaces by taking their affine preimages.

### Ordinary tests

Use the guarded arithmetic and anchor constructions of [Two projective frames, §§2–3](../TensorDeterminantDescent/ProjectiveAnchors.md). Here are the details relevant to the variable systems.

Take a conjunction over source tuples of at most $b$ labels, including the empty tuple. For each tuple take a disjunction over target images. In each branch require an ordinary comparison of the original systems including the specified matches. For each source label take as its family of guards the same test with its individual target image also prescribed, one test per possible image. Some source tuple has the property in Section 4. For that tuple and any branch satisfying the mandatory ordinary comparison, each family has a unique true guard, since two comparisons with the same prescribed tuple image differ by an automorphism fixing the tuple.

With unique true guards one may test the output of any polynomial-size arithmetic branching program in their indicators against a field constant. Use additive variables for path sums at each vertex. For multiplication by an indicator split a value into a sum over the corresponding family, enabling a summand only when its guard holds, and use the indicated summand. Use linear equations for the other operations. If uniqueness fails, the evaluation given by any consistent choice of one true guard per family remains feasible, by putting the entire value on the chosen guard. Equality tests on an output, one per field value, therefore supply new guard families of the same kind. The property persists through a bounded number of program layers, allowing changes between the two fixed arithmetic fields $\mathbf F_3$ and $\mathbf F_2$.

For clarity, additive variables use translations on finite torsors with the translations named. Addition equations use the graphs of group operations with constants shifted at one end. Enable a variable by placing the source of its private guard at position zero and its target at every other position on both sides. A nonzero translation exists precisely on success. Finite sets use their split coordinate algebras. Direct sums of decorations with the algebra acting by projections implement the independent tests at the positions. A disjunction uses binary variables with sum one enabled respectively by its alternatives. These constructions use bounded-order tensors over $\mathbf F_3$ even for binary arithmetic. A bounded number of layers costs polynomial size. Pack by [One three-tensor carrying three arbitrary determinant characters](../DeterminantCharacterReductions/ThreeCharacters.md) with trivial characters.

The target basis matrices are linear in the image indicators. Compute their inverses by minors and determinant inversion. Changes of basis on the target entries have bounded tensor order. Each target word uses a polynomial-length matrix product. Obtain the coefficients of its left multiplication from the independent vectorized word columns by the linear system programs in [Variable targets, §1](../ClassicalTensorDeterminants/VariableQuiver.md). In a genuine matching all support, independence, consistency and label relation requirements hold by the mandatory comparison. The right sides $\rho$ use just these entries, ratios of nonzero entries and fixed finite tables. Test their values by ternary arithmetic, then use binary arithmetic for each candidate $x$ on the list. Use the resulting bit indicators to form the signed target entries over $\mathbf F_3$. For a front role with basis matrices $M,M'$ its determinant contribution is
$$
                        (\det M'/\det M)(-1)^{\sum_{i\text{ in the role}}x_i}.
$$
Divide the requested products by their front contributions. Take a disjunction over the list of the residual tests of Theorem 1 with these adjusted prescriptions. This uses a bounded number of program layers.

For soundness use the tuple giving unique images. An accepting branch there evaluates the stated tests exactly. Its successful candidate gives all front matches and scalar coefficients, and the residual comparison realizes precisely the remaining tensor equations and requested determinants. For completeness use the images under a single prescribed comparison at every source tuple. Even where guard choices are ambiguous, evaluate consistently at those images. The affine space for this matching contains the projection of the prescribed solution, so the list meets the entire feasible coset somewhere. The successful sample may use different signs from the original comparison. Thus every source tuple has an accepting branch, proving Theorem 2. $\square$

The logarithmic hypothesis controls the gap between algebra transport and actual isometry on the specified module. Word relations alone assert only transport of the algebra. See [Removing the sign-codimension bound](AffineWitnesses.md) for a different treatment under further hypotheses on the module, including projective modules. For general tensors these arguments supply neither the projective markings nor a bound on that gap.
