# Stability of a floating BCC crystal under periodic longitudinal strain

Consider a uniformly translated unit-density body-centered cubic crystal in an $a\times a\times L$ periodic box, where $a=2^{1/3}$ and $L$ is any positive integer multiple of $a$. Apply the same deterministic map to every particle,

$$
(x,y,z)\mapsto (x,y,z+u(z)),
$$

where $u$ is $L$-periodic and Lipschitz with $\|u'\|_\infty\le 1/100$. Write $H$ for the periodic gain including the regular self term as in [Periodic optimizers](PeriodicOptimizers.md), $F=\int\rho^{4/3}$, and $C_*$ for the positive BCC constant of [BCC translations](BCCTranslations.md). We prove

$$
\boxed{H-C_* F\le -0.001\,N\langle |u'|^2\rangle},
\qquad \langle f\rangle=L^{-1}\int_0^L f(t)\,dt .
$$

This informal result permits arbitrary wavelengths and combinations of modes within the strain bound. It does not optimize over arbitrary particle laws.

## Resolving the layers

Write $h=a/2=1/a^2$, $N=L/h$ and $\bar u(t)=N^{-1}\sum_{j=0}^{N-1}u(t+jh)$. After uniform translation the layers have heights $t+jh$, alternating horizontal offsets zero and $(a/2,a/2)$ up to a common shift. For energy averages $t$ is uniform modulo $L$. The deformed density is horizontally uniform and equals $1/(1+u'(t))$ at transformed height $t+u(t)$. Thus

$$
F/N=\langle(1+u')^{-1/3}\rangle
\ge 1+\frac29(1.01)^{-7/3}\langle |u'|^2\rangle.
$$

The undeformed gain is $NC_*$ by summing the box kernel over the crystal modulo the box, recovering the primitive kernel including its regular part.

The zero horizontal mode of the periodic kernel at vertical separation $d\in[0,L]$ is $(2\pi/a^2)(d^2/L-d+L/6)$ by the one-dimensional Poisson equation. Relative order is preserved. Hence the change in pair energy per particle in this mode is

$$
\frac{\pi}{a^2L}\sum_{j=0}^{N-1}\langle (u(t+jh)-u(t))^2\rangle
=2\pi(\langle u^2\rangle-\langle\bar u^2\rangle).
$$

Linear terms vanish by translation averaging. The Hartree change per particle is the same expression with the discrete average over $jh$ replaced by the continuous average over a period, namely $2\pi(\langle u^2\rangle-\langle u\rangle^2)$. The zero-mode gain change is therefore $2\pi\operatorname{Var}(\bar u)$.

For nonzero horizontal mode $n\in\mathbb Z^2$ the kernel coefficient is the $L$-periodization of $e^{-2\pi |n||d|/a}/(a|n|)$, by the one-dimensional screened Poisson equation. Same-layer and self terms are unchanged. The horizontal phase for separation $j$ layers is $(-1)^{j(n_1+n_2)}$. Summing positive vertical image separations accounts for the factor one half in unordered pairs, since negative separations have the same averaged contribution. Separations that are multiples of $N$ contribute zero change. Consequently the remaining gain change per particle is

$$
\sum_{j\ge1}\sum_{n\ne0}
\frac{\sigma e^{-t}}{a|n|}\left\langle e^{-t z_j}-1+t z_j\right\rangle,\quad
t=\pi j|n|,\quad \sigma=-(-1)^{j(n_1+n_2)},\quad
z_j(s)=\frac{u(s+jh)-u(s)}{jh}.
$$

Here $\langle z_j\rangle=0$, $|z_j|\le .01$, and all difference series converge absolutely.

## Curvature bounds

Set $d=\pi^2j^2|n|/(2a)$ and $A_j(z)=\sum_{n\ne0}\sigma d\,e^{-t(1+z)}$. The coefficient of $z_j^2$ in the integrated Taylor formula is $2\int_0^1(1-v)A_j(vz_j)\,dv$. The following bounds hold for $|z|\le.01$.

* $A_1(0)<.4144$ and $|A_1'(z)|<1.18$.
* $A_2(0)<-.1299$ and $A_2'(0)<.854$. Since all signs here are negative, $A_2$ is concave.
* The sum of the positive terms for $j\ge3$ at $z=-.01$ is below $.0126$.

For reproducibility, truncate at $j\max(|n_1|,|n_2|)\le12$. At index $m=j\max(|n_1|,|n_2|)$ there are at most $8m^2$ terms, $d\le6m^2$, $t\le5m$ and $.99t\ge3m$. Thus each tail including first derivatives is bounded by $\sum_{m\ge13}240m^5 e^{-3m}<10^{-8}$. The finite sums have the following outward enclosures. In the derivative rows the signs refer to $\sigma$ and the terms are unsigned.

| Sum on the truncation | Lower | Upper |
|---|---:|---:|
| $A_1(0)$ | .41434 | .41436 |
| $j=1,\ \sigma=+1,\ \sum td e^{-.99t}$ | 2.7264 | 2.7265 |
| $j=1,\ \sigma=-1,\ \sum td e^{-1.01t}$ | 1.5511 | 1.5512 |
| $j=1,\ \sigma=+1,\ \sum td e^{-1.01t}$ | 2.5196 | 2.5197 |
| $j=1,\ \sigma=-1,\ \sum td e^{-.99t}$ | 1.7211 | 1.7212 |
| $-A_2(0)$ | .12995 | .12996 |
| $A_2'(0)$ | .8529 | .8530 |
| $j\ge3,\ \sigma=+1,\ \sum d e^{-.99t}$ | .01257 | .01258 |

To check the table use multiples of $10^{-24}$ with products rounded outward. Enclose $\pi$ and $1/(2a)$ by consecutive grid points starting at $3.141592653589793238462643$ and $.396850262992049868687926$. Enclose $|n|$ by integer square root after scaling its square by $10^{48}$. For $e^{-x}$ start with $[1-x/2^{54},(1+x/2^{54})^{-1}]$ using interval endpoints, then square 54 times. Subtract opposite endpoints for signed sums. The four derivative rows bound the two signs separately over the entire strain range.

The Taylor weight averages $v$ to $1/3$. Thus the first coefficient is below $.4144+1.18/300$, the second is below $-.1299+.854/300<-.125$, and the rest can be bounded above by positive coefficients totaling $.0126$.

## Combining wavelengths

For a Fourier frequency $\xi=2\pi k/L$ of $u'$ put $z=\xi h/2$. The squared multiplier from $u'$ to $z_j$ is $\operatorname{sinc}^2(jz)$ with $\operatorname{sinc}(x)=\sin(x)/x$. Since $|\sin(jz)|\le j|\sin z|$, Parseval bounds the nonzero horizontal contribution at each frequency, per unit squared strain, by

$$
\operatorname{sinc}^2(z)(.433-.125\cos^2 z).
$$

The bound $\operatorname{sinc}^2(z)\le1-\sin^2(z)/3$ follows on $[0,\pi/2]$ by differentiating $\sin z/\sqrt{1-\sin^2 z/3}$, whose derivative is at most one, and elsewhere by symmetry and reduction to the smallest absolute argument with that sine magnitude. The quadratic $(1-s/3)(.308+.125s)$ is below $.311$ on $[0,1]$.

Only frequencies with $z$ a nonzero integer multiple of $\pi$ contribute to $\operatorname{Var}(\bar u)$. At those frequencies every layer difference vanishes, and their zero-mode coefficient is $2\pi/\xi^2\le h^2/(2\pi)<.064$. The constant displacement has no effect. Thus $H/N\le C_*+.311\langle |u'|^2\rangle$. Finally $C_*>1.44$ and $1.44(2/9)(1.01)^{-7/3}>.312$, giving the claim.

## Integer check of the finite sums

```python
from math import isqrt
S=10**24
def mul(x,y):
    return x[0]*y[0]//S,(x[1]*y[1]+S-1)//S
def exp_neg(t):
    a,b=S-(t[1]+2**54-1)//2**54,S*S//(S+t[0]//2**54)+1
    for _ in range(54):a,b=mul((a,b),(a,b))
    return a,b
def times(x,n):return x[0]*n,x[1]*n
def add(i,x):
    lo[i]+=x[0]
    hi[i]+=x[1]
lo=[0]*9
hi=[0]*9
pi=(3141592653589793238462643,3141592653589793238462644)
c=mul(mul(pi,pi),(396850262992049868687926,396850262992049868687927))
for j in range(1,13):
 for i in range(-12,13):
  for k in range(-12,13):
   if not 0<j*max(abs(i),abs(k))<=12:continue
   l=isqrt((i*i+k*k)*S*S)
   t=times(mul(pi,(l,l+1)),j)
   d=times(mul(c,(l,l+1)),j*j)
   def val(n):return mul(d,exp_neg((t[0]*n//100,(t[1]*n+99)//100)))
   pos=(i+k)*j%2
   if j==1:
    add(0 if pos else 8,val(100))
    add(1 if pos else 2,mul(t,val(99 if pos else 101)))
    add(3 if pos else 4,mul(t,val(101 if pos else 99)))
   if j==2:
    add(5,val(100))
    add(6,mul(t,val(100)))
   if j>=3 and pos:add(7,val(99))
lo[0]-=hi[8]
hi[0]-=lo[8]
bounds=[(41434,41436),(272640,272650),(155110,155120),
        (251960,251970),(172110,172120),(12995,12996),
        (85290,85300),(1257,1258)]
for i,(a,b) in enumerate(bounds):
    assert a*S < lo[i]*100000 <= hi[i]*100000 < b*S
```
