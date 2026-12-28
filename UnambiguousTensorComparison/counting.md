# A unique certificate at the full stabilizer order

## 1. The theorem and its limits

Use the [dense comparison model](../FiniteFieldTensorEPAudit/circuits.md) over an explicitly given finite field $k$ of characteristic $p$. Take an explicit tuple of spaces of total dimension $n$, tensors with primal and dual slots, and any simultaneous prescribed products of signed powers of the determinants. For source $x$ and target $y$, let $X$ be the set of comparisons and $H_x,H_y$ the two self-comparison groups with homogeneous determinant constraints. Write $h=|H_x|$. Either $X$ is empty or $X=gH_x$ with $gH_xg^{-1}=H_y$. This includes ordinary tensor isomorphism and its special-linear version.

**Component hypothesis.** For $H=H_x$, put
$$
        G=H/O_p(H),\qquad F=F(G),\qquad T=C_G(F)/Z(F).
$$
Among the nonabelian simple direct factors of $\operatorname{soc}(T)$ of Lie type in characteristic $p$, require that those above the polynomial order cutoff in [the class selection proof](matrix.md) have a unique frame procedure. The [classical frame theorem](algebra.md) supplies all classical types with ordinary linear, unitary, symplectic and orthogonal forms, at every rank, including the small characteristics. The [bounded-rank procedure](lang.md) supplies triality, exceptional types and special twists. Thus together the proposed selectors cover the entire hypothesis. Stating it explicitly isolates the dependence on the two procedures. There is no restriction on orders of the other components, the radical, the permutation image or the number of factors. In particular solvable $H$ satisfies the hypothesis.

**Theorem 1.** There is a polynomially balanced binary relation with a deterministic polynomial-time verifier returning a positive integer $M$ on accepted words, with these properties.

1. Every accepted word implies $X\ne\varnothing$ and $M\mid h$.
2. On every positive input satisfying the component hypothesis exactly one word has $M=h$. Every other word has $M\le h/2$.
3. The corresponding one-sided relation on $x$ has the same full-order uniqueness, without a comparison target.

The relation has no signed weights. The verifier uses the previous group and arithmetic certificates as specified below. Any extra class of components with a transport-compatible model and a unique frame procedure can be included with the same proof. The selected frame itself need not be equivariant under changes of ambient bases.

**Corollary 2.** Under the hypothesis the score $\lfloor\log_2 M\rfloor$ has a unique maximum on positives and polynomial range. It suffices for UP to know on positives **just the binary length of $h$**. More generally, suppose a polynomial-time predicate on the input and the proposed divisor selects a set containing $h$ and no proper divisor of $h$ on every positive input. Restrict to that predicate. This gives a UP verifier. The predicate can itself use unique accepting certificates. Examples are an interval $[L,U]$ containing $h$ with $U<2L$, a known value of $\Omega(h)$ counting prime factors with multiplicity, or any known divisibility antichain containing $h$. The prime factors used to evaluate $\Omega(M)$ can be uniquely verified in sorted order.

If the information is promised, this is a promise statement. For a total UP inclusion one needs the assumptions guaranteed on every positive input of the language. No test that an arbitrary supplied order is correct is claimed. A binary length occupies only logarithmically many bits in the input size, but guessing those bits retains lower words.

## 2. Building a record on one side

We specify the dependencies to separate the new uniqueness argument from the earlier signed counting proof. Use a single padded size bound, the same cutoffs and the same compatible field conventions on both sides of any comparison. If the ambient product has order one, directly test the sole candidate and use one fixed word of score zero and order one on success. In the remaining cases on each side use [Sections 1–4 of the source construction](../FiniteFieldTensorEPAudit/counting.md), with the choices of component encoding below. Use only the subgroup, label and **simultaneous** right-orbit procedures of [Sections 1–4 of the linear audit](../FiniteFieldTensorEPAudit/structure.md) and the [arithmetic and section procedures](../FiniteFieldTensorEPAudit/circuits.md). In particular the alternative prime-by-prime Bézout weights of the source construction are omitted. The following describes the checks and the group facts needed from those proofs.

* Guess an intrinsically coded $p$-subgroup $P\le H$. On each vertex take successive common fixed spaces on the quotients to form coarse flags. Guess refinements on the coarse grades. Write $B$ for the refined flag stabilizer in the ambient product, $U$ for its kernel on the grades, $\pi$ for the graded map and $G_0=\pi(H\cap B)$. Check $H\cap U=P$ by containment and the exact unitriangular section order. Thus $G_0$ acts also on the coarse grades by any lifted representative. The action is well defined since $P$ acts trivially there.
* For each prime $\ell\le n$ different from $p$ use one coded $Q_\ell\le G_0$, possibly trivial. Require pairwise commutation. Write $Y=\prod Q_\ell$. Guess a commutative reduced unital graded block algebra $A$ centralizing $Y$, put $L=G_0\cap A^\times$ and let $D$ be the part of $L$ at primes above $n$. Use sections on the maximal proper unital subalgebras to require $A=k[D]$. The algebra units have order prime to $p$. Thus $F'=YD$ is nilpotent of order prime to $p$.
* Guess distinct pairwise commuting quasisimple components $J_i\le G_0$ centralizing $Y,A$. Write $K=\prod J_i$. Require $Z(K)\le F'$ by the prime-part checks of the source construction. Then $K\cap F'=Z(K)$, and $K/Z(K)$ is the direct product of the simple quotients. For every component enforce the [disjoint selection rule](matrix.md), using the [verified finite Lie models](../FiniteFieldTensorEPAudit/algebra.md) and the unique selector for any framed component. Sort the component records canonically. No arbitrary generators are stored.
* For each coarse grade $W$ take the span algebra $R$ of $K$ on $W$. Require the refinement on $W$ to be exactly the distinct spaces $(\operatorname{rad}R)^iW$ in ascending order. A nilpotent ideal with semisimple quotient is uniquely the radical. Check the quotient by the linear separability equations of the source construction. This makes all the fine grades semisimple for the components.

Membership of specified graded generators uses the section with a fixed graded matrix. For example the scalar parameter can be fixed to one. Positive choices of lifts are always made by the fixed section rules. All canonical lists, arithmetic certificates, coordinate choices and padding use the conventions of the cited proofs. Impose polynomial caps also on invalid guesses.

Use the normalizer $\mathcal N\le G_0$ of the resulting data. Require preservation of $Y,A$ and of the collection of components with their kinds, lists and model names. Permit changes of frame. The labels are a disjoint union of the following sets.

* For each $Q_\ell$ use its characteristic Fitting labels, and for $A$ use all field embeddings of its factors over $k$.
* For each list component tag its commutator matrices. For a framed component with simple model $S$, use the torsor $\operatorname{Iso}(S,J_i/Z(J_i))/\operatorname{Inn}(S)$ in its frame coordinates.

Write $\rho$ for the action of $\mathcal N$ and $\Lambda=\rho(KY)$. The subgroup $KYL$ lies in $\mathcal N$ and $L$ fixes every label. These are polynomial-degree actions. An element fixing all labels of $Q_j$ acts on $Q_j$ through a $j$-group of automorphisms fixing its center pointwise. An element fixing all embeddings of $A$ centralizes $A$. An element fixing all component labels centralizes each list component and acts by an inner automorphism on each framed component, since a central error on a perfect group is trivial.

Guess a permutation group $\Pi\ge\Lambda$ by its least transversal lists in a fixed point stabilizer chain. Recompute them from their generated group. Require each canonical generator to be realized by the lift check of Section 5. Thus $\Pi\le\rho(\mathcal N)$.

## 3. A local test on the permutation image

For each small nondefining prime require
$$
             O_\ell(\Delta_\ell)=\rho(Q_\ell),\qquad
 \Delta_\ell=\{\sigma\in\Pi:\sigma\text{ fixes every label outside the }Q_\ell\text{ block}\}. \tag{1}
$$
The block is invariant, so $\Delta_\ell$ is normal in $\Pi$. This test is polynomial with unique auxiliary data. Compute the pointwise stabilizer by permutation chains. On its faithful permutation module over $\mathbb F_\ell$ use the same uniquely verified radical filtration of the span algebra. Its graded kernel is $O_\ell(\Delta_\ell)$. Indeed the kernel is unitriangular, and a normal $\ell$-subgroup fixes a nonzero vector in each nonzero simple constituent and hence the entire constituent by normality. To test (1), check normality and containment of $\rho(Q_\ell)$ in $\Delta_\ell$, verify that it acts trivially on the graded module, and compare orders with the graded kernel.

Here is an important implementation detail for that last order comparison. One need not compute the order of a general matrix image. Compute one Sylow $\ell$-subgroup $R$ of the permutation group $\Delta_\ell$ by [Kantor's polynomial-time theorem](https://www.sciencedirect.com/science/article/pii/0022000085900522) with fixed algorithmic choices. The entire graded kernel is contained in $R$ by normality. Its order is $|R|$ divided by the order of the image of $R$ on the graded module. That image is an $\ell$-group in characteristic $\ell$. Successive common fixed spaces triangularize it. Its order follows by filtering strict upper entries by increasing distance above the diagonal, taking additive images and kernels by Schreier generators with compression as in [the bounded-index chain proof](structure.md). Here $\ell\le n$ suffices for polynomial indices.

**Why the true group passes (1).** Take $P=O_p(H)$, $G_0=G$, $F'=F$, $K$ the product of the perfect lifts of the simple socle factors of $T$, and $\Pi=\rho(G)$. The intrinsic choices give $\mathcal N=G$ and
$$
                         \rho^{-1}(\Lambda)=KF.                         \tag{2}
$$
For completeness $O_p(G)=1$ and $T$ has trivial Fitting subgroup, since the characteristic Fitting subgroup of $T$ lifts to a nilpotent normal subgroup of $G$ in $C_G(F)$ by central extension and invariance under $G$. Its socle is a product of nonabelian simple groups with trivial centralizer. The derived groups above these factors are commuting perfect central lifts, and $C_G(K)\cap C_G(F)=Z(F)$. These facts and the invariant refinements are proved in [Sections 2–3 of the source construction](../FiniteFieldTensorEPAudit/counting.md). The large-prime factors of $F$ are abelian, so $A=k[D]$ is invariant, $L\le F$ by normality and commutativity, and $YL=F$. To obtain (2), first remove a label action in $\Lambda$ by an element of $KY$. Remove inner actions on framed components by elements of those components, which fix every label. The residual normal subgroup $\ker\rho\cap C_G(K)$ acts through a nilpotent group on $F$, fixes $Z(F)$ pointwise and has kernel contained in $Z(F)$. Hence it is nilpotent and lies in $F$. This proves (2).

Clearly $\rho(Q_\ell)$ is normal in $\Delta_\ell$ and acts only on its own block. Put $E=\rho^{-1}(O_\ell(\Delta_\ell))$, which is normal in $G$. Then $J=E\cap C_G(K)$ still maps onto $O_\ell(\Delta_\ell)$, by removing the inner actions just described. A Sylow $\ell$-subgroup of $J$ maps onto that image. It centralizes $D$ and every $Q_j$ with $j\ne\ell$, since the action on the latter factors is through $j$-groups. Thus, writing $F_{\ell'}$ for the complement of $Q_\ell$ in $F$, the normal subgroup
$$
                         B_0=J\cap C_G(F_{\ell'})
$$
still maps onto $O_\ell(\Delta_\ell)$. Its kernel is contained in $F$ by (2) and centralization of $K$, and therefore in $Q_\ell Z(F_{\ell'})$. The prime-to-$\ell$ part of this kernel is central in $B_0$ and the remaining quotient of $B_0$ is an $\ell$-group. It follows that $B_0$ is nilpotent, hence contained in $F$. Its $\ell$-group image lies in $\rho(Q_\ell)$, proving (1).

## 4. One order forces all the intrinsic groups

Return to an arbitrary passing candidate. Report
$$
                M=|P|\,|Y|\,|D|\,|K/Z(K)|\,[\Pi : \Lambda].
$$
The middle product $|Y|\,|D|\,|K/Z(K)|$ is $|KF'|$ and $KF'\le\rho^{-1}(\Lambda)$. Thus
$$
                 M\ \mid\ |P|\,|\mathcal N|\ \mid\ |H\cap B|\ \mid\ |H|.
$$
The true data attain equality by (2). Conversely at $M=|H|$ we must have
$$
 H\le B,\qquad \mathcal N=G_0,\qquad
 \Pi=\rho(G_0),\qquad \rho^{-1}(\Lambda)=KF'.                         \tag{3}
$$
In particular $P$ is normal in $H$ and $G_0=H/P$. We now prove that none of the secondary subgroup-size priorities from the signed construction are needed.

1. $C_{G_0}(KF')\le KF'$, because centralizing $D$ centralizes $A=k[D]$, and centralizing all components and all $Q_\ell$ fixes the remaining labels. The normal $p$-core of $G_0$ intersects $KF'$ trivially. Indeed it maps trivially to the product of simple quotients $KF'/F'$, and $F'$ has order prime to $p$. The two normal subgroups therefore commute, forcing $O_p(G_0)=1$. Hence $P=O_p(H)$ and $G_0$ identifies abstractly with $G$.
2. $F'\le F$ since it is nilpotent normal. The normal perfect product $K$ centralizes $F$. Indeed $K\cap F$ is nilpotent normal in $K$, hence central in $K$. For each $f\in F$ the commutator map on $K$ with $f$ is then a homomorphism into $Z(K)$, hence trivial. Thus $K$ is a product of intrinsic components by the socle argument of [Section 2](../FiniteFieldTensorEPAudit/counting.md). Any omitted component would centralize $KF'$ and lie in $KF'$, contradicting its distinct simple projection in $T$. So $K$ is the full product. Also $K\cap F=Z(K)\le F'$, and $KF'\cap F=F'$.
3. Every prime factor subgroup $O_j(G)$ of $F$ for $j>n$ is abelian by the prime group degree bound, or trivial for $j=p$. It centralizes $K$ and all of $F$, hence lies in $KF'\cap F=F'$. For a small nondefining $\ell$, the subgroup $O_\ell(G)$ centralizes $K,D$ and all $Q_j$ for $j\ne\ell$. Its image is a normal $\ell$-subgroup of $\Delta_\ell$, hence lies in $\rho(Q_\ell)$ by (1). Thus it too lies in $KF'\cap F=F'$. This proves $F'=F$.

The coarse flags are now determined. The abstract $K$ has a determined action on the coarse grades, so the radical refinement is forced. In those coordinates $Y,D,A$ and the individual components are forced. The class and frame selectors force one sorted encoding per component, and the full permutation image in the resulting labels has one canonical encoding. This proves uniqueness of the group data. It remains to check the lifts and the bridge between systems.

## 5. Unique lifts and comparison

A record for a lift is a subspace $rA$ between the two graded modules in echelon coordinates, with its fixed invertible representative extracted by the primitive idempotent rule of [Section 4 of the linear audit](../FiniteFieldTensorEPAudit/structure.md). Require the appropriate block dimensions and a feasible comparison lift over $rA^\times$ by [Section 3 of the section proof](../FiniteFieldTensorEPAudit/circuits.md). For adapted bases $S_0,T_0$ on the source and target and a prescribed determinant character $\theta$ of value $\delta$, the scalar parameter $t$ in that test satisfies
$$
                        \theta(t)=\delta/\theta(T_0r S_0^{-1}).
$$
Thus basis changes on different flags are included. The section records existence with one transcript, regardless of the number of feasible lifts.

Check that $r$ transports $Y,A$ and the component data as in the definition of $\mathcal N$, with the target data used for a cross comparison. Test equality of the prime groups by generator sifting in both directions, equality of algebras by linear algebra, and equality of list data by conjugation on the matrix sets and permutation coordinates. For frames $\theta_i,\eta_j$ require the identity $r\theta_i(u)r^{-1}=\eta_j(\widehat\alpha(u))$ on the fixed generators, using the lifted model automorphism. The induced automorphism on the quotient is unique and so is its lift by perfectness. The matching of components is unique. Since $A^\times$ centralizes $Y,A,K$, these checks and the label map $\beta$ are independent of the representative inside $rA^\times$.

Apply the simultaneous normalization from [Section 4](../FiniteFieldTensorEPAudit/structure.md) with right action by the source $KYL$. First minimize the images of the distinct list generators under the inner permutation actions and require the fixed representative of each outer class for the framed actions. Commutativity permits all these corrections together. Once the conjugations agree, the ratio within the orbit belongs to $Z(K)YL=YL$. For this remaining orbit the cited procedure orders the images of the prime-group leaf spaces, then normalizes the scalars of the abelian residual action on the full commutant of $A$. Its double commutant is $A$, so this determines one subspace. These arguments apply to maps into another graded space since the source right actions, the chosen target coordinates and the injectivity of conjugation on the source commutant are all that is used. Require the normalized subspace to equal the submitted subspace. There is no witness for a choice of correcting group element.

On a self-comparison, for each canonical generator $\tau$ of $\Pi$ require such a record with $\beta^{-1}\tau\in\Lambda$. This implies actual realizability of $\tau$ since $\Lambda=\rho(KY)$. At full order the feasible graded matrices giving the prescribed label coset form exactly one right orbit under $\rho^{-1}(\Lambda)=KF=KYL$. Hence each required generator has exactly one record by the normalization. This proves the one-sided assertion of Theorem 1.

For a comparison take both one-sided records, require equal $M$ and compatible flag dimensions and labels, and require one lift record between them. Require that the least bijection in the right coset $\beta\Pi_x$ belong to $\beta\Lambda_x$, using the source actions. This is checked by successive least attainable images of the ordered labels and point stabilizers. This test is unchanged by all the right corrections above. It never accepts on an empty comparison because the section itself must succeed.

On positive inputs with both orders full, every comparison transports the intrinsic groups, flags, classes and models. The relative frame automorphisms are available even if the selected frames differ after transport. All comparisons induce one coset of label maps $\beta\Pi_x$. Its least bijection is attainable and the subcoset containing it selects exactly one right orbit under $KYL$ by (3). Exactly one subspace record passes. The two one-sided records are themselves unique, including the arithmetic transcripts. Since the true orders agree and every reported order divides the corresponding true one, the theorem follows. $\square$

## 6. The remaining ambiguity

On a positive pair with unknown $h$, the acceptance predicate can still hold at a proper divisor. Even the case of a trivial proposed group illustrates the issue. For the zero tensor on a single space of dimension at least two over $\mathbb F_3$, one may use $P=Y=K=1$ and trivial flags, $A=k\,1$ and the trivial label image. Then $D=1$ since the scalar group has order two. The local core tests hold, the identity comparison gives a feasible normalized subspace, and $M=1$ while the actual general linear stabilizer is larger. The same phenomenon holds for the special-linear stabilizer. This example only refutes dropping the order test in this verifier.

A unique highest score is an existential statement about one row of a table. A UP machine must have exactly one accepting word across the whole table on positives. The earlier power-of-two conversion uses multiplicities for lower rows, and gives no such deletion procedure.

## 7. A geometric way to supply the missing order

There is a source of the order information that works even in small characteristic. Interpret the homogeneous stabilizer equations as equations of an affine group scheme $\mathcal H$ over $k=\mathbb F_q$ in the product of the general linear groups. Keep the same signed integer determinant exponents over extensions. In particular, do not simplify exponents modulo $q-1$ before changing fields. Write $H_j=\mathcal H(\mathbb F_{q^j})$. Let $d$ be the geometric dimension of the reduced identity component. If $\mathcal H$ is smooth, $d$ is the dimension of the kernel of the linearized equations at identity. This is obtained by substituting $1+\epsilon Z$ with $\epsilon^2=0$. A dual slot contributes $-Z^t$ and a determinant power of exponent $a$ contributes $a\,\operatorname{tr} Z$. The calculation uses just linear algebra on the given arrays. Smoothness is an assumption here. An equation $t^p=1$ in characteristic $p$ illustrates why using the tangent dimension blindly is unsound.

**Theorem 3.** On the promise of smooth geometrically connected source stabilizer, unambiguous comparison follows over every finite field whenever the component hypothesis holds over the extensions used below. In particular this covers smooth connected solvable stabilizers, with no further representation hypothesis or order input. There are two versions.

* If the geometric promise holds on both positives and negatives, use just one extension of size $Q\ge 8\max(1,n)$, for example the first such degree. The component hypothesis is needed for positive comparisons over that extension.
* If guarantees hold only on positives, use the base field and polynomially many specified prime-degree extensions. Require the component hypothesis on positives at these fields. This version also permits disconnected smooth stabilizers if the number of rational components over each of the specified extensions is given by a unique procedure on positives. It suffices even to know a separating interval with upper-to-lower ratio strictly below two for the full rational order at each extension.

For either version it suffices to have $d$ from a unique procedure for the reduced group where needed, in place of smoothness. Over finite fields the reduced subgroup is defined over the base field and has the same field-valued points. In the solvable case the finite rational point groups are solvable since the derived identities hold over the algebraic closure. For a possibly disconnected group the component hypothesis concerns the entire rational point group.

### A uniform order interval

Let $\mathbf C$ be any connected smooth affine subgroup of the ambient general linear product over $\mathbb F_Q$, of dimension $d$. For $Q\ge 8\max(1,n)$,
$$
 Q^d(1-Q^{-1})^n\ \le\ |\mathbf C(\mathbb F_Q)|\
              \le\ Q^d (1+Q^{-1})^n/(1-n/Q).                       \tag{4}
$$
Both ends have polynomial bit length in the parameters. The ratio is strictly below two, since $(1-Q^{-1})^n\ge 1-n/Q$ and $(1+Q^{-1})^n\le (1-n/Q)^{-1}$, whence the ratio is at most $(8/7)^3$.

Here are details of the estimate. The smooth connected unipotent radical is defined over the finite field. It contributes exactly $Q$ per dimension, by a [split unipotent series over perfect fields](https://math.stanford.edu/~conrad/249BW16Page/handouts/alggroups.pdf#page=50) and [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf). The latter also ensures surjectivity on points to the reductive quotient. The absolute rank $r$ of that quotient is at most $n$, since maximal tori lift over the algebraic closure and the ambient representation has dimension $n$. Choose a rational Borel and maximal torus therein, possible by Lang applied to conjugate Borel pairs. Let $l$ be the number of positive roots. The reductive dimension is $r+2l$. The torus order is between $(Q-1)^r$ and $(Q+1)^r$. Indeed its Frobenius on characters is $Q$ times a finite-order integral operator, and the kernel of Frobenius minus identity has order the absolute determinant of that operator difference by diagonalization over the integers in Smith form. This determinant is prime to the characteristic.

By the [Bruhat decomposition](https://math.stanford.edu/~conrad/papers/luminysga3smf.pdf#page=38), the reductive order is the Borel order times
$$
                         \sum_{w\in W^{\rm Fr}}Q^{\ell(w)}.
$$
Only Frobenius-stable cells contribute. Each stable Weyl element has a rational representative by Lang on the torus, and the corresponding cell on the flag variety is a connected unipotent piece of dimension $\ell(w)$. The Borel contributes the torus order times $Q^l$. The longest Weyl element is fixed and has length $l$. Multiplying by it reverses lengths. At distance $i$ from the longest there are at most $r^i$ elements by words in the simple reflections, with one at distance zero. Dividing the sum by $Q^l$ therefore puts it between one and $(1-r/Q)^{-1}$. Combining the factors proves (4). For disconnected groups each Frobenius-stable geometric component has a rational point by Lang on the identity component and has the same count. Multiply both ends of (4) by the number of such components.

### Descent and the two promise conventions

In the first version the interval isolates the full order on the extension by Corollary 2. Any extension comparison gives a geometric comparison $g$. For base Frobenius $\sigma$, $g^{-1}\sigma(g)$ lies in the connected source stabilizer over the closure. Lang gives $u$ there with $u\sigma(u)^{-1}=g^{-1}\sigma(g)$. Then $gu$ is rational over the base and still satisfies every comparison equation. Thus a negative base instance satisfying the geometric promise is negative over every extension. A positive base instance is automatically positive over the selected extension. No base-field frame selector is required in this version.

For the second version take $N$ equal to the base ambient group order and $s$ its bit length. Use the first $s+1$ primes $j$ above $8\max(1,n)$. They have polynomial size by the prime number theorem, and can be found by trial division in polynomial time. Use fixed extension models by [the field conventions](../FiniteFieldTensorEPAudit/circuits.md), with flattened multiplication tables internally. To present a field by one polynomial over its prime field if needed, take for each maximal prime power dividing the absolute degree the first echelon basis vector of the corresponding subfield outside its maximal proper subfield. Sum these vectors. Each prime-order Galois subgroup moves its own summand and fixes the others, so the sum generates the whole field. Use its minimal polynomial and power basis. Degree one needs no change. In each extension use the **one-sided** relation of Theorem 1 with the interval test. On positives this gives one transcript reporting $|H_j|$. The cyclic action of base Frobenius on $H_j$ has fixed points $H_1$ and every other orbit has size $j$. Hence
$$
                             |H_j|\equiv |H_1|\pmod j .
$$
The product of the primes exceeds $N$. The Chinese remainder theorem now supplies $h=|H_1|$ uniquely in $[1,N]$, rejecting an out-of-range answer. Finish with the base-field comparison at that order. On negatives, even if the extension records are inaccurate, the final comparison section cannot accept. On positives every transcript and the selected base comparison are unique. This proves the two claims. $\square$

The use of prime extensions allows the interval test to operate far above the ground field size, including for $q=3$. It is essential that the large-field information here concerns the actual rational orders. Geometric dimension alone does not count components.

### Where graph isomorphism enters

A graph on $t$ vertices can be encoded as a system on $k^t$ consisting of coordinatewise multiplication and its adjacency matrix as an endomorphism. Over an algebraic closure the primitive coordinate idempotents are permuted by every algebra automorphism. The second tensor restricts the permutation exactly to the graph automorphism group. The tangent stabilizer is zero, since a derivation sends each idempotent $e$ to $2eD(e)$ and $1-2e$ is invertible. The group is therefore finite smooth, with all points already rational. Its dimension is always zero while the number of components is exactly the graph automorphism order. This example isolates a difficulty that (4) cannot see.

For ordinary three-tensors the [known reduction of graph isomorphism to tensor isomorphism](https://doi.org/10.1137/21M1441110) gives the implication from unrestricted TI in UP to GI in UP by closure under deterministic polynomial-time many-one reductions. A UP verifier for graphs alone gives no reverse reduction. The results above neither establish such a reduction nor settle either unrestricted UP question.
