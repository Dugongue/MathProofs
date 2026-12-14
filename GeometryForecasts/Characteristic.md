# Border rank over algebraic closures of finite fields

**Theorem.** For each fixed prime $p$, given a three-way array with entries in $\mathbb F_p$ and an integer $R$, deciding whether its border rank over $\overline{\mathbb F}_p$ is at most $R$ is NP-hard under deterministic polynomial-time many-one reductions. The third flattening has rank $R$, the third slices are symmetric, and on yes instances ordinary rank over the algebraic closure is $R$. Border rank here means Zariski closure over the algebraic closure. We make no assertion that the yes decompositions descend to the prime field.

The quadratic test on clique cardinalities in [the complex proof](Border.md) can accept extra sizes in small characteristic. Instead we give the vertices an order and put all the edge matrices at infinity. The ratio between the two endpoint coordinates on each edge will have large multiplicative order. This also gives another proof in characteristic zero by taking the ratio to be $2$.

## 1. A collision lemma in arbitrary characteristic

Over an algebraically closed field let $S$ be the vector space of rectangular matrices and $\Sigma\subset\mathbb P S$ the Segre variety of matrices of rank one. Let $W$ be the span of the $r$ linearly independent slices of a tensor of border rank at most $r$. If every point of $\mathbb P W\cap\Sigma$ has zero tangent space in the scheme-theoretic projective intersection, there are at least $r$ distinct such points.

Indeed, on the open set of independent slices the map to $\operatorname{Gr}(r,S)$ is regular by the maximal minors. Hence $W$ belongs to the closure of spaces with a basis of rank-one matrices. To see which points persist, retain an ordered list of $r$ points of $\Sigma$ in the space, and for each pair retain a projective line in that space containing both. Require each two-rowed minor on this line to vanish on the degree-two divisor formed by the pair, counting a repeated point twice. These conditions are closed. In a local frame for the line, the binary quadratic must be proportional to the product of the two linear forms vanishing at the marked points, with zero quadratic allowed. The product is nonzero, so the condition is given by two-rowed minors of the two coefficient vectors. All containments are closed incidence conditions as well.

For a basis of rank-one matrices the joining lines satisfy all conditions. The auxiliary factors are projective, including the Grassmannians of lines via Plücker coordinates, so their projection is closed by [properness of projective morphisms](https://stacks.math.columbia.edu/tag/01WC). Thus such data exist at $W$. If two points coincide, every minor has zero differential along the retained line there. Since the minors cut out the Segre scheme (use any nonzero pivot), this gives a nonzero tangent direction in the intersection. This proves the lemma, including characteristic two.

## 2. Ordered edges

Use the compatibility graph $A=(V,E)$ of [Section 1](Border.md), with $k=2m+1\ge3$ parts and $a=|V|$. The common-part-sum space $U$ has dimension $a-k+1$ in every characteristic. When the original graph is 3-colorable, its $k$-clique indicators span $U$ by the same single-coordinate changes in the inactive copy and the selector change, using subtraction over the given field.

Order $V$ and choose $t$ of multiplicative order greater than $k$. For adjacent $i,j$ put $b_{ij}=t$ for $i<j$ and $b_{ij}=t^{-1}$ for $i>j$. Put $D_i=1-(h-1)t^{-1}-(k-h)t$ for a vertex in part $h$, **ordering vertices by consecutive parts**. Thus $D_i$ subtracts the sum of weights to the other selected vertices in any full clique containing $i$.

Take symmetric matrices indexed by $\{0\}\cup V$, with zero off-diagonal entries at nonedges in $V$. Write $l_i=M_{0i}$ and impose
$$
 \sum_{i\text{ in part }h} l_i=M_{00}\quad(1\le h\le k),\qquad
 M_{ii}=D_i l_i+\sum_{j\sim i}b_{ij}M_{ij}.
$$
The space $W$ has free parameters $l\in U$ and the edge entries, hence dimension $r=|E|+a-k+1$. Use as third slices the matrices for the individual edge parameters and a basis of $U$ with zero edge parameters. The latter can be taken as the within-part differences from reference vertices together with one transversal of reference vertices, whether or not those references form a clique.

For $i<j$ adjacent, the parameter $M_{ij}=1$ alone gives $t^{-1}zz^{\mathsf t}$ for $z=t e_i+e_j$. For a full clique with indicator $x$, the square of $(1,x)$ belongs to $W$ by the definition of $D_i$. Hence on yes instances these squares and the edge matrices span $W$, and the tensor has rank $r$ by flattening.

## 3. The entire no fiber

A symmetric rank-one point has projective representative $zz^{\mathsf t}$. Its support in $V$ is a clique. If $z_0\ne0$, each part has coordinate sum $z_0$ and supplies exactly one nonzero coordinate. This is impossible in a no instance. Thus $z_0=0$. Enumerate its nonzero coordinates in increasing order as $u_1,\ldots,u_w$. Dividing the diagonal equations by these coordinates yields
$$
 u_i=t^{-1}\sum_{j<i}u_j+t\sum_{j>i}u_j.
$$
Size one is impossible. Subtract consecutive equations to obtain $(1+t^{-1})u_i=(1+t)u_{i+1}$, so $u_{i+1}=t^{-1}u_i$. The first equation now says
$$
 1=\sum_{j=0}^{w-2} t^{-j}.
$$
For $w>2$ this would imply $t^{w-2}=1$ with $w\le k$, a contradiction. Precisely the $|E|$ edge points remain.

Each intersection tangent is zero. Work at $z=t e_i+e_j$, $i<j$, normalizing at $M_{jj}=1$. In the rank-one chart symmetry identifies the two factor coordinates even over the dual numbers. Write $z+\epsilon v$ with $v_j=0$ and $\epsilon^2=0$. The part equation for the part of $j$ forces $v_0=0$. Any vertex $s$ outside the endpoints missing an adjacency to either one has $v_s=0$ by that nonedge. For a common neighbor the diagonal equation gives
$$
 0=(b_{si}t+b_{sj})v_s.
$$
The coefficient is $t(t+1)$, $1+t$, or $1+t^{-1}$ according as $s<i$, $i<s<j$, or $j<s$. Each is nonzero. Finally the diagonal equation at $j$ gives $t^{-1}v_i=0$. This proves the claim. Section 1 now excludes border rank $r$ or less on no instances.

## 4. Descent of the input

Choose the least $s$ with $p^s-1>k$. In $L=\mathbb F_{p^s}$ some $t$ has order greater than $k$ by [cyclicity of the multiplicative group](https://kconrad.math.uconn.edu/blurbs/galoistheory/finitefields.pdf). For fixed $p$ the field size is $O_p(k)$, so one can find a monic irreducible of degree $s$ by enumeration and trial division, then find $t$ by enumeration and testing its first $k$ powers. All this takes deterministic polynomial time.

View the constructed array as a trilinear form $T$ on $L$-vector spaces. Regard each argument space as a prime-field vector space and output the array of
$$
 (x,y,z)\longmapsto \operatorname{Tr}_{L/\mathbb F_p}(T(x,y,z))
$$
in polynomial bases, with threshold $R=sr$. Each dimension grows by $s$, and entries are computed by ordinary field arithmetic and matrix traces. After scalar extension to the algebraic closure the form becomes a direct sum of the $s$ conjugate forms. Indeed the defining polynomial splits into distinct factors, so the scalar-extended field algebra is a product of $s$ copies of the algebraic closure. Multiplication is componentwise and trace is their sum, even if $p$ divides $s$.

Consequently the third flattening has rank $sr$, and yes instances have rank $sr$. In a no instance the slice space is block diagonal with an independent copy of each conjugate slice space. A rank-one matrix has a single nonzero block. Its tangent directions in the Segre variety are sums of a variation of the first factor times the second and vice versa, so the other diagonal blocks of every such direction vanish. Intersecting with the block diagonal space leaves only the within-block tangent, which is projectively zero. There are exactly $s|E|<sr$ points. Section 1 again applies. This argument requires no additivity conjecture for tensor border rank.

[CharacteristicChecks.py](CharacteristicChecks.py) tests the ordered equations, tangents and trace splitting on small fields. The hardness theorem is a research argument for review.
