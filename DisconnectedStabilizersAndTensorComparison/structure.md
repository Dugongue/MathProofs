# Central operators, tensor moments and Sylow normalizers

## 1. The comparison problem

Take the explicit finite-field tensor model with named spaces, repeated and dual slots and simultaneous equations on products of determinant powers. Let $k=\mathbb F_q$ have characteristic $p$, $V=\bigoplus_i V_i$, and $G=\prod_i\mathrm{GL}(V_i)$. Write $H$ for the homogeneous stabilizer of the source and $X$ for the comparison set. Either $X$ is empty or $X=gH$. We allow a fixed direct sum of spaces as an auxiliary vertex by adding the coordinate inclusions as tensors. Its action is then forced. Zero spaces may be removed. If the group is trivial the question is decided directly.

All the UP criteria below require their structural assumptions only on positive instances. They give total UP statements for families guaranteeing those assumptions, and promise statements otherwise. They use the local [arithmetic and graded sections](../FiniteFieldTensorEPAudit/circuits.md), and in a separate bounded-size case the [bounded-width flag proof](../UnambiguousTensorComparison/structure.md). They do not require the global Lie-type frame selectors or a supplied stabilizer order.

Use reduced echelon encodings of all subspaces. A procedure with a unique transcript means a polynomial-time verifier of the output and of exactly one complete calculation on the specified inputs. Use the fixed polynomial caps, sorted complete factorizations, free-coordinate choices and padding of the arithmetic proof. Failed arithmetic certificates invalidate a word. In particular they cannot make a failed trial into an affirmative reason to proceed to the next trial.

For a unital subalgebra $A\le\prod_i\operatorname{End}_k(V_i)$ let $J(A)$ denote its Jacobson radical. We use either of two regimes.

* Over arbitrary fields require $A/J(A)$ commutative.
* Over fields of bounded size allow $A/J(A)$ to have all simple modules of bounded dimension over $k$, with a fixed bound. The number of simple factors and the dimensions of the radical layers can grow.

The radical has a unique certificate as a nilpotent two-sided ideal with semisimple quotient. Semisimplicity can be tested by the linear separability equations in [the filtration argument](../FiniteFieldTensorEPAudit/counting.md). Indeed a separability tensor averages any projection onto a submodule, and conversely a semisimple algebra over a finite field becomes a product of full matrix algebras after scalar extension. Matrix units give a separability tensor there and linear consistency descends. We use the [matrix coordinate construction](../FiniteFieldTensorEPAudit/circuits.md) on semisimple quotients.

## 2. Sections for algebra units

**Lemma 1.** For prescribed invertible $r$ one can decide whether $X\cap rA^\times$ is nonempty, and count this intersection, with a unique transcript. For $K=H\cap A^\times$ one also obtains generators of $K\cap(1+J(A))$. In the bounded-field regime one obtains generators of $K$ itself.

**Proof.** Pull the target back by $r^{-1}$ and divide each prescribed determinant value by the character of $r$. Introduce one new vertex $W=A$. On both sides put the same endomorphisms of $W$ given by right multiplication by each basis element of $A$. Include the linear maps
$$
                      W\longrightarrow V_i,\qquad b\longmapsto b_i v
$$
for all basis vectors $v$ of $V_i$. All these data are tensors of order two. The action on $W$ must commute with right multiplication, so it is left multiplication by its value $a$ at $1$. Invertibility means $a\in A^\times$. The evaluation maps force the original actions to be exactly the blocks of $a$. Conversely each such tuple determines one auxiliary action. This construction enforces membership in $A$ even when it is smaller than its double commutant.

Filter all these modules by powers of $J=J(A)$, including $W$ with its left regular action. The action on their grades has algebra the image of $A/J$, faithfully because of $W/JW$. Its kernel on units is $1+J$. In the first regime the graded algebra is commutative reduced. Apply the section proof to those fixed flags and that algebra. All successful graded maps have equally many lifts, namely the order of the homogeneous strict triangular kernel. The strict triangular calculation gives its generators. The product of the graded count and the kernel order counts the intersection exactly, since the extra vertex has a unique action once the original maps are fixed.

In the second regime split each grade into simple modules for $A/J$ and refine its flag by taking successive sums. One may use the matrix units on each factor and an ordered basis in the first diagonal idempotent space, transporting it by the first column of matrix units. All units preserve this refinement, and its width is bounded. Apply the bounded-width flag algorithm to the augmented system, imposing the adjusted determinant equations. A nonempty solution set is a coset of the homogeneous subgroup returned there. Its order is the required count. This proves the lemma. $\square$

The same lemma works on the specified subalgebra that is the inverse image of any unital subalgebra of $A/J$ in the commutative case. Its radical is still $J$, since the smaller quotient is reduced.

**Lemma 2.** If $A$ has been determined uniquely on positives, and $H\le A^\times$ there, UP comparison requires no target algebra and no order count beyond the section test.

**Proof.** Guess an echelon subspace $W=rA$ of block maps to the target. We detail how to obtain a representative without guessing any matrix basis. Check $WA\subseteq W$ and compute $\overline W=W/WJ$. For an actual translate this is a free rank-one right module over $\overline A=A/J$. In each factor $M_t(E)$ take an ordered $E$-basis $w_1,\ldots,w_t$ of $\overline W e_{11}$, rejecting the wrong dimension. The element $\sum_i w_i e_{1i}$ generates that factor as a right module, since right multiplication by $e_{j1}$ yields $w_j$. Sum over the factors and lift to $r_0\in W$ by fixed linear solving. In a genuine translate $r^{-1}r_0$ is a unit modulo $J$ and therefore a unit. Require invertibility, $r_0 A=W$, and nonempty intersection in Lemma 1. If $X=gH$ and $H\le A^\times$, the only successful subspace is $gA$. On negatives the intersection check always fails. $\square$

## 3. Exact matrix spans and mixed tensor moments

For a finite matrix group $L$ write $k[L]$ for its span in the specified representation, a unital associative algebra.

**Lemma 3.** In either regime of Lemma 1 one can recover $k[K]$ with a unique transcript, where $K=H\cap A^\times$. Moreover, for every fixed $b$ one can recover the simultaneous span
$$
 \operatorname{span}_k\left\{
      \bigoplus_{0\le i,j\le b} g^{\otimes i}\otimes(g^{-t})^{\otimes j}
                         : g\in K\right\}.                            \tag{1}
$$
In (1) matrices act on the direct sum $V$, and the $(0,0)$ summand is one. Any polynomial number of these fixed-degree operations is permitted.

**Proof.** In the bounded-field regime take span closure of the identity under right multiplication by the images of the generators returned by Lemma 1. The dimension bounds the number of enlargements. We give a separate method for the commutative-quotient case, where a generating set of the toral image is unnecessary.

First justify the following internal span test. Suppose a finite group $L\le R^\times$ lies in a known algebra $R$ with commutative semisimple quotient. Write $J=J(R)$, $\pi:R\to R/J$ and $U=L\cap(1+J)$. Then
$$
 k[L]=R\quad\Longleftrightarrow\quad
        k[\pi(L)]=R/J\quad\text{and}\quad
        J=\sum_{u\in U} R(u-1)R.                                    \tag{2}
$$
The ideal on the right is contained in $J$. If $k[L]=R$, the quotient by that ideal is an image of the abstract group algebra of $L/U$. The group $L/U$ has order prime to $p$ since it embeds in the units of a product of fields. Thus the quotient is semisimple by averaging and the ideal contains $J$. Conversely put $S=k[L]$. If the two tests pass, $R=S+J$, and replacing the two outside coefficients in the ideal by elements of $S$ modulo $J$ gives $J\subseteq (S\cap J)+J^2$. Taking powers gives $J^i\subseteq S+J^{i+1}$, so nilpotence gives $J\subseteq S$ and $R=S$.

For the ideal in (2) it suffices to use generators of $U$ by the identity $uv-1=u(v-1)+(u-1)$. The first test uses only orders. Check that the order of $L$ decreases strictly on restriction to the inverse image of every maximal proper unital subalgebra of $R/J$. For a product of fields these are restriction of one field to a maximal proper subfield or identification of two isomorphic fields by a field isomorphism. Indeed each projection of any subalgebra uses one field factor of that subalgebra. If all projections are onto, they are isomorphisms on the factors used, and distinct projections must share a factor for the subalgebra to be proper. The list has polynomial size.

For $k[K]$, guess $R\subseteq A$. Require $|H\cap R^\times|=|K|$ by Lemma 1 and require (2) for $L=H\cap R^\times$. The kernel generators and all restriction orders come from that lemma. This forces $R=k[K]$. The true $R$ is eligible since its image in $A/J(A)$ is commutative reduced and the kernel is nilpotent.

For (1), impose the algebra constraint $A$ by the auxiliary vertex of Lemma 1 and add the direct sum $V$ and the mixed tensor spaces with structure tensors forcing their actions. For example include the identity map from each indicated tensor product of $V$ and $V^*$ to its new coordinate copy, interpreted as a tensor. All extra actions are uniquely determined by $g$. The number of slots is bounded here. Retain the original representation and all auxiliary actions, forming an enlarged homogeneous group $L$ of known order $|K|$. Its span has commutative semisimple quotient. Indeed over the algebraic closure each original or regular module has a flag with one-dimensional factors by the radical filtration and the commutative quotient. Duals, tensor products and direct sums also have such flags. Thus in a joint basis the group is triangular and its algebra has commutative image modulo a nilpotent ideal. This descends since the ideal generated by all commutators is nilpotent already over $k$.

Guess the enlarged span $R$ in the full block algebra, requiring a commutative semisimple quotient. Use Lemma 1 on the enlarged system for $R$ and its restrictions. Check $|L\cap R^\times|=|K|$ and apply (2). This forces $R=k[L]$. Project the resulting linear space to the indicated simultaneous blocks to get (1). The mixture of degrees is important because the same $g$ must occur across all blocks. All spaces have polynomial dimension for fixed $b$. $\square$

### Representation constructions of polynomial total size

The same argument applies to a more general list of moment coordinates. Suppose a polynomial-size family of auxiliary spaces and explicit structure tensors forces, for each $g$, exactly one action tuple on those spaces, and these actions are representations. Suppose also that a triangularizable group on the original spaces has triangularizable image jointly on the auxiliary spaces over the algebraic closure. In the bounded-field regime assume the auxiliary matrices can be evaluated on known generators. Repeating the proof of Lemma 3 gives the exact simultaneous span on all indicated blocks. This includes constructions from direct sums, duals, tensor products, submodules and quotient modules with explicit structure maps. Use the inclusion or projection tensor for a prescribed submodule or quotient of a representation already forced. Injectivity or surjectivity gives uniqueness. Triangularizability passes to submodules and quotients by intersecting or projecting the invariant flags and deleting repetitions. The **total explicit size**, including all intermediate structure tensors, is the relevant bound.

Here are two larger-degree examples.

1. Any polynomial list of determinant characters with polynomial-bit signed exponents can be included by adding lines and the corresponding homogeneous determinant equations. These representations automatically have one-dimensional factors.
2. In bounded characteristic the simultaneous list of all entrywise Frobenius powers $g^{[p^i]}$ for $0\le i< [k : \mathbb F_p]$ has polynomial cost. From a space $W$ force the action on $W^{\otimes p}$ and its symmetric quotient $\operatorname{Sym}^p W$. In the quotient, the pure powers $e_j^p$ of the coordinate vectors are linearly independent and span an invariant subspace, since the $p$-th power of a linear combination has no mixed terms in a commutative algebra in characteristic $p$. In that basis the action is the entrywise $p$-th power. Force the action on a fresh copy of dimension $\dim W$ by the injection of this basis, and continue from the copy. Each stage has cost polynomial in $\dim W$ with exponent depending on the characteristic bound, independently of how many earlier powers have been taken. The injection is a linear map on the fresh basis, with no claim that the vector power function itself is $k$-linear.

One may include mixed tensor products of a fixed number of these blocks and their duals. Thus the linear-contraction rules below include expressions of potentially exponential ordinary degree, subject to this representation size condition.

## 4. Detecting the entire stabilizer by central operators

For a set of block operators $B$ write $C(B)$ for its commutant in the block endomorphism algebra. Fix a rule $B(L)$ assigning a block subspace to each subgroup $L\le H$. It may depend on the source tensors. Require two properties.

1. If $L\le H$, then $B(L)\subseteq B(H)$.
2. For $L=H\cap A^\times$ in either specified regime, $B(L)$ can be recovered with one transcript using the description of $A$ and the input.

**Theorem 4.** Suppose on positives that $B(H)$ commutes with $H$ and $C(B(H))$ lies in the selected regime of Section 1. Then comparison is in UP. The order of $H$ also has a unique transcript on that family.

**Proof.** Guess $B$ in echelon form. Form $A=C(B)$ by linear equations and check the required regime. Set $K=H\cap A^\times$ and require
$$
                              B=B(K).
$$
By the first property $B\subseteq B(H)$. Hence the whole group $H$ centralizes the guessed $B$, which forces $K=H$ and $B=B(H)$. The true subspace passes. Lemma 1 now gives the order, and Lemma 2 gives one comparison transcript. On negatives even an incorrect fixed point fails the final comparison test. $\square$

Here are explicit rules with these properties.

* For abelian stabilizers use $B(L)=k[L]$. Thus an arbitrary abelian rational stabilizer suffices if its commutant has commutative semisimple quotient, with the bounded-field relaxation as before. There is no bound on its order or on the number of generators of its Sylow subgroups.
* Take the span of the values of any fixed group word on $L$, or a polynomial list of words of uniformly bounded length. More generally use block-valued polynomial expressions in a bounded number of group matrices and their inverses with uniformly bounded degrees and explicitly supplied coefficients. Each expression is a linear contraction of a tensor product of the feature arrays in (1), one per independent group variable. Use the same array for repeated occurrences of a variable by taking the required degree in its tensor powers. Independent choices span the tensor product of the separate spans. Thus Lemma 3 and linear algebra give the exact output span. One can take sums, products and algebra closure of such subspaces by linear closure. Centrality is required of the resulting operators on $H$, even if the operators are singular. For example, for each independent group variable one may also use the list of representations just constructed, so that exponents in determinant characters or in bounded-characteristic Frobenius powers need not have bounded numerical size.
* If $H$ has nilpotency class at most a fixed $c$, use the left-normed commutator of length $c$, with the single variable for $c=1$. All its values commute with $H$, since one more commutator is trivial. Algebra closure gives the span of the last lower central term. To see the generation assertion, the subgroup generated by the simple commutators of a fixed length is normal by invariance. Commuting products with an additional element and expanding by the commutator identities gives the next term inductively. In this case the criterion involves just the action of the last term. This assertion imposes the stated condition on its commutant.

In module terms the first regime for $C(B)$ means that on each named space the representation of the algebra generated by $B$ is a sum of pairwise nonisomorphic indecomposables. Indeed for a decomposition $\bigoplus_i M_i^{m_i}$, with distinct indecomposable types, the endomorphism algebra modulo its radical is the product of $M_{m_i}(E_i)$ for the residue division fields of the endomorphism rings of the $M_i$. For clarity, the endomorphism ring of an indecomposable finite-dimensional module is local by the kernel-image decomposition for high powers. A nonunit is nilpotent, and every multiple of that nonunit is a nonunit and hence nilpotent, putting it in the radical. A composite through a distinct indecomposable cannot be invertible since that would realize a direct summand. Thus reduction of the equal-type blocks modulo their local radicals is a surjective algebra map to the displayed product. Each single off-type entry, or single equal-type radical entry, lies in the radical of the full algebra. Indeed its product on the left by any endomorphism has at most one nonzero column of blocks and a diagonal entry in the local radical, so identity minus that product is invertible. This proves the formula. Finite division rings are fields. The second regime allows bounded $m_i[E_i : k]$, and the indecomposables themselves may have arbitrarily large dimensions.

## 5. Central subgroups from the defining prime

There is a variant for unbounded word lengths. Work in the commutative-quotient regime. For $K=H\cap A^\times$ as in Lemma 1 the subgroup
$$
                        U=K\cap(1+J(A))
$$
is the unique Sylow $p$-subgroup of $K$, since the graded image has order prime to $p$. Use its generators and the [prime-group procedures](../FiniteFieldTensorEPAudit/structure.md). For a $p$-group $P$ consider a subgroup $D(P)$ satisfying
$$
             P_1\le P_2\quad\Longrightarrow\quad D(P_1)\le D(P_2).
$$
Require $D(P)$ to be characteristic, computable by generators from $P$ with a unique transcript, and contained in $P$.

**Corollary 5.** Let $P_*$ be a Sylow $p$-subgroup of $H$. Require $D(P_*)\le Z(H)$ and $C(D(P_*))/J(C(D(P_*)))$ commutative on positives. Then comparison is in UP. Neither $|P_*|$ nor generators for it need be supplied.

**Proof.** Guess $B$ as in Theorem 4, and use the check $B=k[D(U)]$. On positives $U$ lies in some Sylow subgroup, conjugate to $P_*$. Its image under $D$ therefore lies in $D(P_*)$ by centrality and monotonicity. Thus $K=H$ and $U$ is a Sylow subgroup of $H$. Conversely the true $B=k[D(P_*)]$ passes by the same argument. Lemma 2 finishes. $\square$

Examples of $D$ include any specified term $\gamma_c(P)$ of the lower central series, with $c$ of polynomial size. To compute the next term take the normal closure in $P$ of the commutators of generators of the previous term with generators of $P$. Modulo that closure the two subgroups commute, proving equality. Normal closure adds conjugates until stabilization, compressing within the given $p$-group after each round. Every strict increase at least doubles the subgroup order.

Another example is the subgroup generated by elements of order $p$ on the promise that **every order-$p$ element of $H$ is central**. In this case, for every $U$ encountered that subgroup equals $\Omega_1 Z(U)$, the elements of the abelian center killed by $p$. This last expression need not be monotone without the promise. To compute the center in defining characteristic, use the common unitriangular flag of $U$, obtained by taking successive fixed spaces. Impose commutation with generators by extra endomorphism tensors when $U=H\cap(1+J(A))$, using the regular-vertex construction and requiring trivial action on the radical grades. This gives generators by the strict triangular procedure. Equivalently use the following general method for a supplied triangular $p$-subgroup.

Filter the whole upper unitriangular group by clearing entries of increasing distance above the diagonal, splitting each entry into prime-field coordinates. The resulting steps have central factors of order $p$. Maintain subgroups by triangular sifting with one pivot generator per nonzero factor, removing its required power by the leading coefficient. Closure includes $p$-th powers and conjugates of deeper generators by previous generators and their inverses, as in the prime-group procedure. Each inserted pivot increases the number of occupied coordinates. At each stage of a centralizer calculation impose that the commutators with the given generators vanish in the next central factor. On the current subgroup this list is a homomorphism to an elementary abelian group by centrality. Its kernel is generated by commutators and $p$-th powers, their normal closure, and the words from a basis of linear dependencies of the images. This follows by passing to the elementary abelian quotient. For the abelian center impose vanishing of $p$-th powers similarly, since powering is a homomorphism there. Thus no trial over all $p$ possible exponents is needed even for large characteristic.

## 6. Normalizers of characteristic subgroups

Centrality can also be replaced by an enumerable action. Fix a characteristic subgroup rule $D(P)$ on $p$-groups, computable by generators. Use either regime in Section 1 for $A=C(D(P))$. Assume that for each candidate considered we can list the automorphisms of $D(P)$ without repetition and with one complete transcript in polynomial time. Also assume the same for isomorphisms of two such subgroups when comparing them. Imposing explicit size bounds and rejecting outside the chosen class is allowed. These requirements concern the abstract groups, independently of the matrices realizing particular maps.

**Theorem 6.** Suppose on positives $H$ has a normal Sylow $p$-subgroup $P_*$, the true $D(P_*)$ satisfies the listing hypotheses, and $C(D(P_*))$ satisfies the algebra condition. Then comparison is in UP. No bound is required on the dimension of a Sylow flag quotient, or on the size of the group $P_*$ itself.

We first explain two verification operations.

**Intertwiners.** For a prescribed isomorphism $\alpha:D_1\to D_2$ in block matrix representations, decide if there is a block invertible $r$ satisfying $r x=\alpha(x) r$ for all $x\in D_1$, and if so produce one by fixed rules. On each named pair take the commutant algebra of the direct sum of the first representation and the second pulled back along $\alpha$. This is obtained from linear equations on the generating tuple. The two projections $e,f$ onto the summands are idempotents in this algebra $R$. Modulo $J(R)$ they must have equal ranks in each matrix factor if the summands are isomorphic. Conversely if the ranks agree, use bases of the images in each factor to construct mutually inverse corner maps $\bar r\in\bar f\bar R\bar e$ and $\bar s\in\bar e\bar R\bar f$. Lift linearly and sandwich by the projections. The product $sr$ differs from $e$ by a nilpotent in $eJ(R)e$, and similarly for $rs$ and $f$. These products restrict to invertible operators on their respective summands, proving that $r$ is an isomorphism there. Combining the blocks gives the required map. All other invertible intertwiners form $r\,C(D_1)^\times$. Lemma 1 therefore counts the comparisons inducing $\alpha$, including the case of a homogeneous system on one side.

**Unique subgroups.** Guess a $p$-subgroup $P\le H$ by the unique triangular code of the [prime-group proof](../FiniteFieldTensorEPAudit/structure.md). Use the successive common fixed-space flags of $P$ on the named vertices, with fixed splittings, to define the coordinate order for its code. Require recomputation of these flags and sifting tables. Membership of each generator in $H$ is a direct tensor test. The order is read from the pivots. There is one record per embedded subgroup, even when the group has many generating tuples.

**Proof of Theorem 6.** On each side guess $P$, compute $D=D(P)$ and form $C(D)$. Compute $|N_H(D)|$ by summing the self-comparison counts for all the prescribed automorphisms. Each normalizing matrix induces exactly one automorphism. Require
$$
                         |P|=|N_H(D)|_p.                            \tag{3}
$$
Here the subscript denotes the largest power of $p$ dividing the order. The true Sylow subgroup passes since $P\le N_H(D)$. Conversely if $P$ were properly contained in a larger $p$-subgroup $S$, then $N_S(P)>P$. Indeed the $P$-action on $S/P$ has a positive multiple of $p$ fixed points, since $P$ fixes the identity coset. The fixed cosets are precisely $N_S(P)/P$. But $N_S(P)\le N_H(D)$ by characteristicity, contradicting (3).

On positives the Sylow subgroup is unique on each side. Every comparison carries the source $D$ to the target $D$. Run all listed isomorphism tests by the intertwiner procedure in fixed order, accepting if at least one comparison count is positive. Sum the counts or use a Boolean disjunction after checking the entire transcript. Guessing just one successful isomorphism would introduce multiplicity. The transcript is unique, and an empty comparison cannot pass. $\square$

For example take $D(P)=\Omega_1 Z(P)$, computed as in Section 5. If $a$ is its dimension over $\mathbb F_p$, the bound $p^{a^2}$ polynomial in input length suffices. Use triangular pivot generators for its ordered vector basis and list invertible matrices on these bases. This can hold even when the number of generators of $P$ grows.

More generally suppose the true Sylow subgroups need not be normal, but on each side a fixed procedure supplies a $p$-subgroup contained in a unique Sylow subgroup. Restrict the guesses to Sylow subgroups containing the supplied subgroup. If the algebra and listing conditions hold for these Sylow subgroups, Theorem 6 still gives UP. In fact every pair of Sylow subgroups is related by some comparison on a positive input, since the target homogeneous group acts transitively by conjugation on its Sylow subgroups. The test needs only one comparison carrying the characteristic subgroups to each other. The two supplied subgroups need no compatibility.

## 7. Explicit disconnected examples and limitations

Consider one vertex $W=k^m\oplus k\oplus k^n$ with $m,n\ge1$, and a line $T$. Supply as named endomorphism tensors on $W$ every elementary map from the last summand to the first, extended by zero. Also include a nonzero map from $T$ to a fixed line in the first summand. Matrices commuting with the elementary maps have exactly the form
$$
                  \begin{pmatrix}
                    a I_m& b& C\\
                    0& d& e\\
                    0& 0& a I_n
                  \end{pmatrix}.
$$
Indeed commutation forces preservation of the sum of the images and the intersection of the kernels, and the induced first and last blocks must intertwine every rectangular matrix, hence are the same scalar. The map from $T$ forces its action to be $a$. Impose the homogeneous equation $\det(W)=\det(T)^{m+n+1}$ on the two action matrices. This forces $d=a$. Finally impose $\det(T)^s=1$ for $s>1$ dividing $q-1$.

The stabilizer is the direct product of the $s$-th roots of unity and the full three-block upper unitriangular group of block sizes $m,1,n$. Its commutator subgroup is the full additive space in the top-right block, by the elementary rank-one commutators. Its commutant on $W$ has exactly the displayed form with unrestricted $a,d$ and has commutative semisimple quotient, and on $T$ it is scalar. Thus Theorem 4 applies with the ordinary commutator, including on independent changes of bases of the tensors. The algebraic stabilizer is smooth and has $s$ rational components. Its Sylow $p$-subgroup on $W$ has successive radical dimensions $m,1,n$ in ascending flag order. The image-kernel refinement of the [Sylow flag criterion](../UnambiguousTensorComparison/structure.md) leaves these dimensions unchanged. In fact the first common kernel is the first block and the second is the first two blocks. Both outer dimensions can grow arbitrarily. Products on separate vertices give unbounded component counts even at $q=3$.

At the other extreme, if $H$ acts trivially on a large space, the algebra $k[H]$ is scalar there and its commutant is the full matrix algebra. The central word criteria may then fail even though a rigid comparison itself has just one witness. For general nonabelian $H$ the center of a smaller subgroup need not lie in the center of $H$, so taking the center in place of a monotone rule is not justified by Theorem 4. Thus these arguments do not settle unrestricted UP membership. They explain one way to use the actual tensor equations to certify completeness. Restricting by an auxiliary regular module and testing entire algebra sections requires information beyond individual membership probes in a hidden coset.
