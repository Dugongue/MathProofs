# Identical local models with undecidable integral points

There are two levels of agreement.

1. For **every** nonzero fixed integral bilinear map, a family of raw Manin systems with computably enumerable complete integral solvability has mutually isomorphic reductions as schemes modulo every positive integer, compatibly with reduction. Its rational schemes are isomorphic, smooth and rational.
2. For scalar multiplication there is a family of smooth affine hypersurfaces over $\mathbb Z$ with the same hardness, isomorphic as schemes over **every** $\mathbb Z_p$ and over the one quadratic ring $\mathbb Z[\sqrt{-7}]$. The isomorphisms come from ambient polynomial changes of variables preserving the defining polynomial. The scalar raw bilinear versions have the same local isomorphisms after including a common frame factor.

Thus identical congruence counts severely understate the agreement. We also quantify abundance of solutions in the second construction. The results concern integral points on the models, not isomorphism of their integral point sets.

## 1. Every bilinear map, including primes of bad reduction

Use the frame construction of [One congruence on a fixed rational variety](FixedOpen.md). We spell out which primes must be avoided in choosing the encoding and how to compare the systems at the others.

Fix $B$ and its integral radical quotient $\beta$, with adjoint algebra $\mathcal A$ and center $C$. Choose a prime $\ell>3$ of good reduction for the following **fixed linear data**, before selecting any polynomial predicate.

* The left and right maps into the respective spaces of homomorphisms must remain injective with split image over $\mathbb Z_{(\ell)}$.
* The linear equations for adjoint membership and commutation with an integral basis of the adjoints must have kernels commuting with any base change from $\mathbb Z_{(\ell)}$. Impose this also for the adjoint equations alone.

Such primes exist by Smith normal form, avoiding the prime divisors of the nonzero invariant factors. The choices depend only on $B$. Over any $\mathbb Z_{(\ell)}$-algebra frames are invertible, by the zero radicals after passage to every residue field. Hence the normalization proof in the preceding note works scheme-theoretically over this base. Frames give the unit open in $\mathcal A$, wires give center variables, ordinary gate outputs are uniquely determined, and radical coordinates are unrestricted. For the latter statement use fixed integral splittings of both quotient maps.

Replace the dyadic code there by $A=\{\ell^e:e\in E\}$ for a computably enumerable complete $E$, and retain the variable $T$. Add one free center variable $h$ and the gate
$$T=\ell^n(1+\ell h).$$
In the unit equation replace the factors by $1+3\ell j H P_i$, $1\le j\le\operatorname{rank}_{\mathbb Z} C$. The norm test still has value 1 modulo 3 at each sample. Its proof of nilpotence and the congruence test in the number-field quotient work unchanged. The integral system is soluble exactly for $n\in E$. The two affine lines of the preceding note still give integral adelic points surviving étale Brauer–Manin.

Use a **single linear gate** for the displayed assignment to $T$, with $h$ used nowhere else except the linear center tests. All other tests are unchanged with $n$. At any base where $\ell$ is invertible, compare with index zero by
$$h'=\ell^n h+(\ell^n-1)/\ell.$$
This is a scheme isomorphism even at primes where normalization is unavailable. On the actual raw columns for $h$, multiply by $\ell^n$ and add the translation scalar times the corresponding frame column, on both sides. Frames themselves satisfy the homogeneous adjoint and commutation tests for the identity element, by their prescribed pairing table. Thus the linear tests persist. Comparing the left columns against the opposite frame implements the displayed gate, since the frame pairings are the fixed targets. The transformation is invertible and keeps all other columns unchanged. This argument never divides by a frame determinant.

Over $\mathbb Z/\ell^k$, apply the good reduction description. The product in the unit equation is $1+\ell J$ in the center over every test algebra, and its inverse is the polynomial $\sum_{i=0}^{k-1}(-\ell J)^i$. Hence every choice of free inputs, including $h$, determines all dependent wires. This gives a product of the fixed frame open and affine spaces independent of $n$. These isomorphisms commute with reduction by uniqueness of the inverse. The Chinese remainder theorem combines the two comparisons for every modulus. This proves the first result, including equality of the point counts over every finite commutative ring.

One consequence is that the classes of these systems agree in the Grothendieck ring of varieties over $\mathbb Z$, using reduced structures if that convention is adopted. Cut the base at $\ell$ and use the two isomorphisms on the strata. Their Hasse–Weil zeta functions also agree. The comparison at $\ell$ was on the infinitesimal neighborhoods of the special fiber. We do not infer an algebraic isomorphism over $\mathbb Z_\ell$ from that fact.

## 2. Smooth hypersurfaces with algebraic local isomorphisms

Choose an integer polynomial $P(T,\mathbf x)$ whose integral zeros project exactly to $\{2^e:e\in E\}$ by [DPRM](https://www.scholarpedia.org/article/Matiyasevich_theorem), using four squares to handle nonnegative variables. Fix $r\ge6$ and set
$$T_n=2^n(1+2h),\qquad Q_n=P(T_n,\mathbf x)^2.$$
Use the affine hypersurface $X_n$ defined by
$$F_n=(2t-1)(3t-1)+3s^2+s+(ab-1)^2+a^2Q_n+\sum_{i=1}^r w_i^2-1=0,$$
with one extra affine coordinate $k$ absent from the polynomial.

On integers $(2t-1)(3t-1)\ge1$ with equality only at zero. Also $3s^2+s\ge0$ with equality only at zero. Hence $ab=1$ and $P(T_n,\mathbf x)=0$. A power of two of the indicated form must equal $2^n$. Conversely use $h=t=s=w_i=0$, $a=b=1$ and a witness at $2^n$. This proves the hardness assertion.

The projection to the data $(h,\mathbf x,k)$ is smooth with geometrically integral fibers. In characteristics 2 and 3 the equation is linear in $t$ with invertible coefficient. In every other characteristic the simultaneous vanishing of the $t,s,w$ derivatives forces $t=5/12$, $s=-1/6$, $w=0$. Then the equation demands $(ab-1)^2+a^2 Q_n=9/8$. Vanishing of the $b$ derivative gives $a=0$ or $ab=1$. The first gives value 1, and in the second case the $a$ derivative forces $Q_n=0$, giving value zero. Neither works. For geometric integrality the quadratic block in $t,s,w$ has rank at least three, excluding factorization into affine linear forms over the function field of $a,b$. A unit leading coefficient excludes a vertical factor. This argument also proves geometric integrality of the entire fibers over the base primes.

The generic fiber over $\mathbb Q$ is rational. On $a\ne0$ use $u=ab-1$. Over the function field of the data one obtains the quadric
$$(12t-5)^2+2(6s+1)^2+24(u^2+a^2Q_n+\sum w_i^2)=27.$$
It has a smooth rational point at $12t-5=5$, $s=u=a=w_i=0$. This point on the enlarged quadric suffices for rational parametrization by lines, and the open $a\ne0$ is dense.

### An explicit polynomial change at 2

Where 2 is invertible, change $h$ to $2^nh+(2^n-1)/2$. For the remaining case work over $R=\mathbb Z[\alpha]$ with $\alpha^2=-7$. The same calculation applies over $\mathbb Z_2$, since $-7\equiv1\bmod8$ is a square there.

Set $w_1=x+t,\ w_2=y+\alpha t$ using two new coordinates $x,y$. The $t^2$ terms cancel and
$$F_n=D t+R_n(h),\qquad D=-5+2(x+\alpha y),$$
where the suppressed coordinates are fixed and $R_n$ is independent of $k,t$. Modulo $D$ the element 2 has inverse $x+\alpha y-2$. Over the quotient of $R[x,y]$ by $D$, make the affine change
$$h'=2^n h+(2^n-1)/2,\qquad k'=2^{-n}k.$$
This change lifts to a polynomial automorphism in $h,k$ over $R[x,y]$. Indeed for a unit $c$ the product $E_{12}(c)E_{21}(-c^{-1})E_{12}(c)$ equals the matrix with rows $(0,c)$ and $(-c^{-1},0)$, where $E_{ij}$ denotes an elementary shear. Multiplying by the analogous product for $-1$ gives $\operatorname{diag}(c,c^{-1})$. Lift the shear coefficients and the translation individually. The lift has determinant 1.

For the lifted $h'$, the difference $R_n(h)-R_0(h')$ is divisible by $D$. Complete the change by
$$t'=t+\frac{R_n(h)-R_0(h')}{D}.$$
This is a polynomial translation after the invertible change in $h,k$. It yields $D t'+R_0(h')=F_n$. Undo the square-coordinate substitution on the output. Thus $F_0\circ\Phi_n=F_n$ on the whole ambient affine space, with unit Jacobian. This proves algebraic isomorphism over the quadratic ring and at 2. At each prime the ambient changes also preserve normalized Haar measure, so the local Igusa integrals of $|F_n|_p^s$ agree in their domain of convergence.

## 3. Quantitative abundance and descent

Fix the data $(h,\mathbf x,k)$ arbitrarily modulo a positive integer $N$ and put $d=r+3$. The number $A$ of completing tuples $(t,s,a,b,w)$ satisfies
$$
 N^d\prod_{p\ge5}(1-p^{1-r/2})\ \le A\le\
 N^d\prod_{p\ge5}(1+p^{1-r/2}),
$$
with products over primes. Both multipliers tend to 1 as $r\to\infty$, uniformly in the data, modulus and index.

At 2 and 3 solve linearly for $t$ over the residue field. At an odd prime $p\ge5$ fix $t,s,a,b$. For any $c$, the count for $\sum w_i^2=c$ differs from $p^{r-1}$ by at most $p^{r/2}$. Indeed in the additive character expansion each nontrivial quadratic sum has absolute value $\sqrt p$, by squaring its modulus and substituting $(x-y,x+y)$ in the double sum. The zero character gives the main term and the others contribute at most $(p-1)p^{r/2}/p$. Sum over the $p^4$ choices. Smoothness relative to the data gives exactly $p^d$ lifts at each subsequent level, since a lift solves one nonzero affine linear equation in $r+4$ digits. Multiply by the Chinese remainder theorem and use convergence for $r\ge6$.

For these hypersurfaces even the full étale Brauer–Manin test does not detect integral insolubility. The rational points with all coordinates zero except $t=1/2$ or $1/3$ give integral local choices at every place. In fact **every** adelic point survives this test on the generic fiber. Here are details, using standard purity, homotopy invariance and Hochschild–Serre as in [Colliot-Thélène and Skorobogatov](https://link.springer.com/book/10.1007/978-3-030-74248-5).

Over an algebraic closure of $\mathbb Q$, split two square variables to write the equation as $uv=f(y)$ with all remaining variables in $y$. The remaining free quadratic block has rank at least three, so $f$ is irreducible as above. The open $u\ne0$ is a product of a multiplicative group and affine space. Its geometric Brauer group vanishes by homotopy invariance and Tsen's theorem, so the geometric Brauer group of the smooth whole variety vanishes by restriction. The complement is a single prime divisor with multiplicity one in $\operatorname{div}(u)$. Since the open has trivial Picard group, the whole variety does too. Its only geometric units are constants, because a unit restricts to a constant times $u^j$ and must have order zero on the complement. Hochschild–Serre now gives only constant Brauer classes.

The open surjects on the geometric étale fundamental group of the whole normal variety. The geometric fundamental group of the open is generated topologically by its multiplicative coordinate, by complex comparison. Choose a zero $y_0$ of $f$. The section $u\mapsto(u,0,y_0)$ representing that coordinate extends over the affine line. Hence the generator dies. All finite étale covers thus come from the base field, and a finite torsor has a twist with a global section. Constant Brauer classes on the original variety pair trivially by reciprocity. Pullback along that section gives the required orthogonal lift for each twist chosen this way.

## 4. Returning to scalar Manin systems

For $B(u,v)=uv$ use frame variables $U_0V_0=1$ and two variables per scalar wire with $U_iV_0=U_0V_i$. This common value is the scalar. Multiplication uses $U_i V_j=U_k V_0$ and linear combinations use pairings with $V_0$. Compiling the polynomial by a fixed circuit with a linear assignment for $T_n$ therefore gives a raw system isomorphic over $\mathbb Z$ to $X_n\times\mathbb G_m$. This follows over every test ring by choosing the unit $U_0$, then reconstructing all copies and gate outputs uniquely. Local isomorphism, smoothness, rationality and integral hardness transfer. For counts of whole systems the additional factor contributes $|(\mathbb Z/N)^\times|$. An adelic point surviving étale Brauer–Manin transfers by the section with frame 1, by pullback of torsors and Brauer classes. No simple connectivity claim is made for the product.

These are written proofs. The distinction between compatible finite reductions in Section 1 and the polynomial isomorphisms over local rings in Section 2 is essential.
