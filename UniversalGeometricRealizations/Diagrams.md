# Simultaneous realization of projective diagrams by invariant subspaces

## 1. Statement

Let $B=\operatorname{Spec}R$ for any commutative ring $R$. For a finite free module $H$ and two endomorphisms $D,T$, let $g_d(M)$ be the scheme of rank $d$ common invariant subbundles of $H$, where $M=(I,D,T)$. Equivalently it is the quiver Grassmannian of dimension vector $(d,d)$ for the representation with three arrows $H\to H$ given by these maps. The identity arrow forces equality of the two subbundles, since inclusion of locally direct summands of the same rank is equality. This uses one fixed algebra, the path algebra of the three-arrow Kronecker quiver, free of rank five over $\mathbf Z$ before base change. We always use ordinary subbundles with locally free quotient. The schemes are closed in ordinary Grassmannians by the vanishing of the composites from universal subbundle to universal quotient.

Write $\operatorname{Fl}_{a,b}(M)$ for the scheme of pairs of such invariant subbundles $U\subseteq W$ of ranks $a,b$. Whenever the flag projection to $g_b(M)$ is an isomorphism, the other projection defines a map $g_b(M)\to g_a(M)$. Thus the map sends a larger invariant subbundle to the unique smaller one in it of the specified rank, with uniqueness over **every** test scheme.

**Theorem 1.** Take finitely many projective $B$-schemes of finite presentation, with any finite list of morphisms among them. There is one finite free $H$ with one pair $D,T$ whose common centralizer consists of scalars, universally after base change, with the following properties.

1. Each object is an entire $g_d(M)$. Each arrow with distinct endpoints is realized on an entire $g_b(M)$ representing its graph. The two maps from this Grassmannian to the endpoint Grassmannians are the flag projections just described. The source map is an isomorphism. Composing its inverse with the target map realizes the arrow. A self-map uses a second copy of the object and the diagonal identification.
2. The same assertion holds for finite lists of finitely presented closed relations on finite products, with the maps to their factors. In particular one can include the graphs of finitely many operations of any finite arities. Products and all systems formed by imposing any sublist of the given relations on the indicated variables occur simultaneously as entire Grassmannians of this one $M$. Forgetting variables and constraints, when defined by inclusion of lists, is a flag projection.
3. One can include the limit of the input diagram, with its projections, and all subdiagram limits. For a diagram indexed by a finite poset, every structure map can itself be made a flag projection with **one** chosen Grassmannian per object, without using inverse graph projections.
4. These identifications commute with arbitrary base change, including nonflat changes of base. There is no flatness hypothesis on the input schemes over $B$.

Here projective means admitting a closed embedding in some $\mathbf P_B^n$. A closed relation of finite presentation is a closed subscheme of the product which is finitely presented over $B$. All lists are finite. The matrices can grow with the presentation. The centralizer assertion makes the three-arrow representation a brick, meaning that its endomorphisms are scalars. A brick can have proper subobjects.

The single-object phenomenon has important precedents, including [Reineke](https://arxiv.org/abs/1204.5730), [Hille](https://arxiv.org/abs/1505.06008), [Ringel](https://www.math.uni-bielefeld.de/~ringel/opus/grass.pdf) and [Lorscheid and Weist](https://arxiv.org/abs/1706.00860). We give a direct argument for the simultaneous assertion, incidence maps and the integral change of quiver below. No priority claim is needed.

## 2. Encoding an entire finite quiver, including all its flags

Let $Q$ be a finite quiver **without loops**, with parallel arrows allowed. Take a representation $V$ in finite free $R$-modules $V_i$ of fixed ranks $n_i$. Denote its scheme of subrepresentations of rank vector $\mathbf r$ by $G_{\mathbf r}(V)$. The following elementary construction produces a single $M$ such that
$$
 G_{\mathbf r}(V)\ \simeq\ g_{d(\mathbf r)}(M)
$$
for every rank vector, preserving inclusions in both directions over arbitrary test schemes.

Order the vertices. Choose distinct primes $p_i$ giving weights $w_i=p_i-1$ with
$$
 w_i>\sum_{j<i}n_jw_j .
$$
Also require that the number of arrows from $i$ to any one other vertex be at most $w_i$. Choose the primes successively. Set
$$
 C_i=\mathbf Z[t]/(1+t+\cdots+t^{p_i-1}),\qquad
 H=\bigoplus_i V_i\otimes_{\mathbf Z} C_i,\qquad
 d(\mathbf r)=\sum_i w_i r_i .
$$
Here each $C_i$ has the power basis $1,t,\ldots,t^{w_i-1}$. The weight inequality makes $d$ injective on $0\le r_i\le n_i$ by looking at the last differing coordinate.

Let $D$ be multiplication by $t$. For the diagonal block $T_{ii}$ use the identity on $V_i$ tensored with the map that takes the last coefficient and outputs it times $1$. For the block $T_{ji}$ with $j\ne i$, assign a distinct input basis position to each arrow $i\to j$. Send its input vector through that arrow to the first output position and add all the results there. All unused entries are zero.

The polynomials defining two distinct $C_i$ are comaximal already over $\mathbf Z$. Indeed in the common quotient $t^{p_i}=t^{p_j}=1$, so $t=1$ by Bézout, and both coprime primes are then zero. The Chinese remainder theorem therefore supplies projections onto the summands as integral polynomials in $D$. Any invariant subbundle splits along these summands. Its summands and the corresponding quotients are locally free because the same idempotents act on the subbundle and quotient.

Within each summand the matrices generated by the restricted $D$ and $T_{ii}$ on the $C_i$ factor form the full matrix algebra over $\mathbf Z$. Indeed, let $\lambda$ pick the last coefficient. The rows $\lambda D^b$ for $0\le b<w_i$ form an integral dual basis after a unimodular change of basis, since their matrix on the power basis has zeros for $a+b<w_i-1$ and ones for $a+b=w_i-1$. The columns $D^a(1)$ are the power basis itself. Taking products $D^aT_{ii}D^b$ gives all matrix units by integral linear combinations. The diagonal block is available by projecting before and after $T$.

Thus each invariant summand is exactly $U_i\otimes_{\mathbf Z} C_i$ for a subbundle $U_i$ of the pullback of $V_i$, by applying the matrix units. The off-diagonal blocks say precisely that every arrow sends $U_i$ into $U_j$, since one may input one basis position at a time. Conversely every such family gives an invariant subbundle. If the total rank is $d(\mathbf r)$, the pointwise rank vector must be $\mathbf r$ by the weight inequality, even on disconnected tests. Extraction by matrix units respects inclusions, so the same construction identifies any flag or incidence scheme defined by inclusions. These are functorial inverse constructions and hence isomorphisms of schemes.

The same projections and matrix units show that an endomorphism commuting with $D,T$ has blocks $f_i\otimes 1$ satisfying all the arrow equations, so its algebra is $\operatorname{End}_Q(V)$ over any base change. Add, when desired, one auxiliary vertex of rank one with arrows sending its basis element to every basis vector at every original vertex. Endomorphisms must then be scalar. Prescribe subrank zero there in every rank vector under consideration, which imposes no extra constraints. The added vertex is included before choosing the weights.

For a nested sequence of representations with new arrows only from new vertices towards existing vertices or within each new stage, one can instead add one such auxiliary vertex per stage, spanning just the new spaces and mapping by the identity to the preceding auxiliary vertex. This keeps each stage a brick and allows all earlier blocks to remain unchanged. It suffices to bound the outgoing arrow multiplicities at the time each vertex is introduced.

## 3. Variables and equations

Choose a finite list of variable positions $i$, each with an ambient finite free module $V_i$. Write $\mathbf P(V_i)$ for the projective space of lines. A position can occur repeatedly in an equation. First consider any finite list of multihomogeneous equations on products of these projective spaces. For each equation $f$ choose a tuple $(i_1,\ldots,i_s)$ recording the occurrences of the variables with their multiplicities. Use the free module
$$
 W_f=V_{i_1}\otimes_R\cdots\otimes_R V_{i_s}.
$$
For a constant equation use $W_f=R$. Choose a linear form $\widetilde f:W_f\to R$ which evaluates to $f$ on the pure tensors with repeated variables identified. This just requires choosing an ordering for each monomial, with no division by factorials. Give each equation its own vertex, even when equations are repeated. Include a common sink of module $R$ and arrows as follows.

* For each occurrence $a$, use arrows $W_f\to V_{i_a}$ given by contracting every factor except the $a$th against all tuples of coordinate functionals.
* Use the arrow $\widetilde f$ from $W_f$ to the sink.

Index a system by a set $I$ of active variables and a set $A$ of active equations using only those variables. Give subrank one to these vertices and zero to all others, including the sink. Each active variable now gives a line $L_i$. For each active equation the contraction conditions force its subline to be
$$
 L_{i_1}\otimes\cdots\otimes L_{i_s}.
$$
Indeed they force the line into the kernel of the projection of each factor to $V_{i_a}/L_{i_a}$. The intersection of these kernels is the displayed tensor product, as seen by locally splitting the lines and expanding the tensor product. A subbundle of the ambient module contained in this line and of the same rank is the whole line. The arrow to the sink now imposes precisely the vanishing of $f$. A constant equation is handled by the same rule with the tensor product equal to the unit line. Conversely the displayed lines are uniquely determined and satisfy all arrows whenever the original equations hold. Hence the quiver Grassmannian is exactly the simultaneous zero scheme, including its nilpotent structure.

If $(I',A')\subseteq(I,A)$ coordinatewise, every solution gives a unique smaller subrepresentation of the former type, by retaining the indicated lines and zeroing the others. Any such inclusion must give these same lines, since an inclusion between subbundles of equal rank forces equality. This proves the flag projection assertion for systems of equations. Section 2 transfers all systems and flags to one pair $D,T$ at once.

For clarity, finitely presented projective subschemes of a product of finite projective spaces over $B$ admit the finite lists just used. Embed the product by Segre. A closed immersion into projective space of a scheme finitely presented over $B$ has finite type ideal. Indeed the morphism is locally of finite presentation since both source and target are locally of finite presentation over $B$ and the projective target is separated, as also follows by the graph factorization and the finitely presented diagonal. On each standard affine coordinate chart take finitely many generators and homogenize them. A homogeneous lift valid on the chart may be multiplied by a sufficiently large power of its chart coordinate to make it vanish on the subscheme everywhere: on each of the finitely many other charts its restriction becomes zero upon inverting that coordinate ratio, so a finite power kills it there. On the original chart this leaves the generated ideal unchanged. Restrict the resulting forms to the product to obtain multihomogeneous equations. Compare [The Stacks Project, morphisms of finite presentation](https://stacks.math.columbia.edu/tag/01TO). This argument also works over nonreduced rings.

## 4. Diagrams and laws

For each object $X_i$ include its defining equations whenever the variable $i$ is active. For a closed relation on a product add a block of equations imposing that relation. The projection from the relation to a factor now comes from the containment of the rank vector for that factor in the vector for the relation. If necessary add an identically zero equation to distinguish labels for identical relations. Distinct positions can hold copies of the same object. The diagonal between two copies is a closed relation with both projections isomorphisms, so identification of those copies is itself given by flags.

The graph of any morphism $f:X_i\to X_j$ is closed by separatedness and is finitely presented over $B$ since it is isomorphic to $X_i$. Include it as a relation on distinct positions. Writing $p_i,p_j$ for its two flag maps, the realized arrow is $p_j p_i^{-1}$. In particular every morphism between two given projective schemes can be made the map from a larger Grassmannian to the unique smaller subobject of a chosen rank by using the graph itself for the source. The incidence flag is the entire flag scheme for those two ranks. For a self-map first use a separate target position, then identify it using the diagonal. The same procedure handles repeated inputs of operations.

These constructions admit a concrete check of composition. Given $X\xrightarrow{f}Y\xrightarrow{g}Z$, impose both graph relations on three positions. A point on the resulting Grassmannian is a triple $(x,y,z)$ with $y=f(x)$ and $z=g(y)$, over any test scheme. The projection to $X$ is an isomorphism, and the projection to $Z$ gives $gf$ under this identification. If the graph of $gf$ is added as an extra constraint the projection forgetting it is an isomorphism. More generally, imposing the graph of a second parallel arrow together with the first cuts out their scheme-theoretic equalizer. This tests equality even for maps acting identically on geometric points. For example, over a field the identity and the constant-zero map on $\operatorname{Spec}k[z]/(z^2)$ agree on points, but their equalizer is the proper closed subscheme $z=0$.

For every subdiagram, take one variable for each object and impose exactly its arrow equations. In the presence of loops use separate target copies tied back to their original positions by the diagonal. The result is the limit by its functor of points. Forgetting the extra constraints and positions gives all subdiagram restriction maps. This works for cycles and parallel arrows. It also treats finitely many generating arrows of a category with infinitely many composites: the composites act by composing the realized maps, and every relation among them is preserved and reflected on the represented schemes. It does not assign separate dimension labels to infinitely many distinct composites in a finite module.

For a finite poset oriented by arrows $i\to j$ when $i\ge j$, represent $X_i$ by the system consisting of all variables indexed by $j\le i$ and all arrows within this lower set. Its solution scheme is canonically $X_i$, since $i$ is initial in that diagram. Whenever $i\ge j$, the system at $j$ is a subsystem of that at $i$. The flag map now realizes the given structure map directly. All composites are the corresponding restrictions. This proves Theorem 1.

## 5. Further consequences and scope

**Open conditions.** Over a noetherian affine base, finite diagrams of quasi-projective schemes of finite type can likewise be realized on open subsets of the Grassmannians. Take projective closures and the scheme-theoretic closures of the prescribed closed relations or graphs in the corresponding products. On restriction to the product of the designated opens each closure recovers the given closed subscheme. Restrictions of the flag maps give the original projections. One can include each closed boundary in the list of relations, so the open is obtained by removing the image of a specified closed immersion supplied by flags. The chosen construction then commutes with arbitrary base change. Recomputing scheme-theoretic closure after base change is unnecessary.

**Integer matrices and parameter points.** One can separate coefficients from the quiver data. For each polynomial introduce a new variable representing its coefficient line in a free module with basis indexed by the monomials and one extra coordinate. Use the line of the vector of coefficients with a final $1$ appended, so it is a direct summand for any coefficients. Replace the equation by the universal evaluation on its coefficients and the old variables, ignoring the extra coordinate. This increases the tensor length by one. The tensor arrows and auxiliary arrows can all have entries $0,1$. Section 2 now gives matrices over $\mathbf Z$ with entries in $\{0,1,-1\}$. For a fixed finite presentation shape and size, these matrices are independent of the base and coefficient values.

In this version activate **all** coefficient variables in every system, with a separate smallest system consisting only of these variables. It represents the parameter product of projective spaces. Each original solution scheme is the fibre of the flag projection to this product at the specified coefficient section. Equivalently all subobjects must contain the fixed coefficient subobject. The assertion holds simultaneously as that section varies. With the original coefficients inserted directly as in §3, the original solution schemes are entire Grassmannians with no parameter condition.

**What is retained.** In each construction, the underlying subbundle on the diagonal three-arrow Grassmannian is the direct sum of $w_i$ copies of its individual vertex subbundles. For the ranks of §3 this is an explicit sum of tautological lines and their tensor products. The incidence maps recover their projections to variables. All these are identities of functors on arbitrary test schemes. No assertion about equivalence of derived structures or classification of all morphisms by linear intertwining operators is required. The geometric maps in Theorem 1 use flag schemes, inverses of specified isomorphisms, and composition.
