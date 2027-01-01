# A fourth-moment construction for matrix multiplication

[Grochow and Moore, Question 4.1](https://arxiv.org/pdf/1708.09398#page=7) ask whether designs of strength greater than two can help construct efficient matrix multiplication algorithms, suggesting cancellation of more terms in the design formula. We give a construction with a spherical 4-design.

**Theorem.** Project a spherical 4-design onto two orthogonal real planes. The triple sum in §1 gives the product of two matrix multiplication tensors with their identity terms removed. At least 36 ordered triples contribute. Equality is attained, and forces the ambient dimension to be six and the design to be the 27-point Schläfli configuration in the coordinates of §2, up to orthogonal changes of coordinates preserving the planes.

Completing the formula gives $36+6+6+1=49$ multiplications for $4\times4$ matrices. The direct simplex construction of [Grochow and Moore, Theorem 2.1 and Corollary 3.2](https://arxiv.org/pdf/1708.09398) gives $4^3-4+1=61$. The count 49 equals the classical count from two levels of Strassen. [Grochow and Moore, after (23)](https://arxiv.org/pdf/1612.01527#page=7) already describe the aligned square with orbit sizes 36, 6, 6 and 1. With aligned choices the four parts give exactly a tensor square, while rotating the two corrections gives decompositions inequivalent to that square under the usual matrix multiplication symmetries. Iteration gives $49^h$ products in size $4^h$. This answers the construction question at the level of finite algorithms without improving the known exponent or claiming optimal rank for $4\times4$ multiplication.

## 1. A mixed fourth moment

Let $S$ be a finite subset of the unit sphere in $\mathbb R^d$ averaging polynomials of degree at most four exactly as the uniform sphere does. Write $x_s,y_s$ for orthogonal projections of $s$ onto two mutually orthogonal planes $X,Y$. The construction is real and extends by scalars to complex matrices. In dimension six the sphere can equally be viewed as the complex unit sphere in three dimensions, since polynomials in complex coordinates and their conjugates are polynomials in real coordinates of the same degree bound.

For a plane $X$ with orthonormal basis write
$$
P_X=\sum_{i,j,k} E_{ij}\otimes E_{jk}\otimes E_{ki},
\qquad D_X=I_X^{\otimes3},\qquad R_X=P_X-D_X .
$$
Use the same notation for $Y$. Write $\boxtimes$ for tensor product followed by grouping corresponding slots, so $P_X\boxtimes P_Y=P_{X\otimes Y}$. A rank-one term in the three matrix slots costs one scalar multiplication by pairing its first two matrices with the inputs and using the transpose of its third as output coefficients.

Set
$$
M(s,t)=x_s(x_t-x_s)^t\otimes y_s(y_t-y_s)^t,
$$
where the raised $t$ denotes transpose. For independent uniform $s,t,u$ in $S$ we claim
$$
[d(d+2)]^3\,
\mathbb E\,M(s,t)\otimes M(t,u)\otimes M(u,s)
= R_X\boxtimes R_Y.
\tag{1}
$$

Indeed, for one random point the mixed moment is
$$
\mathbb E\,x_i x_j y_k y_l=\frac{\delta_{ij}\delta_{kl}}{d(d+2)}.
\tag{2}
$$
Here subscripts denote coordinates. On the sphere the mixed fourth moment of two distinct coordinates squared is one third of the fourth moment of a single coordinate, by a rotation through $\pi/4$ and sign symmetry. Squaring the sum of the coordinate squares then gives (2). Odd coordinate powers average to zero in degrees at most four.

Expand both sets of three differences in (1). In either plane each slot chooses its own label or its successor's label for the row vector. Each label therefore has degree one, two or three per plane, counting its column vector. If any label has a degree different from two in at least one plane, there is such a label of **total** degree at most four. Indeed the three totals sum to twelve and every label with both degrees two has total four. For the chosen label one of its two degrees is odd. Reflection in that plane kills the average over that label by the 4-design property. This argument avoids any need for fifth or sixth moments.

The surviving choices have degree two everywhere. In each plane either all slots choose successors or all choose themselves, since choosing a successor forces the next slot to do the same. The three applications of (2) identify the corresponding equal indices in each plane. With the signs of the expansion the four choices give precisely (1).

The fourth moment matters in this identity. For instance the signed coordinate vectors in $\mathbb R^6$ form a spherical 3-design by sign symmetry and their covariance, but with two coordinate planes every summand in (1) is zero.

## 2. A design attaining 36 and the corrections

In three mutually orthogonal planes $X,Y,Z$ take centered equilateral triangles $A,B,C$ of radius $1/\sqrt2$. Use the union
$$
S=(A\times B\times\{0\})\ \cup\
((-A)\times\{0\}\times C)\ \cup\
(\{0\}\times(-B)\times(-C)).
\tag{3}
$$
These are coordinates for the classical 27-point configuration, listed for example in [Ballinger, Blekherman, Cohn, Giansiracusa, Kelly and Schürmann, Table 1](https://arxiv.org/pdf/math/0611451#page=3). We verify everything needed directly.

A uniform point of a triangle in (3) has mean zero, covariance $I_2/4$, and fourth moments equal to those of the uniform circle of that radius. For the last statement, fourth-degree homogeneous monomials on the circle have frequencies $0,\pm2,\pm4$, of which only zero survives averaging over three equally spaced angles. Each plane occurs in two of the three parts with opposite signs, so odd pure moments cancel and the covariance is $I_2/6$. A pure fourth power of a coordinate has mean $(2/3)(3/32)=1/16$ and two distinct coordinate squares in that plane have product mean $(2/3)(1/32)=1/48$. For different planes, independence in their one common part gives (2) with $d=6$. All other mixed moments through degree four vanish by a first moment or absence of a third plane. These are exactly the spherical moments.

Only points of the first part can occur in a nonzero term of (1), since each label supplies both column vectors. Within that part the three $X$ coordinates must be pairwise distinct and so must the three $Y$ coordinates. This gives $3!\,3!=36$ ordered triples.

For any centered equilateral triangle $A'$ of radius $1/\sqrt2$ in $X$ we have
$$
R_X=4^3\mathbb E\,
a(b-a)^t\otimes b(c-b)^t\otimes c(a-c)^t
\tag{4}
$$
for independent uniform $a,b,c\in A'$. This is the one-plane simplex formula. Any mixed choice in its expansion leaves some label of degree one, so mean zero and covariance $I_2/4$ suffice. It has six nonzero terms. Use a triangle $B'$ for the analogous formula on $Y$. Now take
$$
P_{X\otimes Y}
=R_X\boxtimes R_Y+R_X\boxtimes D_Y+
D_X\boxtimes R_Y+D_X\boxtimes D_Y.
\tag{5}
$$
Equations (1), (3), (4) give the advertised 49 terms, all scalar coefficients being absorbable into one slot.

For $A'=A,\ B'=B$ the mixed sum is literally the product of the two six-term sums. Indeed the factor $(48/27)^3$ per active ordered triple in (1) equals the product of the two factors $(4/3)^3$ in (4). Thus (5) is then the square of the seven-term simplex decomposition.

There is freedom to rotate $A',B'$ independently while keeping (1) fixed. In the aligned square, in any slot each rank-two matrix has an image containing some image line of a rank-one matrix in that slot. The same is true for row spaces. For example the image planes have the form $a\otimes Y$ or $X\otimes b$ for triangle vertices $a,b$, while all nine lines spanned by $a\otimes b$ occur. For row spaces use triangle differences in place of vertices. These containment properties persist under invertible left and right changes in each slot, permutations, rescalings and transposition.

Choose rotations avoiding coincidences of vertex lines with the original vertex lines and of difference lines with the original difference lines in each plane. Only finitely many angles are excluded. Now the rank-two image planes contain **none** of the rank-one images, and likewise for row spaces. For example $a\otimes b\in a'\otimes Y$ with nonzero factors would require $a$ parallel to $a'$. This proves inequivalence under the indicated symmetries.

## 3. The lower bound and its equality constraints

In one plane identify an outer product $x f^t$ with two vector slots. Regroup a three-matrix tensor as one matrix by the convention
$$
x_1 f_2^t\otimes x_2 f_3^t\otimes x_3 f_1^t
\longmapsto
(x_1\otimes f_2\otimes x_3)(f_1\otimes x_2\otimes f_3)^t.
\tag{6}
$$
Thus the row positions in the displayed left-hand order are one, two and five. The image of $P_X$ is the identity of order eight. The image of $D_X$ is $JH$, where
$$
Jv=\sum_i e_i\otimes e_i\otimes v,\qquad
H(a\otimes b\otimes c)=(b\cdot c)a.
$$
Since $HJ=I_2$, the image of $R_X$ is a projection of rank six onto $\ker H$. Using the same regrouping on $Y$ gives rank 36 for (1). Each nonzero summand has matrix rank one. This proves the lower bound, also for arbitrary expressions for this mixed tensor split into the twelve individual vector slots.

Suppose equality holds. Each column vector of a nonzero term must lie in the image of the matrix on the right of (1), since the 36 columns span a space of dimension at least 36. Hence its $X$ part is in $\ker H$, and likewise for $Y$. For a contributing triple this gives
$$
(x_t-x_s)\cdot x_u=0,
$$
and its rotations. The three pairwise inner products in each plane therefore agree. Any two of the three projected vectors are independent. Indeed if two distinct nonzero vectors were proportional, their difference would be orthogonal to the third, forcing all three pairwise inner products zero, impossible for the proportional pair. Consequently two projected vectors uniquely determine the third, by the two specified inner products with independent vectors.

Form a bipartite graph whose vertices are the distinct nonzero projected values in each plane, placing an edge for each point with both projections nonzero. Keep multiplicities. The contributing triples are ordered matchings of size three. No matching of size four exists, since its first two edges would have two completions with different projected values. The maximum matching size is therefore three. By the bipartite matching theorem there is a vertex cover of size three.

A cover with two left vertices and one right vertex is impossible. Take a nonzero linear functional $\ell$ on $Y$ killing that right vertex. The moments
$$
\mathbb E\, x\,\ell(y)^2=0,\qquad
\mathbb E\,xx^t\ell(y)^2=\frac{\|\ell\|^2}{d(d+2)}I_2
$$
would give a positive weighted zero sum spanning the plane from at most two nonzero vectors. This is impossible, and exchanging the sides excludes the other mixed cover. Assume then that all active left values lie among three vectors $x_1,x_2,x_3$.

The same two moments show that each pair of these vectors is independent. In fact for every nonzero $\ell$ all three must participate in the spanning zero sum. Their three symmetric matrices $x_i x_i^t$ are independent, as seen by taking two vectors as coordinate axes and looking at the off-diagonal entry of the third matrix. The equations
$$
\mathbb E\,xx^t y_j=0,\qquad
\mathbb E\,xx^t y_j y_k=\frac{\delta_{jk}}{d(d+2)}I_2
$$
now show that within each left class the right vectors sum to zero and their second moment matrix is a positive multiple of the identity. Indeed expand in the three independent symmetric matrices, using positivity from participation in the weighted sums. Thus each left class has at least three distinct nonzero right neighbors.

Choosing one edge from each class in a fixed order gives at least $3\cdot2\cdot1=6$ unordered three-edge matchings. Equality is necessary. Starting with any class forces it to have exactly three edges, all to distinct neighbors. Every possible first choice must leave exactly two choices in either other class when taken second. Hence the three neighbor sets coincide. The active points therefore project bijectively onto a three-by-three grid.

The moment equations now imply that the left and right triples are both centered with scalar positive covariance, so each is an equilateral triangle. For example the left triple is centered by the first weighted moment and has scalar covariance by the second, since the sums of weights in the three classes agree. A two-by-three matrix of such columns has Gram matrix proportional to the orthogonal projection onto the complement of the all-ones vector, proving the assertion.


## 4. Rigidity of the design

Put $N=|S|$, $q=9/N$, and let $a,b$ be the squared radii of the active triangles in $X,Y$ respectively. Set $h=d(d+2)$. By (2),
$$
qab=4/h,\qquad
\mathbb E|x|^2=2/d,\qquad
\mathbb E|x|^4=8/h.
$$
Identify $X$ with the complex plane with axes chosen so that $x^3=a^{3/2}$ at every active left vertex. The full average of $x^3$ is zero. Therefore Cauchy–Schwarz on the inactive points gives
$$
q^2 a^3\le (2/d-qa)(8/h-qa^2).
$$
Canceling the common term and using $qab=4/h$ gives $2b\ge a+4/(d+2)$. Symmetrically $2a\ge b+4/(d+2)$. Thus
$$
1\ge a+b\ge 8/(d+2),\qquad d\ge6.
\tag{7}
$$

The nine active points have a common projection onto the orthogonal complement of $X+Y$. To see this, let $z$ be any linear coordinate on that complement. The degree-four identities $\mathbb E\,xx^t y_j z=0$ hold by reflection and involve only active points. Independence of the three left symmetric matrices gives $\sum_y y z(x_i,y)=0$ for each row of the grid. The only linear relation among the three right vectors is their sum, so $z$ is constant within each row. By symmetry it is constant in each column as well.

For a unit vector $v$ put
$$
K(v\cdot u)=\frac d2\big((d+2)(v\cdot u)^2+2(v\cdot u)-1\big).
$$
This kernel reproduces constants, linear and quadratic functions on the sphere. Indeed for any such polynomial $f$,
$$
\mathbb E_u K(v\cdot u) f(u)=f(v)
$$
by the second and fourth moments above. Explicitly $\mathbb E (v\cdot u)^2 u_i u_j=(\delta_{ij}+2v_i v_j)/h$, giving reproduction on the quadratic monomials. The average may be taken over $S$. Applying the identity to the kernel itself shows that the matrix $(K(s\cdot t)/N)_{s,t\in S}$ is a symmetric idempotent. Thus each principal submatrix is bounded above by the identity in quadratic form order.

On the grid two points differing only in the first coordinate, only in the second or in both have inner products
$$
r=1-3a/2,\qquad s=1-3b/2,\qquad o=1-3(a+b)/2
$$
by the common complementary projection. The principal submatrix before division by $N$ has constant row sum
$$
K(1)+2K(r)+2K(s)+4K(o)\le N .
$$
Also
$$
K(1)-K(r)-K(s)+K(o)=9hab/4=N
$$
by expansion. Consequently $K(r)+K(s)+K(o)\le0$. After removing the positive factor $d/2$ this gives
$$
0\ge (d+2)(r^2+s^2+o^2)+2(r+s+o)-3
=27(1-a-b)^2+9(a-b)^2+(d-6)(r^2+s^2+o^2).
$$
The three inner products cannot all be zero. By (7) we obtain $d=6$, $a=b=1/2$ and $N=27$.

It remains to identify the inactive points. At these values the cubic Cauchy–Schwarz inequality is equality, and the triangle inequality for the sum of the inactive cubes is equality too. Thus every nonzero inactive $x$ has the same length, and its cube is negative real in the chosen coordinates. The ratio of the inactive fourth and second moments gives squared length $1/2$. There are exactly nine such points from the second moment. They project onto the opposite triangle $-A$ with equal multiplicities by the zero first moment. The same holds for $-B$ on the other nine inactive points. In both groups the complementary coordinate has length $1/\sqrt2$ in the remaining plane $Z$.

Finally $K(1)=27=N$, so all off-diagonal entries of the idempotent vanish, by taking its square on the diagonal. Distinct points have inner products $1/4$ or $-1/2$, the roots of $K$. Among the three points at any fixed $-A$ vertex the complementary vectors must therefore have pairwise inner product $-1/4$, forming an equilateral triangle. Across different $-A$ vertices the complementary inner products must be $1/2$ or $-1/4$. In a plane these allow just the same triangle, since the angles are zero or $\pm 2\pi/3$. For the $-B$ group the complementary inner products with the first triangle are $1/4$ or $-1/2$, giving the opposite triangle. This recovers (3) and proves rigidity within the stated triple-sum construction.

