# Charging the tails for sharing the receiver

Use independent $X\sim N(0,25)$ and $N\sim N(0,1)$ and write $Y=s(X)+N$. The objective is the expected value of $(X-s(X))^2/25+(s(X)-g'(Y))^2$. The result below is **conditional** on the retained comparison and structural estimates listed below. It gives

$$J_* > 0.16692231009554064768261826809585879283.$$

The observation that matters is that the receiver cannot refit separately on the tail and the core. Even a signal far beyond the last retained band pays for observations that could have come from that band.

## Inputs and provenance

Use Aram Valafar's [global comparison, Table 1 and energy lemma](https://github.com/Aram-Valafar/witsenhausen-counterexample/blob/21da23da3d27dd93b80acfa446b0d8491319ad6b/research/papers/global-optimality/global-optimality.tex#L1487-L1626). Write $p$ for the source density, $\phi$ for the standard normal density, $z=57.55$, $a=63.55$ and $L=0.08/1.85$. Assume the following for an odd nondecreasing optimal signal.

1. With $v=49.4400840507420157937557022706$, we have $|T_6-v|<0.0003$ and $T_7>z$. On $(T_6,T_7)$ the signal is $L$-Lipschitz starting at $b=s(T_6+)$. Beyond $T_7$ it is at least $b+8.4$.
2. Write $C$ for the cost restricted to $|X|<z$, keeping original mass and **refitting** the receiver there. Put $R=0.166922310095540647682618268095167548812540224030075$. Use $C\ge R-10^{-37}-3.8\cdot10^{-52}$. This is the retained comparison before adding movement outside. In the [grid argument](https://github.com/Aram-Valafar/witsenhausen-counterexample/blob/21da23da3d27dd93b80acfa446b0d8491319ad6b/research/extension/discharge/Discharge.lean#L1174-L1216), keep the integral of the retained conditional variance plus retained movement in the half-cost identity. This gives the energy test with $E=C-R+2\cdot10^{-52}+10^{-37}$. Then $E\ge-2A$ with $2A<1.8\cdot10^{-52}$. The published scalar endpoint alone would not suffice.
3. Use the positive outer [profile coordinate](https://github.com/Aram-Valafar/witsenhausen-counterexample/blob/21da23da3d27dd93b80acfa446b0d8491319ad6b/research/extension/lean/AnchorFrozenCells.lean#L54-L61), whose square dominates $\int_I(s-S)^2p$ on $I=[49.441,49.511]$. Here $S$ is the [last reference curve](https://github.com/Aram-Valafar/witsenhausen-counterexample/blob/21da23da3d27dd93b80acfa446b0d8491319ad6b/research/extension/lean/AnchorFrozenModel.lean#L386-L401). Its first two Chebyshev terms are $54.1218426318845736607520166114+0.1173939480802657946556914699(2(x-v)/(z-v)-1)$ and the sum of absolute remaining coefficients is below $0.002019$. Use the [value weights](https://github.com/Aram-Valafar/witsenhausen-counterexample/blob/21da23da3d27dd93b80acfa446b0d8491319ad6b/research/extension/discharge/Discharge/ValueSecondWitness.lean#L65-L96) with margin $\lambda\ge0.00874$, residual at most $10^{-27}$ and the same $A$ as above. The coordinate bound is
$$10^{-27}/0.00874+\sqrt{(E_0/2+9\cdot10^{-53})/0.00874},$$
where $E_0=0.1669223100955406476826182680959559264-5.24\cdot10^{-31}-R+2\cdot10^{-52}+10^{-37}$ uses the previous upper and omitted movement bounds.

These are analytic inputs. The arithmetic below does not reverify the upstream certificates.

## Controlling the core posterior

The squared coordinate bound is below $0.003^2\int_I p$. Thus some point of $I$ has $|s-S|<0.003$. By monotonicity and the Lipschitz bound, $s_0=53.995<b<54.012=s_1$. In particular the source interval $[49.441,51]$ has mass above $2.1\cdot10^{-23}$ and signals in $[s_0,54.22]$.

Write $P(y)$ and $g(y)$ for the core observation subdensity and its posterior mean signal. Then $g$ is increasing since its derivative is the posterior variance. At $y=61.5$ we can upper bound it by conditioning further on $T_6<X<z$. The density there is proportional to $p(x)\phi(61.5-s(x))$. Its ratio at $x+h$ to that at $x$ for $h>0$ is at most $e^{-rh}$, with $r=49.439/25-L(61.5-s_0)>0$, by expanding both exponents. Integrating this shifted density bounds the survival probability of $X-T_6$ by $e^{-rh}$, so its mean is at most $1/r$. Consequently $g(y)\le s_1+L/r<m=54.039$ for $y\le61.5$.

## A lower envelope for each tail action

For $y>0$ keep just the positive tail $z<X<a$ with observation subdensity $H(y)$. The core excess for any decoder is $P(y)(g'(y)-g(y))^2$. Adding the tail loss and completing the square gives at least

$$\frac{P(y)}{P(y)+H(y)}\int_z^a (s(x)-g(y))^2\phi(y-s(x))p(x)\,dx.$$

Indeed the squared first moment of the deviations is at most $H$ times their second moment. Reflect for $y<0$, charging the core excess only once. The positive tail mass is below $6\cdot10^{-31}$. Each signal $t=s(x)$ there is either in $[s_0,54.75]$ or at least $d=62.395$.

* In the first case keep $|N|\le3.8$. Then $50<y<58.6$, so $P\ge2.1\cdot10^{-23}\phi(4.8)$ and $H\le6\cdot10^{-31}\phi(0)$. The share times the noise probability exceeds $\rho=0.99$. Adding $\rho(t-m)_+^2$ to movement gives at least $(x-m)^2/(25+1/\rho)$ by minimizing in $t$.
* In the second case the target is $(a-x)^2/25$, immediate for $t\ge a$. Otherwise use 116 bins $[t_i,t_i+0.01]$ starting at $d$ and 1100 bins $[y_j,v_j]$ of width $0.005$ starting at 56. On each observation bin use $P\ge 2.1\cdot10^{-23}\phi(v_j-s_0)$ and $H\le6\cdot10^{-31}\phi(\min(y_j-54.75,d-v_j))$. Denote the resulting lower share by $r_j$. The penalty is at least
$$L_i=(t_i-m)^2\sum_j r_j\phi(t_i+0.01-y_j)/200.$$
The checker finds $(t_i-z)^2+25L_i>(a-z)^2$ in every bin. This suffices since $(t-x)^2-(a-x)^2$ increases in $x$ for $t<a$ and at $x=z$ increases in $t\ge d$.

Integrate the smaller of these parabolas against $2p$ on $[z,a]$. For $D=25+1/\rho$ the first applies up to $(a\sqrt D+5m)/(\sqrt D+5)$ and the second thereafter. The checker integrates using $25p'=-xp$ and the Gaussian survival function. This adds more than $6.91244123404773\cdot10^{-31}$ to $C$, including movement. Do not add the movement estimate from [the simpler argument](CoupledTail.md) again.

## Arithmetic checker

Save as `shared.py` and run with assertions enabled.

```python
"""Interval checks for the shared receiver estimate. Requires python-flint 0.9.0."""
from flint import arb as R, ctx
if not __debug__: raise RuntimeError('Enable assertions')
ctx.prec=232
C=(2*R.pi()).rsqrt()
def Q(x): return (x/R(2).sqrt()).erfc()/2
def phi(x): return C*(-x*x/2).exp()
def density(x): return phi(x/5)/5
z=R('57.55')
a=R('63.55')
L=R('0.08')/R('1.85')
s0=R('53.995')
s1=R('54.012')
m=R('54.039')
d=R('62.395')
lowcut=R('49.439')

# Positive outer-band displacement from the retained energy comparison.
R0=R('0.166922310095540647682618268095167548812540224030075')
U0=R('0.1669223100955406476826182680959559264')
E=U0-R('5.24e-31')-R0+R('2e-52')+R('1e-37')
cap=R('1e-27')/R('0.00874')+((E/2+R('9e-53'))/R('0.00874')).sqrt()
a0,a1=R('49.441'),R('49.511')
assert cap**2 < (Q(a0/5)-Q(a1/5))*R('0.003')**2
# Last reference row, with all modes of degree at least two bounded by their l1 sum.
v=R('49.4400840507420157937557022706')
A=R('54.1218426318845736607520166114')
B=R('0.1173939480802657946556914699')
rest=R('0.002019')
assert v-R('0.0003')>lowcut and v+R('0.0003')<a0
assert A-B-rest-R('0.003')-L*(a1-lowcut)>s0
assert A+B*(2*(a1-v)/(z-v)-1)+rest+R('0.003')<s1
assert Q(R('49.441')/5)-Q(R(51)/5)>R('2.1e-23')
assert Q(z/5)<R('6e-31')
rate=lowcut/5**2-L*(R('61.5')-s0)
assert rate>0 and s1+L/rate<m
assert s1+L*(a-lowcut)<R('54.75')
assert s1+L*(51-lowcut)<R('54.22')
def share(old_dist,tail_dist):
    p=R('2.1e-23')*phi(old_dist)
    return p/(p+R('6e-31')*phi(tail_dist))
assert s0-R('3.8')>50 and R('54.75')+R('3.8')<R('58.6')
rho=R('0.99')
assert share(R('4.8'),R(0))*(1-2*Q(R('3.8')))>rho
cells=[]
for i in range(1100):
    y=56+R(i)/200
    v=y+R(1)/200
    gap=y-R('54.75') if i<=514 else d-v
    assert gap>0
    cells.append((y,share(v-s0,gap)))
for i in range(116):
    t=d+R(i)/100
    w=t+R(1)/100
    loss=(t-m)**2*sum(r*phi(w-y) for y,r in cells)/200
    assert t<a and (t-z)**2+25*loss>(a-z)**2
assert w>a
den=25+1/rho
cut=(a*den.sqrt()+5*m)/(den.sqrt()+5)
assert z<cut<a
def charge(u,v,b):
    return ((25+b*b)*(Q(u/5)-Q(v/5))
           +25*((u-2*b)*density(u)-(v-2*b)*density(v)))
delta=2*(charge(z,cut,m)/den+charge(cut,a,a)/25)
ref=R('0.166922310095540647682618268095167548812540224030075')
value=ref+delta-R('1e-37')-R('3.8e-52')
print('additional cost',delta)
print('conditional lower enclosure',value)
assert value>R('0.16692231009554064768261826809585879283')
```
