# Two source reductions

This appendix reproduces the arguments needed here from the earlier research notes *Real tensor spectra by three quadratic feasibility reductions* and *One-instance hardness of separability by masking unknown fourth moments*. These are inputs from prior work in this project. The discrete variant of the second construction is included to distinguish the continuous source from its graph coloring analogue.

## A. Strict quartic negativity

Start from the existence of a nonzero common real zero of homogeneous integer quadrics $q_i$ in $n$ variables, complete for $\exists\mathbb R$ by [Schaefer, Cardinal and Miltzow, A6](https://arxiv.org/pdf/2407.18006) and [Schaefer and Štefankovič](https://arxiv.org/abs/1612.04338). We construct a homogeneous rational quartic $p$ which takes a positive value on YES inputs and is strictly negative off the origin on NO inputs. Thus $F=-p$ is the source used in the main arguments.

### An elementary gap bound

Put
$$
 H(x)=\sum_i q_i(x)^2+(\|x\|^2-1)^2.
$$
This integer quartic tends to infinity at infinity. Compute $L\ge2$ an integer bounding the sum of absolute coefficients of $H$ and of each of its partial derivatives, separately. Write $D_0=5^n$, $b=4n+4$, $C=(6L)^{b+2}$. If the minimum $h$ of $H$ is positive, then
$$
 h\ \ge\ (D_0! C^{D_0})^{-1}\ \ge\ 2^{-B},\quad
 B=D_0\big(3n+(b+2)\operatorname{bits}(6L)+1\big).
$$
Only $B$ in binary is needed. Here $\operatorname{bits}$ is binary length.

To prove the bound minimize $H+t\sum_j x_j^6$ for $t>0$. At a minimizer the replacements
$$
 x_j^5\longmapsto -\partial_j H/(6t)
$$
are valid. For each of the $D_0$ monomials $M$ with individual exponents below five, reduce $HM$ by these replacements until every term is in the list. Every branch has at most $b$ steps by total degree. At any such minimizer the resulting matrix $R(t)$ of rows of coefficients has eigenvalue $H(x)$, since the evaluation column includes one. No assertion of a quotient basis is required. Each entry of $(6t)^b(\lambda I-R(t))$ is integral polynomial in $t,\lambda$ with coefficient absolute sum at most $C$. Indeed multiplying through the initial row costs at most $L$, each replacement multiplies that bound by at most $L$ in the numerator, and unused denominator factors contribute at most $6^b$. The identity term also fits. The determinant is nonzero by its leading $\lambda$ coefficient and has coefficient absolute sum at most $D_0!C^{D_0}$. Divide by its largest common power of $t$ and set $t=0$. This gives a nonzero integer polynomial in $\lambda$ vanishing at $h$, since the values of $H$ at the perturbed minimizers tend to $h$ by comparison with a fixed minimizer of $H$. Remove any powers of $\lambda$. For $0<h<1$ the absolute constant coefficient is at least one and at most $h$ times the coefficient absolute sum. This proves the bound, and $h\ge1$ needs none.

### Encoding a small positive tolerance with a short list

Take $m=\operatorname{bits}(B)+2$ and homogenize the following polynomial to degree four with a fresh coordinate:
$$
 p(x,y)=\frac{y_m^2(1-y_m^2)}{4096}
 -H(x)-(y_0-1/4)^2-\sum_{i=0}^{m-1}(y_{i+1}-y_i^2)^2.
$$
At infinity the leading part is strictly negative away from zero. Indeed the terms $-\|x\|^4,-y_i^4$ for $i<m$, and $-y_m^4/4096$ occur along with nonpositive terms. If $h=0$, use a minimizer and $y_i=4^{-2^i}$ to get a positive value. Conversely if $p\ge0$, then $0<|y_m|<1$, since at either endpoint exact recurrence would be required and would contradict that endpoint. Write $e=|y_m|/64$. Every recurrence error and the initial error have magnitude at most $e$. Induction gives $|y_i|\le 0.27$ throughout. For $a_i=4^{-2^i}$ the next deviation is at most $e+0.52|y_i-a_i|$, so all deviations are at most $3e$. In particular $|y_m|\le2a_m$. Hence $H(x)\le e^2<2^{-B}$. The gap bound forces $h=0$. Thus the homogeneous quartic has positive maximum on the sphere in the YES case and strictly negative maximum in the NO case.

## B. Real product moments

The reduction below produces a rational trace-one array $R/L$ symmetric separately in each pair of local indices. We ask for equality to a convex mixture of real unit product projectors. Positivity of the input is not required. In the continuous case this test is $\exists\mathbb R$-hard. The forward implication gives explicit existence of a real decomposition. In the reverse direction a decomposition already over the reals suffices.

## 1. The two graph sources

Let $G$ be a simple graph on $n\ge1$ vertices. In the continuous problem choose unit vectors $v_i\in\mathbb R^3$ with $v_i^t v_j=0$ on every edge. Directions may repeat. In the discrete problem require each vector to be a signed coordinate vector. The latter is precisely 3-COLOR.

For clarity, the continuous source is the **weak** representation problem in [Hsu, propositions 2 and 3](https://hexagonmath.org/pdf/2612.00273v1#page=3). Here are the details of that source reduction to remove any need to assume the preprint's conclusion. Start with [Abrahamsen, Adamaszek and Miltzow, ETR-INV](https://arxiv.org/pdf/1704.06969#page=11), whose variables in $[1/2,2]$ satisfy clauses $x=1$, $x+y=z$, $xy=1$.

A guard $H_k(a,b)$ forbids equal terminal rays and extends every pair of unit terminals with absolute dot product at most $k/(k+2)$. Use a single edge for $k=0$. Otherwise take two triangles $(s_i,t_i,N_i)$, edges $as_i,bt_i$, and $H_{k-1}(N_1,N_2)$. Equal terminal rays force both normals onto that ray, impossible by induction. For extension choose signs with $a^tb=r\ge0$, put $d=1/(k+1)$, and take
$$
 N_\pm = x(a+b)+y(a-b)\pm z(a\times b),\qquad
 x^2=\frac{1+r-(1-r)d}{4(1+r)},\quad
 y^2=\frac{1-r-(1+r)d}{4(1-r)},\quad z^2=\frac{d}{1-r^2}.
$$
The radicands are nonnegative. The vectors have unit length and mutual dot product $1-2d=(k-1)/(k+1)$. Also $(a^tN)(b^tN)=r$, so the projections of $a,b$ onto each normal plane are orthogonal. Choose $s_i,t_i$ in the reversed projected directions, completing an orthonormal pair in case of a zero projection. This verifies the guard.

Use rays both as points and as line normals in the projective plane. A triangle $O,X_\infty,Y_\infty$ gives the coordinate axes in order $e_3,e_1,e_2$. Choose $I$ on the horizontal axis and $J$ on the vertical axis by incidence, guarding each against both endpoints of its axis with $H_{20}$. A diagonal coordinate change sets $I=(1,0)$ and $J=(0,1)$ in the affine chart. Apply the inverse transpose on normals. The shared axes stay fixed projectively. Guards are used only for noncoincidences on reading a witness, so no preservation of their internal triangles under this change is needed. For construction of a witness take the normalized frame from the outset.

Put each scalar point $(x,0)$ on the horizontal axis and guard it against $X_\infty$. For $Y=(y,0)$ intersect $JY$ with the line at infinity to get direction $(y,-1)$. Intersect the vertical through $X=(x,0)$ with the horizontal through $J$. The line from this intersection in that direction hits the horizontal axis at $x+y$. To multiply, first move from $X$ in the direction of $IJ$ to the vertical axis, obtaining $(0,x)$. Use direction $(y,-1)$ to reach $(xy,0)$. Each join or meet uses incidence with a fresh normal or point, imposing incidence on the prescribed output if one is given. These constructions use distinct defining points and distinct intersecting lines for all finite inputs, even at zero. The vertical through $I$ tests equality to one. Build $2$ and $1/2$ by addition, and impose $x=1/2+s^2$, $2=x+t^2$ with extra scalar points and the same arithmetic. This enforces the range in every representation. In the forward direction all scalar magnitudes can be at most two, so the guards extend by $2/\sqrt5<20/22$ and $1/\sqrt2<20/22$ for the frame. Each gadget has constant size. Unit norm and edge tests give the matching existential upper bound.

## 2. Fixing a state before the graph witness is known

Use equal local spaces $\mathbb R^D$ with $D=1+3n$, consisting of one marker and a three-dimensional block per vertex. Write
$$
 P(x,y)=(x\otimes y)(x\otimes y)^t .
$$
For a graph witness form $u=(1,\epsilon_1 Qv_1,\ldots,\epsilon_n Qv_n)$, with independent uniform signs and one common random orthogonal matrix $Q$. Use Haar measure on $O(3)$ in the continuous case, a uniform coordinate permutation in the discrete case. The ideal sum is the mean of $P(u,u)$. Continuous averages are legitimate finite convex combinations by compactness and Carathéodory.

Every nonmarker block occurring an odd number of times among the four indices gives zero. Marker-only, two-marker and single-vertex fourth moments are fixed. With two distinct vertices, put $h=(v_i^t v_j)^2$. In the order $i,i,j,j$ the fourth moment is a tensor
$$
 M(h)=(1-h)M_0+hM_1.
$$
Other orderings just permute indices. For the continuous case take $a$ uniform on the unit sphere, $b$ uniform on its perpendicular unit circle, and represent the rotated pair in distribution by $a$ and $(v_i^t v_j)a+\sqrt{1-h}\,b$. The cross term averages to zero. Thus $M_1=\mathbf E[a^{\otimes4}]$ and $M_0=\mathbf E[a^{\otimes2}\otimes (I-aa^t)]/2$, interpreting matrices as two-index tensors. Explicitly
$$
 (M_1)_{abcd}=\frac{\delta_{ab}\delta_{cd}+\delta_{ac}\delta_{bd}+\delta_{ad}\delta_{bc}}{15}.
$$
Indeed the fourth moment polynomial in a test vector is rotation-invariant, hence proportional to its fourth power of length, and double trace fixes the constant. For the discrete case $M_1$ averages four copies of one coordinate unit, and $M_0$ averages two copies each of an ordered pair of distinct coordinate units. The single-block second moment is $I/3$ in both models. The single-block fourth moment is $M_1$.

Define the rational baseline $B$ by these rules with $h=0$ for **every** distinct pair. This is a formal moment array, with matrix indices grouped as $(x,y),(x',y')$. It need not be a state. Let $D_{ij}$ place $M_1-M_0$ in all six orderings of the two copies of each of $i,j$, and zero elsewhere. For an actual witness the ideal sum is
$$
 B+\sum_{ij\text{ nonedge}} h_{ij}D_{ij}. \tag{1}
$$
In particular $\operatorname{tr}B=(n+1)^2$, and each $D_{ij}$ has trace zero. Every array is fixed by both local partial transposes.

The following forms on a product vector are read as linear forms on the joint vector $x\otimes y$, with block $0$ denoting the marker.
$$
 x_0y_i-x_i y_0,\qquad
 x_i^t y_i-x_0y_0,\qquad x_i^t y_j\quad(ij\text{ an edge}).
 \tag{2}
$$
Use all three components of the first and both orientations of edges. In the discrete case add
$$
 x_{ia}y_{ib}+x_{ib}y_{ia}\qquad(a<b). \tag{3}
$$
The quadratic expectations of the squares of these forms under $B$ vanish. Each square sees at most two vertices, and those local moments come from a genuine pair of orthogonal coordinate vectors with the specified randomization (for (3), only the discrete model). Terms with zero marker on both sides satisfying these tests will be called inactive.

## 3. Exact removal of all unknowns

For each nonedge we construct fixed sums of inactive product projectors $A_{ij}^+,A_{ij}^-$ with nonnegative rational coefficients such that
$$
 D_{ij}=A_{ij}^+-A_{ij}^- .
$$
Work on those two vertex blocks alone and set the markers to zero. Write $x=(a,c)$ and $y=(b,d)$ in block order $i,j$. In the continuous case allowable local matrices $ab^t$ include every such matrix with $a^t b=0$. Their rational span contains all symmetric trace-zero matrices. For a diagonal difference take the mean of the two outer products from
$$
 a=e_p\pm e_q,\quad b=e_p\mp e_q .
$$
For symmetric off-diagonal units sum $e_p e_q^t$ and $e_q e_p^t$ for $p\ne q$. In the discrete case the diagonal construction alone works and its individual terms obey (3).

The array $M_1-M_0$ has zero partial traces in the two symmetric pairs since the second moments coincide. It is therefore a rational sum of tensor products of the indicated local matrices, diagonal in each pair in the discrete case. To put $ab^t\otimes cd^t$ into the block with row label $ii$ and column label $jj$, average $P((a,\epsilon c),(b,\epsilon d))$ over a uniform sign. Subtract the same average with $d$ replaced by $-d$, and divide by two. This keeps the indicated block, its transpose and the two blocks obtained by interchanging the local $y$ indices. The four blocks are exactly the required permutations by partial transpose. All products used are inactive, as the two vertices form a nonedge.

The other two blocks have row and column labels $ij,ij$ and $ji,ji$. Each is separately symmetric in the two left indices and in the two right indices. Each can thus be supplied by signed rational sums of $P((a,0),(0,d))$ or their reversals. Indeed $aa^t$ for coordinate vectors and their pairwise sums span symmetric matrices. These terms are inactive too. Splitting the resulting signed list by sign proves the claim using only constant-size rational calculations per pair.

Form the input
$$
 R=B+\sum_{ij\text{ nonedge}} A_{ij}^+,\qquad L=\operatorname{tr} R .
$$
Its marker diagonal is one, $L\ge(n+1)^2$, and $L=O((n+1)^2)$ with fixed rational denominators. If a witness exists, subtract (1) from $R$. Each remaining summand is
$$
 (1-h_{ij})A_{ij}^++h_{ij}A_{ij}^- ,
$$
so $R/L$ is a separable state. The reduction has never computed any of the $h_{ij}$.

Conversely if $R/L$ is separable there is a real product decomposition. Indeed average any complex product decomposition under the identity, either local partial transpose, and both. Each local factor becomes its real part, a real positive semidefinite matrix, and these can be diagonalized over the reals. The state is fixed by this average. Since all squared tests in (2) and (3) have expectation zero, every product with positive weight passes them all. Some such product has $x_0 y_0\ne0$ by the marker diagonal. For it $x_i/x_0=y_i/y_0$ gives a real unit vector at each vertex and edge orthogonality. In the discrete case the off-diagonal constraints give at most one nonzero coordinate each. Thus we recover the required witness.
