# Four slices suffice and three cannot suffice

We address the local failure of descent in the [format question, Section 12.3](https://hexagonmath.org/pdf/2612.02756v1#page=30). In concise dimensions the minimum slice count is four, the smallest sum of the two deficits is three, and the smallest maximum deficit is two. A single deficit can be one. The same example attains all these minima. This is a statement about a local failure, not about minimizing an undecidable format.

## An explicit twisted cubic

Put $p=17$. Take the saturated lattice $U$ of matrices
$$
 \begin{pmatrix}
 a & p^2 b+3p c & 2p c\\
 b & c & d
 \end{pmatrix},
 \qquad a,b,c,d\in\mathbb Z .
$$
Reading the four coordinates splits the inclusion. All nonzero rational simple directions are parametrized in these coordinates by
$$
 v(x,y)=(x f,\ y f,\ p^2 x y^2,\ 2p^3 y^3),
 \qquad f=x(x-3p y).
$$
Indeed the matrix is the outer product of $(x,y)^t$ and $(f,p^2xy,2p^3y^2)$. Conversely if the left direction is $(x,y)$ and the right factor has entries $A,B,C$, the equations are $xB=p^2yA+3pyB$ and $xC=2pyB$. They determine exactly the displayed right direction, including at $xy=0$.

Use primitive integer pairs $(x,y)$ and divide the four coordinates by their gcd to obtain primitive matrices. The determinant of four **unnormalized** vectors is, up to sign,
$$
 2p^5\prod_{i<j}(x_i y_j-x_j y_i)
$$
by the cubic Vandermonde formula. No prime outside $2,p$ can divide any individual coordinate gcd by the first and last coordinates. Consequently a global simple basis forces every pair determinant to be a signed product of powers of $2$ and $p$.

## Local bases

At primes other than $2,p$ use $(1,0),(0,1),(1,1),(1,-1)$ in the determinant formula. At 2 use $(1,0),(0,1),(1,1),(2,1)$. The product of pair determinants has valuation one at 2. The coordinate gcds of the second and fourth vectors are both even, so the normalized determinant is a 2-adic unit.

At $p$ change parameter coordinates by writing $(x,y)=(p u,v)$, normalizing the pair $(u,v)$ locally to have at least one unit. After division by the common $p^2$ the vector is
$$
 (p u^2(u-3v),\ uv(u-3v),\ p u v^2,\ 2p v^3).
$$
Outside the three directions $0,3,\infty$ in the coordinate $u/v$ its reduction is the second coordinate line. Above any of these three directions the gcd has exactly one further power of $p$. After dividing it out, projection away from the second coordinate gives the lines of
$$
 (0,0,2),\qquad(0,3,2),\qquad(1,0,0),
$$
respectively. They are independent. Taking the three indicated directions and one ordinary direction gives a local simple basis. Conversely **every** simple basis at this prime must hit all three directions, since each supplies a distinct indispensable line in that projection.

## The simultaneous obstruction

Assume a global simple basis. In the changed chart use integer pairs $(u_i,v_i)=(x_i,p y_i)$ divided by their gcd, which is a power of $p$. Their pair determinants still have prime support in $\{2,17\}$. Choose members reducing to the three required distinct directions. Their three pair determinants are prime to 17 and hence reduce to squares because both $-1$ and $2$ are squares modulo 17.

But the square class of the product of the three pair determinants is independent of the representatives since each rescaling enters twice. On $(0,1),(3,1),(1,0)$ it is the class of $\pm3$, a nonsquare modulo 17. This contradicts the three simultaneous demands. Thus there is no integral simple basis.

## A uniformly split pencil with two exceptional entries

The primitive vectors for $(1,0),(0,1),(1,1)$ form a primitive triple. In coordinates the first two are the first and fourth units and the middle coordinates of the third are $(-50,289)$, which are coprime. Choose $b,c$ with $-50c-289b=1$ and write $P=289b+51c$. The fourth basis vector can have arbitrary $a,d$. Put $d=1-34c$, and choose $a$ below. Its two rows are $r_1=(a,P,34c)$ and $r_2=(b,c,d)$. Write the matrix as
$$
 e_1(r_1+r_2)+(e_2-e_1)r_2.
$$
The first term has upper right entry one. The functional $M_{13}-34M_{22}$ vanishes on $U$ and takes value one on this term. Thus adjoining that term to $U$ gives a split rank-five lattice. The three fixed simple vectors and the two displayed terms form its basis. Weight the first term by the parameter $t$ and keep the second fixed. Reading the three fixed coefficients and the coefficient of the second term gives a constant left inverse.

The two rows $r_1+r_2,r_2$ extend to a unimodular basis. Indeed the first has last coordinate one. Subtract $d$ times it from the second. The first two remaining entries are $b-d(a+b)$ and $c-d(P+c)$. The latter is nonzero since $d$ would otherwise divide $c$, forcing $d=\pm1$ and then $c=0$, impossible. It is coprime to $d$. Choose $a$ by Chinese remaindering so that the first entry avoids zero at every prime dividing the second. Thus the two remaining entries are coprime. Both pairs of factors can now be sent to coordinate vectors by fixed unimodular maps. The exceptional slice becomes two entries $t,1$ and the other slices remain simple. At $t=1$ integral rank is exactly five by splitting the exceptional slice and the impossibility of four terms proved above.

## Minimality

Let a rank-$r$ saturated lattice have simple bases at all prime localizations. Its primitive simple points generate it integrally by clearing prime-to-$l$ denominators at every prime $l$. Connect their rational basis supports as in [the connected span inequality](Sectors.md), using a finite generating set. The components split the lattice integrally because the rational spans are independent and the chosen generators span integrally. Each component is saturated in the ambient space. A component of rank $s$ has collective dimensions summing to at most $s+1$.

If $s\le3$, one side has dimension one or both dimensions are two and $s=3$. A one-sided space has a simple basis. In the latter case choose integral bases for the saturated collective spaces, and use Smith reduction of the primitive hyperplane equation to $aM_{11}+bM_{22}=0$. A simple basis consists of the off-diagonal units and the matrix with rows $(b,1),(-ab,-a)$. Hence a failure needs at least one component of rank $s\ge4$. Its two deficits sum to at least $s-1\ge3$. Collective dimensions are subadditive across components, so the total deficit is at least three and the larger deficit is at least two. The example has concise dimensions two and three and slice count four.
