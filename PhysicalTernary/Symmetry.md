# An exact variational formula for six-dimensional ternary triples with symmetry

We reduce the unrestricted parent optimization for a one-parameter family in complex dimension six to three real scalar variables. We do not assume that the dimension-free minimizing triple belongs to this family.

## 1. A block formulation for arbitrary inputs

For input effects $E_i$ indexed by the nine setting-outcome pairs, write $\eta_g$ for the largest visibility at which a parent has marginals dominating $\eta_g E_i$. A transversal chooses one index per setting. The dual used throughout is
$$
 \frac1{\eta_g}=\max_{Z,Y}\sum_i\operatorname{Tr}(Y_i E_i),\qquad
 \operatorname{Tr} Z=1,\quad Y_i\ge0,\quad
 \sum_{i\in C}Y_i\le Z\quad\text{for every transversal }C .\tag{1}
$$
Indeed the primal can minimize the scalar $t$ for which positive entries sum to $tI$ and their marginals dominate the input effects. The objectives are reciprocal by rescaling. Lagrange multipliers give (1), with strong duality by taking all entries sufficiently large scalar matrices. The dual is compact. See also [Designolle](https://arxiv.org/abs/2509.10381v4).

Here is a related formulation which removes the input measurements from the **unrestricted** optimization. With arbitrary finite block sizes indexed by the nine letters, take two positive block matrices $H,K$ subject to
$$
 H[C,C]\le I\quad\text{for every transversal},\qquad
 \operatorname{Tr}K=1,\qquad K_{ij}=0
 \quad(i\ne j\text{ in the same setting}).
$$
Then
$$
 \frac{1}{\chi^g_3(3)}=\sup_{H,K}\operatorname{Tr}(HK). \tag{2}
$$
The block sizes are unbounded here. This reformulation does not restrict the dimensions in the original question.

To prove (2), projective inputs suffice by simultaneous dilation and compression. Write $Z=SS^*$ and $Y_i=S T_iT_i^*S^*$ with $T_i$ mapping from the $i$-th block to a common auxiliary space. One can take $S=Z^{1/2}$, using the inverse on its support. The constraints then say the row of the $T_i$ on any transversal is a contraction, or $H[C,C]\le I$ for the block Gram $H_{ij}=T_i^*T_j$. Conversely we may use arbitrary rectangular $S$ of Hilbert-Schmidt norm one and any such family $T_i$. For fixed projections $E_i$ and fixed $T_i$, the supremum over $S$ of $\sum_i\|E_i S T_i\|_{\rm HS}^2$ is the squared norm of this linear map of $S$. Its adjoint gives the same squared norm as the supremum of
$$
 \left\|\sum_i X_i T_i^*\right\|_{\rm HS}^2
 =\operatorname{Tr}(HK),\qquad K_{ij}=X_i^*X_j,
$$
over $\sum_i\|X_i\|_{\rm HS}^2=1$, $E_iX_i=X_i$, since the adjoint ignores complementary components. If the map vanishes one may use norm at most one instead, with no effect on the overall supremum. Any feasible $K$ admits such a factorization for some measurements, since the ranges in each setting are orthogonal and can be completed by allocating their orthogonal complement to one outcome. Every $H$ is likewise a Gram matrix. This proves (2). The real and complex suprema agree by realifying both matrices and dividing the realified $K$ by two.

## 2. The family

Use right quaternionic columns of height three, identified with complex dimension six by representing $u+v\mathrm j$ by the matrix with rows $(u,v)$ and $(-\bar v,\bar u)$ for $u,v\in\mathbb C$. Write $\omega=\exp(2\pi\mathrm i/3)$, $\mathrm j^2=-1$, $\mathrm j\mathrm i=-\mathrm i\mathrm j$, and $w=\exp(\mathrm i\phi)$. The projections in the three measurements are onto the lines
$$
 p_a=(1,\omega^a,\omega^{-a})^{\mathsf T}/\sqrt3,\qquad
 q_a=(1,w\omega^a,w\omega^{-a})^{\mathsf T}/\sqrt3,\qquad
 r_0=e_0,\quad r_\pm=(0,1,\pm\mathrm j)^{\mathsf T}/\sqrt2 .
$$
Here $a=0,1,2$ and $e_0$ is the first coordinate vector. Each setting is an orthonormal basis over the quaternions.

The pairwise unbiased case is $\cos\phi=-1/2$. The squared overlaps between the first two bases are $|1+mw|^2/9$ for $m=2,-1$, and the other two pairs always have squared overlaps $1/3$. These scalar overlaps are the sandwich coefficients of the complex rank-two projections.

**Theorem.** Let $x,y\ge0$, $\theta\in\mathbb R$, $z=\cos(\phi-2\theta)$ and $\delta=1-x-2y$. For both $m=2,-1$ require
$$
 \delta>0,\qquad D_m=\delta^2-x^2-m^2 y^2-2mxy z>0.
$$
Define
$$
 c=\min_m\frac{D_m}{D_m+2x(\delta+x+my z)},\qquad
 d=\min_m\frac{D_m}{D_m+2y(\delta+m(x z+my)/2)} .
$$
Then the exact optimum over **all** parents on this triple satisfies
$$
 \eta_g(\phi)^{-1}=\sup_{x,y,\theta}\lambda_{\max}
 \begin{pmatrix}
 2x+c & 2\sqrt{2xy}\,|\cos\theta|\\
 2\sqrt{2xy}\,|\cos\theta| &4y+d
 \end{pmatrix}. \tag{3}
$$
In particular the reciprocal of the infimum over this entire family is given by the same supremum replacing $|\cos\theta|$ by one and treating $z\in[-1,1]$ as free. Indeed choose $\theta=0$ and $\cos\phi=z$. This last optimization can be written with rational inequalities alone by the two-by-two determinant test.

## 3. Reducing the dual without assuming its form

The complex dual can be averaged with its conjugate by the antiunitary whose fixed matrix algebra is the quaternionic representation above. On each pair of coordinates this antiunitary is conjugation followed by $(u,v)\mapsto(v,-u)$. It preserves the data and squares to minus the identity. Work with quaternionic matrices using the real part of diagonal sum as trace, half the complex trace, maximizing score divided by the trace of $Z$.

The following symmetries permute the inputs. Use $J$ for the swap of the last two coordinates.
$$
 \operatorname{diag}(1,\omega,\bar\omega),\qquad J,\qquad
 \mathrm i I,\qquad
 \operatorname{diag}(\bar w\mathrm j,\mathrm j,\mathrm j) J .
$$
The first cycles both labels $a$, fixing the last basis as lines. The next two exchange $r_+,r_-$, with $J$ also negating the two cyclic labels. The last exchanges $p_a,q_a$ and swaps the signs in the third basis. These follow by right multiplication of the transformed columns by unit quaternions. Average (1) over the compact closure of the generated group acting together with these permutations. This preserves feasibility and score. Invariance under $\mathrm i I$ makes $Z$ complex, the diagonal symmetry makes it diagonal, and $J$ equates its final entries. Thus $Z^{1/2}=\operatorname{diag}(s,t,t)$ for $s,t\ge0$. We can restrict to $s,t>0$ for the supremum by adding an arbitrarily small positive scalar to $Z$.

For each unit input column $u$, reduce its dual matrix $Y$ to
$$
 (Yu)(Yu)^*/(u^*Yu),
$$
taking zero if the denominator vanishes. This equivariant operation decreases $Y$ in positive order and preserves its score by Cauchy-Schwarz. Whiten each reduced matrix by conjugating with $Z^{-1/2}$. The constraints become domination by $I$ of each selected sum. The whitened matrix at $p_0$ is a column square on $(\alpha,\beta,\beta)$ with complex entries, since both $\mathrm i I$ and $J$ fix this line and the dual matrix before reduction. By a right phase take $\alpha=\sqrt{x}$ and $\beta=\sqrt y e^{\mathrm i\theta}$. Applying the symmetries shows that the first two sets of whitened columns are
$$
 v_a=(\sqrt x,\beta\omega^a,\beta\omega^{-a})^{\mathsf T},\qquad
 u_b=(\sqrt x,w\bar\beta\omega^b,w\bar\beta\omega^{-b})^{\mathsf T}.
$$
For $r_0$ the dual column is on the same line by the diagonal symmetry. For $r_+$ the unreduced matrix commutes with the diagonal symmetry, $\mathrm i I J$ and $\operatorname{diag}(\bar w\mathrm j,\mathrm j,\mathrm j)$. The first separates coordinate zero and forces the last two coordinates to have off-diagonal entry $v\mathrm j$, $v\in\mathbb C$. The second equates the two real diagonal entries there and the third forces $v$ real. Hence $r_+$ is an eigenvector and remains so on whitening. The whitened matrices are thus $c' r_0 r_0^*$ and $d' r_\pm r_\pm^*$ for nonnegative scalars $c',d'$.

## 4. Pair constraints and the Rayleigh quotient

For $B=[v_a\ u_b]$, the off-diagonal entry of $B^*B$ is $F=x+my\exp(\mathrm i(\phi-2\theta))$, with $m=2$ if $a=b$, otherwise $m=-1$. Thus $I-B^*B>0$ is exactly the pair of strict conditions in the theorem. These may be imposed for a supremum by shrinking all whitened matrices slightly.

One may add a multiple of $r r^*$ to $BB^*$ while staying below $I$ up to the reciprocal of
$$
 1+r^*B(I-B^*B)^{-1}B^*r .
$$
This is the rank-one update test obtained by conjugating with $(I-BB^*)^{-1/2}$. Both components of $B^*r$ have squared norm $x$ for $r_0$ and $y$ for $r_\pm$. The complex part (coefficient of $1$ in $\mathbb C+\mathbb C\mathrm j$) of $v_a^*r r^*u_b$ is respectively $x$ or $my\exp(\mathrm i(\phi-2\theta))/2$, by $\mathrm j\omega=\bar\omega\mathrm j$. Inverting the two-by-two matrix therefore gives precisely $c'\le c$, $d'\le d$. Both can be taken maximal simultaneously.

Undoing the whitening, the resulting score divided by $\operatorname{Tr} Z$ is
$$
 \frac{2|s\sqrt x+2t\sqrt y e^{\mathrm i\theta}|^2+c s^2+2d t^2}{s^2+2t^2}.
$$
Conversely every parameter choice gives feasible dual tests by the same calculation. Replacing $\theta$ by $\theta+\pi$ if necessary makes the cross term nonnegative without changing the constraints. Maximizing the Rayleigh quotient on $(s,\sqrt2 t)$ proves (3). This proves equality of the two optimization problems, including the direction from unrestricted dual witnesses to the three parameters.

## 5. Even pairwise unbiased measurements beat the scalar benchmark

**Corollary.** There is a triple of **pairwise mutually unbiased** rank-two ternary measurements on $\mathbb C^6$ with
$$
 \eta_g<12/17 .
$$
By [the splitting theorem](Unbiased.md) it cannot admit the orientation reduction there for any pair, since all triples with that reduction have strictly larger generalized visibility. In particular, the extra dimension affects the optimum even under exact pairwise unbiasedness.

Take $\phi=2\pi/3$, $\psi=\arccos(-69/121)$ and $\theta=(\phi-\psi)/2$. Thus the **inputs** are unbiased while the **dual** uses the relative phase from [the six-dimensional witness](Examples.md). With $x=7/40$ and $y=3/20$ the same pair inequalities give
$$
 c=37280/90508>4118/10000,\qquad
 d=37280/75026>4968/10000 .
$$
Moreover
$$
 \cos^2\theta=\frac{242+69+\sqrt{29640}}{484}>\frac{483}{484}
$$
since $172^2<29640$. The square of the off-diagonal entry in (3) is $(21/100)\cos^2\theta$, and
$$
 (17/12-7/20-4118/10000)(17/12-3/5-4968/10000)
 <\frac{21}{100}\frac{483}{484}.
$$
Hence the top eigenvalue exceeds $17/12$, as asserted. The physical input has not been deformed away from pairwise unbiasedness. The phase difference appears only in the dual weights.

The [selected-sum theorem](Angles.md) shows why changing the dual weights matters even for the pairwise unbiased case. The explicit family and its dual bound give no claim of optimality over all dimensions. In particular, the [universal lower estimate](Dual.md) remains strictly below this upper estimate.
