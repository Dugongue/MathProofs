# A prescribed endpoint of degree at least two on arbitrary smooth cubics

Let $Y\subset\mathbf P^{n-1}$ be a smooth cubic over an algebraically closed field of characteristic zero and let $X$ be its cone. Suppose **$n\ge13$**. Prescribe a primitive vector $p(t)\in X(B_N)$ over $B_N=k[t]/(t^N)$ as the first coefficient of a binary tuple of degree $e\ge2$. The cubic condition on the other $e$ vectors costs exactly $3eN$. This allows arbitrary jets of the prescribed point, including at points with zero second fundamental form. The coefficient scheme includes tuples with common zeros. In degree two and $n\ge11$ the same conclusion holds.

Consequently for $n\ge13$ the evaluation from degree-$e$ binary tuples satisfying the cubic to the punctured cone, on the open where evaluation is nonzero, is flat and surjective for all $e\ge2$. Each geometric fibre is a complete intersection of dimension $(n-3)e$ with ordinary jets of the expected dimensions. For the smooth-source morphism scheme evaluation at a fixed point of the source onto $Y$ is likewise flat and surjective. We give a tree consequence in §4.

We use the [step and prefix estimates on cubic trees](../StableCubicTrees/README.md) and the [cubic path degeneration](../CubicPathJets/README.md). We make no rank hypothesis on the projective tangent quadratics and do not claim integral or terminal fibres in the full generality of this note.

## 1. A degree-two initial block

Write the tuple in an affine chart of the source as
$$
 p(t)+s x_1(t)+\cdots+s^e x_e(t).
$$
In the $e$ remaining vector variables assign auxiliary weight $i$ to $x_i$. All rows of the cubic after its constant term are homogeneous of positive weight. Thus we can first specialize $p(t)$ to the constant vector $p=p(0)$ via $t\mapsto\lambda t$, using the invertible change on the vector coefficients for $\lambda\ne0$. This bounds dimension from above by the constant case. In this and the following degenerations properness follows by weighted projectivization, or by raising ordinary scalar variables to their assigned powers, a finite surjective substitution making the auxiliary grading ordinary.

If the tangent quadratic at $p$ has rank at least two, the [fixed-endpoint chain estimate](../StableCubicTrees/README.md) already has zero loss. We treat the remaining ranks. Take a complement $E$ of $kp$ in $\ker df_p$. On $E$ the quadratic $Q=T(p,-,-)$ of the polarized cubic has rank zero or one. The restriction of $f$ to the kernel of $Q$ has at most finitely many projective singularities and in rank zero none. Indeed for a singular vector its full projective gradient lies in the projectivized annihilator of $kp+\ker Q$, of dimension at most one, and cannot equal $[df_p]$. Otherwise the whole line through the two points would be singular in the tangent section, by the identity $f(zp+v)=3zQ(v)+f(v)$ there. Finiteness of the projective gradient proves the assertion. Choose by Bertini a linear subspace $U\subset\ker Q$ of dimension $d=n-4$ with smooth projective restricted cubic $C=f|_U$.

Use the convex weights
$$
 \omega_i=(\max(0,i-2))^2
$$
and retain terms of minimum weight. Rows one through six are exactly the nonconstant rows for $p+s x_1+s^2 x_2$. For each index beyond six the only minimizing triples are balanced and all entries are at least two. Indeed an entry below two and another above two permit a strict decrease by moving one unit toward balance, and the weights are strictly convex from index two onward. This leaves successive edges and vertices from $x_2$ through $x_e$ with the cubic at $x_2$ counted in the first block.

Restrict $x_1,x_2$ to $U$ plus a single fixed direction transverse to $\ker df_p$. This is a valid lower bound on cost by the positive grading. The first row solves the extra coordinate of $x_1$ as zero. The second does the same for $x_2$, since $Q$ vanishes on $U$. The next four rows are exactly
$$
 C(x_1),\quad T_C(x_1,x_1,x_2),\quad T_C(x_1,x_2,x_2),\quad C(x_2),
$$
up to nonzero scalars, with $T_C$ polarizing $C$. The vector $x_2$ now belongs to $U$, and its incident edge to $x_3$, if present, still uses the full cubic $f$.

## 2. The cost at the junction

For $e=2$ we need just the four equations above in $d\ge7$ variables. Here is their direct cost estimate, also covering the low-dimensional assertion. The case of independent centres is smooth of codimension four. The partials on the binary linear tuple are quadratics with no common projective zero. Two general combinations are coprime, and multiplication of that pair by arbitrary binary linear forms spans the four cubics by the absence of a linear syzygy.

If one vector $u$ is primitive, write the other $v=b u+t^r w$ by using a unit coordinate of $u$ and requiring that coordinate of $w$ to be zero. This order costs $(d-1)r$. When $r<N$ the centres of $u,w$ are independent. The equations after a binary change of variables have lengths $N,(N-r)_+,(N-2r)_+,(N-3r)_+$, with $a_+=\max(a,0)$. Each nonempty initial segment of the four equations has full differential rank on its own zero set on the independent open. Indeed for one row use smoothness, and for two use the variation in $w$ of the first polar. For three rows, a dependence would force $T_C(u,w,-)$ proportional to $T_C(u,u,-)$ by the variation in $w$. Then varying $u$ forces $T_C(w,w,-)$ proportional to the same covector, so $C(w)=0$ by evaluation on $w$, reducing to the four-row smooth case. The zero coordinate of $w$ does not impair these ranks since adding a multiple of $u$ changes it freely and preserves each initial zero set. Successive smooth lifting thus gives cost equal to the sum of retained lengths. For $r=N$ only the first row is needed. The total loss is at most $6r$, covered when $d\ge7$.

If both vanish, extract their common order $s$, costing $2ds$ against at most $12s$ lost by induction on the shortened length. This proves cost $4N$ in all cases, and the two solved rows give $6N$ as required.

Now assume $e\ge3$ and $d\ge9$. Write $x_2=t^r y$ with primitive lifts of length $N$ and free unused coefficients. The convention $r=N$ includes the zero vector. Stratify by the second Smith orders of the tangent matrices at $y$ for both $C$ and $f$, including when the shortened cubic has no constant condition. For either form the matrix is its contraction with $y$ restricted to the kernel of the primitive gradient covector at $y$. Let $b$ be the larger of the two second orders.

In either case the full symmetric matrix $T_C(y,-,-)$ on $U$ has at most three nonzero Smith entries modulo $t^b$. Indeed for the form attaining $b$, its matrix restricted to the indicated hyperplane has at most one there. Adjoining the missing row and column gives a sum of at most three rank-one matrices, and restricting to $U$ preserves this factorization. Over the truncated principal ideal ring this implies the Smith assertion, since a submodule of a module generated by three elements needs at most three generators.

The first $b$ coefficients of $y$ thus cost at least $(d-3)b$. On a fixed Smith stratum the matrix has a free radical summand of rank $d-3$ over the length-$b$ ring. The derivative on pairs in the radical vanishes, by differentiating the congruence orbit of the symmetric Smith matrix in characteristic zero. On each successive layer the restrictions on the current variation have rank at least $d-3$ after fixing preceding variations. Indeed the diagonal block is given by the gradients of $C$ on the reduction of this summand. They span at least its dimension by finiteness of the gradient morphism. This gives the stated triangular tangent bound. For $b=0$ no prefix is needed.

The shortened cubic on $y$ has length $(N-3r)_+$. Smooth lifting after the prefix costs at least $(N-3r)_+-b$ more. Thus the order and prefix give at least
$$
 dr+(N-3r)_+ +(d-4)b
$$
in total. With $y$ fixed, the three remaining equations involving $x_1$ cost at least
$$
 N+(N-r)_++(N-2r)_+-b
$$
by the step estimate for $C$ in $d\ge9$ variables. On the outward side the equations from $x_2$ to $x_3$ have lengths $(N-2r)_+,(N-r)_+,N$ before accounting for orders of later vertices. The rest of the path therefore costs at least
$$
 3(e-2)N-3r-b.
$$
Indeed the order $r$ loses at most $3r$ on this first edge, the initial Smith loss is at most $b$ for $f$, and all later charges are absorbed exactly as in [Stable cubic trees, §3](../StableCubicTrees/README.md). Neither use of the step estimate requires $y$ to solve a full-length cubic.

Adding the two solved rows gives at least
$$
 3eN+(d-9)r+(d-6)b\ge3eN .
$$
The opposite bound follows by the number of scalar equations and nonemptiness, since setting all later coefficients to zero always solves the equations.

## 3. Evaluation

For each fixed nonzero initial vector the $3e$ equations thus cut out an affine complete intersection of dimension $(n-3)e$. In fact every component has that dimension by the equation count. Over the smooth base $X\setminus\{0\}$ the total space is itself a complete intersection by the same codimension argument, hence flat by miracle flatness. Surjectivity is immediate.

The open without base points meets every geometric fibre. Indeed in the projective tangent space of a given point, directions of lines on the cubic through that point are cut out by one quadratic and one cubic, so there is a direction by the projective dimension theorem. An independent vector on that line together with the prescribed one gives a tuple using the two pure $e$-th powers of the binary coordinates. Passing from affine frames to the projective evaluation is smooth locally a product with scalar parameters, and gives flatness and surjectivity of the stated evaluation on morphisms. No conclusion about all fibres of the full stable-map compactification is needed here.

## 4. Trees with few degree-one components

Assume $n\ge13$. On a fixed rational tree of nonnegative multidegree, let $l_1$ count **all components of degree one**, including internal ones. If $l_1\le n-2$, the fixed-source ambient log canonical estimate of [Stable cubic trees, §4](../StableCubicTrees/README.md) holds, with no restriction on the number of components of higher degree.

Indeed for a nonsingleton core choose a node with maximal $\eta$, the half-sum of the first two Smith orders of the tangent matrix of its evaluation vector. The root pays at least $(n-2)\eta$ beyond its cubic length by [the sharpened prefix estimate](../CubicLeafBound/README.md). Count components one at a time moving away from the root. A contracted component simply transmits its incoming vector. Every component of degree at least two incurs no loss whatsoever, by the theorem above with arbitrary incoming jets. A component of degree one loses at most $\eta$ by the step estimate. Thus all charges are covered. The singleton case is the ordinary binary coefficient theorem. This gives the required full cost at all lengths.

The condition $l_1\le n-2$ is open since smoothing a collection of nodes adds degrees and cannot increase the number of degree-one components. Hence on this open the same smoothing argument gives integral local complete intersections of the expected dimension and terminal singularities in smooth charts of the stable-map stack. In detail, the bound just proved gives the flat complete intersection and log canonical fixed-source pair used in [Stable cubic trees, §5](../StableCubicTrees/README.md). At centres with at least two nodes one retains two node divisors during successive inversion of adjunction to get the two extra units of jet cost. At one or zero nodes the [terminality argument](../TerminalCubicMaps/TerminalTrees.md) applies without any degree restriction. The smooth-domain locus is dense by flatness and simultaneous smoothing. As there, rational singularities descend to the coarse space.
