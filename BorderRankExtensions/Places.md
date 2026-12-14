# Prescribing border rank tests at finitely many places

Fix any finite set $S$ of rational primes, possibly including two. The input consists of

* one system of integer polynomial equations to solve in $\mathbb Z_p$ for each $p\in S$, given by arithmetic circuits, and
* one independent instance of the existential theory of the reals.

There is a polynomial-time construction of **one integer three-tensor $T$ with $r$ independent symmetric matrix slices**. Let $a$ be any positive integer, grouping corresponding modes in a power. At each indicated place $v$ the following three conditions are equivalent.

1. The associated input is feasible.
2. The exact rank of $T^{\otimes a}$ over $\mathbb Q_v$ equals $r^a$.
3. Its topological border rank over $\mathbb Q_v$ equals $r^a$.

Here $\mathbb Q_\infty=\mathbb R$. We use the ordinary absolute value topology or the $p$-adic topology and take the closure of tensors decomposed **over that field**. The conclusions are unchanged if we require the first two factors of each term to be equal. At every unlisted finite place the exact rank is $r^a$. An optimal decomposition over a fixed imaginary quadratic field can be supplied. On failure the one-copy exact and topological border ranks are both exactly $r+1$.

Thus even one designated $p$-adic border test, with exact decompositions possible at every other completion, is at least as hard as polynomial equation feasibility over $\mathbb Z_p$. It is NP-hard. Section 5 also gives a one-entry pencil whose tests can be prescribed independently as functions of a common parameter at the different completions. We give the precise promise equivalence and a separate full existential-field result for exact rank below. No upper bound by the existential theory is asserted for arbitrary $p$-adic border rank.

## 1. The slice construction used here

We use the [projective section extension theorem](Sections.md), with its proof in the companion note. Its role is the following. Start with homogeneous quadrics in variables $(t,z)$ over the rationals. Form the symmetric matrix space $A$ by replacing every product of coordinates with the corresponding matrix entry. Assume $H\mapsto H_{tt}$ is nonzero on $A$, and put $K=\{H\in A:H_{tt}=0\}$.

The theorem gives a symmetric matrix space $W$ of dimension $r$ containing $A$ in a coordinate block. A specified rational list of $r-1$ independent squares spans a hyperplane $B$ with $B\cap A=K$. Write $\ell$ for the linear functional on $W=A+B$ that vanishes on $B$ and agrees with $H_{tt}$ on $A$. These prescriptions are compatible precisely because of that intersection. The added squares themselves need not have zero $tt$ entry. Over every characteristic-zero extension the projective rank-one points of $W$ consist of the squares from the original quadrics and those $r-1$ additional points, each additional point having zero projective tangent space. The procedure has polynomial bit complexity. The use of just **one** hyperplane lets a single normalized solution complete the basis. No affine spanning property of the solutions is required.

Use a rational basis of $W$ as slices and clear denominators. A point with $t=1$ gives its square as a last basis element. Expressing the slices in this basis gives a length-$r$ decomposition with equal first two factors. Conversely a rank-$r$ decomposition would yield a basis of rank-one matrices since the slice span has dimension $r$. Over any field under consideration a nonzero symmetric rank-one matrix is proportional to a square, as one sees by normalizing a nonzero diagonal pivot. Any basis must have a member outside $B$, and such a point is an original solution with $t\ne0$.

Here is the local limit argument in detail. Suppose over a completion there is **no nonzero vector** solving the original quadrics. Each of the $r-1$ rank-one points is then isolated with zero projective tangent. The slice space at power $a$ is $W^{\otimes a}$. It has exactly $(r-1)^a$ such points, also with zero tangent. Indeed it is symmetric and invariant pointwise under interchanging row and column letters at any one position. Normalize a rank-one matrix in a chart with diagonal entry one at the word $\alpha$. The two-rowed minors and symmetry write it as $zz^{\mathsf T}$ with $z_\alpha=1$. Interchange in position $j$ gives
$$
 z_\beta=z_{\beta[j\gets\alpha_j]}\,z_{\alpha[j\gets\beta_j]} .
$$
It follows that $z$ splits as the product of its single-position vectors. Their squares belong to $W$ by fixing the other indices at $\alpha$. All these identities hold over dual numbers, so every first-order variation is zero as well.

If tensors of rank at most $R=r^a$ converged to this power, their slices would eventually be independent by a pivot minor. Their spans converge to the limiting span by solving on that same minor. Choose $R$ projectively distinct rank-one basis matrices in each span. Projective space is compact over each completion. In the non-Archimedean case one may divide by a largest entry, keep that index fixed along a subsequence, and use compactness of $\mathbb Z_p$ by successive digit extraction. Pass to limits simultaneously. If the section is empty this is already impossible. Otherwise two of the $R$ points must meet. In a common matrix chart normalize those two on the same nonzero pivot. Divide their difference by a largest entry of the difference, taking a subsequence where the index is fixed. A further subsequence has a nonzero limit in the limiting span with pivot entry zero, by compactness of bounded closed coordinate boxes. Each two-rowed minor vanishes on both matrices. Subtracting and dividing shows its differential kills the limiting direction, as the remaining quadratic error tends to zero. This contradicts zero projective tangent, even for approximants without any symmetry. This proof includes $p=2$.

## 2. Selecting a completion

Use the following rational constants depending only on $S$. All the simultaneous integer choices below are by the Chinese remainder theorem, taking the desired sign by shifting by a multiple of the modulus.

* Choose $C<0$ with $|C|<1/4$, $v_p(C)=1$ at every odd $p\in S$ and $v_2(C)=3$ if $2\in S$. For example take the negative product of the corresponding prime powers divided by the square of a sufficiently large positive integer coprime to those primes.
* For each $v\in S\cup\{\infty\}$ take a nonzero integer $D_v$ which is square at $v$ and nonsquare at the other listed places. Take it positive only for $v=\infty$. At a finite target prescribe $1$ modulo $p$ for odd $p$ or $1$ modulo $8$ at two. At every other listed prime prescribe valuation one.

For each input introduce a selector $s_v$ and a coordinate $w_v$ with
$$
 s_v^2=t s_v,\qquad w_v^2=D_v s_v^2.
$$
There will be two more selectors, $d_1,d_2$, each satisfying $d_j^2=td_j$, for solutions at unlisted primes. Require
$$
 t\Big(\sum_v s_v+d_1+d_2-t\Big)=0 .
$$
At $t=1$ exactly one selector equals one, because the fields have characteristic zero.

For each $j=1,2$ add a binary norm equation with two new coordinates
$$
 U_j^2-A_j V_j^2=B_j d_j^2 .
$$
Choose $A_1,B_1$ negative. At every listed odd $p$ choose $A_1$ a nonsquare unit modulo $p$ and $v_p(B_1)=1$. If two is listed choose both congruent to $-1$ modulo $8$. Impose the same conditions on $A_2,B_2$. Additionally, at all primes $q\notin S$ dividing $2A_1B_1$ require $B_2$ square, by choosing it congruent to one modulo $q$ at odd primes and modulo eight at two.

At every listed place **each of these ternary forms is anisotropic**, meaning the only triple $(U_j,V_j,d_j)$ solving the equation is zero. This follows from signs at infinity. At an odd listed prime a nonzero value of $U^2-A_jV^2$ has even valuation, twice the smaller input valuation, by the nonsquare residue. The value cannot be zero unless both inputs vanish. At two reduce a primitive triple modulo four. A sum of three squares with at least one odd entry cannot vanish modulo four.

At any unlisted prime one of the equations has a solution with its selector one. At the finitely many exceptional primes use $V_2=0$ and the chosen square root of $B_2$. At all others use the first form. Modulo the odd prime $q$ the two sets of residues $U^2$ and $B_1+A_1 V^2$ each have size $(q+1)/2$, hence intersect. Since $B_1$ is a unit at least one derivative is nonzero. Lift by correcting that coordinate one digit at a time. Over $\mathbb Q(\sqrt{B_1})$ use $d_1=1$, $V_1=0$ and $U_1=\sqrt{B_1}$.

## 3. Compact input equations

For a listed prime use variables for all arithmetic gates to give a quadratic system $F_p(x)=0$. Gate values stay integral on integral inputs. For the real input use [Abrahamsen, Adamaszek and Miltzow, Theorem 7](https://arxiv.org/pdf/1704.06969) to obtain ETR-INV with variables in $[1/2,2]$. Include those bounds by $x-1/2=y^2$ and $2-x=z^2$. Every coordinate, including the added ones, has absolute value at most two. Call this quadratic presentation $F_\infty$.

For each $v$, use a separate vector $x_v$ and impose
$$
 F_v^h(x_v,s_v)=0,\qquad (t-s_v)x_{vi}=0,\qquad
 h_{vi}^2=s_v^2+C x_{vi}^2
$$
for all applicable coordinates. Homogenization $F^h$ raises every equation to degree two with the indicated homogenizing variable.

At the real place the active input always lifts exactly when its bounded system is feasible, since $1+Cx^2>0$ on $[-2,2]$. At a listed prime,
$$
 1+Cx^2\text{ is a square in }\mathbb Q_p
 \quad\Longleftrightarrow\quad x\in\mathbb Z_p .
$$
For odd $p$ an integral $x$ gives a unit congruent to one modulo $p$, and a nonintegral $x$ gives odd negative valuation. At two an integral input gives a unit congruent to one modulo eight. Valuation $-1$ gives a unit congruent to three or seven modulo eight, and smaller valuations give odd negative valuation. The unit square criterion at two follows by lifting odd squares modulo $2^k$ by changing the root by $2^{k-1}$ to adjust the next digit, starting at $k=3$.

Thus at $t=1$ the two norm equations force both extra selectors off at each listed place. The square tests for $D_v$ leave only the intended branch. All other coordinates in inactive input blocks can be set to zero. At an unlisted prime, or over the stated quadratic field, activate the appropriate norm equation and set all input blocks to zero.

At $t=0$ over a listed completion, all selectors and $w_v$ vanish, as do the norm coordinates by anisotropy. Since $C$ is nonsquare at every listed place, $h_{vi}^2=Cx_{vi}^2$ forces every remaining coordinate to vanish. This excludes solutions at infinity even in **inactive** blocks. The compactness argument of Section 1 therefore applies on every failed input.

The fixed quadratic-field point proves nonzero $tt$ projection already over $\mathbb Q$. Apply Section 1. Besides the optimal decomposition over the quadratic field, the construction gives a rational bound of $r+1$. Indeed its normalized point has the form $u+\sqrt{B_1}v$ with $u,v$ rational, $u_t=1$ and $v_t=0$. Averaging its square with the conjugate gives $uu^{\mathsf T}+B_1vv^{\mathsf T}$ in $A$ with pivot one. This completes the rational hyperplane basis using at most two squares with scalar weights. All the linear systems have polynomial bit complexity, by minor bounds in a fixed quadratic field. Tensoring the optimal quadratic decomposition and averaging with the conjugate also gives a rational rank bound $3r^a$ at every power. The average of $(x+\sqrt{B_1}y)^2\otimes (z+\sqrt{B_1}w)$ and its conjugate uses only the squares of $x,y,x+y$ by polarization, where the exponent on a vector denotes its outer square. Consequently the asymptotic rank equals $r$ over every completion and over $\mathbb Q$.

## 4. Complexity statements

For a single prime, take a trivially feasible real input. Boolean equations $x^2=x$ and the usual arithmetic equations for Boolean gates give NP-hardness already for the integral feasibility input. For any fixed positive power the explicit tensor size remains polynomial.

A precise equivalence with integral feasibility holds on a geometric promise. Supply an integer tensor with $r$ independent symmetric slices and $r-1$ independent rational squares in their span. Call their span $B$, a hyperplane in the slice space. Promise that these are the only projective rank-one points over $\mathbb Q_p$ on that hyperplane and have zero projective tangent in the full section. The construction above meets this promise. On this class thresholding topological border rank at $r$, or at $r^a$ for the corresponding powers, is polynomial-time equivalent to solving systems of integer polynomial equations over $\mathbb Z_p$.

Indeed the proof of Section 1 leaves exactly the question whether **any** further projective square exists. This can be tested over $\mathbb Z_p$ without using a negated equation.

Compute integral linear equations for the slice span by rational elimination and clearing denominators. Substitute $zz^{\mathsf T}$ to obtain integral quadrics $f_i(z)$. Seek a primitive integral solution, imposing $\sum_j u_j z_j=1$ with new integral witnesses. We must exclude the known points. Normalize each supplied point separately to a rational vector $y$ with all coordinates $p$-integral and $y_j=1$ for some $j$, by dividing by a coordinate of largest absolute value. A proportional square matrix also supplies such a vector via a nonzero column.

In the chart $z_j=1$, choose a full-column-size nonsingular minor of the Jacobian of the $f_i$ at $y$. Such a minor exists by the tangent hypothesis and the pivot description of symmetric rank-one matrices. Write $e$ for the valuation of its determinant. A distinct primitive solution must satisfy
$$
 \min_k v_p(z_k-y_k z_j)\le e .
$$
Otherwise $z_j$ is a unit by primitivity. Divide through by it and write the result as $y+h$, where the minimum valuation $b$ of the entries of the nonzero displacement is greater than $e$. Taylor expansion of the chosen equations says the Jacobian minor matrix times the free displacement coordinates is divisible by $p^{2b}$. Multiply by the integral adjugate to get $e+b\ge2b$, impossible.

Exclude the point by requiring
$$
 \sum_k w_k (z_k-y_k z_j)=p^e
$$
with new integral witnesses. This is exactly the displayed minimum-valuation condition, since a coordinate attaining the minimum suffices. Use separate witnesses for all points. Determinants, denominators and $p^e$ have polynomial bit length by rational linear algebra. Clear all denominators. This proves the reverse reduction and the promise equivalence.

For **exact rank** the unrestricted existential theory of $\mathbb Q_p$ reduces as well, with exact rank still optimal at every other completion. Use only this prime and a trivial real input. Convert an existential ring formula to polynomial equations by Boolean variables for the truth values of polynomial equalities, logical gate equations and inverse witnesses for the false equalities. For example $b^2=b,\ bf=0,\ fu=1-b$ encodes the truth of $f=0$. Omit the equations in $h_{vi}$ for the unbounded $p$-adic block and omit those auxiliary coordinates. The affine argument is unchanged. At power $a$ a rank-one basis must have a member on which $\ell^{\otimes a}$ is nonzero. The single-position factorization in Section 1 holds without finiteness, so each single-position square lies outside $B$ and recovers an affine solution. Conversely the rank equations themselves are existential, with the requested length capped by a coordinate expansion. For equal factors and symmetric slices one may use the basis of squares of $e_i$ and $e_i+e_j$ for $i<j$. This gives polynomial-time equivalence for exact rank. Dropping the bounding equations permits points at infinity, so the latter reduction does not establish the corresponding unrestricted hardness for topological border rank.

## 5. One entry controls all the local tests

Here is a parameter version. At each listed prime prescribe a subset of $\mathbb Z_p$ given by a projection of the common zero set of integer polynomials on $\mathbb Z_p^k$ to its first coordinate. At infinity prescribe a subset of $[-1,1]$ given by the corresponding projection on a real box $[-1,1]^k$ with integer polynomials. There is **one symmetric-slice tensor pencil with a single varying entry $\lambda$**, all other entries fixed integers. At each listed place, for each local value $\lambda\in\mathbb Q_v$, its rank and topological border rank attain the flattening bound exactly on the prescribed set. The same holds at every positive power. Outside that set the two one-copy ranks are exactly one higher. At each unlisted prime they attain the bound for every local value. The pencil admits an optimal polynomial decomposition over $\mathbb Q(\sqrt{B_1})[\lambda]$.

For this existence statement use a bounded real presentation with a distinguished parameter variable. On the real box add slack squares for both endpoints in each coordinate. Circuits may be converted to quadratic systems with bounds on gate values obtained recursively by the triangle inequality. Choose $|C|$ small enough for those bounds. We need no polynomial bit bound on this additional choice. The prime blocks keep their integral coordinates. Call the distinguished coordinate of each input block $y_v$.

For each extra selector $d_j$ introduce $z_j,U'_j,V'_j$ and impose
$$
 (t-d_j)z_j=0,\qquad (U'_j)^2-A_j(V'_j)^2=B_j z_j^2 .
$$
These coordinates vanish at all listed places by anisotropy. On an unlisted branch with $d_j=1$ we may use $z_j=\lambda$ and $(U'_j,V'_j)=\lambda(U_j,V_j)$. Finally add a fresh coordinate $f$ with
$$
 tf=0,\qquad f^2=t\Big(\lambda t-\sum_v y_v-z_1-z_2\Big).
$$
At $t=1$ this makes the active input coordinate equal to $\lambda$ at a listed place. At $t=0$ it forces $f=0$, so the previous exclusion of nonzero solutions at infinity is preserved. Over the fixed quadratic extension use the same first norm solution as before and its indicated multiple. This vector is polynomial in $\lambda$ with integral coefficients in $\mathbb Z[\sqrt{B_1}]$.

In the linearized space $A(\lambda)$ only the coefficient of $H_{tt}$ in the last equation depends on $\lambda$. Hence its hyperplane $K$ is fixed, and so are the $r-1$ added squares. Use them as the first slices, scaling their vectors by integers to clear denominators. For the last slice take
$$
 H_0+\lambda E_{ff},\qquad
 H_0=(e_t+e_{d_1})(e_t+e_{d_1})^{\mathsf T}+B_1 E_{U_1 U_1}.
$$
Indeed $H_0$ is the average of the two conjugate solution squares at zero. This last slice has pivot one, and lies in $A(\lambda)$ by the equation for $f^2$. Its only variable entry is precisely $\lambda$. To obtain the polynomial decomposition, subtract this last slice from the polynomial solution square. The difference is polynomial with coefficients in the fixed hyperplane $K$ over the extension, so its coordinates in the independent added squares are polynomial by a constant left inverse. Replacing the last slice by the polynomial square therefore uses an invertible shear. At each local value the average of the two conjugate squares again gives the one-copy upper bound $r+1$.

For example take $p\mathbb Z_p$ at each listed prime, defined by $y_p=p x_p$, and $[0,1]$ at infinity, defined inside the box by $y_\infty=x_\infty^2$. Every binary pattern of the local tests occurs at some rational value of the one entry. Prescribe residue zero or one at the listed primes and choose the real value in either $(0,1)$ or $(-1,0)$. For a sufficiently large common denominator coprime to the listed primes, the allowed numerators form a progression with step $\prod_{p\in S}p$, so either interval can be reached.
