# Determinants from small flag layers with arbitrary stabilizers

We prove a polynomial many-one reduction for simultaneous determinant prescriptions over any fixed finite field. It requires polynomial lists of candidate images of flag steps and a flag-preserving stabilizer after an optional marking. **There is no group restriction on that stabilizer.** The Sylow subgroups can have unbounded nilpotence class.

Two devices are used. An exchange of two copies can force the quotient actions of a comparison to agree with external maps. An independent isomorphism test can release this requirement completely. Second, the group of tuples realizable on each short sublist has exactly the right determinant image. We prove this statement first.

## 1. Local realization of maps suffices for the determinant image

Let $K=\mathbf F_q$, of characteristic $p$. Consider a system of based spaces $X$ and named tensors of order at most a fixed $d\ge 1$ in these spaces, their duals and their coefficient Frobenius twists. Include any markings among the tensors. Ordinary comparison means a tuple of invertible $K$-linear maps carrying all the tensors. Fix flags
$$
 0=F_0X<F_1X<\cdots<F_{s_X}X=X
$$
preserved by the full ordinary automorphism group $G$. Write $E_i$ for the successive quotients, indexing all spaces together. Denote the image of $G$ in $\prod_i {\rm GL}(E_i)$ by $H$. For a set $S$ of indices write $\pi_S$ for projection and put
$$
 H^{[d]}=\bigcap_{|S|\le d}\pi_S^{-1}\pi_S(H).
$$
This is a subgroup. Let $\Delta$ record the tuple of determinants, one on each $E_i$.

The argument generalizes the three-block locality proof in [One ordinary tensor comparison from local determinant data on a hidden flag](../TwoFlagTensorIsomorphism/Gates.md), Section 6. That theorem allows large blocks with lists of joint basis-vector images. Here logarithmic layers require only lists of subspace images.

**Lemma 1.** We have $\Delta(H^{[d]})=\Delta(H)$. In fact $[H^{[d]}:H]$ is a power of $p$.

**Proof.** Fix any prime $\ell\ne p$. Let $P$ be a Sylow $\ell$-subgroup of $G$, write $Q$ for its image in $H$, and choose a Sylow $\ell$-subgroup $R$ of $H^{[d]}$ containing $Q$. A Sylow subgroup maps onto a Sylow subgroup of any quotient by comparing prime parts of orders. Hence for every $|S|\le d$,
$$
 \pi_S(Q)\ \le\ \pi_S(R)\ \le\ \pi_S(H)
$$
with the first term Sylow and the middle term an $\ell$-group. The first two terms coincide.

Split all flags $P$-equivariantly. At each step average a projection onto the preceding space over $P$, retaining the identity on that space, and take the kernel as complement. For $r\in R$ act on the direct sums by its quotient maps, transported to these complements. Each component of a named tensor in these decompositions is fixed by $P$, since the summand projections commute with $P$. The same holds for duals and twists with the corresponding decompositions. On the at most $d$ different sections occurring in this component, the action of $r$ agrees with that of some element of $P$. Thus the direct sums fix this component. Applying this separately to every component gives an element of $G$ inducing $r$. Consequently $R=Q$ and $\ell$ does not divide the index. Finally the determinant image index divides the group index and is prime to $p$. $\square$

This argument uses all the original bounded-order tensors, including added requirements on the automorphisms. Flag conditions imposed directly are preserved by the constructed maps. Additional invariant subspace requirements can be represented by inclusion arrows, in which case the extra spaces also need flags.

## 2. Input and theorem

Consider two systems as in Section 1, of explicit input length $N$. Supply source flags with layer dimensions $O(\log N)$. For each step supply a polynomial list of candidate image subspaces containing every image under an ordinary comparison. No comparison has to carry the lists themselves. Use singleton lists for zero and the whole space.

One may also supply polynomially many source markings, with polynomially many candidate targets for each, covering every actual transport. The empty marking alone is allowed. The systems including markings must have bounded order and the stated flags and lists on all spaces. If markings introduce additional spaces, use the data for the corresponding marked system. Assume that for **some** source marking the ordinary automorphism group of the marked source preserves every step of its flags. One need not identify this marking.

**Theorem 2.** Under these hypotheses simultaneous prescriptions of the determinants of any original maps reduce deterministically in polynomial time to one ordinary three-tensor comparison over $K$. Products of integer powers of these determinants can also be prescribed.

This strengthens *One determinant from lists of candidate subspaces* and *Determinants with an abelian Sylow three-subgroup and hidden composition factors* in the setting with flags throughout the system.

For each source marking take a disjunction over its candidate targets. Take the conjunction over all source markings. Within each branch require an ordinary marked comparison. A true witness for the prescriptions has an actual target marking in every disjunction. For soundness we use just the disjunction for a marking with the stated stabilizer property. Call its branches good.

Choose adapted source bases by lifting bases of the layers, and let $V_X$ be their concatenation matrix in $X$. For each layer $i$ of dimension $r_i$ and each nested candidate pair for its bounding steps, deterministically choose an ordered lift of a quotient basis. Remove duplicate candidates. For a comparison taking the flag to specific steps let $V'_X$ be the resulting concatenation matrix. Quotient coordinates at both ends are $K^{r_i}$. On a nonempty good branch all ordinary marked comparisons transport the steps to exactly the same targets, since they differ by automorphisms of the marked source. All $V'_X$ are fixed there, even though unknown to the construction.

Use one external ordinary isomorphism variable $x_i$ on a pair of copies of $K^{r_i}$ for each layer. Write $x_S=(x_i)_{i\in S}$. On a good branch we will enforce
$$
 \text{for every }1\le |S|\le d,\quad x_S
 \text{ is induced by one ordinary marked comparison.}                  \tag{1}
$$
The maps are shared between these conditions. The comparisons witnessing them may differ.

## 3. An exchange controlled by an independent comparison

Fix one nonempty $S$ with $|S|\le d$. Enumerate all assignments $j$ of adjacent candidate pairs for its layers, consistent on common steps. This is a polynomial list. Let $A$ be the marked source with the relevant flag steps named, and $B_j$ the marked target with these steps named by assignment $j$. Adjoin the corresponding quotients at both ends. Inclusions and projections force the induced maps, without imposing any choices of lifts on a comparison. Write $C_j$ for the ordinary test $A\simeq B_j$. Reject the branch for an empty assignment list.

For each $j$ use an independent ordinary pair $(U_j,V_j)$ representing
$$
                 U_j\simeq V_j \quad\Longleftrightarrow\quad
                 \bigvee_{k\ne j} C_k .                              \tag{2}
$$
The empty disjunction is false. We give the packing rule below. Make the following two-slot system separately for each $j$, sharing only the indicated external maps.

On **both** sides put $A$ in slot $0$ and $B_j$ in slot $1$. Allow the slots to permute, with all their named data carried along. For each $i\in S$ take all vectors in its quotient in each slot as labels, tied to that quotient's action. The labels are written $v\in K^{r_i}$ using the chosen quotient coordinates. Likewise take the vectors $w\in K^{r_i}$ of the external copy with map $x_i$. For every triple
$$
             (a,v,w),\qquad a\in\{0,1\},
$$
where $v$ belongs to slot $a$, attach a private comparison object. Its type on the source side is $U_j$ precisely if $a=0$ and $v=w$, and $V_j$ otherwise. On the target side it is $U_j$ precisely if $a=1$ and $v=w$, and $V_j$ otherwise. Include the layer name $i$ in the indexing. The quotient coordinates specify only the attachment sites. No coordinate basis is individually pinned.

If (2) holds, all these objects are mutually isomorphic. Use the identity on both slots. Every choice of the external maps lifts, since each decoration can be transported independently.

If (2) fails, the triples carrying $U_j$ must be transported exactly to the triples carrying $U_j$. The slot permutation must exchange the slots. For each $i$ let $y_i$ be the map induced by the forward comparison $A\to B_j$. Sending $(0,v,v)$ to $(1,y_i v,x_i v)$ forces $y_i=x_i$ on the entire quotient. Conversely any forward comparison with these quotient maps gives a swap by using its inverse in the other direction. All marked triples then match, and all remaining triples match by bijectivity. The backward map has no extra requirement.

On a good nonempty branch exactly one $C_j$ succeeds. Its exchange is forced. All others are released. This gives (1) in both directions. On any branch a single true marked comparison gives acceptable $x_i$ on taking its actual quotient actions. For each $S$ the corresponding assignment succeeds, so every different assignment is released. Its own exchange can always be implemented. This conclusion needs no uniqueness on the branch.

The number of vector pairs per slot and layer is $q^{2r_i}$, polynomial in $N$. We never list all invertible matrices on a layer.


## 4. Reading determinants and proving correctness

For any genuine comparison $f$ and its induced quotient maps $f_i$, block triangularity gives
$$
 \det f_X=\frac{\det V'_X}{\det V_X}\prod_{i\text{ in }X}\det f_i .      \tag{3}
$$
We impose the requested equations with the variables $x_i$ in place of $f_i$. Here are details to handle the unknown frame on the target. They also apply with polynomially many prescriptions.

Write $m=q-1$ and choose a generator $\omega$ of $K^\times$. If $m=1$ the determinant tests are trivial. Otherwise record $\det x_i$ as a translation exponent $t_i\in\mathbb Z/m$ by attaching the graded exterior algebra of the external space. Its degree-one map forces all higher maps by multiplication, and any $x_i$ extends. Its dimension $2^{r_i}$ is polynomial. On the top line attach the $m$ labels corresponding to $\omega^a$ times the standard wedge, naming translations of the labels. The label action is then translation by $t_i$.

For each $X$ separately make $m$ ordinary tests, indexed by $a\in\mathbb Z/m$, of the proposed value $\det V'_X=\omega^a$. As in Section 4 of *One determinant from lists of candidate subspaces*, evaluate a polynomial-size arithmetic branching program for the determinant over $K$ on entries of the concatenated lift matrix. Use the division-free determinant construction, as in *Variable targets in quiver isomorphism by arithmetic branching programs*. For an edge carrying a matrix entry with possible values $v_j$ from the relevant adjacent candidate pairs, pass from additive variable $z$ to $y$ by
$$
 z=\sum_j z_j,\qquad y=\sum_j v_j z_j,
$$
where a nonzero $z_j$ requires a successful ordinary marked comparison carrying the two steps to that pair. Use fixed coefficients and additions directly, set the initial value to one and the final value to $\omega^a$. Thus on a good nonempty branch exactly the correct test succeeds. On any branch the test for the frame supplied by an actual comparison succeeds by routing each edge along that comparison's choices.

Use variables $u_{X,a}\in\mathbb Z/m$ constrained to be zero unless the respective test succeeds, with
$$
 \sum_a u_{X,a}=1,\qquad c_X=\sum_a a u_{X,a}.
$$
In the determinant equations use the exponent
$$
        c_X-\log_\omega\det V_X+\sum_{i\text{ in }X} t_i.
$$
These are additive constraints with fixed coefficients. The successful test on a good branch is unique, forcing the correct calibration. On any other branch an actual frame allows a unit mass at its exponent.

Now a true comparison with the prescriptions satisfies the full construction by (3) and Section 3. Conversely take a successful good branch and any ordinary marked comparison $f$ there. By (1) the tuple $(f_i^{-1}x_i)_i$ lies in $H^{[d]}$ for the marked source. Lemma 1 gives a single marked automorphism with these quotient determinants. Composing $f$ on the right by that automorphism gives all the required determinants by (3). This proves both implications.

## 5. Realization by ordinary tensors

We detail the packing conventions to specify precisely which independent choices the proof uses.

* A label set $I$ is represented by the algebra $K^I$ with coordinatewise product. Its primitive idempotents are the coordinate indicators, so comparison permutes them. Maps between finite sets use linear maps on the indicators. Tuple records with their projections force the intended permutation of tuples, since there is exactly one record per listed tuple. Named relations can be given by such records. A vector label is tied to a space by a linear map sending its indicator to the specified vector. With all vectors listed once this forces exactly the permutation induced by the vector-space action.
* A collection of objects over positions is realized by taking direct sums of corresponding spaces and marking the $K^I$-action by coordinate projections. Tensors are summed with all arguments at the same position. An isomorphism must carry each summand to that of the image position by the idempotents, and restricts there to an isomorphism of the attached objects. Conversely such independent maps assemble. Use common signatures for objects that may exchange. In Section 3 this rule is applied first to the slots with their quotient vector labels. The combined vector labels over slots project to the slot set. The triple records then have their forced permutation from these labels and the external labels. Apply the direct-sum rule separately to the objects attached to those records. None of their internal choices is shared. In particular a separate copy of the entire test (2) occurs at each decoration.
* An additive variable in a fixed finite abelian group is the comparison on its underlying set with all translations named. Equivariance forces translation by exactly one element. Addition and fixed homomorphisms use their graph relations. An affine constant is imposed by changing the corresponding target relation. To allow a nonzero translation only when an ordinary test succeeds, put the test source at zero and its target everywhere else, identically on both sides. Every nonzero shift crosses the two types, and if the test succeeds any shift lifts. Conjunction takes disjoint names. A disjunction uses binary translations summing to one with each nonzero translation requiring its corresponding test. This implements (2), the frame tests and the outer branches.
* For coefficient twists $x\mapsto x^{p^a}$, take $0\le a<\dim_{\mathbf F_p} K$. The span of the pure basis powers in the symmetric power of degree $p^a$ carries precisely that action. It is intrinsic by the power identity in characteristic $p$, so inclusion into the symmetric power imposes no extra restriction. Ordinary arrows and tensor product maps implement these auxiliary constructions.

The number of assignments for a fixed $S$ is polynomial since $d$ is fixed. Decoration depth is bounded independently of $N$. Branching-program edge values and partial sums use separately named variables and constraints, so the depth of the arithmetic program adds no nesting of decorations. All systems are of polynomial size and bounded tensor order. The ordinary packing of *One three-tensor carrying three arbitrary determinant characters*, with trivial characters, gives a single explicit ordinary three-tensor pair over $K$. No group in Lemma 1 and no successful candidate need be found by the reduction.

## 6. Partial decompositions and balanced cubes

**Nilpotent operators.** Suppose each space carries a supplied auxiliary nilpotent operator $D_X$, not necessarily part of the ordinary system. If it has at most $O(\log N)$ Jordan chains, the kernel flag $\ker D_X^a$ has logarithmic layers. It suffices to list polynomially many possible images of each kernel under ordinary comparisons, with some good marking preserving these kernels. The operators need not themselves be transported. Their lengths need not agree across spaces. More generally refine each kernel layer by inverse images under the quotient projection of a flag within it. This permits arbitrarily many chains when the refined layers are logarithmic and the lists and stabilizer condition hold for the refined steps.

For instance, for square-zero $D_X$ one may refine
$$
 0\ \subseteq\ {\rm im}\,D_X\ \subseteq\ \ker D_X\ \subseteq\ X
$$
after deleting repetitions. The test does not require that the comparison carry the particular isomorphism $X/\ker D_X\to{\rm im}\,D_X$ induced by $D_X$. Conversely a single such flag of large width does not by itself meet the hypotheses.

**Two filtered modes.** For a balanced cube over $\mathbf F_4$ with the standard Hermitian forms and ordinary unitary comparisons, flags on the measured mode and either other mode suffice under the preceding list and marking hypotheses. Markings here involve only the retained modes. This removes the Sylow hypothesis in Section 6 of *Determinants with an abelian Sylow three-subgroup and hidden composition factors*.

Indeed write the flattening from the dual of the omitted space to the product of the other two as $A$. Balance gives $A^*A=I$. For a unitary product map $U$ on the retained modes, writing $A'$ for the target flattening, we have
$$
 UAA^*U^{-1}=A'A'^*
 \quad\Longleftrightarrow\quad
 UA=A'R \quad\text{with }R\text{ unitary}.
$$
The image equality on the left gives $R=A'^*UA$, and the isometry equations give $R^*R=I$. The converse follows by multiplication. The omitted map is uniquely restored as $R^{-\mathsf T}$. Thus the order-four tensor $AA^*$ and the two forms on the retained modes suffice, with $d$ enlarged for any markings. The measured map is unchanged.

If only the other two modes have flags $F_i,D_j$, form the lexicographic filtration with steps
$$
 F_{i-1}\otimes V_3+F_i\otimes D_j
$$
on their product, with the measured mode numbered one. Pull it back by $A$ on the measured dual, delete repetitions and pass to annihilators in reverse order. This gives a flag on the measured space. Its steps have candidate lists by using only two adjacent candidates of $F$ and one of $D$ at a time and pulling back via $A'$. The relation $UA=A'R$ proves transport and preservation under the good stabilizer. The theorem applies if the induced layers are logarithmic, in particular if the product of the two maximum layer dimensions is $O(\log N)$.

These results concern supplied or polynomially constructible partial decompositions. Neither balance nor existence of a binary presentation has furnished the flags or the required lists for unrestricted inputs.
