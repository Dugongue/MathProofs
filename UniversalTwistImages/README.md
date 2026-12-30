# Universal rational images in a single geometric family of quadratic twists

Fix $n\ge1$. Assume the [Diophantine definition of the integers in the rationals](https://arxiv.org/abs/2611.16130). We show that one geometric diagram of maps to the line can give **every** nested list of $n$ computably enumerable rational images by varying a quadratic character. The bad geometric parameters of each map stay fixed. The primes of bad reduction of the total spaces must vary.

## 1. Statement

There are a smooth rational Fano cubic $C/\mathbb Q$ and a rational normal curve of marked linear spaces $L_d$ on $C$, with $d\in\mathbb P^1$. For $d\in\mathbb Q^\times$ let $X_{k,d}$ be the full scheme of extensions of $L_d$ by $k$ dimensions on $C$. There are compatible morphisms
$$
 f_{k,d}:X_{k,d}\longrightarrow B=\mathbb P^1,\qquad 1\le k\le n .
$$
Here $d$ varies the marked space and the coordinate $t$ on $B$ is the value whose membership is tested. The following hold.

1. For each $d$ the spaces and maps have the geometric, index and descent properties of [the fixed-plane image theorem](../FixedPlaneImages/README.md). In particular the total spaces are smooth geometrically integral with ample canonical bundles. The maps are flat and surjective with geometrically connected fibres, smooth above every real parameter. Their values agree scheme-theoretically on nested flags.
2. The entire diagram at $d$ is the quadratic twist of the one at $1$ by the character of $\sqrt d$ and a fixed involution. In particular the maps become isomorphic **over the unchanged target** after adjoining $\sqrt d$. Each level has a fixed finite geometric set of singular values, disjoint from the real line, including no point at infinity. Each such set has at least four points.
3. For every nested list $S_1\supseteq\cdots\supseteq S_n$ of computably enumerable subsets of $B(\mathbb Q)$ there are infinitely many positive primes $d$ with
$$
 f_{k,d}\big(X_{k,d}(\mathbb Q)\big)=S_k\qquad (1\le k\le n).
$$
   All positive tests admit compatible rational flags. The untwisted rational images are empty. Given any finite set of places, infinitely many choices for the specified images are simultaneously isomorphic to the untwisted diagram over all those completions. In **every** twist a single fixed cubic field gives compatible sections of all the maps. The full adelic parameter space lifts through each étale Brauer–Manin set.
4. For every sufficiently large prime $d$, the varieties $X_{k,d}$ have bad reduction at $d$ for all $k$. This is an assertion about finite primes of the ground field, distinct from the geometric singular values in assertion 2.

The construction gives isomorphisms of the incidence schemes, their flag correspondences and their morphisms. It does not require an automorphism of the ambient cubic interchanging marked spaces.

## 2. Encoding the square class

Enumerate all programs printing pairs $(j,t)$ with $1\le j\le n$ and $t\in B(\mathbb Q)$, ignoring invalid outputs. A pair printed at level $j$ is inserted also at every smaller level. Repeat each program infinitely often using redundant indices. Write $S_{i,e}$ for the resulting sets at index $e$ and assign a distinct positive prime $p_e$ to each index by choosing successively larger primes congruent to one modulo eight times the product of all odd primes at most $e$. The theorem of Dirichlet gives existence and primality is decidable. For any finite list of places all sufficiently late tags are squares in the corresponding completions, by positivity, the square criterion at two and Hensel lifting at odd primes. Every program occurs arbitrarily late. Thus the eventual local isomorphisms follow from the twist description below, with the same construction for every finite list of places. Form the computably enumerable sets
$$
 R_i=\{(t,p_e)\mid t\in S_{i,e}\}\subset
 B(\mathbb Q)\times\mathbb P^1(\mathbb Q).
$$

Take projective morphisms $Y_i\to B\times\mathbb P^1_r$ with rational images exactly $R_i$. As in [the fixed-plane proof, §1](../FixedPlaneImages/README.md), take affine witnesses using the integer definition and the Davis–Putnam–Robinson–Matiyasevich theorem on affine charts. Compactify the graphs and apply [Poonen, Theorem 1.3](https://arxiv.org/pdf/0712.1782#page=2) to exclude unwanted images from the boundary.

Pull each $Y_i$ back along $\mathbb P^1_z\to\mathbb P^1_r$, $r=z^2$. Denote this projective family over $B$ by $V_i$. It has the involution $\iota$ induced by $z\mapsto-z$. Its twist by $d$ is explicitly the pullback using
$$
 [z_0:z_1]\longmapsto[d z_0^2:z_1^2].
$$
Indeed the identification over $\mathbb Q(\sqrt d)$ multiplies $z_0$ by $\sqrt d$. There are no witnesses at zero or infinity since no $R_i$ contains such an $r$. For $d=p_e$ a rational witness requires $p_{e'}=p_e z^2$ with $z\in\mathbb Q^\times$, so $e'=e$ by valuations. Conversely $z=1$ gives the lift of any witness with tag $p_e$. For $d=1$ there are no witnesses.

Adjoin the same $B\times Z$ as in the fixed-plane proof to the last block, giving it the trivial involution. It has no rational points, has points everywhere locally, and has closed points of degrees three and five in its constant factor. Embed the blocks in disjoint coordinate spaces over $B$, using the Segre embedding with the $z$ line for the pullbacks. Thus $\iota$ acts linearly on the projective coordinates $x=(x_+,x_-)$ of $\mathbb P^N$, fixing the first group and negating the second.

## 3. Equivariant smoothing

We describe precisely the modifications to [the fixed-plane construction, §§1–3](../FixedPlaneImages/README.md). For each $j$ use the union of the blocks of indices at least $j$. Its ideal is invariant, so homogeneous generators can be separated into their two eigenspaces by taking half-sums and half-differences with their transforms. Squaring these eigen-equations gives invariant equations with the same geometric zero set. Equalize degrees by taking all complementary monomials in the base variables and complementary pure even powers of each projective coordinate, choosing a common even degree in $x$ and a common even base degree at least four. These equations cut out the required sets over every field of characteristic zero. Only field-valued points on a prescribed slice are required here. The final extension schemes will be identified scheme-theoretically with the smooth incidence varieties, without identifying a squared ideal with the original ideal.

Use these columns in the matrix $F$. In the notation of that proof put $A=E^R$, $T=A(\mathbb Q)$ finite, $a_0$ its origin, and
$$
 P'=B\times A\times\mathbb P^N,\qquad
 M'=\mathcal O_B(e_0)\boxtimes L_A\boxtimes\mathcal O(h)
$$
with $e_0,h$ the common even degrees. Require every matrix entry to be invariant under $x_-\mapsto-x_-$. The group acts trivially on $A,B$ and the column space $\mathbb Q^n$. On $a_0$ prescribe the small nonzero multiple of $F$. On every other slice over $T$ the full-rank prescriptions in the fixed-plane proof involve only pure $h$-th powers in $x$, hence are invariant. The same is true for the preliminary matrix used there before introducing base dependence.

All smoothness arguments still apply in the invariant coefficient space. Indeed the pure powers generate $\mathcal O(h)$ at every geometric point, including the fixed loci. At any given point off $T$ the matrix evaluations therefore vary freely. Restricting to a $k$-space of columns still gives every possible value of the equation bundle. The universal zero locus on this open is an affine bundle, so generic smoothness in characteristic zero gives the required open of coefficients. On the origin slice arbitrary derivatives in the $R$ directions of $A$ remain available by first-jet interpolation multiplied by a pure power nonzero at $x$. For a matrix of $m$ rows the rank loss costs $R-mk+1$ conditions at fixed $t,x,W$. Take $R-mn>N+n^2+6$ as before. The dimension estimate then excludes rank loss even with the parameter line included. No derivatives in the anti-invariant directions are needed.

Using the preliminary invariant smooth matrix, multiply by $(t_0^2+t_1^2)^{e_0/2}$ and perturb within the invariant space exactly as in that proof. Compactness preserves smoothness at every real parameter. The dense open for total smoothness meets the resulting real neighbourhood in rational coefficients. Fix the final invariant matrix $D(t,a,x)$. Set
$$
 J_k=\{(t,a,x,W)\in P'\times\operatorname{Gr}(k,n)
              \mid D(t,a,x)W=0\}.
$$
The involution preserves these schemes. In each entry replace each monomial of total $x_-$ degree $2j$ by $d^j$ times that monomial, obtaining $D_d$. This is defined polynomially in $d$. For $d\ne0$ the coordinate map
$$
 (x_+,x_-)\longmapsto (x_+,\sqrt d\,x_-)
$$
identifies the new incidence $J_{k,d}$ with $J_k$ after adjoining $\sqrt d$. It respects the whole flag diagram, since it leaves $W$ unchanged. In particular the total spaces and smooth fibres have the same geometric properties as before, also for negative $d$.

At rational points the projection to $A$ lies in $T$. Full rank excludes every slice there except $a_0$, since the coordinate change is invertible over the algebraic closure. On the origin slice a column vanishes exactly on the corresponding twisted union. This follows from the geometric zero-set statement above and the equivariant embeddings, which descend under the same coordinate change. The kernel is the initial coordinate space specified by the vanishing columns. Thus §2 and nesting give precisely the asserted rational images, with coordinate flags over positive witnesses.

The maps from $B\times Z$ with coordinate flags are unchanged since the added block uses only $x_+$ coordinates. They give sections over a fixed cubic residue field and index one on every rational fibre by the coprime degrees. The fundamental group and Brauer comparisons of [the smooth extension theorem, §5](../SmoothExtensions/README.md) apply to every $D_d$ with $d\ne0$, since the equation bundles are unchanged and the geometric smoothness assertions persist. The constant projection to $a_0$ of the adelic lifts from $Z$ therefore gives étale Brauer–Manin survival for the total spaces and for the smooth fibres at rational parameters, as in the fixed-plane proof.

## 4. Uniform realization by marked planes

Use a second projective line $\mathbb P^1_d$ as the external base. Homogenize the entries of $D_d$ to one common degree there. Only the chart $d\ne0,\infty$ will be used for the assertions about images. Consider the resulting incidence of rank-one column spaces in
$$
 \mathbb P^1_d\times P'\times\mathbb P^{n-1}.
$$
Embed $P'$ by a sufficiently high Veronese of an initial projective embedding and take the Segre product with the last factor in degree one. The quadratic presentation in [the smooth extension theorem, §6](../SmoothExtensions/README.md) is uniform here. The entries come from a finite list of sections of $M'$ with coefficients homogeneous in the external variables. Multiply by sections generating a sufficiently large twist of $(M')^{-1}$ and lift the resulting coefficients to ambient polynomials by Serre vanishing. The equations, including those of $P'$, have last degree at most one. Equalizing to degrees twice the Veronese degree and two in the two factors gives quadrics in Segre coordinates. Equalize the external degree by complementary monomials. All these multiplications recover the ideal sheaf on charts.

Apply [the simultaneous cubic construction](../LinesAndFieldsOnCubics/Simultaneous.md) once to this presentation, with no further relative Veronese. Its linear extension directions identify with the embedded rank-one incidence over the external line. The external Veronese coordinates give the matrix of moving columns in that construction. Their Plücker coordinates supply every monomial of the same positive degree in the two external coordinates, up to repetitions, signs and zeros. Hence the marked planes form a rational normal curve in their span. The ambient coefficient choices, including the real matrix inertia inequalities in that construction, are made only once for this finite presentation. Specializing $d$ moves the marked space inside the fixed cubic.

On each rank-one incidence every projective linear space projects constantly to $P'$ by the Veronese degree bound. In families the projection descends along the associated projective bundle. The remaining linear subbundle of rank $k$ is specified by $D_d W=0$. This proves $X_{k,d}\simeq J_{k,d}$ on arbitrary tests and identifies the flag correspondences. In particular the twists are twists of the actual extension diagrams, with no assertion about the action on the ambient cubic.

## 5. Two kinds of bad reduction

At each level the set of singular values over $\overline{\mathbb Q}$ is independent of the twist by §3. It is finite by properness and smoothness over an open, and contains no real value. By [Viehweg and Zuo, Theorem 0.2](https://arxiv.org/pdf/math/0002203#page=2), any surjective morphism from a smooth complex projective variety of nonnegative Kodaira dimension to the projective line has at least three singular fibres. Our total spaces have ample canonical bundle. Conjugation pairs the singular values without fixed points, giving at least four. Thus a completely smooth map to the line is impossible under these positivity assumptions.

For arithmetic reduction fix one level $k$ and write $X=X_{k,1}$. The involution on $X$ is nontrivial. In fact the untwisted rational image is empty, whereas some twist has full rational image, so the twisting action cannot be trivial. We may and do choose the degrees in §3 large enough for the canonical bundle of $X$ to be very ample. By adjunction it is the restriction of
$$
 \mathcal O_B(e_0mk-2)\boxtimes L_A^{mk}
 \boxtimes\mathcal O_{\mathbb P^N}(hmk-N-1)
 \boxtimes\mathcal O_{\rm Pl}(m-n),
$$
where $K_A$ is trivial and the last factor is interpreted on a point when $k=n$. Take $m>\max(n,N+1)$ and $L_A$ very ample. If the action on global canonical forms were scalar, the canonical embedding would make the involution trivial. Consequently it acts nontrivially on middle complex cohomology by the Hodge decomposition, and on middle geometric $\ell$-adic cohomology by comparison, for a fixed auxiliary prime $\ell$.

Outside a finite set of primes, $X$ has good reduction by spreading out. At an odd prime $d$ outside that set and distinct from $\ell$, inertia acts trivially on the original cohomology by smooth proper base change. The twist acts on the same geometric cohomology with the additional involution on elements nontrivial under the quadratic character of $\sqrt d$. This character is ramified at $d$ by Eisenstein, so some inertia element acts nontrivially on the twisted cohomology. Smooth proper base change precludes good reduction of the twist at $d$. Taking the union of the finitely many exceptional sets over $k$ proves the simultaneous claim.
