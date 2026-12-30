# One determinant from lists of candidate subspaces

Work over $K=\mathbf F_4$ and write $a\mapsto\omega^a$ for an identification of $\mathbf F_3$ with $K^\times$. Consider two objects with ordinary comparisons, in the explicit named tensor system model of *One three-tensor carrying three arbitrary determinant characters*. Suppose an ordinary comparison includes a linear map $P:X\to X'$ of based $n$-spaces. Ask for one with $\det P=\omega^\tau$.

In particular take the balanced cube and its conjugate in *One determinant on a balanced cube with a binary presentation*, with their three Hermitian forms, $P$ the first mode and $\tau=0$. The unitary restrictions are ordinary attachments since the squares of basis vectors inside symmetric squares realize the coefficient twist. The sufficient condition below does not require a binary presentation as additional data.

## 1. A promise involving only comparisons and flags

Take a source flag
$$
 0=U_0<U_1<\cdots<U_s=X,
 \qquad r_i=\dim(U_i/U_{i-1}).
$$
Supply for each step a polynomial-size list of possible images $W_i\le X'$ containing $P U_i$ for every ordinary comparison. Allow arbitrarily many irrelevant candidates within the size bound. Lists impose no constraints on the comparison and need not be carried to one another. Assume $r_i=O(\log N)$ for input size $N$.

Optionally supply polynomially many source markings. Each has a polynomial list of possible transported markings, again covering actual images. These are ordinary pointed objects with the same underlying comparisons, for instance specified vectors, subspaces or ordered tuples thereof. Include the empty marking if desired.

**Theorem.** The determinant problem reduces by a deterministic polynomial-time many-one reduction to ordinary three-tensor isomorphism over $K$ under the following promise. Some source marking has ordinary stabilizer $G$ preserving the entire flag. Write
$$
 H=\{(\log_\omega\det(g|_{U_i/U_{i-1}}))_{i=1}^s:g\in G\}\le\mathbf F_3^s.
$$
For a fixed constant $k\ge1$ assume one of the following.

* The all-ones vector $\mathbf1$ is outside $H^\perp$.
* $\mathbf1$ is spanned by words of $H^\perp$ of support size at most $k$.

No group, dual words or indication of which marking works is needed. Even when the number of complete candidate tuples is exponential, the algorithm only uses lists for at most $2k$ steps at a time. The same conclusion holds with data produced in deterministic polynomial time from the ordinary inputs, including the case where the empty marking alone works.

## 2. Ordinary tests

Take a conjunction over source markings and inside each a disjunction over their candidate images. Require an ordinary comparison in the branch with the indicated marking match. Every further test uses the same marked objects. Call a marking good if it satisfies Section 1. On a nonempty good branch, all comparisons carry the flag to exactly the same flag, since they differ by right composition with $G$.

Fix a frame of $X$ adapted to the source flag and let $V$ be its matrix. For each adjacent nested pair $W_{i-1}<W_i$ of candidates choose a deterministic ordered lift of a basis of their quotient. For the endpoints use zero and $X'$ respectively. For any actual comparison, concatenate the lifts for its images into $V'$. If the induced quotient maps in the displayed bases have determinant exponents $a_i$, block triangularity gives
$$
 \det P=\det(V')\,\omega^{\sum_i a_i}/\det(V).
 \tag{1}
$$

A guard for a nonempty set $S$ of at most $k$ layers specifies adjoining pairs of candidate images and specific exponents $b_i$ for $i\in S$. Require one ordinary marked comparison carrying each indicated pair to its guessed images and inducing all those exponents. Use consistent guesses on repeated steps. Subspace matches use inclusion maps and quotient matches use projections. Require the prescribed determinant on each quotient by attaching the graded exterior algebra through degree $r_i$, marking its top vector against $\omega^{b_i}$ times the corresponding target vector. The degree-one map forces all higher maps by multiplication, and conversely extends to them. The algebra has dimension $2^{r_i}$ with products of bounded tensor order. Thus these guards are ordinary tests of polynomial size.

Separately, use a guard for each adjacent candidate pair asking only for the two subspace matches. Its associated data are the coordinates of the chosen lifted quotient basis. On a good nonempty branch every successful choice at layer $i$ gives exactly the same data. Compute $\det(V')$ from them by a polynomial arithmetic branching program over $K$ as in *Variable targets in quiver isomorphism by arithmetic branching programs*. Section 4 gives implementation details.

## 3. The determinant equation without identifying any dual word

For each set $S$ in Section 2 introduce weights in $\mathbf F_3$ on all its guards, constrained to sum to one and to vanish on unsuccessful guards. Introduce common variables $x_i\in\mathbf F_3$. For each $i\in S$ require
$$
 x_i=\sum_{\text{guards on } S} \text{weight}\cdot b_i.
$$
Finally disjoin over $d\in\mathbf F_3$ requiring
$$
 \det(V')=\omega^d,\qquad
 d+\sum_i x_i-\log_\omega\det(V)=\tau.
 \tag{2}
$$
There is no conversion of variable field elements to logarithms by linear constraints. Each disjunct uses fixed constants.

Any desired comparison supplies for every source marking an actual branch and a choice of one successful guard on every $S$. Give these choices weight one and all others weight zero. Route the arithmetic along the same comparison's choices. This satisfies (2) by (1) even on markings failing the promise.

Conversely take a successful branch for a good marking and fix any actual comparison in it, of quotient exponents $a$. The full set of possible exponents on this branch is $a+H$, by determinant multiplicativity and uniqueness of the target flag. If $\mathbf1\notin H^\perp$, all three total exponents occur. Otherwise each dual word $c$ supported on a tested $S$ satisfies
$$
 c\cdot x=c\cdot a
$$
because every successful guard on that set has the specified pairing and the weights total one. Taking linear combinations gives $\mathbf1\cdot x=\mathbf1\cdot a$. Thus (2) and the forced value of $\det(V')$ imply the actual comparison has the required determinant.

## 4. Packing

Here are the conventions of *Reading one moving projective frame for all three tensor determinants*, Section 4. Use regular translation sets for the required additive groups, with all translations named. A variable is the translation of a set under comparison. Addition relations implement equations, including affine offsets by changing the target relation. To allow a nonzero variable only when an ordinary guard succeeds, decorate zero with the guard source and all other positions with its target on both sides. Each decoration is an independent copy. Any nontrivial shift crosses the two types, and conversely a successful guard permits every shift. The position coordinate algebra acts on the summed spaces of the copies. Its idempotents give the individual summands, and tensors of the decorations are supported at matching positions. Thus these are ordinary systems.

In the arithmetic branching program, use additive $K$ variables to sum contributions in topological order starting with the unit value. To multiply $z$ by an entry with candidate values $v_j$, impose
$$
 z=\sum_j z_j,\qquad y=\sum_j v_j z_j
$$
where each $z_j$ is forced zero unless the associated guard succeeds. All successful choices have the same value on good branches, whereas on other branches any one successful choice can be used. This proves the two properties required in Section 3. Regular translation sets over $\mathbf F_3$ need only three positions, irrespective of the characteristic of the tensor field.

Conjunction uses separate names. For disjunction use binary variables summing to one and forced zero unless the respective constituent succeeds. The depth of these decorations is bounded. Applying *One three-tensor carrying three arbitrary determinant characters* with trivial weights yields the ordinary three-tensor pair.

## 5. Scope

For $k=1$ this includes arbitrary trivial layer determinant images. For $k=2$, opposite determinant characters paired across the flag suffice, regardless of which pairs occur. For $k=3$ one can also have unknown triples of equal characters. More generally if some bounded-size sets of indices have character sums zero and their incidence vectors span $\mathbf1$ over $\mathbf F_3$, those sets suffice. The whole dual code may still contain many words outside the span of its short words.

The support hypothesis matters for the proof. For example $H=\mathbf1^\perp$ on $s>k$ coordinates has all proper projections full, so these marginal equations alone cannot distinguish its cosets. The lists and flag are substantive assumptions too. No such polynomial covering of images for arbitrary balanced cubes is asserted.

## 6. A source criterion eliminating the support hypothesis

The local equations become stronger when auxiliary spaces are also filtered. Suppose the ordinary system is given by named spaces and tensors of order at most a fixed $d$ on them and their duals. Require flags as in Section 1 on **every** named space, with the same image covering and logarithmic dimension bounds on their layers. The good source marking should have stabilizer $G$ preserving all flags and inducing an abelian group on each successive quotient. Include the marking tensors and spaces in this hypothesis. No triangularizing bases, eigenspaces, group data or support bound are required.

**Theorem.** Under these conditions the reduction exists. It can enforce prescribed determinants on any number of the named spaces simultaneously.

Use Section 2 for every named space, including its candidate frames. Index all layers by $i$ and write $E_i$ for the corresponding source quotient of dimension $r_i$. In addition to a determinant exponent site for every layer, take a site for each nonzero vector in each $E_i$. Its possible observations are an adjacent target candidate pair and a possible nonzero image vector in the target quotient frame. These are polynomial lists since each $4^{r_i}$ is polynomial. A vector observation is imposed by a quotient vector match. A determinant observation is imposed as in Section 2, also including its adjacent pair.

Let $M$ be the largest power of three dividing any $4^a-1$ with $1\le a\le\max r_i$. It is polynomial in $N$. Give every nonempty set of at most $\max(d,2)$ distinct sites weights in $\mathbb Z/M$ on the joint guesses, totaling one and supported on successful joint ordinary guards. For every such set require the marginal on each one of its sites to be exactly the weights for that singleton. For each layer take $x_i$ to be the mean determinant exponent using its singleton weights reduced modulo three. Impose the determinant equation (2) separately on each designated space with its own layers and source basis, using the corresponding arithmetic for its target frame.

The guard and packing rules are unchanged. Reduction modulo three uses a homomorphism of translation groups. Any actual prescribed comparison still gives a solution using unit point masses. We prove the converse on a successful good branch. Fix a reference comparison $f$ there. Ordinary comparisons are $fg$ with $g\in G$.

Let $P$ be a Sylow three-subgroup of $G$. It acts faithfully on the direct sum of the $E_i$ since the kernel there acts by block unitriangular matrices in characteristic two. Thus $P$ is abelian. Its image on all the layers together is precisely the three-primary part of the image of $G$, since the latter is abelian. For each $g$ the three-primary part of its layer actions is therefore induced by a single $p\in P$. These assertions require no choices of Sylow subgroups in the algorithm.

The exponent of $P$ divides $M$. Indeed each eigenvalue on $E_i$ has degree at most $r_i$ over $K$, and the action of $P$ is semisimple. Split each original flag by $P$-invariant complements over $K$, possible by averaging. Identify its layers with those complements. After extending scalars to an algebraic closure each layer splits into character spaces for $P$.

For each $i$ there is a vector $v_i\in E_i$ with nonzero projection on every character space that occurs. For each Frobenius orbit of characters take a nonzero vector over $K$ in their combined space, which is defined over $K$ since its projector is fixed by Frobenius. Its projections are all nonzero by transitivity. Add these vectors. If $g\in G$ fixes $v_i$, its three-primary part on the layer is a power of this action and fixes $v_i$ too. It therefore acts trivially on $E_i$.

Consequently each successful observation at $v_i$ uniquely determines the three-primary part of $g$ on $E_i$, by comparison with $f$ and by taking differences of lifts. Denote it by $p_i(o)$ at observation $o$. Take the product
$$
 h_i=\prod_o p_i(o)^{w_i(o)}
$$
over successful observations of $v_i$, with the singleton weights as exponents. This is well defined in the abelian image of $P$ of exponent dividing $M$. Pairwise marginal consistency between $v_i$ and the determinant site implies
$$
 \log_\omega \det h_i=x_i-a_i
$$
where $a_i$ is the exponent from $f$. Indeed each successful pair has determinant observation $a_i+\log_\omega\det p_i(o)$ because the determinant kills the prime-to-three part.

Act on the original spaces by the direct sums of the $h_i$ in the chosen splittings. This gives an automorphism of the marked source. To see it, take any component of a named tensor on a list of layer summands or their duals. The component is fixed by $P$ because the splitting projections commute with $P$. Take the joint weights on the sites $v_i$ for its distinct layers. Every successful joint guess uses the actions of one member of $P$ on these layers, obtained from the three-primary part as above. Multiply these members with the joint weights as exponents. The resulting member acts on every involved layer by exactly $h_i$ by the marginal equations. Thus it fixes the component and so do the direct sums. This argument works separately for every component. The maps are defined over $K$ throughout.

Composing $f$ with this automorphism realizes the required determinants simultaneously, proving the theorem. In particular complete flags throughout the ordinary system automatically meet the abelian action condition once they are preserved by the good stabilizer. This conclusion does not require short words on the measured space alone. Hidden long relations can be enforced by retaining the auxiliary layers.

[Determinants with an abelian Sylow three-subgroup and hidden composition factors](Sylow.md) weakens the abelian action condition and gives two-mode versions for balanced cubes.
