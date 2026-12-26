# Persistent planar minima over finite categories

Given any finite category, we can realize all diagrams of finite flag complexes and simplicial maps by finite normalized incidence matrices. The maps are reindexings of columns. This includes parallel arrows, arbitrary relations on endomorphisms and diagrams of group actions. The realization persists up to compatible homotopies of all orders under a common relative slack. For a finite group action there is even a strict equivariant retraction.

An issue peculiar to categories is that different paths can merge. Merely copying a construction on the poset of objects would lose parallel arrows. Indexing by paths instead would generally give infinite matrices. We index by the **arrows themselves**, and control the cost of their identifications by counting factorizations.

## 1. Statements

Let $\mathcal C$ be a nonempty category with finitely many arrows. Use $gf$ for $g$ after $f$. Put
$$
b(\mathcal C)=\max_{g:q\to r,\ k:p\to r}
\#\{h:p\to q\mid gh=k\}.
$$
This is one precisely when every arrow is a monomorphism. It is one in particular for groupoids and posets.

Let $K_p$ be finite flag complexes with at least one vertex and simplicial maps $f_a:K_p\to K_q$ for $a:p\to q$, respecting composition and identities. Flag means that every clique spans a face. Write $X_p=|K_p|$, using the same notation $f_a$ for the induced continuous maps. For a matrix $M$ with column set $J$, let
$$
D_M(u)=\max_i\left\|\sum_{j\in J}M_{ij}u_j\right\|_2,\qquad
Y_s(M,t)=\{u\in(S^{s-1})^J\mid C D_M(u)\le1+t\}/O(s)
$$
with one simultaneous orthogonal action and normalization $C$ specified below.

**Theorem 1.** There are absolute constants $A,L,\varepsilon>0$ and the following realization.

* Choose a common integer $C$ with $C^2\le A b(\mathcal C)$. Each $M_p$ has entries zero or $1/C$, exactly $C^2$ nonzero entries per column and at most $L$ per row. The minimum is $1/C$ for every $s\ge2$.
* An arrow $a:p\to q$ gives a function $j_a:J_q\to J_p$ of column sets with $j_{ba}=j_a j_b$ and $j_{1_p}$ the identity. Pullback of configurations induces maps $Y_s(M_p,t)\to Y_s(M_q,t)$ for every $s\ge2$ and $t\ge0$. The functions distinguish parallel arrows, even if the original diagram does not. They are injections for epimorphisms $a$.
* The diagram $Y_2(M_p,0)$ is naturally homeomorphic to $X_p$. Throughout $0\le t\le\varepsilon$ the inclusion into $Y_2(M_p,t)$ splits by objectwise retractions with compatible homotopies along every string of arrows. In particular it splits on homology as a diagram and up to homotopy on **both homotopy limits and homotopy colimits**. The same formulas apply over the entire slack range and on every subcategory.
* For the action of the object automorphism group at each $p$, there is a strict equivariant retraction, hence a retraction on fixed spaces for every subgroup. Inclusion of the original exact diagram in $Y_3(M_p,0)$ is null by one homotopy of diagrams to a compatible family of constant maps.

The first bound permits $C$ to be fixed across all categories with $b=1$, independently of the diagrams. For arbitrary categories some dependence is necessary for realizations respecting the individual nonsingleton rows, as in Section 6.

The persistence statements also apply to perturbed matrices $N_p$ of the same shapes whenever
$$
\xi=C\max_{p,i}\sum_j |(N_p-M_p)_{ij}|\le\varepsilon/2,\qquad
\xi\le t\le\varepsilon-\xi ,
$$
provided the column maps still act on the indicated sublevels at $t$. The exact diagram being retained here is the original one. Extra topology at positive slack is allowed.

**Theorem 2.** Every diagram of finitely generated abelian groups on a finite category occurs as integral homology in any prescribed positive degree of the planar minimum diagrams of Theorem 1. It remains a direct summand of diagrams under the stated slack and perturbations. Its image in dimension three vanishes in that degree.

We use the planar arithmetic and the method of weighted cuts from *Persistent diagrams and their homotopy limits in planar vector discrepancy*, which treated finite posets. We recall the precise local input and give the extension to arbitrary composition laws, including the use of strings with identities. For the homotopy theory of weighted limits see [Riehl, Categorical Homotopy Theory](https://www.cambridge.org/core/books/abs/categorical-homotopy-theory/weighted-homotopy-limits-and-colimits/6007F3DD3973D19274A80033AB60153E).

## 2. A finite system over each source

At source $p$ take one block for every $h:p\to q$, including the identity. The template of this block depends on $q$ only. Its first variables $x^h_v\in[0,1]$ are indexed by the vertices of $K_q$. They are to have maximum one and support a face. Division by the sum then gives barycentric coordinates, and division by the maximum gives the inverse conversion.

Use a finite binary tree on the variables with relation $z=\max(x,y)^2$ at a parent, requiring root one. For each vertex make a separate chain beginning at its variable, with equation $y^2=x$ at each forward step. Allocate one step output per end of the following forbidden pairs, with separate slots for all types of use.

1. Within the block forbid simultaneous positivity at any two distinct nonadjacent vertices.
2. For every arrow $a:q\to r$ forbid simultaneous positivity at $v$ in block $h$ and $w$ in block $ah$ when $f_a(v)$ and $w$ are distinct and nonadjacent in $K_r$.

Use the equation $xy=0$ on the two allocated outputs. In the second rule, the source slot in template $q$ and incoming slot in template $r$ are indexed by the arrow $a$ and the two vertices. Include the whole chain in every instance, even if an incoming slot is unused. Use separate roles at the two ends even when the blocks coincide.

For every $a:q\to r$ also impose, for each vertex $w$ of $K_r$,
$$
x^{ah}_w\sum_v x^h_v =
\left(\sum_{f_a(v)=w} x^h_v\right)\sum_z x^{ah}_z .
$$
These enforce the given simplicial maps. Use averages padded by zeros to powers of two with common denominators on the two source sums and on both target quantities, including the single target term. Only averages, products, constants and equalities in $[0,1]$ are needed. Empty sums give zero. For a parent equation use $z=x^2+l=y^2+m$ with $lm=0$ and $l,m\in[0,1]$. All auxiliaries are unique. Give each leaf a separate line of equal copies for uses in the arithmetic of the map equations, with a slot per symbolic occurrence, including all possible incoming uses as above. Recompute intermediate expressions when needed. The original leaves themselves start the square-root chains.

All arithmetic and relations for an outgoing arrow belong to the source block, except the target input slots and the chains supplying them. Every scalar has bounded incidence except that **each incoming slot can be used at most $b(\mathcal C)$ times**. Indeed for target block $k$ the slot for $a$ is read only from blocks $h$ with $ah=k$. Its type includes all other occurrence data. Every block and outgoing test template is the same at every occurrence of a given target object $q$.

The solution set at $p$ is naturally $X_p$. The identity block determines every other block via the corresponding arrow. Composition makes these choices consistent. The forbidden pairs hold since images of vertices of positive weight have positive weight in the target. All coordinates depend continuously on the initial point. A map along $c:p'\to p$ reads template $h$ from template $hc$. It reads every test on $h,ah$ from the corresponding one on $hc,ahc$. The prescription composes literally.

## 3. The matrix and uniform error control

We specify the local input from Sections 2 and 3 of the cited planar arithmetic paper. With unscaled incidence rows bounded in norm by one, each variable site represents a scalar in $[0,1]$ by planar units with its own ordered orthonormal frame $e,f$. A primitive relation site reads the representations at its input sites and matches their frames to its frame. These sites realize any of the fixed polynomial equalities and inequalities above. Once all frames agree, the scalar assignments determine all units uniquely and continuously in the plane. The readout is the scalar obtained by clipping
$$
(u\cdot e-1/2)/\delta,\qquad\delta=1/4096,
$$
to $[0,1]$, using one distinguished input unit $u$. These statements are local to the representation and primitive test, including their frame identifications. The planar arithmetic proof uses two inversions to realize scalar coordinates, then averages and products. Only a fixed finite list of primitive templates is used here.

There is also a continuous release of each primitive comparison in three dimensions. In that proof the final comparison is multiplied by a private scalar $h_*\in[0,1]$, with copies on three axes tied by the $3,4,5$ relation. A private unit $p_*$ satisfies
$$
p_*\perp f,\qquad \|p_*-e\|\le1,\qquad
\|p_*-e+h_*f\|=1 .
$$
This forces $h_*=1$ in the plane. With an additional unit $a_*$ perpendicular to the frame use
$$
p_*=\lambda e+\sqrt{1-\lambda^2}\,a_*,
\qquad \lambda=(1+h_*^2)/2 .
$$
Lowering all $h_*$ to zero releases the comparisons while keeping the scalar data. Then slide every scalar input to zero in its unit interval, recomputing the private arithmetic of each relation site. Use this release even for equal-copy and constant requirements on the system variables. Frame identifications stay in force.

We detail the incidence bookkeeping to ensure that the coordinate maps survive coincidences of blocks. Inside every block join the site frames in a fixed path by unconditional equalities. Add a direct equality of frames between the source and target of each outgoing test of the second kind, using one reserved site per arrow role in the templates. Here we mean each outgoing arrow, including those with an empty list of forbidden pairs. All frames at source $p$ now agree at exact bound by the arrows from the identity block. The number of incidences for these extra equalities has the same factorization bound.

As in the planar arithmetic construction, each logical unit has positive and negative master columns. A triple of columns at a site with all pair sums of norm at most one has zero sum, since the pairwise dot products are at most $-1/2$. For a sum $L'$ of distinct other columns, bounding the three sums of $L'$ with the triple members by one forces $L'=0$ by squaring and adding. Thus one forces opposite masters and makes a **fresh** occurrence column for every signed term, pairing it with the opposite master by a zero sum. The triple used for such a pairing belongs to the test site. Integer equations and pair tests now use separate occurrences, so even when two inputs land at the same master no row has a repeated column. The local triple is identified with a framed logical triple by bounding the pair sums with unlike labels, as in the arithmetic construction.

All rows and auxiliary columns of an outgoing comparison, including frame equality tests, are placed in the source block. Keep the incoming masters in the target block. Relabeling by $h\mapsto hc$ now carries each nonsingleton row to an actual nonsingleton row, injectively on that row. In particular a row tying a remote master to an occurrence has its other columns of different local roles, even when both sites lie in one block after relabeling. This construction uses at most an absolute number $L$ of terms per row and at most $A_0 b(\mathcal C)$ occurrences per column for an absolute $A_0$. Take the first positive integer $C$ with $C^2>A_0 b(\mathcal C)$, pad every column to $C^2$ occurrences by private singleton rows, and divide by $C$. This proves the size bounds with an absolute $A$. Singleton rows force the lower bound, and the exact assignments attain it in every dimension at least two.

The contravariant action on columns is exactly block relabeling with the internal names unchanged. Singleton rows need only be respected as constraints, which is automatic. The identity block distinguishes parallel arrows. Right cancellation of $c$ makes the relabeling injective. The solutions at exact planar bound are those of Section 2 modulo the single common frame, giving a homeomorphism by compactness. The three-dimensional release above uses the same frame and third direction everywhere, so is a homotopy of diagrams on the image of these solutions and ends at a compatible constant family.

For every block read the leaf, tree and chain variables by their local readouts. Its internal error is the maximum of the root deviation from one, the absolute errors in the parent and square-root equations, and the minima of the two allocated outputs at each internal forbidden pair. For each outgoing arrow the cross error is the maximum of the analogous minima for its cross pairs. Empty maxima are zero. There exists an absolute $\varepsilon>0$ such that all these errors are at most $1/16$ on every planar space at unscaled bound $1+\varepsilon$. Each error is continuous on a bounded set of whole sites, including the variable representations and primitive tests needed to force zero error at bound one. There are finitely many possible local patterns even allowing identified inputs. By compactness of the finite products of unit circles, failure for arbitrarily small slack would yield a positive error at exact bound on one of the patterns. This proof does not require approximate frame alignment along arbitrarily long paths or a bound on the number of other tests reading a variable.

## 4. Compatible maps over all strings

Write $Y_p=Y_2(M_p,\varepsilon)$. In any block a leaf has readout at least $1/2$, since the root has value at least $15/16$ and a parent of value at least $1/2$ forces a child of value at least $\sqrt{1/2-1/16}$. If the internal error is at most $\eta\le1/16$, a leaf strictly above $4\eta$ stays strictly above $4\eta$ throughout its chain. Indeed the next square exceeds $3\eta\ge(4\eta)^2$. Subtract $4\eta$ from each leaf, take positive parts and divide by their sum, which is at least $1/4$. Write $D_h(\eta)$ for the resulting barycentric vector. It lies in the indicated complex by the forbidden pairs and flagness. If $\eta$ also bounds the error in block $ah$ and the cross error from $h$ along $a$, then the supports of $f_a D_h(\eta)$ and $D_{ah}(\eta)$ jointly span a face. The cross pairs rule out every conflict.

Take **all finite strings** of composable arrows $p_0\to\cdots\to p_k$, allowing repeats and identities. Write $a_{ij}:p_i\to p_j$ for the composites, with $a_{ii}$ identity. From an input $u\in Y_{p_0}$ take blocks $h_i=a_{0i}$. Let $e_{ii}$ be their internal errors, and $e_{ij}$ for $i<j$ the cross error at $h_i$ for $a_{ij}$. These definitions still apply if two blocks coincide. For $t\in\Delta^k$ put
$$
r_i=t_i/\max_j t_j,\qquad
\lambda_i=\frac{(r_i-1/2)_+}{\sum_j(r_j-1/2)_+},\qquad
\eta=\max_{i\le j}\min(1,2r_i,2r_j)e_{ij}.
$$
Define
$$
H(t,u)=\sum_i\lambda_i f_{a_{ik}}D_{h_i}(\eta).
$$
Any positive terms have pairwise compatible supports by the preceding paragraph and the simplicial composition rule. Flagness makes the sum a point of $X_{p_k}$. The formula is continuous, interpreting each simplicial map affinely on the whole ambient coordinate simplex before discarding zero terms.

Whenever a simplex coordinate $t_i$ vanishes the corresponding index can be deleted. Internal deletions use composition. At the first index use column pullback on the input, and at the last apply the final map on the output. This holds because all surviving errors are read from precisely the same slots and templates. Thus the maps satisfy every face identity. On the embedded exact diagram they give exactly the original composite, independently of $t$. In dimension zero these are objectwise retractions. In dimension one the homotopies show that the resulting homology maps are natural.

For the automorphism group $G$ of an object $p$, use instead the largest of all internal and cross errors over its group blocks and their group arrows. This number is invariant under the action. Average the vectors
$$
f_{g^{-1}}D_g(\eta),\qquad g\in G.
$$
For $g,h\in G$, compare the two by the arrow $hg^{-1}$ out of block $g$. Thus the supports are pairwise compatible. The average is a point of $X_p$ by flagness. Right multiplication permutes the block labels, giving equivariance of the retraction, and at exact solutions all terms equal the input. Restrict to any subgroup fixed space.

## 5. Homotopy limits and colimits

We give the details since the nerve of even one finite group can have arbitrarily long strings. Use fat simplex models, imposing face identifications and **no degeneracy identifications**. Work in compactly generated spaces. For a diagram $Z$ the colimit model glues $\Delta^k\times Z_{p_0}$ over all strings along faces, applying the first arrow to the input when deleting $p_0$. The limit model uses families $\Delta^k\to Z_{p_k}$ compatible along faces, applying the last arrow to the shorter output when deleting $p_k$.

These are homotopy colimit and limit models. Indeed the latter is the space of natural maps from the weight $p\mapsto\|N(\mathcal C\downarrow p)\|$ to $Z$, with double bars denoting fat realization. The former tensors $Z$ over the category with the contravariant weight from $p\downarrow\mathcal C$. Evaluating on the terminal identity arrow or initial identity arrow gives the displayed formulas by naturality. The weights are objectwise contractible by appending or prepending that identity object, giving an extra cone coordinate. They are built skeletally by attaching copies of a representable times a simplex along its boundary, one per indexing string, hence are projectively cofibrant resolutions of the point. These are the usual weighted formulas for derived limits and colimits. All space values here are fibrant and have CW type, in fact finite triangulations for the semialgebraic spaces, using the Gram representation for the orthogonal quotients.

Split the ordered masses $t_0,\dots,t_k$ at cumulative mass $1/2$ and normalize the two portions separately. If the split occurs at $j$, call the two resulting simplex coordinates $t^-$ on the initial substring $0:j$ and $t^+$ on the final substring $j:k$. For the colimit send $(t,u)$ to the point on the final substring represented by
$$
(t^+,H_{0:j}(t^-,u)).
$$
For the limit send a family $g$ to the family with value
$$
H_{j:k}(t^+,g_{0:j}(t^-)).
$$
At a cut boundary either convention gives the indicated face maps, hence the same result. In the colimit this uses the last-index identity for the first substring and in the limit the first-index identity for the final substring. All other zero masses use the remaining face identities. Each formula is continuous on the finitely many closed cut regions of a given simplex. This suffices for the colimit by its gluing topology and for the limit by compact-open adjunction on each component.

After inclusion of the exact diagram the composites simply trim to the last half of the masses for the colimit and the first half for the limit, renormalizing and using the requisite structure maps. Padding the trimmed masses by zeros and interpolating linearly with $t$ gives homotopies to the identities, since the padded masses vary continuously and respect zero faces. This proves both splittings. All formulas use the same larger spaces $Y_p$ and hence restrict to the smaller slack levels and to subcategories. For perturbations use $C|D_{N_p}-D_{M_p}|\le\xi$. The embedded exact spaces remain inside the perturbed sublevels and those lie inside the spaces at slack $\varepsilon$. This proves Theorem 1.

## 6. Why uniformity for every category would fail

For $n\ge5$ take the one-object category with endomorphism monoid the alternating group $A_n$ with an absorbing zero adjoined. On the discrete complex of $n+1$ vertices let $A_n$ permute the first $n$ vertices and let zero be the constant map to the last vertex. Consider any realization of this exact planar diagram by a matrix and contravariant column functions respecting identities, composition and individual nonsingleton rows under pullback, with the normalization of Theorem 1. Then
$$
C^2(L-1)\ge n .
$$

Indeed the graph joining columns occurring in a common row has maximum degree at most $C^2(L-1)$. It is connected. Otherwise rotate all units in one component of an optimal configuration independently. A dot product with a unit outside that component varies over an interval, contradicting finiteness of the orbit space. The group acts by permutations preserving this graph, faithfully since its induced action on minima is faithful. The column function of the absorbing arrow has nonempty image fixed pointwise by the whole group. If the degree were below $n$, every vertex fixed by the group would have all its neighbors fixed too. Indeed every action of $A_n$ on fewer than $n$ points is trivial by simplicity and $|A_n|>(n-1)!$. Connectivity gives a contradiction.

## 7. Integral diagrams

Here is a functorial presentation proving Theorem 2. First work in degree one. For the diagram $A_p$ of finitely generated abelian groups choose a finite list of generators at each $p$. At $q$ form the free abelian group on symbols $(a,x)$ indexed by arrows $a:p\to q$ and generators $x$ chosen at $p$. The maps on symbols use postcomposition. Sending each symbol to the image of its generator gives a natural surjection by the identity arrows.

At each $p$ choose a finite list of kernel generators, possible since the free groups have finite rank. Express each by a signed word in the symbols there. At $q$ take one separate relation for every pair of an arrow $a:p\to q$ and one of these words at $p$, using the word obtained by relabeling its symbols by postcomposition. Keep all letters even if they cancel. This list generates exactly the kernel at $q$ and the word labels again act by postcomposition.

Take a wedge of identical simplicial circles on the symbols, mapping each circle onto its relabeled circle by the same parameter. Include a common wedge point even for an empty list. Give each relation a separate polygonal circle and an edge path around the wedge spelling the word. Use a polygon of fixed length for all transports of a given word, and a constant path for an empty word. This gives commuting simplicial squares.

For a simplicial construction start with the nonempty face poset of the wedge. Add above it the separate face posets of the polygons, declaring a wedge face below a polygon face when it lies in its image face. This is a poset functorial in the squares. Its order complex retracts up to homotopy onto the subdivided wedge by sending each polygon face to its image. Indeed this order map is pointwise below the identity, giving the homotopy by the usual prism triangulation. Cone off each subdivided polygon separately using a fresh apex. The relative groups in degrees two and one for these attachments are respectively free on the polygons and zero. The boundary gives their relation classes on the wedge. Hence the resulting first homology is naturally the required diagram. The maps on the cones respect all composition laws even when different circles or polygons acquire the same image. The complexes are flag because each subdivided polygon is induced in the order complex and the apices are mutually nonadjacent.

Suspending by the join with a fixed two-point set raises the reduced homology degree by one naturally and preserves flagness. Apply Theorem 1 to the resulting diagram in the desired degree. Homotopic compatibility on each arrow gives the natural splitting, and the homotopy to compatible constants kills positive-degree classes in dimension three. This proves Theorem 2. $\square$
