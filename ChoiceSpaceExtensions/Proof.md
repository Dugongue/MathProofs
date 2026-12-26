# Persistent diagrams and their homotopy limits in planar vector discrepancy

Let $P$ be a finite poset. Consider a diagram of finite flag complexes with at least one vertex each $K_p$ and simplicial maps $f_{pq}:K_p\to K_q$ for $p\le q$, with the identity and composition laws. Use $X_p=|K_p|$ and the induced affine maps, also denoted by $f_{pq}$. Flag means that every clique spans a simplex. In particular order complexes and barycentric subdivisions are allowed.

For a finite real matrix $M$ use unit vectors $u_j\in\mathbb R^d$ on the columns and put

$$
D_M(u)=\max_i\left\|\sum_j M_{ij}u_j\right\|_2,\qquad
Y_d(M,t)=\{u:C D_M(u)\le1+t\}/O(d),
$$

where $C$ is the fixed normalization below. Quotient by one simultaneous orthogonal map.

**Theorem 1.** There exist absolute constants $C,L\in\mathbb N$ and $\varepsilon>0$ with the following properties. Every such diagram has a family of finite matrices $M_p$ with entries $0,1/C$, exactly $C^2$ nonzeros in each column and at most $L$ per row.

1. For $p\le q$, the columns of $M_q$ are a subset of those of $M_p$. Every nonsingleton row at $q$ is present unchanged at $p$, extended by zeros. Restriction of colourings induces the diagram maps. There is an isomorphism of diagrams $X_p\cong Y_2(M_p,0)$. The minimum is $1/C$ for all $d\ge 2$.
2. Throughout $0\le t\le\varepsilon$ this exact diagram inside $Y_2(M_p,t)$ admits objectwise retractions with compatible homotopies of every order. They give retractions up to homotopy on **both the homotopy limit and the homotopy colimit**. The same formulas work at every level, also on every subposet.
3. In $Y_3(M_p,0)$ the inclusion of the exact planar diagram is homotopic through maps of diagrams to compatible constant maps. Consequently its map on homotopy limits is nullhomotopic when the source is nonempty. Its map on homotopy colimits factors up to homotopy through the order complex of $P$.

For perturbations $N_p$ of the same shapes, suppose

$$
\xi=C\max_{p,i}\sum_j |(N_p-M_p)_{ij}|\le\varepsilon/2 .
$$

Take any $\xi\le t\le\varepsilon-\xi$ at which restrictions still induce maps on $Y_2(N_p,t)$ and $Y_3(N_p,t)$. Then the assertions on the embedded exact diagram, including the compatible retractions and the homotopy into rank three, hold there too. In particular one may perturb every nonsingleton row consistently on all occurrences, keeping its support and leaving the singleton rows fixed.

**Theorem 2.** For any positive degree $k$ and any diagram of finitely generated abelian groups over a finite poset, there is such a family with the prescribed diagram as integral homology in degree $k$ of the planar minimum spaces. It persists as a direct summand, simultaneously over the poset and the whole slack interval, and maps to zero in rank three.

The constants in these statements are independent of the poset, dimensions of complexes, sizes of groups and chosen degree. The slack concerns a neighborhood of the minima of the original matrices. Extra homology at positive slack is allowed.

## 1. Encoding a diagram by bounded local requirements

Give each $p$ variables $x^p_v\in[0,1]$ for its vertices. Use cubical coordinates with maximum one and support a face. Division by the sum identifies them with $X_p$ and division by the maximum gives the inverse.

Take a binary tree over these variables with parent relation $z=\max(x,y)^2$ and require root one. There are two kinds of forbidden pairs.

* At $p$, forbid simultaneous positivity at nonadjacent distinct vertices.
* For every $p<q$ forbid positivity at $(v,w)$ of $K_p,K_q$ when $f_{pq}(v)$ and $w$ are distinct and nonadjacent in $K_q$.

For each vertex build a chain starting at its variable, with one step $x\to y$, $y^2=x$, per incident forbidden pair in any order. For a forbidden pair impose $xy=0$ using its two assigned step outputs. Assign this test to the earlier index of the pair. Both chains themselves belong to their own vertex indices. Include even those steps for which an incoming test might later be dropped.

For every $p<q$ also require the normalized barycentric vector at $q$ to be the image of that at $p$. Use the equations

$$
x^q_w\sum_v x^p_v =
\left(\sum_{f_{pq}(v)=w} x^p_v\right)\sum_z x^q_z .
$$

Divide both $p$ sums by one common power of two and the $q$ sum by another, dividing the lone $q$ term on the left by that second power as well. Compute all scaled sums by binary averages padded with zeros. Only products, averages, constants and equality are needed. All intermediate values are uniquely determined in the unit interval. For the parent relation use two further variables $a,b\in[0,1]$ with $z=x^2+a$, $z=y^2+b$, $ab=0$. These, too, are unique at exact solutions.

The arithmetic for $p<q$ is assigned to $p$. To bound the number of occurrences of each scalar, give each original leaf a separate chain of equal copies at its own index for uses in this arithmetic. Use one copy per occurrence, including all incoming uses. Recompute averages instead of sharing them or use equal copies for multiple uses. Thus every variable occurs in absolutely boundedly many primitive relations. The forbidden-pair tests use the square-root chains directly.

At index $p$ retain precisely the variables and relations assigned to indices $q\ge p$. Every retained test has all its inputs. Exact assignments are determined uniquely and continuously by $X_p$. Indeed the tree and first kind of pair enforce the cubical coordinates, and the equations force all later points by the given maps. These values satisfy the second kind of pair since the image of each positive vertex is positive in the target face. Thus restriction realizes $f_{pq}$. We next convert this description to matrices, preserving bounded incidence and the index of each requirement.

## 2. Planar arithmetic using integer equations

We use only signed integer equations on unit vectors and pair tests $\|u\pm v\|\le1$. A rational linear expression required to be unit is identified with a fresh unit variable by clearing denominators. For each perpendicularity $u\perp v$ impose $3u+4v=5w$ with a new unit $w$. Squaring proves equivalence. Start with an orthonormal frame $e,f$.

### Caps and inversion

For a specified unit direction in frame coordinates one can impose two pair tests accepting every unit vector of distance at most $1/128$ from it and excluding every vector farther than $1/64$. In the plane a test against a unit center with the minus sign gives an arc of angular radius $\pi/3$. Put the two centers at angles $\pm(\pi/3-3/256)$ relative to the direction. Their arcs intersect in the arc of angular radius $3/256$, strictly between the required two chord radii after conversion by $s\mapsto 2\sin(s/2)$. Approximate the centers sufficiently closely by rational points of the unit circle, available by rational parametrization, retaining the strict margins. Each center is fixed by an integer equation in $e,f$.

Use constants

$$
d=3/4,\quad r=1/2,\quad k=d^2-r^2=5/16,\quad \delta=1/4096 .
$$

For points $P,Q$ given by rational vector expressions, require $dA,dB$ with unit $A,B$ each to have distance $r$ from both points. These are unit requirements after division by $r$. When $A\ne B$ and $P\ne Q$, the perpendicular bisector of $dA,dB$ contains $0,P,Q$. The two signed coordinates of $P,Q$ on this line are roots of the squared-distance equation to $dA$ with radius $r$. Their product is $k$, so $Q=kP/\|P\|^2$.

Put $P=(u+v')/2$ with unit endpoints capped around $e/2\pm\sqrt3 f/2$, respectively. Thus $\|P-e/2\|\le1/64$. Apply the inversion to

$$
P'=P-e/2+f/2,\qquad Q'=k(f+w)
$$

with a new unit $w$. Require $\|A-e\|,\|B+e\|\le1$. This separates $A,B$, while $\|P'-kf\|<k=\|Q'-kf\|$ separates $P',Q'$. The circle identity $\|Q'\|^2=2k Q'\cdot f$ forces $P'\cdot f=1/2$. Hence $P=p e$.

Apply a fresh inversion to $P$ and $Q=(u'+v'')/2$, its endpoints capped around $5e/8\pm\sqrt{39}f/8$, respectively. Use $\|A-f\|,\|B+f\|\le1$. The midpoint balls are disjoint, so $Q=(k/p)e$.

Write $S(x)=(P-e/2)/\delta=xe$. This raw representation is unique whenever it exists, and exists at least for $|x|\le 2$. To check the endpoints, $|p-1/2|\le 2\delta$ in this range and $|k/p-5/8|\le 4\delta$ by the reciprocal formula. Both endpoint pairs are forced by unit lengths and the prescribed signs of their transverse components. They pass the caps since the derivative norm of $p\mapsto (p,\pm\sqrt{1-p^2})$ is below two on $[0,3/4]$.

For completeness, at either inversion the input length $s$ is in $[31/64,33/64]$. The projection of $dA,dB$ along the input must have length $(s+k/s)/2\le (33/64+20/31)/2<3/5$. The two opposite transverse offsets on the circle of radius $d$ give the required distances by the product identity. After dividing by $d$ their transverse magnitudes exceed $3/5$. In the first inversion the input direction has absolute $e$ component at most $1/31$ and $f$ component at least $31/33$. Thus the positive transverse choice toward $e$ has $e$ component at least $(3/5)(31/33)-1/31>1/2$, and the other at most $-1/2$. In the second inversion the signs follow directly. This proves uniqueness, including $w$ in the first inversion, and continuity of the chosen vectors.

### Bounded operations

The test $\|u-e\|\le1$ on the first endpoint of a raw scalar means $x\ge 0$ since $u\cdot e=p$. To represent $x\in[-1,1]$ also represent the two raw scalars $1+x$ and $1-x$ by linear equations and require both to be nonnegative. The preceding range check guarantees existence. Further restrict to $[0,1]$ by the sign test when desired.

Use the expressions $S$ for linear equations. For $y=x^2$ introduce $-x$ and $z=-2\delta y$ linearly and impose

$$
Q(z)=(Q(x)+Q(-x))/2.
$$

The right hand side is $ke/(1/2-2\delta^2 x^2)$, so this imposes exactly the square. Products are differences of the squares of the half-sum and half-difference. For each fixed rational polynomial clear denominators, repeat signed monomials according to multiplicity, pad with zeros to a power of two and average in pairs. This represents its value up to a positive scale, even for unconstrained inputs in the cube. All arithmetic is continuous and uniquely determined.

### Releasing the comparisons by one extra dimension

For each primitive relation introduce a scalar $h\in[0,1]$ and multiply each final polynomial value of the relation by $h$ before testing equality to zero or nonnegativity. In addition to the representation on $e$, give $h$ copies on $f$ and $g=(3e+4f)/5$, using frames $(f,-e)$ and $(g,(-4e+3f)/5)$. Set the sum of three times the first scalar vector and four times the second equal to five times the third. This forces the same coefficient on all three axes. The additional frame vectors are fixed by linear equations. Require a unit vector $p_*$ with

$$
p_*\perp f,\qquad \|p_*-e\|\le1,\qquad \|p_*-e+S_f(h)\|=1,
$$

where $S_f(h)=hf$ uses the second representation. In the plane $p_*=e$, so $h=1$. With a third unit direction $a$ perpendicular to the frame we may instead take any $0\le h\le1$ and

$$
p_*=\lambda e+\sqrt{1-\lambda^2}\,a,\qquad \lambda=(1+h^2)/2.
$$

The last norm is one because $\|p_*-e\|^2=1-h^2$. All scalar vectors continue to use the original plane.

## 3. Finite matrices and local control

Use a site for each scalar variable of Section 1 and a site for each primitive relation. Each site has its own frame. Use the scalar representation on a variable site and impose the relation arithmetic, including its private $h$, at its relation site. A relation reads its inputs directly from the corresponding variable sites. Include also the scalar requirements fixing all constants introduced as variables, with their own multipliers. Impose frame equalities along each such incidence, assigned to the relation site. Also join all sites of any one index in a path of unconditional frame equalities. This keeps all incidences bounded. On a principal upper set of indices all frames agree, because the map equations connect its initial index to every later one. If needed, include a direct reading of an input by its equal copy in the map arithmetic so that the incidence exists even in a constant map.

At each site include a triangle of logical unit variables $T_1=e,T_2,T_3$ with all pair tests $\|T_i+T_j\|\le1$ for different indices and $\|T_2-f\|\le1$. The three pairwise dot products are at most $-1/2$. Nonnegativity of the squared sum forces equality throughout and zero sum. Thus in the plane $T_2=-e/2+\sqrt3 f/2$ is selected uniquely.

All logical tests have bounded integer multiplicities because only finitely many templates were used. We now implement them by positive incidence rows with bound one. Use a physical triple $A_1,A_2,A_3$ per site with the same three pair rows, hence zero sum. A sum $L$ of distinct physical columns outside the triple can be set to zero by requiring $\|A_i+L\|\le1$ for $i=1,2,3$. Indeed the sum of the three squares is $3+3\|L\|^2$.

Give each logical vector a positive and a negative master column at its own site. Set their sum to zero by this rule. For each occurrence in a test, counting repetitions separately, create a fresh column at the site of the test. Set its sum with the opposite master at the logical vector's site to zero using the triple of the test site. Read the signed term from that fresh column. Thus each pair test is one row and each equation is three rows. Every neighbor input uses only a direct neighbor master. Finally add pair rows between the physical triple and the positive masters for the $T_i$ of unlike labels at the same site. This identifies corresponding labels since the dot products of each $A_i$ with the other two logical vectors are at most $-1/2$ and the three logical vectors sum to zero.

Assign each column and each row so far to the index of its site. Each row uses only columns at its own or larger indices. Degrees are absolutely bounded because each site uses one of finitely many fixed templates and is adjacent to boundedly many sites. Choose $C$ with $C^2$ larger than the largest possible column count. To form $M_p$ take the rows and columns on indices at least $p$, append private singleton rows up to $C^2$ occurrences per column and divide by $C$. Singleton rows guarantee the lower bound. Restrictions are literal coordinate restrictions on the quotient spaces, since differences in singleton counts have no effect.

In dimension two at bound $1/C$ every auxiliary is uniquely specified after choosing the common frame. This proves the exact diagram assertion by Section 1, with continuity in both directions from the stated formulas. In dimension three take standard representatives in the original plane and keep the frames and triangles fixed. First move all the $h$ from one to zero by the displayed choice of $p_*$. Keep the variables of Section 1 fixed and recompute the arithmetic at each relation site. Then with all $h=0$ move the variables of Section 1 linearly to zero, still recomputing the arithmetic at relation sites. Every final comparison is then automatic. This is a homotopy through exact solutions to constants, commuting with all restrictions.

Here is the uniformity argument. Read any variable in $[0,1]$ by clipping $(u\cdot e-1/2)/\delta$ to that interval at its variable site, using the positive master columns. This is continuous and invariant under orthogonal maps. Use these readouts to define the following errors.

* At $p$, let $\eta_{pp}$ be the maximum of the root error, all errors $|z-\max(x,y)^2|$ in its tree and $|y^2-x|$ on its square-root chains, and $\min(x,y)$ at each of its internal forbidden pairs.
* For $p<q$, let $\eta_{pq}$ be the maximum of $\min(x,y)$ at the forbidden pairs between $p$ and $q$, or zero for an empty list.

There is an absolute $\varepsilon>0$ for which all these errors are at most $1/16$ on every retained part of the system at unscaled row bound $1+\varepsilon$ in dimension two. Indeed each error uses a bounded collection of whole sites and relations, including the three parent equations when relevant. Include the variable representations of their inputs and outputs, their incident frame equalities, and the master, occurrence and triple rows for these tests. Only finitely many patterns result up to renaming. Each pattern lives in a compact product of circles, and the error vanishes at exact bound one by the local calculations above. If no common margin existed, a subsequence in one pattern would converge to an exact solution with error at least $1/16$. This argument uses no uniform alignment along long paths and needs no bound on the sizes of the arithmetic expressions for the maps.

## 4. Retractions compatible over chains

Write $Y_p=Y_2(M_p,\varepsilon)$ and $R_{pq}:Y_p\to Y_q$ for restriction. Given $u\in Y_p$, all readouts and errors at indices at least $p$ refer to its corresponding columns. They are unchanged by any restriction that retains those indices.

For any $a\ge p$ some leaf at $a$ is at least $1/2$. The root is at least $15/16$ and a parent of value at least $1/2$ forces a child of value at least $\sqrt{1/2-1/16}>1/2$. Whenever $\eta_{aa}\le \eta\le 1/16$, a leaf greater than $4\eta$ remains above that threshold throughout its square-root chain, because the next square exceeds $3\eta\ge(4\eta)^2$. Define $D_a(\eta)$ by taking the positive parts of $x^a_v-4\eta$ and dividing by their sum. The sum is at least $1/4$. If $\eta\ge\eta_{aa}$, the output belongs to $X_a$ by the internal forbidden pairs and flagness.

For $a<b$, if $\eta$ dominates $\eta_{aa},\eta_{bb},\eta_{ab}$, then the supports of $f_{ab}D_a(\eta)$ and $D_b(\eta)$ together span a face in $K_b$. Indeed any conflicting pair would have both assigned chain values above $4\eta$, contradicting the definition of $\eta_{ab}$.

For a chain $\sigma=(p_0<\cdots<p_k)$ we construct continuous maps

$$
H_\sigma \colon \Delta^k\times Y_{p_0}\longrightarrow X_{p_k}.
$$

For weights $t_i$ in the simplex put $r_i=t_i/\max_j t_j$ and

$$
\lambda_i=\frac{(r_i-1/2)_+}{\sum_j(r_j-1/2)_+},
\qquad
\eta=\max_{i\le j}\min(1,2r_i,2r_j)\,\eta_{p_i p_j}.
$$

Define

$$
H_\sigma(t,u)=\sum_i\lambda_i f_{p_i p_k}D_{p_i}(\eta),
$$

omitting terms of weight zero. For every pair of positive weights the common error threshold dominates all three relevant errors. Thus after applying the maps to $X_{p_k}$ every two contributing supports jointly span a face. Flagness makes the whole sum valid. Continuity at vanishing weights follows from boundedness, or one can extend each affine formula on barycentric vectors to the full ambient simplex.

When $t_i=0$, that index disappears from both formulas for the weights and the error threshold. If the first index is removed first restrict the input, and if the last is removed apply the final structure map to the output. These are all the face identities. On exact solutions the formula is constantly the prescribed image in $X_{p_k}$, because all errors vanish. For one index we have an exact retraction. For two indices we have the homotopy commuting it with the arrow, so integral homology already splits naturally over the poset. The higher simplices give the asserted compatibility of all orders.

## 5. Both homotopy constructions

We spell out the splitting to include the higher compatibilities explicitly. For a diagram $Z$ use the following simplex models.

* The homotopy colimit identifies the faces of $\Delta^k\times Z_{p_0}$ over all chains $\sigma$, applying the first arrow to the input when deleting the first index.
* The homotopy limit consists of continuous maps $\Delta^k\to Z_{p_k}$ for all chains, compatible on faces, applying the last arrow to the value from the shorter chain when deleting the last index. Use the compact-open topology on each factor.

Cut the ordered masses $t_0,\ldots,t_k$ at total mass $1/2$. If the cut is at index $j$, normalize the first and second portions separately to mass one. Call the resulting coordinates $t^-$ on $p_0,\ldots,p_j$ and $t^+$ on $p_j,\ldots,p_k$. The mass at $j$ is split, and zeros are allowed. Use subscripts $0:j$ and $j:k$ for the corresponding subchains.

For the homotopy colimit send $(t,u)$ of the $Y$ diagram to the point of the $X$ diagram represented by

$$
(t^+, H_{0:j}(t^-,u))
$$

on the second subchain. For the homotopy limit send a family $g$ of the $Y$ diagram to the family of the $X$ diagram with value

$$
H_{j:k}(t^+,g_{0:j}(t^-)).
$$

Both formulas are continuous on each closed cut region and agree on overlaps. Indeed moving a cut from $j$ to $j+1$ at an exact boundary removes a zero initial weight from the second part and adds a zero final weight to the first part. For the colimit both descriptions therefore use the same forward map on the $X$ value. For the limit they use the same forward map on the $Y$ input. Other zero weights are removed by the face identities. Continuity follows by finite gluing and, for families, the compact-open adjunction on compact simplices.

After the inclusion of the exact diagram, the first composite keeps only the last half of the weights renormalized, moving the input forward as necessary. The second evaluates the family on the first half renormalized, moving the result forward as necessary. These operations are homotopic to the respective identities by linear interpolation of the full weight vector with the trimmed one, padded by zeros. The padded weights are continuous functions of the original weights and respect zero faces. This proves both homotopy splittings. The homotopy of diagrams from Section 3 induces homotopies in the same models. Its constant endpoint factors through the point diagram, whose homotopy limit is a point and whose homotopy colimit is the order complex.

Finally $C|D_{N_p}-D_{M_p}|\le\xi$ by the triangle inequality. Thus the exact diagrams are contained in the perturbed spaces of the theorem, which in turn are contained in the original spaces at slack $\varepsilon$. Restriction of the formulas proves all stability assertions, simultaneously over the stated levels.

## 6. Integral diagrams

We prove Theorem 2 by giving a finite flag presentation of an arbitrary diagram $A_p$ of finitely generated abelian groups. First work in degree one. Choose finite generating lists separately at all indices. At $p$ take one formal generator for each generator chosen at an index $q\le p$, mapping it forward to $A_p$. This gives a surjective presentation by free groups with inclusion maps. At each $p$ choose a finite list generating the kernel, possible since it is a subgroup of a finite rank free abelian group. The relations available at $p$ are all those chosen at $q\le p$. They still generate exactly its kernel.

Use a wedge of separate simplicial circles on the available generators, sharing one common vertex. For each available relation take a separate polygonal circle and an edge path around the wedge realizing the signed coefficients by successive traversals. This gives a simplicial map after choosing enough edges on the polygon. The zero relation can use a constant map. Make these choices at the index of origin and use the very same maps at all later indices.

For clarity, build a simplicial version of the attachments. Start with the poset of nonempty faces of the wedge. Above it put the separate posets of nonempty faces of the polygons. Declare a lower face below a polygon face precisely when it is contained in the image face. Take the order complex. It retracts up to homotopy onto the subdivided wedge by sending every polygon face to its image. This order map is pointwise below the identity, so gives the homotopy by triangulating each chain times an interval, using the smaller map on the initial segment and the larger on the final segment. On each subdivided polygon the retraction induces the given edge path on homology.

Now cone off each subdivided polygon separately with a fresh apex. The relative groups in degrees two and one for these attachments are one free generator per polygon and zero, respectively. The connecting map gives exactly the relation classes. The resulting first homology is therefore $A_p$, naturally under inclusions. The complex is flag since an order complex is flag and the cones are over induced subcomplexes with mutually nonadjacent apices. All inclusion laws hold by construction.

For degree $k>1$ suspend $k-1$ times by joining with separate two-point discrete complexes shared across the diagram. These joins preserve flagness and give the natural suspension isomorphisms. Applying Theorem 1 proves the claim.

## Context

The poset viewpoint on persistence is developed by Bubenik, de Silva and Scott in [Metrics for generalized persistence modules](https://arxiv.org/abs/1312.3829). For multidimensional persistence and interleavings see [Lesnick](https://arxiv.org/abs/1106.5305). For planar linkage universality see [King](https://arxiv.org/abs/math/9807023). The use of a common slack interval here requires control of interactions across a whole diagram. The separate forbidden-pair tests keep that control independent of the depth of the arithmetic used to specify a map.
