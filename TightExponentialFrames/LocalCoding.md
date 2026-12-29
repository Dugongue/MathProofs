# The sharp intensity of locally determined frequencies

Let a random frequency multiset $\Lambda$ give a tight exponential frame of bound $A>2$ on $[0,1]$. Assume it is a nonconstant equivariant measurable function of an independent identically distributed sequence indexed by $\mathbb Z$, with one shift corresponding to translation by $-h$, $h>0$.

A submultiset $\Pi\subseteq\Lambda$ is **finitary** if it is equivariant on the same input and its restriction to $[0,h)$ is determined by an almost surely finite input window. On a single conull set each input admits a finite radius (measurably chosen) within which agreement forces equality of the restricted outputs. No moment condition is imposed. Compare the local coding problem for [equivariant nets](../EquivariantConstructions/Geometry.md).

**Theorem.** The intensity $h^{-1}\mathbf E\#(\Pi\cap[0,h))$ is at most $A-2$. In particular the whole frame cannot be finitary. The bound is sharp as a supremum when $h$ varies, even for uniformly separated simple frames arbitrarily close to a lattice with deterministic periodic submultisets.

For reconstruction from the exterior of a bounded set see [Ghosh and Lebowitz](https://arxiv.org/abs/1707.04328). Here changes may extend arbitrarily far.

## Upper bound

Use the [interval representation](MeanDimension.md)
$$
 F(z)=c e^{-\pi i A z}+\overline c e^{\pi i A z}+g(z)
$$
with zeros $\Lambda$, $|c|=1$ and $g$ bounded on the real line of Fourier support in $[-w,w]$, $w=(A-2)/2$. The pair is continuous in the configuration modulo simultaneous sign. Hence $c^2$ is a measurable circle eigenfunction of the independent shift. Mixing forces constancy almost surely, since its correlations have modulus one, so the modulus of its expectation is one. Choose the same square root for all realizations.

Independently resample a fixed finite block of inputs. Some such block changes $\Lambda$ with positive probability. Otherwise the output would be measurable modulo null sets with respect to every exterior sigma field by conditional independence, hence constant by tail triviality. The resampled sequence has the original law.

Almost surely the fraction of cells $[jh,(j+1)h)$, $|j|\le n$, in which $\Pi$ changes tends to zero. Indeed for each integer $K$ all except finitely many changed cells must have original coding radius greater than $K$. The ergodic theorem bounds the upper fraction by the corresponding tail probability, which goes to zero. The frame identity gives a uniform bound on the count per cell by testing a modulated bump, and the ergodic theorem gives spatial density equal to the intensity $p$ of $\Pi$. Thus the original and resampled frames have at least $2Rp-o(R)$ common zeros counted with multiplicity in $[-R,R]$. The full frame has density $A$ by the bounded discrepancy in the interval representation.

On the event that the frames differ, subtraction of their functions gives a nonzero entire function $G=g-g'$ (the prime here denotes resampling) with
$$
          |G(x+iy)|\le C_\epsilon e^{2\pi(w+\epsilon)|y|}.
$$
Every common zero retains at least its common multiplicity. Center Jensen's formula at a real nonzero-value point. The integrated zero count to radius $R$ is at least $2pR-o(R)$ by integrating the preceding lower bound divided by radius, and is at most $4(w+\epsilon)R+O_\epsilon(1)$ by averaging the growth estimate around the circle. Thus $p\le2w$.

## Sharpness

Take $h=2m/A$ for large positive integers $m$. Choose a nonnegative even integer $q$ with $(q+2)/h<2w$ and $q/h$ tending to $2w$ as $m$ grows. Among the $2m$ zeros of $2\cos(\pi A x)$ in $[0,h)$ choose $q$ of them, $t_1,\ldots,t_q$. Put
$$
 P(z)=\prod_{j=1}^q\sin(\pi(z-t_j)/h),\qquad
 g(z)=\eta P(z)\sum_{k\in\mathbb Z}\xi_k
              \left(\frac{\sin(\pi(z/h-k))}{\pi(z/h-k)}\right)^2 ,
$$
using independent fair signs $\xi_k$ and removable values. The product is $h$-periodic and this is equivariant. The series converges locally uniformly, with an absolute bound on the real line independent of the signs by summing inverse squares away from the nearest term. Its Fourier support lies in $[-1/h,1/h]$ by the triangular transform of the squared sinc and distributional convergence. Multiplication by $P$ enlarges the support radius by at most $q/(2h)$, leaving it below $w$.

For small uniform $\eta>0$, the perturbation argument in the interval representation therefore gives only simple real zeros, one arbitrarily close to each cosine zero. Their multiset gives the desired frame. It is nonconstant because $g(kh)=\eta P(0)\xi_k$ with $P(0)\ne0$, and the frame determines the perturbation at fixed outer coefficient. The chosen $q$ cosine zeros repeat unchanged in every cell and form a deterministic finitary submultiset. Its intensity $q/h$ proves sharpness.
