# Fourier tomography with imperfect readout

Let $d=2^n$, $n\ge1$, $\omega=e^{2\pi i/d}$ and $F_{jx}=\omega^{jx}/\sqrt d$. Suppose a fixed channel followed by computational readout implements effects $N_j$ and the channel has unhalved diamond distance at most $0\le\varepsilon<1$ from the Fourier channel. We allow arbitrary garbage. Auxiliary operations and ordinary computational measurements are exact. Statistical guarantees for estimators assume exact calibration of the effective readout.

The starting point is the complete mutually unbiased basis identity. On traceless Hermitian matrices each basis dephasing is an orthogonal projection of rank $d-1$. Two such projections are orthogonal exactly when the centered basis projectors have zero cross inner products, equivalently when all squared basis overlaps equal $1/d$. Thus $d+1$ mutually unbiased bases give an average projection $I/(d+1)$ on the $d^2-1$ dimensional space. We reproduce this frame identity with masked Fourier measurements, quantify its degradation under noise, and use a third moment to estimate individual observables.

## Theorem 1. Sharp frame bounds

Use computational measurement with probability $\tau$ and otherwise apply a random diagonal mask $D$, a uniform cyclic shift $X^a|x\rangle=|x+a\bmod d\rangle$, and the imperfect device. Retain the mask label and forget the shift. Assume the functions $D(x)\overline{D(y)}$ for ordered $x\ne y$ are orthonormal in the mask probability space and have mean zero. Constructions follow below.

Define the column-stochastic matrix $C_{jl}=\langle l|F N_j F^\dagger|l\rangle$ and $r_j=\sum_l C_{jl}$. Testing $F^\dagger|l\rangle$ gives $C_{ll}\ge1-\varepsilon/2$, so every $r_j>0$. Shift averaging kills all off-diagonal entries in this basis since the eigenvalues of the shift are distinct. The effects conditioned on the mask therefore equal $E_j=D^\dagger M_j D$ with

$$
M_j=F^\dagger\operatorname{diag}(C_{j,*})F,\qquad
g_k=\frac1d\sum_j\frac{|\sum_l C_{jl}\omega^{lk}|^2}{r_j}.
$$

For a traceless Hermitian $A$ define the quadratic form $Q(A)$ as the setting average of $\sum_j|\operatorname{tr}(E_j A)|^2/\operatorname{tr}(E_j)$, using ordinary coordinate projectors on the computational setting. Then

$$
Q(A)=\tau\sum_x|A_{xx}|^2+
\frac{1-\tau}{d}\sum_{x\ne y}g_{x-y}|A_{xy}|^2,
\qquad (1-\varepsilon)^2\le g_k\le1 .
$$

Indeed the diagonal of $M_j$ is $r_j/d$, so the diagonal contribution vanishes in the masked setting. Expand the square and use ordered-pair orthogonality. The upper estimate follows by the triangle inequality and $\sum r_j=d$. For the lower estimate Cauchy–Schwarz gives

$$
g_k\ge\left|d^{-1}\sum_{jl} C_{jl}\omega^{(l-j)k}\right|^2 .
$$

The real part inside is at least $1-\varepsilon$ by the diagonal guarantee. Equality for odd $k$ occurs when the ideal device is followed by a shift by $d/2$ with probability $\varepsilon/2$, a channel at distance at most $\varepsilon$. Thus at $\tau=1/(d+1)$ the frame lies between $(1-\varepsilon)^2 I/(d+1)$ and $I/(d+1)$, sharply.

For ideal readout this also gives a weighted projective 2-design. Polarize the identity, add back the scalar part using completeness and unit traces, and obtain $\mathbb E_{\rm setting}\sum_j E_j\otimes E_j=(I+\mathrm{Swap})/(d+1)$. Equivalently sample an outcome label uniformly after choosing a setting to divide this identity by $d$.

**Exact tightness with noise.** Optionally precede the mask by a recorded uniform affine permutation $x\mapsto ax+b$ of the field of size $d$, with $a\ne0$, using any identification of basis labels with field elements. This is transitive on ordered distinct pairs with a unique map for any prescribed images. Every off-diagonal factor is replaced by $\gamma=(d-1)^{-1}\sum_{k\ne0}g_k$. Choosing $\tau=\gamma/(d+\gamma)$ gives $Q(A)=\tau\|A\|_{\rm HS}^2$. This is a tight positive measurement, with no rank-one assertion under noise. The optional permutation is excluded from the gate estimates below.

## Theorem 2. Exact risk for unbiased estimation

For the unpermuted protocol with $0<\tau<1$, let $S$ represent $Q$ on the real Hilbert space of traceless Hermitian matrices. From a conditional effect $E$ report

$$
\widehat\rho=I/d+S^{-1}(E/\operatorname{tr}E-I/d).
$$

This is a Hermitian estimate and can have negative eigenvalues. Its expectation is the state $\rho$, by summing against $\operatorname{tr}(E\rho)$ and using completeness. The squared Hilbert–Schmidt risk at $\rho$ is

$$
\operatorname{Tr}(S^{-1})/d-\|\rho-I/d\|_{\rm HS}^2,\qquad
\operatorname{Tr}(S^{-1})=\frac{d-1}{\tau}+
\frac{d^2}{1-\tau}\sum_{k\ne0}g_k^{-1}.
$$

Indeed the squared norm of the centered estimate is constant over masks for each $j$ because $S$ acts entrywise. Averaging $E_j$ over masks gives $r_j I/d$, and the computational outcomes have equal centered norms. Thus its second moment equals the one at $I/d$, where the covariance is $S^{-1}/d$ directly. The trace formula counts $d$ ordered pairs per nonzero difference, with conjugate pairs contributing two real dimensions.

For $N$ independent repetitions the sample mean minimizes worst-case risk among all unbiased estimators for this protocol. At $I/d$ the one-observation score in traceless coordinates is $d(E/\operatorname{tr}E-I/d)$ with covariance $dS$. The sum score has covariance $NdS$. Differentiating unbiasedness at this interior state gives identity cross covariance of the centered estimator with the sum score. Subtracting $(NdS)^{-1}$ times the score leaves a positive semidefinite residual covariance, proving the lower bound $\operatorname{Tr}(S^{-1})/(Nd)$ attained in worst case by averaging. Minimizing the displayed trace gives

$$
\tau_*=\frac{\sqrt{d-1}}{\sqrt{d-1}+d\sqrt{\sum_{k\ne0}g_k^{-1}}}.
$$

## Theorem 3. Dimension-independent observable estimates

Strengthen the masks so that products of up to three phases and equally many conjugates average to zero unless the multisets of labels agree. For every Hermitian observable $A$ there is an unbiased one-shot estimate of $\operatorname{tr}(\rho A)$ with second moment at most

$$
4\|A\|_{\rm HS}^2/(1-\varepsilon)^2.
$$

First suppose $A$ has zero diagonal and use only the masked setting. Define $B_{xy}=A_{xy}/g_{x-y}$ off the diagonal and $B_{xx}=0$. Report $d\operatorname{tr}(BE_j)/r_j$. Polarizing the masked frame proves unbiasedness, with the scalar part dropping out.

For fixed $j$ put $R=d M_j/r_j$ and $L=D^\dagger R D$. The matrix $R$ has unit diagonal and entries of modulus at most one by positivity. Write $(V_H)_{xy}=H_{xy}R_{yx}$ off the diagonal and zero otherwise. Then

$$
\mathbb E_D\operatorname{tr}(\rho L)\operatorname{tr}(BL)^2
=\operatorname{tr}(V_B^2)+2\operatorname{tr}(V_\rho V_B^2)
\le3\|V_B\|_{\rm HS}^2 .
$$

Indeed balanced indices give a reversed pair when the state contributes its diagonal. With three off-diagonal factors only oriented triangles survive, in two orders for the two labeled $B$ factors. Also $\|V_\rho\|_{\rm op}\le\|V_\rho\|_{\rm HS}\le1$. Weighting by $r_j/d$ and summing gives a second moment at most $3\sum_{x\ne y}|A_{xy}|^2/g_{x-y}$. For general $A$ choose computational measurement with probability $1/4$ to estimate its diagonal by $A_{xx}$, otherwise estimate the off-diagonal part as above. Divide each report by its branch probability. Combining the two second moments proves the claim.

### Exact masks with linear gate count

We give a nonuniform existence proof. Fix a binary encoder of length $m=O(n)$ and constant relative distance $\delta>0$, implemented by bounded fan-in and fan-out XOR circuits of size $O(n)$ and depth $O(\log(2n))$. Here is a direct justification using the recursive encoder idea from [Mele, Eisert and Bittel, version 2](https://hexagonmath.org/2612.05861v2), following [Spielman](https://doi.org/10.1109/18.556668).

For each length $l$ divisible by four take a map $H_l$ summing bits modulo two at $l/4$ bins. Use $D_0=16$ independent random balanced assignments of the $l$ positions to bins, four per bin per assignment. For a set of $a\le\eta l$ positions the probability some such set hits at most $10a$ bins is at most

$$
{l\choose a}{l/4\choose 10a}(40a/l)^{16a}
\le [C(a/l)^5]^a .
$$

For a fixed bin set each assignment samples without replacement. Choose $\eta<1/40$ sufficiently small that the sum over $a\ge1$ in range is below one. More than $10a$ occupied bins force at least $4a$ singleton bins by counting the $16a$ incidences. Thus $H_l$ expands nonzero weights up to $\eta l$ by at least four. Its degrees are bounded absolutely.

Pad to a power of four and set $E_1(x)=(x,0)$. With $v=E_{l/4}(H_l x)$ put $E_l(x)=(x,v,H_l(v,0),0)$, padding the argument of the last map to $l$ and the result to $2l$. Every nonzero input gives weight at least $\eta l$ by induction. If the input is small then $v$ has weight at least $\eta l/4$, so either $v$ alone suffices or the last map supplies the bound. The geometric recursion has linear size and logarithmic depth. Dedicated copies for the systematic output and the return to the parent at each level keep fan-out bounded. Reversible evaluation into fresh bits, applying phases, and reversing the evaluation uses linear space and gates at logarithmic depth.

Choose a bounded-incidence list of ordered five-tuples of code coordinates such that each word can be distinguished simultaneously from any one to five other distinct words by restriction to some tuple. For existence take a constant number $r$ of independent rounds. In each round place five independent permutations of the $m$ coordinates as columns, using the rows as tuples. Assign each of the at most five competing words to a different column. While exposing the first $\lfloor\delta m/2\rfloor$ rows, each row has conditional probability at least $(\delta/2)^5$ to hit every assigned difference set. Failure over all rounds has probability at most $\exp(-r\lfloor\delta m/2\rfloor(\delta/2)^5)$. A union bound over at most $5\cdot2^{6n}$ choices works for a sufficiently large absolute $r$ and large $n$. For the finitely many smaller sizes use all tuples. Each coordinate occurs only constantly often.

For each tuple and each five-bit pattern choose an independent uniform eighth root of unity and apply it when that pattern appears. In a product of up to three phases and three conjugates, cancel common labels. Any remaining word has a tuple isolating it from all other remaining words. The corresponding independent phase has nonzero exponent of magnitude at most three, forcing expectation zero. This proves the required moment identity. Pattern tests use constantly many reversible gates and a power of $T$, with bounded overlap allowing constant depth by greedy coloring of conflicting tuples. Repeated coordinates in a tuple are simply identified. The mask uses $O(n)$ random bits.

The exact cyclic shift by a known random constant also has linear size and logarithmic depth. Compute interval carry functions on a binary tree, each represented by its two values on the incoming carry. Compose upwards and distribute incoming carries downwards, then write sum bits to a fresh register and reverse the scratch work. Swapping registers and using inverse addition to XOR the old input away makes the map clean. All local Boolean functions here have bounded arity and constant reversible cost using Toffoli, CNOT and bit flips. Toffoli is exact over Clifford and $T$ by conjugating the controlled-controlled sign with Hadamards and using the phase identity $4abc=a+b+c-(a\oplus b)-(a\oplus c)-(b\oplus c)+(a\oplus b\oplus c)$.

Thus randomization adds linear size and logarithmic depth with linear workspace in the unrestricted connectivity model. Combined with the simultaneous circuit bound of the linked paper this preserves its size and depth orders. This resource statement excludes calibration, classical reconstruction, and finding the nonuniform wiring.

For background see [Scott on tight measurements](https://arxiv.org/abs/quant-ph/0604049), [Roy and Scott on weighted designs](https://arxiv.org/abs/quant-ph/0703025), and [phase shadows](https://arxiv.org/abs/2507.13237).

