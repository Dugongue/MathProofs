# Recovering simultaneous tensor determinants from actions on one flag

**Informal theorem.** Work over a fixed finite field $k$ of size $q$. Regard a three-tensor as a pencil $A(v):X\to Y$ linear in $v\in V$. We compute the whole set of triples
$$
 (\det f,\det g,\det h),\qquad h A(v)=B(fv)g,
$$
by a deterministic polynomial-time Turing reduction to ordinary tensor isomorphism (TI) under the conditions below. In natural tensor conventions invert the determinants on the two input spaces. In particular the all-one test is unchanged.

Take a flag $0=V_0<\cdots<V_r=V$ and a corresponding target flag, given or computed in polynomial time, matched by every comparison. The **one-block flag** $0<V$ always meets this requirement. If a comparison exists, the source and target groups preserve their respective flags. On block $U_i=V_i/V_{i-1}$ consider the image $H_i$ of the genuine source automorphisms acting identically on earlier **quotients**. We allow any number of blocks and arbitrary dependencies between them. Each block may use any one of these conditions.

1. Its dimension is $O(\log N)$, where $N$ is input length.
2. Its group contains $\mathrm{SL}(U_i)$.
3. Its group lies between $\mathrm{Sp}(b)$ and $\mathrm{GSp}(b)$ for some nonsingular alternating form $b$.
4. In odd characteristic its group lies between $[\mathrm O(Q),\mathrm O(Q)]$ and $\mathrm{GO}(Q)$ for some nonsingular quadratic form $Q$.

Here $\mathrm{GO}$ and $\mathrm{GSp}$ include similitudes. **Neither forms nor generators nor the choice among these four cases need be supplied.** In particular case 4 handles the orthogonal sign on an unbounded block even when it is coupled to determinants on the other two modes. The proof also allows a polynomial-index condition (Section 5) and a condition on vector orbits involving logarithmically many polynomial equations (Section 6). These conditions are sufficient promises. No claim is made that all tensors meet them. The unrestricted question of [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135) remains open.

## 1. Pins and the determinant calculation along a chain

If $q=2$ an ordinary TI test suffices. Otherwise first test ordinary TI, returning the empty set if it fails. We can require flag matching by inclusion maps and expose each quotient by a projection. Specifying the image of any chosen vector there is a pair of vector markings. These operations also work for comparisons of an endpoint to itself. A **pin** specifies an image in this way. Always retain the original tensor.

Here are details of the reduction for many constraints. Make one slot per space and a separate slot per occurrence in a map or vector, linked to the parent slot by identity arrows. Take their direct sum. A coordinate space with basis indexed by slots is fixed pointwise by marking its first basis vector and its forward shift endomorphism. A bilinear map makes each basis element act as the corresponding slot projection. Thus the change of coordinates is block diagonal. A single linear map collects the links from parents to occurrences. Another collects all given linear maps, and a bilinear map collects all binary maps using only their designated occurrence slots and zero mixed terms. A single vector collects vector marks in separate slots. This is a constant number of tensors of order at most three. Apply [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135). In particular the polynomial bound uses their theorem only for a fixed number of tensors.

Write $D$ for the joint determinant homomorphism into $(k^\times)^3$ and $G$ for the current source group. At each stage a comparison set has the form $aG$, with $a$ used in the proof only. The target self group with corresponding restrictions is $aGa^{-1}$. For example, if earlier quotient maps have been specified, require the identity on these quotients in both self groups. If $\pi$ is the next quotient action, the child group is $G_0=\ker\pi$. Specifying any feasible whole quotient map gives a coset of $G_0$.

The following rule suffices at each stage.

* For every feasible comparison find one feasible next value by TI tests.
* For the source self-comparison find polynomially many feasible next values such that **any** lifts of those values generate $D(G)$ together with $D(G_0)$, after applying $D$.

For a vector step use its point stabilizer as $G_0$, which need not be normal. Two lifts of the same value always differ on the right by an element of $G_0$. The second rule therefore follows if the list hits the next values of every determinant fiber. It also follows if the projected action is a group and the list generates that image.

Compute one completed base comparison. Separately, at each source stage take the second list with the previous source values fixed to identity, and complete each entry **once**, choosing one feasible value at each later stage. All later source subgroups are the same irrespective of the target values selected. Hence only polynomially many completions are needed. Induction from the end of the chain gives the source determinant subgroup from these completed lifts and the final kernel. Multiply by one determinant triple from the base completion. In particular choices made at different stages need never be combined in a branching tree.

On a small block pin a basis one vector at a time and try every next image. For a block of dimension $t\ge 3$ with $H_i\supseteq\mathrm{SL}_t(k)$ use one diagonal matrix per nonzero determinant, in the chosen endpoint bases. Matrices of the same determinant differ by a source special-linear matrix. Such a matrix has a lift with joint determinant one. Indeed elementary row additions generate the special-linear group by elimination, including signed swaps and reciprocal diagonal scalings by elementary operations. Each elementary addition has order dividing $p=\operatorname{char} k$. Raise an arbitrary lift to a power congruent to 1 modulo $p$ and 0 modulo $q-1$. This proves the two rules by trying the diagonal matrices with full pins.

For the classical cases we produce polynomial lists of whole maps for each comparison, then use TI to discard infeasible entries. For the self-comparison they meet every determinant fiber. Take the union of these lists with the diagonal list. Incorrect candidate forms cannot cause a false positive. Dimensions below 6 can always use the small procedure.

## 2. A hidden orthogonal action

Assume odd characteristic and $t\ge 6$. Write $Q(x)=b(x,x)$ for a symmetric bilinear form $b$. Write $O=\mathrm O(Q)$ and $\Omega=[O,O]$. We first give details about the group so that no recognition algorithm is assumed.

Every nonsingular binary form represents every nonzero value. In diagonal coordinates, the two sets $a k^2$ and $c-d k^2$ each have $(q+1)/2$ elements for nonzero $a,d$, so intersect. A subspace of codimension two or less in our nonsingular space has restricted rank at least $t-4\ge 2$. Consequently it contains vectors of either nonzero square class of norm.

For $Q(x)\ne0$ put $r_x(u)=u-2b(u,x)x/Q(x)$. Two vectors of equal nonzero norm can be matched by reflection in their difference when it has nonzero norm, or by reflection in their sum followed by negation. Fixing a vector and continuing on its orthogonal complement proves generation of $O$ by reflections, since negation is a product of reflections in an orthogonal basis. Nonzero isotropic vectors of the same norm zero can also be matched. Reflection in the difference works when they pair nontrivially. Otherwise choose an intermediate isotropic vector pairing nontrivially with both. For independent vectors $x,y$ first prescribe both pairings to be 1 by linear algebra and add a multiple of $x$ to make the norm zero. For dependent vectors prescribe just the pairing with $x$ and do the same. These arguments apply in any nonsingular complement where the vectors occur.

Reflections of a common square class are conjugate. Products of two such reflections generate $\Omega$, since they lie in the commutator group and upon killing them all reflections of each class coincide, so conjugation fixes every reflection in the quotient. This leaves at most four cosets, represented by the identity, two reflections of opposite classes, and their product.

We need two more facts.

* In the stabilizer of an anisotropic $v$, the group $\Omega$ is transitive on nonzero vectors of any given norm in $v^\perp$. First take an isometry on that complement matching the vectors. Correct its class modulo $\Omega$ by reflections perpendicular to both $v$ and the destination vector, using the rank bound above.
* $\Omega$ is perfect. For $x,y$ of the same nonzero norm take $z$ of that norm perpendicular to them both. By the first fact choose $u\in\Omega$ fixing $z$ and sending $x$ to $y$. For $a=r_xr_z\in\Omega$ one has $aua^{-1}u^{-1}=r_xr_y$. Rescaling the reflection vectors covers all equal square classes. Thus every element of $\Omega$ lifts to a product of commutators of genuine source automorphisms and has a lift with all three determinants one.

### Recovering a list containing the form

Perform the following tests independently for the source and the target self groups. At the target the transported form has the same group inclusions, by conjugation. We seek only a list containing the form up to scalar.

Try as anchor $v$ each basis vector and each sum of two distinct basis vectors. Some choice has nonzero norm by polarization. For such a choice normalize $Q(v)=1$. Pinning $v$ forces the similitude multiplier to be one. For $w\ne0$ ask if a self-comparison can fix $v$ and send $w$ to $-w$. This holds exactly for $w\in v^\perp$. Necessity follows by pairing with $v$ and sufficiency by the first group fact.

Recover $v^\perp$ by testing the basis vectors and all $e_i+c e_j$ for $i\ne j$, $c\in k$. The accepted vectors span the hyperplane, as seen by eliminating a pivot of its defining functional. In a basis of this hyperplane form a list of basis vectors and sums of two distinct basis vectors. For every pair on this list ask whether the first can be sent to the second while fixing $v$. This partitions the list by equality of norms. Assign distinct field values to the classes in all possible ways, at most $q!$ choices. Polarization now determines the form on the hyperplane. Extend by the orthogonal line of norm one on $v$. Discard inconsistent dimensions, partitions and singular forms. All loops are polynomial for fixed $q$, even when the trial anchor fails to have nonzero norm.

### Completing the quotient

For each pair of candidate forms $Q_S,Q_T$ and each $c\in k^\times$ find one map $P$ with $Q_T(Px)=cQ_S(x)$ if possible. Diagonalize and split off norm-one lines until a single line remains, using binary representation as above. The last line is decided by the square class of the determinant. This gives the required map by basis change. Try $P$ times the four source representatives described above. For the correct forms every genuine quotient map lies in one such family of similitudes. In its family one of the trials differs on the right by an element of $\Omega$. Lift this correction with all three determinants one. The trial is therefore feasible and preserves the entire determinant triple of the original comparison.

## 3. A hidden symplectic action

Let $q>2$, $t\ge6$ and $b$ be alternating and nonsingular. To recover $v^\perp$ for a nonzero $v$, try each basis vector $w$ independent of $v$. Pin $v,w$ pointwise. For a fixed $\lambda\ne 0,1$ ask whether $z$ can be sent to $\lambda z$. If $b(v,w)\ne0$ the multiplier is one. Exactly the vectors in $W=\langle v,w\rangle^\perp$ pass, since its symplectic group acts transitively on nonzero vectors by extension to symplectic bases.

To distinguish the case $b(v,w)=0$, test both $z$ and $z+v$ separately for every $z$ of support at most three. When $b(v,w)\ne0$ they cannot both pass since $v\notin W$. When $b(v,w)=0$ the space $W$ has dimension $t-2>2$, contains $v,w$, and is spanned by vectors of support at most three by eliminating two pivot columns. Choose such a $z$ in $W$ outside $\langle v,w\rangle$. Both $z$ and $z+v$ lie outside that plane and inside $W$. Either one, together with $v,w$, spans a totally isotropic three-space. Its scaling by $\lambda$ on the third basis vector with $v,w$ fixed extends to an isometry. Indeed complete the three isotropic vectors to hyperbolic pairs by choosing duals with the prescribed pairings, cancelling the duals' mutual pairings by adding combinations of the three vectors one triangular entry at a time. Scale the corresponding third dual by $\lambda^{-1}$ and act trivially on the orthogonal complement. Thus both tests pass using only the symplectic subgroup.

A basis vector $w$ with $b(v,w)\ne0$ exists by nonsingularity. For such a choice the accepted vectors of support at most three span $W$ by the same pivot argument, so we recover $v^\perp=W+kv$.

Recover these hyperplanes for the basis vectors and sums of pairs. Solve the linear constraints on a candidate form $b'$ that $b'(v,v^\perp)=0$ on this list. The basis rows of $b'$ are scalar multiples of those of $b$, and the pair sums force the scalars equal by independence. Thus the form line is recovered at both endpoints. For each multiplier construct one similitude by matching symplectic bases with the prescribed scaling.

These trials again meet every determinant fiber. In fact $\mathrm{Sp}(b)$ is generated by the transvections $x\mapsto x+c b(x,u)u$, so each element has a lift with all determinants one by the power argument of Section 1. For generation, send any nonzero $x$ to $y$ by taking $u=y-x$ and $c=1/b(x,y)$ when the denominator is nonzero. Otherwise use an intermediate vector pairing nontrivially with both, avoiding two hyperplanes. After fixing the first vector $v$ of a symplectic pair, match the partners $x,y$ with $b(v,x)=b(v,y)=1$ the same way. All differences used belong to $v^\perp$. An intermediate vector if necessary lies in the same affine hyperplane of partners, since the two excluded pairings each vanish on at most a $1/q$ fraction there. Continue on the nonsingular complement.

## 4. Finishing after the diagonal blocks

With all quotient maps specified the source label action is unitriangular in a flag basis. Pin each basis vector of block $i$ successively modulo $V_{i-2},V_{i-3},\ldots,V_0$, starting from the prescribed value modulo $V_{i-1}$. If a layer has dimension greater than one, insert a full refinement inside it. This refinement is preserved because the action on each graded piece is the identity. The corresponding target refinement is determined by the already prescribed quotient map. Each step has at most $q$ choices and quotient pins suffice. This uses no extra promise. At the end we have a feasible full $f$.

It remains to produce one actual comparison and the determinant subgroup fixing the entire label mode. In a basis $v_j$ put $A_j=A(v_j)$ and $B_j=B(fv_j)$. Solve the linear equations
$$
 R=\{(s,t):tA_j=A_js\ \forall j\},\qquad
 M=\{(g,h):hA_j=B_jg\ \forall j\}.
$$
Use block diagonal multiplication. If $P_0$ is a genuine comparison, then $M=P_0R$. To find such a comparison without knowing $P_0$, compute the radical $I$ and matrix factors of $R/I=\prod_l\operatorname{Mat}_{d_l}(E_l)$ by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495), deterministic in fixed characteristic. In $M/MI$, a right regular module, take for each factor a basis $u_1,\ldots,u_{d_l}$ over $E_l$ of the subspace cut out by right multiplication by $e_{11}$. The sum of $u_i e_{1i}$ over indices and factors generates, by multiplication by matrix units. Lift to $P\in M$. Then $M/PR=(M/PR)I$ is zero by nilpotence. Thus $P=P_0r$ with $rR=R$, so $P$ is invertible and supplies the desired comparison.

For $R^\times$ on the two matrix modes compute the multiplicities $a_l,b_l$ of each simple column module. On the filtration by powers of $I$ take on each graded piece the $E_l$-dimension cut out by the corresponding left $e_{11}$ and sum. Determinants multiply on the filtration, and on a simple column are the field norm of the determinant over $E_l$, by splitting into field embeddings. All norms are surjective over finite fields and all quotient units lift through $I$ by nilpotence. Thus the final kernel image is generated by $(1,z^{a_l},z^{b_l})$ for $z\in k^\times$ and all $l$. This completes the proof of the theorem, including the existence of actual witnesses for the reported triples by composing lifts and kernel elements.

## 5. A polynomial-index extension

One may also use a block where $H_i$ is contained with polynomial index in a matrix group $L$ given by polynomially many generators. In each feasible comparison require a polynomially computable list of translates $P L$ containing at least one genuine quotient map in their union. This is automatic with $L=\mathrm{GL}(U_i)$, for instance. No generators of $H_i$ are needed.

Full quotient pins in the source self-comparison test membership in $H_i$. Starting from the identity, enumerate representatives $r$ of $rH_i$ in $L$ by left multiplication by generators and inverses, identifying cosets using the membership test on $r^{-1}s$. The polynomial index bounds this search. On each edge $arH_i=sH_i$ record $s^{-1}ar\in H_i$. These elements generate $H_i$ by following a word from the identity coset and telescoping along its edges. They supply the second list of Section 1. For a comparison try all $Pr$. A genuine quotient $Prh$ with $h\in H_i$ implies that $Pr$ itself is feasible, by a source lift of $h^{-1}$. This gives the first rule. The translate assumption concerns the ambient group only and is essential to this argument.

## 6. A deterministic condition on the equations for one vector

There is another option for a block with no specified classical structure. Fix an ordered basis on this block and use successive vector pins. For each source step let $G$ be the stabilizer of the earlier data, $v$ the next vector, and put
$$
 K=[G,G]G^{q-1},
$$
where the second factor denotes the subgroup generated by the indicated powers. Every element of $K$ has all determinants one. We describe a computable affine space $L$ of possible images in the source self-comparison, usually an overestimate.

Use entry variables for the three matrices and their inverses. Impose both inverse identities, the pencil identities on a basis, flag matching by linear equations, and all previous quotient and vector restrictions. The quotient matrices in flag bases are diagonal blocks. For a constant degree bound $d\ge2$ take the linear span of the equations and close it under multiplication by variables when the resulting degree is at most $d$, including after degree cancellation. Field equations may be included when $d\ge q$. With the pencil convention of this note the identities have degree at most two. Take the functionals on the degree-bounded polynomial space that vanish on this span and have value 1 on the constant 1. Project their entry values onto the image of $v$. This affine space $L$ contains $Gv$ by evaluation and costs polynomial time by linear algebra.

In a feasible cross-comparison $aG$ the same calculation gives precisely $aL$, using the induced block map of $a$. Indeed substituting the constant comparison on the left and its inverse on the right of the inverse variables gives an invertible linear change of variables. The pencil and inverse equations become invertible linear combinations of their source counterparts, and field equations transform linearly over $k$. The flag and earlier pin equations describe the corresponding transformed affine linear system, hence have the same span after substitution, as both systems are consistent. A linear change commutes with the degree filtration and closure by all linear forms. In particular $L$ is stable under $G$.

**Sufficient condition.** At each such step suppose $Kv$ contains a nonempty subset of $L$ defined within $L$ by at most $C\log_2(N+2)$ polynomial equalities or inequations of degree at most $D$, with $C,D$ fixed. One may replace $K$ by any subgroup of the joint determinant kernel in $G$. The equations defining this subset need never be found. The condition only concerns the source.

To see why it works, construct the following deterministic list in any affine space of dimension polynomial in $N$. It hits every nonempty subset given by the indicated number of tests. Use affine coordinates and then prime-field coordinates for $k/\mathbb F_p$. Each of $s$ tests depends on the value of a $k$-polynomial. At a point of the desired subset fix all their values. This gives $r=s[k : \mathbb F_p]$ prime-field equations of degree at most $D$. Their common indicator is represented by
$$
 \prod_{i=1}^r (1-(P_i-c_i)^{p-1}).
$$
As a nonzero function this has density at least $p^{-rD(p-1)}$. Indeed reduce each variable by $x^p=x$ and induct on the variables. A nonconstant leading variable of degree $j$ leaves a nonzero leading coefficient of degree at most the total degree minus $j$. Wherever that coefficient is nonzero at least one of the $p$ choices works. Iterating gives the stated lower bound.

Apply [Viola's theorem on sums of small-bias generators](https://www.cs.columbia.edu/~viola/papers/d.pdf) over the prime field. For fixed $D,p$ and inverse-polynomial error $\epsilon$, an explicit generator of seed length $O(\log(N+2))$ fools each degree-$D$ polynomial in polynomially many coordinates to statistical distance $\epsilon$. This fixed-degree use suffices here. For subsequent developments with growing degree and field size see [Cohen and Goldgraber](https://arxiv.org/abs/2602.10030). For the joint value event use the character expansion of the point indicator on $\mathbb F_p^r$. Each term is a character applied to a degree-$D$ linear combination of the polynomials, with expectation error at most $2\epsilon$. The absolute coefficients sum to one. Taking $\epsilon$ less than one quarter of the density bound for the largest allowed $r$ proves that enumerating all seeds hits the subset. Zero-dimensional spaces just use their unique point.

In the source self-comparison every $gKv$ contains a translated subset of the same kind in $L$ because $gL=L$. Thus the list hits every required determinant fiber on the next vector. In the cross-comparison the subset transported by $a$ is hit in $aL$. Filter by genuine TI queries with the next pin. This supplies both rules of Section 1 and proves the extension. In particular an affine subspace of logarithmic codimension inside the computed space suffices, even if its defining directions are unknown. A bound on the dimension of the ambient block is unnecessary.

For example, in a block containing the full special-linear action, until the last basis vector the stabilizer contains elementary operations fixing the earlier vectors and moving the next one to any vector outside their span. Such elementary operations lift with all determinants one by the power argument. More explicitly one uses special-linear operations on the remaining quotient of dimension at least two and arbitrary additions from the fixed span. A single nonzero coordinate in this quotient defines a suitable subset. The last vector can move by arbitrary additions from the fixed span while keeping its last coordinate one. This illustrates how one equation can suffice when the available linear relaxation is large. In contrast, a sparse orbit inside a large computed space need not contain any such subset. The proof supplies no general density or polynomial-description bound for arbitrary stabilizers.

## 7. Concise pencils with arbitrarily large hidden classical blocks

Let $U$ have dimension $n\ge6$, and let $b$ be nonsingular symmetric in odd characteristic or nonsingular alternating. On $M=k\oplus U\oplus k$ put
$$
 L_x(t,y,u)=(0,tx,b(x,y)),\qquad
 A_b(s,x)=sI_M+L_x .
$$
The identity slice and injective label map make this tensor concise. Compare it to $A_{b'}$ using the same format, with $L'_x$ on the target. We obtain an explicit joint determinant set, allowing arbitrary independent changes of the three coordinate systems by the usual multiplication of determinants.

The formal slice determinant is $s^{n+2}$. Its zero hyperplane is therefore preserved by any comparison, and the label map takes the form
$$
 f(s,x)=(as,sz+Fx).
$$
The hyperplane is also recoverable in disguised coordinates under this promise. Find an invertible slice $A_0$ among the coordinate slices. Then $A_0^{-1} A(v)$ is scalar plus nilpotent up to conjugation, and its scalar is the unique $\lambda\in k$ making $A_0^{-1}A(v)-\lambda I$ singular. Evaluate on a label basis to obtain the linear functional cutting out the hyperplane.

Write the two matrix maps as $g,h$. Substituting the identity slice gives $hg^{-1}=aI+L'_z$. For the remaining slices,
$$
 g L_x g^{-1}=(aI+L'_z)^{-1}L'_{Fx}.
$$
Products of three generators vanish and $L_xL_y=b(x,y)K$ where $K(t,y,u)=(0,0,t)$. Multiplying two conjugation identities shows that $b'(Fx,Fy)=d b(x,y)$ for some $d\ne0$ and $g K g^{-1}=a^{-2}d K$. In particular $g$ preserves the image and kernel flag of $K$. In the displayed order its diagonal blocks are
$$
 c,\quad c a^{-1}F,\quad c a^{-2}d .
$$
Indeed the end scalars are related by conjugation of $K$, and the first-to-middle block of the slice identity determines the middle block. Consequently the exact triples are
$$
 \left(a\det F,\ (c/a)^{n+2}d\det F,\ c^{n+2}d\det F\right)
$$
over all nonzero $a,c$ and all such similitudes $F$ of multiplier $d$. Each occurs by taking $z=0$, the indicated block diagonal $g$ and $h=ag$. In the self-comparison the first flag block $U$ thus carries the full similitude group, and the remaining quotient is one-dimensional. For symmetric forms, composing $F$ with a source reflection at fixed $a,c,d$ changes all three signs together. This example illustrates why the proof keeps joint lifts through the entire calculation.
