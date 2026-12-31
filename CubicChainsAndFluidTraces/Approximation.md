# One cubic and the exact places of strong approximation

On a fixed affine chart of the parameter space of subobjects of one cubic, consider the sections of a pencil. They can have **undecidable integral solubility even though every section satisfies strong approximation off each individual finite place, with arbitrary codimension-two deletions**. The approximation includes the real topology.

There is an exact classification over every number field. Omitting even one complex place works. Omitting all the real places alone never works. On the undecidable subsequence even the integral models of the sections are pairwise isomorphic over every local integer ring, and they all have the same rational generic fiber up to isomorphism.

## 1. Statement

Write $\mathbb N=\{0,1,\ldots\}$ and let $E\subseteq\mathbb N$ be any computably enumerable set. There is a smooth morphism $\mathcal Y\to\mathbb A^1_{\mathbb Z}$ of finite type, with parameter $T$. Denote its fiber at $T=m$ by $\mathcal X_m$ and write $X_m=\mathcal X_m\otimes\mathbb Q$. For every integer $m\ge0$ the following hold.

* The model $\mathcal X_m$ is a smooth affine hypersurface with geometrically integral fibers. The rational variety $X_m$ is geometrically factorial and has a real point and integral points over every $\mathbb Z_p$.
* For **every** number field $L$, every finite set of places $S$ and every open $U\subseteq X_{m,L}$ with complement of codimension at least two,

$$
\overline{U(L)}=U(\mathbb A_L^S)
\quad\Longleftrightarrow\quad
S\text{ contains a finite or a complex place}.
\tag{1}
$$

The closure is taken in the restricted adelic topology, including the ordinary topology at every retained archimedean place.
* The integral profile is exactly

$$
\mathcal X_m(\mathbb Z)\ne\varnothing
\quad\Longleftrightarrow\quad m=2^n\text{ for some }n\in E .
\tag{2}
$$

All the $\mathcal X_{2^n}$ are isomorphic over $\mathbb Z[1/2]$ and over $\mathbb Z[\sqrt{-7}]$, hence also over every $\mathbb Z_p$. The isomorphisms come from automorphisms of the ambient affine space of Jacobian one.

In particular, **integral solubility among models of a single rational variety** can be undecidable even under (1) and all the indicated local identifications. Inverting any prime gives points dense simultaneously in the real locus and all the remaining integral local loci. Already over the ring of integers of any number field with a complex place, integral points are dense in the product of the finite integral loci.

In the language of [pairing spectra](../OneCubicAndOneSensor/Spectra.md), one elementary transvection on one smooth rational affine cubic detects (2). On the indicated chart the pencil is cut out by linear equations on the bottom line. At time $m$ the **entire spectrum on that section** is

$$
\{d^2:d\ge2\}\ \cup
\begin{cases}
\{1\}&\mathcal X_m(\mathbb Z)\ne\varnothing,\\
\varnothing&\text{otherwise}.
\end{cases}
\tag{3}
$$

Even if the section and chart restrictions are both discarded, the test still detects (2) by the occurrence of $1$. Adding a single coordinate covector to the initial test gives a second orbit under the **same transvection** whose unrestricted spectrum consists of every nonnegative integer except possibly $1$, with $1$ still governed by (2). In particular the unrestricted spectrum can equal $\mathbb N$ on an arbitrary enumerable set of times and $\mathbb N\setminus\{1\}$ on its complement in the consecutive-time variant below. The approximation assertions concern the affine sections. If pairwise local isomorphism of the models is dropped, the integral profile can instead be exactly $E$ on **all consecutive times**, with (1) and (3) unchanged.

## 2. The models

The equation and the local isomorphisms come from [the construction of identical local models, Section 2](../ManinArithmetic/IdenticalLocalModels.md). We include the details to track the exact local coordinates.

By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.scholarpedia.org/article/Matiyasevich_theorem) choose an integer polynomial $P(M,\mathbf x)$ whose zeros in integers project exactly to $\{2^n:n\in E\}$. Nonnegative unknowns may be replaced by sums of four squares. Take $r\ge6$, put $H=P(T(1+2h),\mathbf x)$ and use the equation

$$
F=(2t-1)(3t-1)+3s^2+s+(ab-1)^2+a^2H^2
       +\sum_{i=1}^r w_i^2-1=0 .
\tag{4}
$$

Include one more affine coordinate $k$ absent from $F$. The terms $6t^2-5t$ and $3s^2+s$ are nonnegative at integers, with equality only at zero. Thus an integral solution forces $ab=1$ and $H=0$. For $m\ge0$ a power of two $2^n$ with $n\ge0$ can equal $m(1+2h)$ only for $h=0$. Conversely take $a=b=1$, $t=s=h=k=w_i=0$ and the required witness. For the consecutive-time variant choose $P$ projecting to $E$ and set $H=P(T,\mathbf x)$.

For smoothness over the data $T,h,\mathbf x,k$, in characteristics two and three use the unit $t$-derivative. Elsewhere a singular point would have $t=5/12$, $s=-1/6$, $w=0$, so

$$
(ab-1)^2+a^2H^2=9/8 .
$$

The $b$-derivative gives $a=0$ or $ab=1$. The first gives value $1$, the second gives value zero by the $a$-derivative. Neither is possible. The equation is linear in $t$ in characteristics two and three. In all other characteristics the quadratic part in $t,s,w$ has rank at least three, excluding a factorization over the function field of the other variables. A unit coefficient excludes vertical factors.

Over the rational function field of $h,\mathbf x,k$ substitute $u=ab-1$ on $a\ne0$. The enlarged quadric

$$
(12t-5)^2+2(6s+1)^2+24(u^2+a^2H^2+\textstyle\sum w_i^2)=27
$$

has a smooth rational point at $t=s=u=a=w_i=0$. Parametrization by lines and restriction to the dense open $a\ne0$ give rationality. The same proof with variable $T$ gives rationality of the total space. Returning to (4) over an algebraic closure, split two squares to obtain $uv=f(y)$ with $f$ irreducible by the remaining quadratic block. The localization at $u$ is factorial and $u$ generates a prime ideal, giving factoriality by the divisor class localization sequence. The points with all coordinates zero except $t=1/2$ or $1/3$ supply the asserted local points.

Here is the change of variables for the powers of two. Write $F_n$ for (4) at $T=2^n$. Over $\mathbb Z[1/2]$ send

$$
h\longmapsto 2^nh+(2^n-1)/2,\qquad k\longmapsto2^{-n}k
$$

to pull back $F_0$ to $F_n$. Over $\mathbb Z[\alpha]$ with $\alpha^2=-7$, put $w_1=x+t$, $w_2=y+\alpha t$ in both equations. Then

$$
F_n=D t+R_n(h),\qquad D=-5+2(x+\alpha y),
$$

where $R_n$ is independent of $t,k$. Modulo $D$, the element $x+\alpha y-2$ is inverse to $2$. Lift the preceding affine map on $h,k$ from the quotient by $D$ to a polynomial automorphism over $\mathbb Z[\alpha,x,y]$. Indeed for any unit $c$ the product of elementary shears $E_{12}(c)E_{21}(-c^{-1})E_{12}(c)$ has rows $(0,c),(-c^{-1},0)$. Multiplying by the corresponding product for $-1$ gives $\operatorname{diag}(c,c^{-1})$. Lift each shear coefficient and the translation separately. For the resulting $h',k'$ set

$$
t'=t+(R_n(h)-R_0(h'))/D .
$$

This is polynomial by the congruence and is invertible by reversing the translation and the lifted map. It gives $Dt'+R_0(h')=F_n$. Undo the initial substitutions on the output. All determinants are one, and $-7$ is a square in $\mathbb Z_2$ since it is $1$ modulo $8$.

## 3. Approximation after deleting codimension two

Fix $L$ and write $X=X_{m,L}$. Project to the affine base $B$ with coordinates $h,\mathbf x,k,a,b$. On each fiber the equation is

$$
6(t-5/12)^2+3(s+1/6)^2+\sum w_i^2
=9/8-(ab-1)^2-a^2H^2 .
\tag{5}
$$

Write $d=r+1$ for the fiber dimension. Even at right side zero the fiber is geometrically integral of dimension $d$. The locus of nonzero right side is a dense open in $B$.

We use [Cao, Huang and Zhang, Theorem 1.2](https://arxiv.org/pdf/2509.23320#page=2). An affine quadric over a number field given by a nondegenerate quadratic form in at least four variables equal to a nonzero constant, with adelic points, satisfies strong approximation after any codimension-at-least-two deletion off a place where the form is isotropic. The form in (5) is isotropic at every complex and every nonarchimedean place, by the local isotropy theorem in at least five variables. The key point is to find a single fiber on which this theorem can be used **without sacrificing integrality or avoidance at any unlisted prime**.

Here are details of the base argument. Given a closed subset $C$ of codimension at least two in affine space over $L$ and a finite or complex place $v$, one can approximate at finitely many places away from $v$, including all other archimedean places, while staying integral and avoiding the reduction of $C$ at every remaining finite place outside a fixed finite exceptional set. Use any fixed model of $C$ and include the exceptional places other than $v$ among the places of approximation.

Indeed choose linear coordinates so some polynomial vanishing on $C$ is monic in the last variable. The projection of $C$ forgetting that variable is finite onto a proper closed subset. Enlarge the exceptional set to clear all denominators, ensure integral invertibility of the coordinate change, and ensure residue sizes larger than the monic degree. A nonzero polynomial in the first coordinates vanishes on the image and the same relations hold after reduction outside this set. By additive strong approximation off $v$ choose the first coordinates integral outside the specified places, approximating the targets, with this polynomial nonzero. One may shrink a local open to ensure nonvanishing. Only finitely many additional primes can now meet $C$ in reduction. At each, avoid the roots of the monic polynomial in the last coordinate. Additive strong approximation again supplies this coordinate. Empty $C$ needs only additive approximation.

Now put $Z=X\setminus U$. The constructible set of base points where $\dim Z_b=d$ has closure $C$ of codimension at least two. Indeed above any stratum of dimension $e$ with this fiber dimension, $Z$ has dimension at least $e+d$. Also on a dense open of $B$ one has $\dim Z_b\le d-2$ by the generic fiber dimension bound. Spread out these data over the integers of $L$ outside finitely many primes. Outside the model of $C$ the bound $\dim Z_b\le d-1$ persists after discarding finitely many primes, by constructibility of the bad locus and its empty generic image over the ring of integers.

For all sufficiently large residue fields, uniformly in integral base values reducing outside $C$, there is a smooth point of the reduced quadric fiber outside the reduction of $Z$. In fact the geometrically integral quadrics have $q^d+O(q^{d-1/2})$ points by Lang–Weil, the excluded subvarieties have $O(q^{d-1})$ points by bounded degrees, and at most one point is singular. All degrees and ambient dimensions are bounded by the fixed equations. Hensel lifting now gives a point on the chosen integral fiber reducing into the open model.

Take a nonempty basic adelic open away from $v$ and enlarge its finite list of conditions to include all exceptional places just described and every other archimedean place. At additional finite places use the given integral open conditions. Include at least one place of approximation. At each specified place perturb the target in its open so that the right side of (5) is nonzero and $\dim Z_b\le d-2$. This is possible since proper closed subsets have empty interior on the local points of a smooth geometrically integral variety. The projection is now smooth at each target, so its local image contains a neighborhood of the base point. We may restrict at one place to a base neighborhood inside the indicated dense open.

Apply the base argument to these neighborhoods. The resulting $b\in B(L)$ gives a smooth quadric with adelic points away from $v$, integral in the required open at every unlisted place. At $v$ isotropy makes the form represent every scalar. The deletion on this global fiber has codimension at least two. Thus the cited theorem on this one quadric supplies a rational point in the original adelic open. This proves strong approximation off $v$. For larger $S$ containing $v$, fill in the finitely many extra places using local points of $U$, which exist by smoothness and the two rational points in Section 2.

## 4. The exact converse

Suppose $S$ consists only of real places. At every real embedding (5) forces

$$
|12t-5|\le\sqrt{27},\qquad |t|<1 .
$$

Impose $|t|<1$ at all complex places and integrality at all finite places. At one finite place above $5$ also require that $t$ be a unit. This is a nonempty adelic open condition on $X$, using the points of Section 2. On $U$ impose reduction into its integral model outside a sufficiently large finite list. This remains nonempty by smoothness and Lang–Weil at large places and local perturbation at the others. Any rational point meeting it would have $t$ a nonzero algebraic integer with all archimedean absolute values strictly below one, contrary to its norm. This proves (1), even for each deletion separately.

## 5. A single local automorphism on a single variety

For the powers-of-two construction one can dispense with varying models altogether. Fix $X=X_1$ and define

$$
K=\mathcal X_1(\mathbb Z_2),\qquad
\Gamma=\mathcal X_1(\mathbb Z[1/2])\subset X(\mathbb Q_2).
$$

There is a **single regular automorphism $g$ of a Zariski open in $X_{\mathbb Q_2}$** containing $K$ such that $g^nK$ are pairwise disjoint compact opens of the same positive volume, and

$$
g^nK\cap\Gamma\ne\varnothing\quad\Longleftrightarrow\quad n\in E
\qquad(n\ge0).
\tag{6}
$$

Yet for every odd prime $p$, the set $\mathcal X_1(\mathbb Z[1/(2p)])$ is dense in every such window in the sense that its intersection with the window is dense there. This last assertion follows from (1) off $p$, imposing integrality at all finite places outside $2,p$.

To prove (6) fix a square root $\alpha$ of $-7$ in $\mathbb Z_2$ and use $x,y,D$ of Section 2. Since $D$ is odd throughout $K$, this compact open lies in $D\ne0$. On that open the equation $Dt+R_0(h)=0$ eliminates $t$. In the remaining coordinates take

$$
g:(h,k)\longmapsto(2h+1/2,k/2)
$$

and fix all other free coordinates. Use the invariant volume given by product Haar measure in these coordinates divided by $|D|_2$, the absolute value of the hypersurface residue form. The Jacobian is one. In this chart $K$ is exactly the integral box in all free coordinates since $D$ is a unit there. The windows are disjoint because $1+2h$ has valuation $n$ on $g^nK$.

Let $A_n:X_{2^n}\to X_1$ be the rational change on $h,k$ of Section 2. In the free coordinates its image of the local integral box is precisely $g^nK$. Indeed the eliminated coordinate is determined by the target equation and the source box is again the full integral box since $D$ is a unit. Away from two $A_n$ identifies the integral models. Therefore $A_n$ identifies $\mathcal X_{2^n}(\mathbb Z)$ bijectively with the intersection in (6), by integrality at all finite primes. This proves (6). Equivalently the windows are given in the original coordinates by $v_2(1+2h)=n$, $2^nk\in\mathbb Z_2$, and integrality of every coordinate other than $h,k$, directly by $A_n$. The automorphism acts on a local open and need not preserve the diagonal rational points.

## 6. One elementary transvection

Take the projective closure of the total space $\mathcal Y_{\mathbb Q}$ in the displayed affine coordinates, adding also an affine coordinate $J=3$. Use $z_0$ to homogenize, and $z_T,z_J$ for the corresponding numerator coordinates. Embed by all quadratic monomials, writing $v(z)$ for their vector. A primitive integral $z$ gives a primitive $v(z)$ because all squares occur. On the monomial lattice use the covector

$$
\varphi_m(v(z))=z_0(z_0+3z_T-m z_J).
$$

This is an elementary transvection orbit. On column vectors indexed by unordered pairs, subtract coordinate $0J$ from coordinate $00$, leaving every other coordinate fixed. Iterating this operation $m$ times and applying $\varphi_0$ gives the claimed covector.

For absolute value one, necessarily $z_0=\pm1$. Normalize to $1$. Then $1+3(z_T-m)$ cannot be $-1$, so $z_T=m$ and the entire point is integral on the prescribed section. The converse holds as well. The section itself is cut out on the chart $v_{00}\ne0$ by $v_{0T}=m v_{00}$. These affine coordinates carry precisely the model (4), since $v_{0i}/v_{00}=z_i/z_0$ and all other ratios are their products. On this section the value is the square of the exact common denominator.

Every denominator $d\ge2$ occurs. Choose an integer $j$ in $[d/3,d/2]$, possible for $d\ge6$ by length and for $2,3,4,5$ by taking $1,1,2,2$. Set $a=b=s=h=\mathbf x=0$, $t=j/d$, $k=1/d$, and express

$$
-(2j-d)(3j-d)
$$

as a sum of four integer squares. Divide their roots by $d$ for the first four $w_i$ and set the rest to zero. Equation (4) holds, and $k$ forces the denominator to be exact. This proves (3).

**The unrestricted spectrum can miss only one value.** Use a second covector on the same space,

$$
\psi_m(v(z))=\varphi_m(v(z))+z_0z_s,
$$

where $z_s$ is the numerator of the coordinate $s$. The same transvection generates the orbit. Absolute value one still forces $z_0=\pm1$, and every integral point of the total space has $s=0$ by (4). Hence the criterion for one is unchanged.

Let $d\ge2$ and use $j$ as above. Choose $\epsilon\in\{0,1\}$ with $3\nmid d-\epsilon$, choosing zero whenever possible. Choose $\sigma\in\{1,-1\}$ congruent to $d-\epsilon$ modulo three. Set

$$
s=-\epsilon/d,\qquad
T=m+\frac{\sigma-d+\epsilon}{3d}.
$$

Keep $a=b=h=\mathbf x=0$, $t=j/d$, $k=1/d$. For the four square numerators now use

$$
-(2j-d)(3j-d)+\epsilon(d-3)\ge0 ,
$$

which is nonnegative because $\epsilon=1$ only for $d\ge3$. This cancels the extra $3s^2+s$ term. The denominator is exactly $d$, and the second factor of $\psi_m$ on the primitive vector is $\sigma$. Thus the image ideal is $d\mathbb Z$. For zero take $d=3$, $\epsilon=0$, $\sigma=0$ in the same formulas. This proves the unrestricted claim.

Finally apply [the cubic realization, Sections 1–8](../EverywhereLocal/Cubics.md) with this quadratic embedding. We recall the precise lattice input from [One cubic, Section 3](../EverywhereLocal/OneCubic.md). In the first positive rational Betti homology, twisted to weights $-2,0$, the subobjects with dimensions $1,h_0$ on those grades for a fixed $h_0$ are parametrized by the embedded projective scheme. The bottom line is the original column line in a coordinate summand of the saturated torus loop lattice. Thus the intersection lattice of that line is generated by $v(z)$. Extend the covector by zero and the transvection by identity on the other coordinates. This gives the claimed test on a fixed smooth geometrically integral, geometrically factorial rational affine cubic, in fixed finite dimension. The same rational Betti subspaces can equivalently be selected by Galois stability after transport at any one coefficient prime or at every prime, by [the comparison in the pairing construction](../OneCubicAndOneSensor/Spectra.md).

The integral models in (1)–(3) are those of the affine parameter sections. No assertion about reduction of a Hodge structure modulo a prime is needed. The approximation argument uses the cited arithmetic purity theorem for quadrics. The proofs here are informal.
