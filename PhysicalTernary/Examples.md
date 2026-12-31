# A six-dimensional upper witness for three ternary measurements

For a triple of projective measurements write $\eta_g$ for the largest $\eta$ admitting a joint POVM whose marginals dominate the corresponding input projectors multiplied by $\eta$. The infimum over all finite dimensions and all ternary POVMs is $\chi_3^g(3)$, in the notation of [Designolle](https://arxiv.org/abs/2509.10381v4).

**Theorem.** Put
$$
 t_0=\frac{37280}{90508},\qquad t_1=\frac{37280}{75026},\qquad
 L=\begin{pmatrix}
 t_0+7/20&\sqrt{21}/10\\
 \sqrt{21}/10&t_1+3/5
 \end{pmatrix}.
$$
There are three explicitly specified rank-two ternary projective measurements on $\mathbb C^6$ with
$$
 \chi_3^g(3)\le\eta_g\le \lambda_{\max}(L)^{-1}<\frac{12}{17}.
$$
In particular the standard triple of mutually unbiased qutrit bases has strictly larger visibility. The witness allows different positive tests on the outcomes. An upper bound from the largest norm of the selected sums for the original measurements is not needed.

## 1. Measurements

Write $\mathbb H$ for the quaternions, $\mathbb C=\mathbb R+\mathbb R i$, and $j^2=-1$, $jz=\bar z j$ for $z\in\mathbb C$. We use columns in the right space $\mathbb H^3$. Put
$$
 \omega=e^{2\pi i/3},\qquad z=-69/121,\qquad w=z+i\sqrt{1-z^2}.
$$
Take three orthonormal bases
$$
 p_a=3^{-1/2}(1,\omega^a,\omega^{-a})^{\mathsf T},\quad
 q_b=3^{-1/2}(1,w\omega^b,w\omega^{-b})^{\mathsf T},\quad
 r_0=e_0,\quad r_\pm=2^{-1/2}(e_1\pm e_2j)
$$
with $a,b$ running modulo three. The measurement effects are the projections onto their right lines. They act on $\mathbb C^6$ via the entrywise star representation
$$
 u+v j\longmapsto\begin{pmatrix}u&v\\-\bar v&\bar u\end{pmatrix}
 \quad (u,v\in\mathbb C).
$$
In particular a unit column gives a complex isometry from $\mathbb C^2$, so the effects have rank two. We use half the ordinary complex trace throughout, equal to the real part of the quaternionic trace on represented matrices. All operator inequalities below hold on the entire complex space. The joint POVM is completely unrestricted.

## 2. Weighted tests

Let $x=7/40$, $y=3/20$ and form columns $f_a,g_b$ from $p_a,q_b$ by replacing the three amplitudes $1/\sqrt3$ with $\sqrt{x},\sqrt{y},\sqrt{y}$ while keeping their phases. We claim that
$$
 f_a f_a^*+g_b g_b^*+t_c r_c r_c^*\le I \qquad (t_\pm=t_1). \tag{1}
$$
To see the choice of weights, write $B=[f_a\ \ g_b]$, $d=1-x-2y=21/40$, $m=2$ for $a=b$ and $m=-1$ otherwise. The off-diagonal entry of $B^*B$ is $F=x+myw$. Set
$$
 \alpha=x/d=1/3,\quad \beta=y/d=2/7,\qquad
 D_m=1-|\alpha+m\beta w|^2 .
$$
Both $D_m$ are positive. Indeed $D_{-1}=37280/53361$ and
$D_2-D_{-1}=-3\beta(\beta+2\alpha z)>0$. Thus $I-B^*B>0$ and $I-BB^*>0$. By a rank-one update, (1) is equivalent to
$$
 1/t_c\ge r_c^*(I-BB^*)^{-1}r_c
 =1+r_c^*B(I-B^*B)^{-1}B^*r_c .
$$
This scalar test works in the complex representation since the compression of a self-adjoint quaternionic matrix to a quaternionic line is a real scalar times the identity.

The two entries of $B^*r_c$ have common squared norm $x$ for $c=0$, and $y$ otherwise. The complex component of $f_a^*r_c r_c^*g_b$ is $x$ for $c=0$ and $myw/2$ otherwise. Indeed the latter component is
$yw(\omega^{b-a}+\omega^{a-b})/2$ by the quaternion multiplication rule. On inverting the two-by-two matrix the right hand side becomes
$$
 \begin{cases}
 1+2\alpha(1+\alpha+m\beta z)/D_m,& c=0,\\
 1+2\beta(1+m(\alpha z+m\beta)/2)/D_m,& c=\pm .
 \end{cases} \tag{2}
$$
In the first line the maximum is at $m=-1$ by the signs and the ordering of the denominators. In the second line the two choices coincide. In fact equating them and clearing denominators gives
$$
 \alpha z=-\beta\,\frac{1-\alpha^2+2\beta}{1-\alpha^2+2\beta^2+4\beta},
$$
which is how $z$ was chosen. At $m=-1$ the fractions added to one in (2) are respectively $53228/37280$ and $37746/37280$, proving (1).

## 3. The upper bound

For positive real $u,v$ put $H=\operatorname{diag}(u,v,v)$. Conjugate (1) by $H$, trace against the parent effect at that tuple, and sum over all tuples. The right hand side is $u^2+2v^2$ by normalization. By the marginal inequalities the left hand side is at least
$$
 \eta\left[2(u\sqrt x+2v\sqrt y)^2+t_0u^2+2t_1v^2\right].
$$
For example each first-setting outcome contributes at least $\eta|p_a^* H f_a|^2$. The bracket is the quadratic form of $L$ on $(u,\sqrt2 v)$. Since the off-diagonal entry is positive a maximizing vector can be chosen strictly positive. This gives the stated eigenvalue bound.

For a short rational comparison, $t_0>823/2000$ and $t_1>993/2000$. Both diagonal entries are below $17/12$, but
$$
 (17/12-7/20-823/2000)(17/12-3/5-993/2000)<21/100.
$$
Thus $17/12$ lies strictly between the two eigenvalues.

## 4. Comparison with three mutually unbiased complex bases

For context, take the same $p_a$ in $\mathbb C^3$, set $w=\omega$ in $q_b$, and replace the third basis by the coordinate basis. This is the standard qutrit MUB triple. Its exact visibility is $(1+h)/3$ where $h$ is the largest root of
$$
 h^3-h-1/3=0 .
$$
Here is the short symmetry argument. Write $S$ for a sum of one projector per basis. The three vectors have squared overlaps $1/3$, so the Gram characteristic polynomial at $1+s$ is $s^3-s-2\operatorname{Re}Z$, where $Z$ is the cyclic product of their overlaps. Its real part is either zero or $1/6$. Indeed for the coordinate vector $e_k$ it is the real part of
$$
 (1+m\omega)/9\quad(k=0),\qquad
 (1+m\omega)\bar\omega\,\omega^{(a-b)k}/9\quad(k=1,2).
$$
Both cases occur. Hence $\max\|S\|=1+h$. Testing each parent effect against $S$ and summing gives the upper bound $(1+h)/3$.

For attainment take, for each tuple, the spectral projection of $S$ at $1+h$, zero if absent. The sum of these projections commutes with cyclic shift and the diagonal clock $\operatorname{diag}(1,\omega,\omega^2)$, which permute the outcomes of each basis. Hence it is a nonzero scalar identity and we divide by that scalar to normalize. The marginal for a coordinate outcome commutes with the clock and is diagonal. The unitary $\operatorname{diag}(1,\omega,\omega)F_3$ with $F_3$ the Fourier matrix having columns $p_a$ cycles the three bases as sets. Indeed it takes the coordinate basis to the second and the first to the coordinate basis. For the remaining image use
$\sum_k\omega^{k^2+t k}=\omega^{-t^2}\sum_k\omega^{k^2}$ by completing the square modulo three. Thus every marginal commutes with its designated projector. Its eigenvalue there is common to all outcomes by the stated symmetries, and summing the scores against $S$ gives this eigenvalue as $(1+h)/3$. The parent is therefore feasible. Since $(19/17)^3-19/17-1/3<0$, this value exceeds $12/17$.

The selected-sum test and spectral parent method are classical in this problem, see [Designolle, Skrzypczyk, Fröwis and Brunner](https://arxiv.org/abs/1805.09609) and [Designolle and Farkas, Section IV](https://arxiv.org/abs/2609.20728v1). For quaternionic measurements and higher-rank unbiasedness see [Farkas, Kaniewski and Nayak](https://arxiv.org/abs/2204.11886). Here the example deliberately departs from pairwise unbiasedness. The construction supplies an upper bound, leaving the global sharp value open.

The [symmetry reduction](Symmetry.md) optimizes over arbitrary dual witnesses in this family and shows how to retain the strict rational bound with an unbiased input. The [universal lower bound](Dual.md) applies to both examples.
