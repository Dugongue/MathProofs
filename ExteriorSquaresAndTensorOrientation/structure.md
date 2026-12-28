# When the ordinary maps already preserve the metrics

Work over $k=\mathbb F_3$. TI compares one covariant three-tensor by general linear maps on its three ordered modes. SL requires determinant one on every mode. SO requires a determinant-one isometry on the first mode, leaving the other two maps general linear. Use the deterministic polynomial-time Turing reductions of [the intermediate problems](../IntermediateProblemsInTensorOrientation/fourteen-middle.md).

We impose conditions on **all ordinary comparisons**, including the self-comparisons on each side. They are promises on the input pair. The metric, if present, is fixed on the relevant mode or supplied as part of the promise. In particular the SL question on these instances just tests the three ordinary determinants. None of the upper bounds needs an algorithm for recognizing the promise. Statements about automatic preservation concern rational comparisons.

## 1. A classification on a common family

Here are four restrictions of the same SL question. In the table $O$ denotes preservation of the standard dot product and $SO$ adds determinant one. An asterisk means no restriction.

| Promise on all ordinary maps | Equivalent decision problem |
|---|---|
| $SO,SO,SO$ | TI |
| $O,O,O$ | SO |
| $O,SO,SO$ | SO |
| $*,SO,SO$ | SL |

**Theorem 1.** All rows hold even for concise tensors with all three dimensions divisible by four, with the first two dimensions equal, and with ordinary stabilizer scheme
$$
                         \mathbb G_m^2\times\underline H.
$$
The torus consists of the two universal scalar degrees of freedom. The other factor is a constant finite group. For the hardness directions each rational comparison in the originating diagram has exactly four ordinary lifts, independently of its signs. The second row uses at most seven SO sign tests in its upper bound. In the last row the second and third maps can be automatically special orthogonal while the first bears the whole sign of an arbitrary linear vertex.

There is a radical version. For a numerical budget $r$ let $O_r$ ask for positive determinant on a diagram vertex equipped with a preserved symmetric form of radical dimension at most $r$. Extra named constraints are retained. Thus $O_0$ is the diagram version of SO, equivalent to one SO tensor by [the single-tensor theorem, Section 10](../CoupledClassicalActionsAndMovingAlternatingForms/structure.md).

**Theorem 2.** If all three ordinary maps automatically preserve specified symmetric forms of **total** radical dimension at most $r$, the SL question is equivalent to $O_r$. For hardness one may put all the radical in the first mode and make the second and third maps automatically special orthogonal. On this latter family only the first determinant is needed. The construction copies the radical dimension exactly. Two consequences describe the dependence on the budget.

* A total radical of $O(\log N)$, for explicit input length $N$, gives precisely SO.
* For every fixed $\epsilon>0$, allowing radical dimension at most $n_{\min}^{\epsilon}$ already gives full SL, where $n_{\min}$ is the smallest output mode dimension.

The last assertion is a padded hardness result. Its polynomial exponent may depend on $\epsilon$. There is no claim that these bounds meet or that intermediate growth rates are distinct.

**Theorem 3.** On a subfamily of the first row, replace the determinant question by one spinor norm test on the first map. Assume every ordinary map also preserves the fixed standard maximal totally isotropic half of the first mode. This single spinor question is equivalent to SL. In fact three spinor tests on the three modes can encode any three original determinant products simultaneously. All maps can automatically preserve the respective standard halves. Fixed-sign promises and reversal tests transport exactly under this encoding.

These conclusions place the endpoints and the middle problem on closely related inputs. They give no unrestricted reduction of SL to SO or of SO to TI.

## 2. Operations on the three modes

We use the [synchronized scalar construction, Sections 2–4 and 6](../DisconnectedStabilizersAndTensorComparison/matrix.md). We recall its needed properties, and then show how to prescribe the modules and characters. The changes concern entire representations on the three modes. Adjusting their determinant exponents alone would not imply the metric promises.

Start with a pair of based diagrams over $k$ of matching format, consisting of linear and bilinear maps, tensors of explicitly given fixed arity and pins. Use the usual reduction of tensors to maps by adjoining products and duals. Turn the data into a typed table of bilinear maps using the unit line with its multiplication for linear arrows and pins. Tensor products and duals are forced by their defining bilinear maps. Every extra space has a unique action. The distinguished input vertex or vertices to be measured are retained. Delete unused zero spaces, taking signs on zero spaces to be positive. Incompatible dimensions can be handled directly before the construction.

Make the rational comparison set constant as a scheme by the third symmetric power construction of Section 2 of the cited proof. Namely, on the original spaces $W$ use the quotient of the third tensor power to $\operatorname{Sym}^3(W)$ and the based linear map $e_i\mapsto e_i^3$ from $W$ to that quotient. The relation is $g^{[3]}=g$ entrywise. It is automatically true on rational points, including for comparisons of different inputs. Over general $k$-algebras it enforces the constant scheme since $t^3-t$ splits with simple roots. All auxiliary spaces have uniquely forced maps, so this imposes no choices on their action.

Pair each nonunit named type with a dual type by adjoining a fresh dual if needed, including on the spaces just introduced. For definiteness one may adjoin a fresh dual to every nonunit type in the preceding list. Thus the resulting types $A_i$ have an involution $i\mapsto i^*$, pairing nonunit types in distinct pairs, and fixing the unit line. Use $g_{i^*}=g_i^{-t}$ in paired bases.

There is one extra preparation. For every multiplication in the table constructed so far, with input types $i,j$, add a named **zero** multiplication of input types $i^*,j^*$ and output the unit line. Do this once, after the dual maps are all in place. Its equation is automatic. This includes the multiplications used in the table construction itself. The extra zero maps will balance the tensor products on the third mode.

For clarity, the earlier construction embeds a table into a subspace of $U\otimes V$. The left and right sides consist of ordinary vertices carrying copies of types, and anchor vertices carrying lines. A rigid bipartite graph of minimum degree two without four-cycles has no ordinary-ordinary edges. Each ordinary vertex has degree two. The slice space $S$ contains the edge rectangles. Off the edges it contains the following disjointly supported marker spaces.

* For each multiplication $m$ there are two private diagonal input rectangles carrying the very same variable $z$ and one output rectangle carrying $m(z)$.
* Identifications between a left and a right occurrence of one type use two vector entries in rectangles paired with anchors. A connected tree of such links per type suffices. Arbitrary further links with fresh anchor positions are allowed.
* One synchronization line on the anchor positions, and auxiliary paired entries for padding, impose and respect a common scalar per side.

The tensor has modes $U,V,S^*$ in the bases of those variables. The private input rectangles rule out rank-one elements outside the edge space contributed by a multiplication, even for a zero multiplication. The other markers have the same rank obstruction by their reserved blank positions. The edge space is therefore intrinsic over fields. Its incomparable neighborhoods recover the vertex spaces, and graph rigidity fixes them. The off-row and off-column marker argument over local rings in Section 4 of the cited construction kills all off-block infinitesimal changes as well. Synchronization and identification then give exactly the table comparisons together with two arbitrary units $\alpha,\beta$. The action on the third mode is forced by inverse transpose. In particular the ordinary stabilizer scheme has the description in Theorem 1, with $H$ the rational automorphism group of the original diagram.

For a rational comparison factor out its common mode scalars $\alpha,\beta,(\alpha\beta)^{-1}$. Call the remaining actions normalized. If there are $l_i$ left copies and $r_i$ right copies of each type and $b_i$ links, the normalized representations are as follows, with trivial summands omitted.

| Space | Normalized action |
|---|---|
| $U$ | $l_i$ copies of $g_i$ for each $i$ |
| $V$ | $r_i$ copies of $g_i$ for each $i$ |
| $S$ | $2(l_i+r_i)+b_i$ copies of $g_i$ for each $i$, plus $g_i\otimes g_j$ once per multiplication of input types $i,j$ |

Indeed each edge hitting an ordinary vertex gives one copy of its action, and an identification link gives just one copy. Each multiplication contributes one input tensor product, independently of the rank of its output. By the zero multiplications the last tensor products occur in dual pairs. On the physical third mode $S^*$ dualize the row for $S$.

We now have the following freedom.

1. First reserve all ordinary copies required by the multiplications and at least one per type on each side. Increase the occurrence counts to yield any prescribed polynomially many unpaired copies of chosen types on either side, with every remaining nonunit copy paired with its dual. For each dual pair simply increase the two counts to a common sufficiently large baseline plus the two desired residual counts. The number of complete pairs can have either prescribed parity.
2. Choose the link trees after these adjustments. In the third row the current numbers $2(l_i+r_i)+b_i$ can now be increased independently by extra links. Thus the same pairing and parity choices are possible on $S^*$ independently of both earlier choices. A desired copy there is obtained by adding the dual type on $S$. Extra links have no effect on the ordinary copies in the first two rows.
3. There are as many spare trivial lines as needed for the metric choices. Take the first two dimensions equal to a sufficiently large multiple $L$ of four. In the size notation of [the graph proof, Section 6](../DisconnectedStabilizersAndTensorComparison/matrix.md), subtract the two ordinary excesses $\sum(\dim A_i-1)$ to obtain the side vertex counts. Choose $L$ larger than $10^7$ times one plus the sum of all reserved dimensions and anchor demands. Then their minimum $M$ is large, their difference is less than $M/100$, and the cycle, chord and extra vertices of that proof apply unchanged. In the equal-count case fix the even positions on the left. Use between zero and three independent padding positions to make the third dimension divisible by four. The third dimension before padding is at least $2M+1$ by the edge count, hence at least $L$. We only use the size and support construction there, without its numerical prescriptions for determinant exponents. The graph, added copies, links and bases all depend only on the formats and the chosen tests.

These operations have polynomial size. Increasing $L$ further by any polynomial factor causes no difficulty. The only free choices per rational comparison are the two nonzero scalars, giving exactly four lifts.

## 3. Proof of the determinant classifications

Each pair of normalized dual actions $a,a^{-t}$ is an isometry on a hyperbolic space, with determinant one. Put the standard hyperbolic pairing there. For the first mode reserve one unpaired copy of a designated vertex $X$. Its action is the true comparison $g_X$. Give it its original symmetric form, allowing degeneracy, and take an orthogonal sum with the hyperbolic pairs and a nonsingular form on the spare trivial lines. For the second and third modes use only paired nonunit types and the spare trivial lines. In all three modes the omitted mode scalar has square one over $k$ and carries determinant one since each dimension is even. Thus every rational ordinary comparison is an isometry of all three forms and its determinants are exactly
$$
                             (\det g_X,1,1).                         \tag{1}
$$
The first radical has exactly the original dimension. If no metric is assumed on $X$, one can either omit the first metric entirely or put the zero form on that summand.

When the desired form on a mode is nonsingular, arrange that the full form has square determinant by choosing the norm of one spare fixed line. Then use common coordinates in which the form is the identity. Over $k$ this is elementary. Diagonalize, using sums of two vectors to get a nonzero norm if needed. A pair of negative diagonal entries changes to two positive ones by the sum and difference basis. Equal coordinates on both sides preserve (1). For a first vertex with a standard metric the choices are identical on both inputs. If different nonsingular based metrics are given, first test isometry type and change each to a common form with the same determinant for the two basis changes. This is possible by composing with a reflection. In the degenerate case the two first metrics may simply be retained as part of the input promise without any change of basis.

**Lower bounds.** For the first row of Theorem 1 start with arbitrary ordinary TI and make every nonunit occurrence paired on all modes. Every comparison is then automatically in $SO$ on all modes, so SL on that family detects ordinary TI. For the next two rows start with SO on a tensor and encode its metric as an ordinary named constraint. Use its first space as $X$ in (1). This gives the promised SL instance with exactly the SO question on the original tensor. The last row starts with a designated linear vertex of unrestricted determinant. Use the same procedure without a metric on $X$. The unrestricted designated sign problem is equivalent to SL by [the single-product theorem](../IntermediateProblemsInTensorOrientation/fourteen-signs.md) and the seven linear tests recalled below. Thus the family with two automatic special orthogonal modes has full SL power.

**Upper bounds.** The first row takes one ordinary query and the last is a restriction of SL. In the third row use one SO query on the first mode. For the second row form the direct sum of the modes in any nonempty subset of $\{1,2,3\}$, with its orthogonal sum metric and named inclusions. Its determinant tests the product on that subset. The set of three sign bits of a nonempty comparison is an affine subspace of $\mathbb F_2^3$, by the coset property. It contains zero precisely when every nonzero linear functional can attain zero. Indeed a translate excluding zero is separated by a functional vanishing on its direction. Empty comparison fails every test. Thus at most seven diagram SO tests suffice and each becomes one SO tensor by the cited single-tensor theorem. This argument uses no assumption that sign values are independent.

The same argument proves the upper bound in Theorem 2 since the radical of a direct sum has dimension the sum of the individual radical dimensions. The lower bound follows from (1) for any $O_r$ instance. For the logarithmic assertion, mark the radical $R$ by inclusion and its quotient by projection. The quotient has a nonsingular symmetric form. Add the exterior powers of $R$ and exterior multiplication maps up to its top line. All these actions are uniquely determined by those on $R$. The sum of the dimensions is $2^{\dim R}$ and writing all maps costs polynomial time for logarithmic dimension. The top line carries the determinant of $R$, and every rational comparison on a line preserves the standard metric over $k$. Thus the product of quotient and radical determinants is a single SO test. Include the known signs from the two adapted bases. A negative request on a nonsingular space can be converted to a positive one by reflecting the target data. A zero-dimensional test is trivial once ordinary feasibility is known. This proves the logarithmic equivalence, including for a fixed positive constant in the logarithmic allowance. For the other assertion start with unrestricted $X$, give it the zero form, and take $L$ at least $(1+\dim X)^a$ for a fixed integer $a\ge1/\epsilon$. Section 2 then gives the claimed radical bound in all output dimensions.

One further consequence concerns reversal and fixed-sign questions. In (1), the first determinant equals the original sign for **every** ordinary lift, self or cross. Thus for $X$ originally orthogonal, reversal on $X$ is equivalent to reversal on an automatically orthogonal first mode with the other two automatically special orthogonal. The fixed-sign promise carries over exactly. For unrestricted $X$ the corresponding fixed-sign and reversal questions reduce to their first-mode versions on the last row with the same properties. The converse just retains the ordinary problem and designates the first mode.

### Partial isotropic flags

There is a complementary interpolation **inside** the SO row of Theorem 1. Prescribe on each dot-product mode of dimension $4s_i$ a totally isotropic subspace $E_i$ from a fixed hyperbolic decomposition, of dimension $2s_i-2m_i$ with $0\le m_i\le s_i$. Concretely take the two vectors per four coordinates in Section 4 on the last $s_i-m_i$ groups. Assume that all ordinary maps are isometries preserving the indicated subspaces. Call
$$
          d=\sum_i\dim(E_i^\perp/E_i)=4\sum_i m_i
$$
the total quotient dimension. This measures the part left over after removing the isotropic spaces and their duals, even though all the metrics are nonsingular.

**Corollary.** For any numerical budget $b$, SL on these inputs with $d\le b$ is equivalent to determinant one on a single designated diagram vertex of dimension a multiple of four at most $b$, carrying the dot product. This holds even when the last two prescribed subspaces are maximal. As a function of input size, $d=O(\log N)$ gives TI and $d\le n_{\min}^\epsilon$ for any fixed $\epsilon>0$ gives SO.

**Proof.** On each mode the first and last quotients in the flag
$$
                   0\subseteq E_i\subseteq E_i^\perp\subseteq V_i
$$
have mutually inverse determinant, by the perfect pairing. The middle quotient has a dot-product basis from the first $4m_i$ coordinates. Mark the inclusions and quotient projections by named maps, whose extra comparisons are forced. The seven direct sums above now use only the middle quotients.

Conversely reserve one unpaired copy of the tested space on the first mode in (1). The other summands there have total dimension divisible by four and can all be paired hyperbolically, including the trivial lines. Use that tested space as the initial coordinate segment, and transport a preserved half of the remaining summands to the prescribed subspace as in Section 4. Do the same with full halves on the other modes. This realizes the given budget exactly for the tested dimension.

For logarithmic dimension a fixed volume on the top exterior power of the tested vertex enforces positivity in an ordinary diagram of polynomial size. For the power allowance start with arbitrary SO, adding at most three fixed lines to its standard tested space to reach a multiple of four, and pad the output dimensions as before. The TI lower bound uses zero quotient dimension. $\square$

Thus small **radicals** leave all of SO available by Theorem 2, whereas small **quotients of prescribed isotropic flags** make ordinary TI sufficient in this nonsingular setting. The existence of large isotropic subspaces in the abstract metric alone gives no such reduction. Their preservation is part of the promise.

## 4. Spinor signs on the same three modes

For a nonsingular symmetric bilinear form use the spinor norm $\theta$ taking a reflection in $x$ to the square class of its norm. Identify $k^\times/(k^\times)^2$ with $k^\times=\{1,-1\}$. We use [the spinor formula, Section 1](../SelfInjectiveAlgebrasAndSpinorComparison/matrix.md). A hyperbolic isometry preserving a maximal totally isotropic half $E$ acts with determinant one and has spinor norm $\det(g|_E)$. Indeed the shear kernel has odd order, elementary additions on the half have odd order, and scaling a hyperbolic pair by $t,t^{-1}$ is a product of reflections of combined norm class $t$.

In dimension $4m$ with the dot product, fix the standard half by taking in each group of four coordinates the span of
$$
                         (1,1,1,0),\quad (1,-1,0,1).
$$
They are perpendicular isotropic vectors and are independent. The resulting half has dimension $2m$. It admits a hyperbolic completion by linear solving and subtraction of one half of the partner Gram matrix in the isotropic directions.

Take now **no** unpaired types on any mode. Pair all trivial lines into hyperbolic pairs as well, possible since the total dimensions are even. In each mode choose as its half the first member from every pair. Carry the resulting hyperbolic bases to the fixed dot-product spaces taking each half onto the standard one. Use identical coordinates for both inputs. Every ordinary rational map preserves the metric and its standard half, and has positive determinant. The scalar $\pm1$ on the mode has determinant one on its half because that dimension is even. This removes all scalar ambiguity in the spinor signs too.

On a dual pair $a,a^{-t}$, either choice of half contributes $\det a$, since inversion is trivial on $k^\times$. Each multiplication tensor product pair therefore contributes a known product of type determinants, using
$$
               \det(a\otimes b)=(\det a)^{\dim b}(\det b)^{\dim a}.
$$
For every pair of types the parity of the number of complete pairs in $U$ or $V$ can be chosen freely. After those choices the parity on $S^*$ can be chosen freely by the extra links. First account for the fixed tensor product contributions on $S^*$ and then adjust the simple pair counts. Thus, for any three specified products $\chi_i$ of the original determinants, one obtains
$$
            \theta(P)=\chi_1(g),\qquad \theta(Q)=\chi_2(g),\qquad
            \theta(R)=\chi_3(g),                                   \tag{2}
$$
where $P,Q,R$ are the physical mode maps. All four ordinary lifts of $g$ give the same triple. On unit types the trivial determinant requires no adjustment.

Choose one unrestricted determinant for $\chi_1$ and the trivial character for the two others. This proves SL hardness under the reductions specified at the outset. Conversely mark the first standard half by its inclusion and use the single-product theorem on its determinant. There is a unique induced half map for each comparison, and the formula proves equivalence. Choosing all three original determinants in (2) gives a simultaneous version with one construction and the same number of lifts. The identities also transport reversal and fixed signs in both directions using the standard half. This proves Theorem 3.

Even on these outputs the distinction between the two tests matters. For instance take one even-dimensional free vertex and consider a reflection among its automorphisms. The reflection has a lift with spinor norm minus on the first output mode if its determinant was chosen in (2), and every lift has positive ordinary determinant. Dropping the spinor requirement loses the test altogether.

On the all-isometry outputs the stabilizer scheme after imposing the three metric equations is $\mu_2^2\times\underline H$. Indeed after normalizing the two mode scalars, the maps come from the constant rational comparison scheme. On each of its components the normalized maps preserve all three metrics. The first two scalar squares must therefore be one and this suffices for the third. This gives a split finite étale scheme in characteristic three. Adding the three determinant requirements selects the components allowed by (1), or all components in (2). This statement concerns the simultaneous metric equations. It does not identify the geometric special-linear stabilizer when no metrics are imposed.

### Simultaneous determinant and spinor prescriptions

There is also a version allowing negative determinants. Let $X_1,X_2,X_3$ be any three designated orthogonal vertices with fixed dot products in the original diagram, permitting repetitions and zero spaces. For any three determinant products $\chi_i$ the same construction gives one tensor with automatic dot products and, on **each lift**, the six identities
$$
        \det P_i=\det g_{X_i},\qquad
        \theta(P_i)=\theta(g_{X_i})\,\chi_i(g)
        \quad(1\le i\le 3).
$$
Here $P_1,P_2,P_3$ are the mode maps. This statement makes no preservation demand on maximal isotropic halves.

Indeed on each physical mode leave exactly its specified $X_i$ unpaired, using a dual type in the slice row when required. Use the dot product there, the hyperbolic metrics on the paired actions and a metric on the spare lines making the whole discriminant square. A normalized map is identity on the spare lines. Its spinor norm multiplies across the orthogonal summands by using their reflection products inside the full space. The paired contributions can be set to $\chi_i$ just as in (2), since the parity of each number of pairs is still free after reserving a single copy. Changing to common dot-product coordinates preserves these characters by the reflection rule. Finally $-I$ has trivial spinor norm on a dot-product space by the product of the coordinate reflections, and the mode dimensions are even. Thus the common scalars change neither character. This proves all six identities together.

This also transfers mixed fixed-sign promises. For example the first determinant and the second spinor norm can represent an orthogonal vertex sign and an unrelated linear vertex sign in the same comparison, by taking $X_2=X_3=0$.

## 5. Width needed to impose the spinor test by auxiliary SO equations

The preceding example also gives an exact cost for a restricted way of replacing the spinor question by SO. Fix a large even integer $n$ and use one free vertex $W=k^n$ in the construction of Section 4. Take $\chi_1=\det_W$ and both other products trivial. This gives one tensor $T_n$ of polynomial mode dimensions in $n$ with the automatic metric and half properties. Every ordinary automorphism comes from $g\in\mathrm{GL}_n(k)$ and two scalars. Let $W_0$ be the designated $n$-dimensional copy of $W$ on the first mode in the construction coordinates, carried to the dot-product frame. The actual map there is $\alpha g$. It has determinant $\det g$ since $n$ is even. The projection on $W_0$ is the full linear group.

Consider adjoining fixed tensor relations of arity at most three to $T_n$, with arbitrarily many spaces, and arbitrarily many positive determinant tests on spaces carrying preserved nonsingular symmetric forms. Width is the largest dimension of any space, including the original modes. Require the augmented automorphisms to project to exactly the desired spinor-positive automorphisms of $T_n$. The same lower bound follows if one requires only projection to exactly $\mathrm{SL}(W_0)$ on the designated copy.

**Proposition 4.** For all sufficiently large even $n$ the minimum width of this construction is
$$
                            \binom n{\lceil n/3\rceil}.
$$

**Proof.** Add the designation of $W_0$ by its inclusion if necessary. This is forced already and does not increase width. The [width obstruction with determinant tests, Theorem 2](../SpecialOrthogonalComparisonAndAlternatingForms/circuits.md) with radical budget zero says that below the stated width, containing the full special linear projection forces the full general linear projection. This contradicts the required sign. The theorem allows arbitrary lift kernels and simultaneous SO requirements.

For the upper bound use the known designation of $W_0$. Let $j=\lceil n/3\rceil$ and $h=n-2j$. Attach the exterior powers of $W_0$ through degree $j$ with the multiplication maps by degree one. Preserve a nonzero volume tensor on
$$
         \bigwedge^j W_0\ \times\ \bigwedge^j W_0
              \times\ \bigwedge^h W_0
$$
given by exterior multiplication into the identified top line. The exterior powers have forced actions, and the final equation is exactly determinant one on $W_0$. Its truth is equivalent to spinor norm one on the first mode by (2). Thus every required ordinary automorphism lifts uniquely. For sufficiently large $n$ the displayed binomial coefficient dominates the polynomial dimensions of $T_n$. This proves the minimum. $\square$

The lower bound concerns imposing an exact projection by fixed additional relations. It gives no obstruction to reading the input and returning a different decision instance. In particular a free vertex by itself poses no difficulty for the ordinary existence question.

### Adaptive queries to a hidden subgroup

There is a related bound when a subgroup of this explicit tensor's automorphisms is hidden. For $g\in\mathrm{GL}_n(k)$ denote the normalized lift by $\iota(g)$, a homomorphism by construction. The hidden group is either trivial or $\iota(\langle h\rangle)$ for an unknown reflection $h$ on $W$. The question is whether some member has negative first spinor norm. The visible data are $T_n$ and its construction, with access to the hidden group only through the following tests.

Each query uses at most $b$ independent triples of mode maps required to belong to the hidden group, arbitrary additional diagram relations of arity at most three, and simultaneous determinant requirements on spaces with nonsingular symmetric forms. It asks for existence of a comparison. Write $D$ for a bound on the width, at least the largest mode dimension. Success probability at least $2/3$ in both cases requires
$$
                   \Omega\left(\frac{3^n}{bn(D^3+1)}\right)
$$
queries, even with adaptation. Indeed simulate each triple by a copy of $T_n$ together with its automorphism condition. Pin a basis vector on one anchor of each of the first two modes, forcing the normalized lift. Link the distinguished copy $W_0$ to one hidden $n$-space by inclusion. A hidden value there forces exactly its lift on all three modes. This gives a query of the same width with at most $b$ hidden $n$-spaces. The [adaptive reflection theorem, Section 6](../SpecialOrthogonalComparisonAndAlternatingForms/circuits.md) at radical budget zero now gives the bound, since (2) translates the desired spinor sign to the negative determinant on that hidden group.

This model separates access to the visible tensor from access to the unknown subgroup. The bound does not apply if a tensor specifying that subgroup itself is supplied.

## 6. Consequences for search and counting

Every rank, scalar and determinant identity above applies to the actual comparison maps. On the constructed families the comparison count is multiplied by four, both for ordinary comparisons and after matching the indicated character tests. Thus exact counts can be transferred by division, but the raw lift count has zero parity. In a verifier referring to the construction coordinates one may select $\alpha=\beta=1$ to specify one lift per original map. This convention is a condition on a witness. It does not remove distinct original witnesses, nor does it compute the required determinant from an ordinary decision alone. This is the same distinction between decision and count preservation used in the [Universal Engine reductions](../UniversalEngineReductions/README.md).

Over extension degree $a$, the ordinary stabilizer order of the outputs is $(3^a-1)^2|H|$. The all-metric group in Section 4 has order $4|H|$ at every degree. Thus the original unknown finite factor survives both field growth and the imposed metrics. The [full-order transport-span procedure](../DisconnectedStabilizersAndTensorComparison/counting.md) is applicable if that order is available. Applying its linear identities to an unverified smaller subgroup would not establish completeness. Neither the restriction to automatic isometries nor the replacement of the determinant by a spinor character by itself gives an unrestricted endpoint collapse for SO.
