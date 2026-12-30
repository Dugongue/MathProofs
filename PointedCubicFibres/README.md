# Terminal fibres of evaluation at every point of a cubic

Work over an algebraically closed field of characteristic zero. Let $Y$ be a smooth cubic in $\mathbf P^{n-1}$, $n\ge11$. Suppose its projective second fundamental form has rank at least six at every point. This includes the [high-rank universal cubics](../HighRankUniversalCubic/README.md) with that choice of rank.

For $e\ge1$ and $b\ge1$, evaluation at the first marking
$$
 \operatorname{ev}_1:\overline{\mathcal M}_{0,b}(Y,e)\longrightarrow Y
$$
is flat and surjective. **Every geometric fibre** is an integral local complete intersection of dimension $(n-3)e+b-3$ with terminal singularities in smooth stack charts. Its coarse space has rational singularities. Moreover the morphism recording also the prestable source and its line bundle is flat over the locus of nonnegative multidegrees, with terminal singularities on nonempty geometric fibres in smooth charts.

The proof controls the affine coefficient schemes with a prescribed nonzero value even when base points elsewhere are allowed. It uses neither smoothing to repair the fixed-source fibres nor a genericity hypothesis on the evaluation point.

## 1. The incidence through a prescribed point

Write $X$ for the cone, $T$ for the polarization and $B_N=k[t]/(t^N)$. For any nonzero $p\in X$, the three equations
$$
 T(p,p,q)=T(p,q,q)=f(q)=0
$$
on $q\in k^n$ have jet cost at least $3N$, and cost at least $3N+2$ when the Jacobian in $q$ has deficient rank at the centre. Cost means codimension in the unrestricted coefficient space.


This is the argument of [the good-point incidence lemma](../TerminalCubicMaps/README.md), with the seven-dimensional complement replaced by a space of dimension $n-2$. Indeed in the tangent hyperplane $kp\oplus E$ the last two rows become $Q(v)=C(v)=0$ on $E$ after subtracting a multiple of $Q$, where $Q(v)=T(p,v,v)$ and $C=f|_E$. The quadratic rank is at least six. The cubic is not divisible by the quadric since the tangent section would have infinitely many singular points, contradicting finiteness of the gradient. At every nonzero singular centre one equation is smooth and the other on its smooth zero locus has quadratic rank at least four by the cited argument. Restricting the quadric costs at most two ranks, or one splits off a nondegenerate pair at another tangent contact, where the same rank hypothesis holds. Splitting four squares gives excess at least two there. At zero the stratum of order $r\ge1$, capped at $N$, costs at least
$$
 (n-2)r+(N-2r)_++(N-3r)_+\ge2N+2r
$$
by induction at the shorter length and completion of the shorter homogeneous row as in the lemma. The hyperplane contributes another $N$.

Both estimates hold with $p$ replaced by any primitive $p(t)\in X(B_N)$, meaning a nonzero centre. Specialize it by $t\mapsto\lambda t$ to its constant term, reparametrizing $q$ for nonzero $\lambda$. Homogeneity in $q$, including the Jacobian minors at the centre, allows projectivization and upper semicontinuity. If some row lengths are shortened without requiring Jacobian deficiency the lower bound is still the sum of the lengths, since restoring a homogeneous scalar equation increases cost by at most one.


## 2. Rooted binary tuples

Fix a primitive $x_0=p(t)\in X(B_N)$. Count the length-$N$ solutions in $x_1,\ldots,x_d$ of the last $3d$ binary coefficient rows for
$$
 x(S,T')=\sum_{i=0}^d S^{d-i}(T')^i x_i .
$$
We claim cost at least $3dN$, and at least $3dN+2$ if the centre Jacobian in these free vectors is deficient.

Use the fixed-root degeneration of [Stable cubic trees, §3](../StableCubicTrees/README.md). The auxiliary weights $i$ on $x_i$ are positive on every free scalar variable, and the rows are homogeneous for this grading. Maximal minors in the free variables at the centre are also weighted homogeneous, as each term has weight the sum of the row weights minus the sum of the selected column weights. Degenerate with weights $i^2$, taking the minors of the rescaled rows. Weighted projectivization therefore reduces both estimates to the path system, with the origin retained whenever the deficiency condition holds there. For $d\ge1$ it does, since the last cubic row has zero derivative there.

If all vectors have nonzero centres, count from the root using §1. Each step costs $3N$. A deficiency of the combined Jacobian requires a deficient step, by the block triangular form. Thus at one step we gain two. This counts a finite union over possible deficient steps by uniform fibre bounds.

If any free vector has zero centre, the path estimate itself gives gain two. In detail, give $x_i$ capped order $r_i$ and write $x_i=t^{r_i}p_i$ with primitive lifts as in the cited proof. The orders cost $n\sum_i r_i$ and shorten the equations by at most $9\sum_i r_i$. The root has second Smith order zero by the rank hypothesis. At every other vertex its second Smith order $h_i$ gives prefix cost $(n-2)h_i$ and prefix loss at most $6h_i$, paying the outgoing error at most $h_i$.


These fixed-prefix estimates apply even to normalized vertices for which a shortened cubic condition is empty, by [Stable cubic trees, §2](../StableCubicTrees/README.md). Thus the remaining gain is at least $(n-9)\sum_i r_i\ge2$, proving the claim.

For constant $p$ the affine fixed-value scheme is consequently an integral terminal complete intersection of dimension $(n-3)d$. Indeed at length one the equation count gives purity, and the deficient locus has codimension at least two, proving normality by Serre's criterion. The positive weights contract the scheme to the origin, giving connectedness. At each length the smooth-centre jets form an irreducible open of expected dimension. Every component has at least this dimension by the equation count, so the deficient-centre bound proves irreducibility and normality by the complete intersection property. Apply the [terminal jet criterion](https://arxiv.org/pdf/math/0301164#page=2). The degree-zero case is a point.

The basepoint-free open is nonempty. For $d>0$ choose an incident vector $q$ independent of $p$, possible since the incidence has dimension $n-3$. Use $S^dp+(T')^dq$. This open therefore remains integral. As the root varies over the punctured cone, these opens form a flat family by the fibre dimensions and miracle flatness, since the base is smooth and the total space is a complete intersection by the relative equation count.

## 3. An arbitrary rational tree

Fix the marked source, a line bundle of nonnegative multidegree of total degree $e$, and a prescribed primitive value at the first marking after choosing a frame. Root the tree at this marking. Treat components outwards, using the incoming value at the root or at the attaching point on each component. A contracted component transmits this value with no other choices. A component of degree $d>0$ is exactly the open binary system of §2 in coordinates starting at its incoming point. Distinct outgoing nodes only prescribe where its values are read. Compatibility of the local frames is arranged by units.


The resulting space is built by successive base changes of flat maps with nonempty geometrically integral fibres. It is integral by flatness and integrality of each generic fibre. It has $ne$ free scalar variables and $3e$ equations. Indeed $H^1$ vanishes on the tree for the bundle and its cube, and evaluation at the marking is onto for both, either by normalization or by the same outward parametrization. The cubic at each incoming point has already been imposed and is omitted from the new equations.

For jets the incoming values can vary with earlier choices but remain primitive. Thus §2 still counts each new component with full cost, gaining two at any deficient step. A deficient centre requires such a step by the same triangular argument. In particular the fixed-source system is terminal by the criterion already used, in every tree shape. The stability condition merely requires sufficiently many special points on contracted components. Prescribing a projective point in place of the vector adds a smooth multiplicative group factor, by rescaling at the first marking.

## 4. Varying the tree

Use the smooth charts of the stack of prestable marked rational curves with a line bundle as in [Stable cubic trees, §5](../StableCubicTrees/README.md). Here, before imposing the cubic equations, prescribe the value at the first marking. Locally with a bundle frame this is a surjective linear evaluation with affine-space fibres. For a prescribed projective point keep also the nonzero scalar. The equation bundle now consists of cubic sections vanishing at the marking and has rank $3e$. These constructions work over the product with $Y$ by local trivialization of the tautological line.

The fixed-source count shows expected codimension everywhere. Hence the total spaces are complete intersections in smooth charts and flat over the indicated smooth bases by miracle flatness. This also implies flatness over $Y$. Every point occurs by the construction on a smooth source. On smooth sources the evaluation fibre is irreducible by §2, allowing ordered distinct markings and changes of coordinates. It is dense by flatness and independent smoothings of all nodes.


For terminality in the evaluation fibre, fix the target point and use the [one-node and multiple-node argument](../TerminalCubicMaps/TerminalTrees.md) with $3e$ in place of $3e+1$. In detail the centres over smooth domains are covered by §2 and smooth choices of coordinates and markings. At multiple nodes the fixed-source complete intersection gives a log canonical ambient pair with the equation ideal weighted by $3e$, by inversion of adjunction. Lift through the smooth base coordinates keeping two node divisors with coefficient one. This gives jet cost at least $3eN+2$ for centres on the intersection of those divisors. At a single node the locus where the node persists is locally in smooth charts the product of the fixed-source system with smooth choices of markings and frames. Indeed one can put the root marking and the node at fixed coordinates on their components. Its singularities are canonical by §3. The singular locus of the total evaluation fibre lying on that divisor lies in the singular locus of the slice by restriction of the Jacobian. Along these centres precise inversion of adjunction gives ambient minimal log discrepancy at least one with the divisor retained, hence at least two after removing it. These are exactly the hypotheses and contact estimates of the cited argument, proving terminality in smooth charts.

Finally on a smooth source with the first mark fixed the tuple dimension after prescribing its vector is $(n-3)e$. The other markings add $b-1$ and quotienting by source transformations fixing the first mark subtracts two, giving the stated dimension. The coarse space of the fibre has rational singularities by descent through finite quotients in characteristic zero.
