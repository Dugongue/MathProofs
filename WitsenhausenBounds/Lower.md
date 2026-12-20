# Tighter interpolation from adjacent conditional risks

At effort coefficient $1/25$, source standard deviation $5$ and noise standard deviation $1$, the bound is

$$J_* > 0.15619918401074.$$

This improves the lower endpoint of the previous 41-node calculation. The new step is a mathematical argument with exact rational checks. It has not been verified in Lean. It does not claim to beat certificates from other approaches.

## Inputs from the residue proof

Use the residue method of [Mergen, Varma and Munif](https://www.gokhanmergen.com/agentic-information-theory/papers/witsenhausen-certified-lower-bound.html) and the 19-state chain of [Ganz, Chapter 10](https://hexagonmath.org/pdf/2612.02440v1#page=59). Put $D=203/80$, $h=D/80$, $e=0.135/80^2$. Fix a globally optimal continuous posterior decoder $g$ and minimize over first states pointwise. Put

$$m_i(x)=e+\min_t\{(t-x-iD)^2/25+\mathbb E[(t-g(t+V))^2]\},\quad -9\le i\le9,$$

where $V$ is standard normal. Freeze these costs at $x$ and write

$$P_x(v)=\sum_i w_i(v)m_i(x),\qquad w_i(v)=\exp(-(v+iD)^2/50).$$

The previous node certificates supply numbers $L_j$ at $jh$, $-40\le j\le40$, with the following properties.

1. $L_j\le0.772$ and $L_j\le P_x(jh)$ for all $x$ in the window.
2. $\sum_{j=-40}^{39}(L_j+L_{j+1})\ge M=123457059653380/10^{12}-80(0.00000044)$.

These are the **inputs** reused from the verified certificate, specifically the reflected clipped nodes in the proof of `ChainCertificate.Refined.margin`, `nodeFloor_trial`, `nodeFloor_le` and `Rational.Budget.close_sum`, with indices shifted by 40. The first property uses translation of the trial state and decoder together. The second uses the actual node tolerances. Neither follows from the earlier final decimal alone. The accompanying script does not rerun the node checks.

Changing variables $u=x+iD$ tiles a subset of the source line with disjoint interiors. Dropping the nonnegative contribution of the complement gives

$$J_*\ge \frac{1}{5\sqrt{2\pi}}\int_{-D/2}^{D/2}P_x(x)\,dx-e.$$

## Two inequalities for neighbors

Suppress $x$ and take any adjacent $i,j$. Testing the minimizing action for $j$ at $i$ gives, for every $\lambda>0$,

$$m_i\le(1+\lambda)m_j+(1+1/\lambda)(D/5)^2.$$

Indeed the effort uses the square of a displacement shifted by $D$, and every remaining term is nonnegative.

There is also a lower bound $m_i+m_j>0.1238$. Let $u\ge0$ be the absolute difference of their optimal first states. Their summed effort is at least $(D-u)^2/50$. At each observation, with translated Gaussian densities $a,b$, the sum of their two estimation losses weighted by these densities is at least $u^2 ab/(a+b)$ by completing the square. Centering the observation at the midpoint yields

$$m_i+m_j\ge\frac{(D-u)^2}{50}+\frac{u^2}{2}e^{-u^2/8}\mathbb E[1/\cosh(uV/2)]
\ge \frac{(D-u)^2}{50}+\frac{u^2 e^{-u^2/8}}{2\sqrt{1+u^2/4}}.$$

The last inequality uses $\cosh t\le e^{t^2/2}$ by power series and a Gaussian integral. On $0\le u\le0.11$ bound the factor multiplying $u^2/2$ below by $1-u^2/4$ using the tangent lines of the exponential and inverse square root. Completing the square gives a minimum at least $D^2 c/(1+50c)$ for $c=(1-0.11^2/4)/2$. Above $5.1$ the effort alone suffices. On each remaining interval $[a,b]$ the checker uses $\max(D-b,a-D,0)^2/50$ and replaces the numerator power by $a^2$ and the exponential and denominator arguments by their values at $b$.

## Bounding curvature by eliminating costs

Fix $x$ in cell $I_j=[jh,(j+1)h]$. Only $P_x(x)<0.772$ needs a curvature bound, since otherwise the chord of the node bounds is already no larger than $P_x(x)$. For any $A>0$ and every $v$ in this cell,

$$P_x''(v)\le 0.772A+\sum_i c_i m_i,\qquad
c_i\ge\max_{y\in I_j} w_i''(y)-A\min_{y\in I_j}w_i(y).$$

For $z=(y+iD)^2/50$, the curvature $(2z-1)e^{-z}/25$ increases up to $z=3/2$ and decreases thereafter. The checker clamps $3/2$ to the exact range of $z$ in the cell and rounds the coefficients outward.

Starting on each side at $|i|=9$ and moving toward the center, replace any positive term $c_i m_i$ using the neighbor upper bound with $j$ there denoting the inward neighbor. Increase the inward coefficient by $c_i(1+\lambda)$ and add $c_i(1+1/\lambda)(D/5)^2$ to the constant. The checker verifies that all residual coefficients are nonpositive. Sweep from left to right. For $b=\min(-c_i,-c_{i+1})$, raise both coefficients by $b$ and subtract $0.1238b$ from the constant, justified by the neighbor lower bound. Drop all leftover nonpositive terms.

For each cell the script takes the smallest of 25 valid constants using $A\in\{0.150,0.155,0.160,0.165,0.170\}$ and $t\in\{1.8,1.9,2,2.1,2.2\}$. For $i\ne0$ the parameter is

$$\lambda=1/\max(1/20,|i|-1-t+\operatorname{sgn}(i)(j+1/2)/80).$$

Call the resulting nonnegative constant $C_j$. Its average over 80 cells is below $0.0959871$. These need only be feasible multipliers. No optimization assumption enters.

## Integration

For cell endpoints $a,b$, the function $P_x(v)-C_jv^2/2$ is concave in $v$ in the case requiring a curvature bound. Thus $P_x(x)$ lies above the chord through the two node lower bounds minus $C_j(x-a)(b-x)/2$. This inequality also holds directly in the high-cost case. Integration loses at most $C_j h^3/12$ per cell. Consequently

$$J_*\ge \frac{hM/2-0.0959871 D h^2/12}{5(2.506628274631001)}-e>0.15619918401074.$$

Run `python check.py` with standard Python 3. The checker uses rational arithmetic, Taylor polynomials of orders 64 and 65 with opposite remainder signs for $e^{-z}$, integer square-root enclosures and Machin's formula with alternating arctangent bounds for $\pi$. The node inequality and mathematical steps above are distinct from these arithmetic checks.

## Arithmetic checker

Save as `check.py` and run with assertions enabled.

```python
"""Exact rational checks for the two-sided chain curvature estimate. Python 3."""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt, factorial

D = F(203,80)
h = D/80
B = F(1238,10000)
scale = 10**18

def ceil(x):
    return -((-x.numerator)//x.denominator)

@lru_cache(None)
def exp_bounds(z):
    # Alternating Taylor polynomials of consecutive degree for exp(-z).
    assert z >= 0
    t=F(1)
    for i in range(64,0,-1):
        t=1-z*t/i
    u=t-z**65/fac65
    return F(u*scale//1,scale), F(ceil(t*scale),scale)

fac65=factorial(65)

def pair_bound():
    # Below .11 use exp(-u^2/8) / sqrt(1+u^2/4) >= 1-u^2/4.
    c = (1-F(11,100)**2/4)/2
    assert D**2*c/(1+50*c) > B
    assert (F(51,10)-D)**2/50 > B
    grid = [(i,10000) for i in range(1100,2000)] + [(i,100) for i in range(20,510)]
    for i,n in grid:
        a,b=F(i,n),F(i+1,n)
        q=1+b*b/4
        upper=F(isqrt(int(q*scale**2))+1,scale)
        assert upper**2 >= q
        val=max(D-b,a-D,0)**2/F(50)+a*a*exp_bounds(b*b/8)[0]/(2*upper)
        assert val > B

def coefficient(i,r,A):
    lo,hi=sorted([(i*D+x)**2/50 for x in (r,r+h)])
    if i==0 and r<=0<=r+h: lo=F(0)
    z=max(lo,min(hi,F(3,2)))
    f=(2*z-1)/25
    return f*exp_bounds(z)[int(f>=0)]-A*exp_bounds(hi)[0]

def curvature(j,A,t):
    c={i:coefficient(i,j*h,A) for i in range(-9,10)}
    cost=A*F(772,1000)
    for sign in (-1,1):
        for i in range(9,0,-1):
            b=max(0,c[sign*i])
            if b:
                lam=1/max(F(1,20),i-1-t+sign*(j+F(1,2))/80)
                c[sign*i]-=b
                c[sign*(i-1)]+=b*(1+lam)
                cost+=b*(1+1/lam)*(D/5)**2
    assert max(c.values())<=0
    for i in range(-9,9):
        u=min(-c[i],-c[i+1])
        c[i]+=u
        c[i+1]+=u
        cost-=B*u
    assert max(c.values())<=0
    assert cost>0
    return cost

def main():
    if not __debug__:
        raise RuntimeError('Run without optimization to enable checks.')
    pair_bound()
    C=sum(min(curvature(j,F(a,1000),F(t,10)) for a in range(150,171,5) for t in range(18,23)) for j in range(-40,40))/80
    assert C < F(959871,10**7)
    print('Mean curvature certificate < 0.0959871')
    C=F(ceil(C*10**7),10**7)
    M=F(123457059653380,10**12)-80*F(44,10**8)
    U=F('2.506628274631001')
    def arctan(n,k):
        return sum(F((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(k))
    assert U**2>2*(16*arctan(5,21)-4*arctan(239,6))
    lower=(h*M/2-C*D*h**2/12)/(5*U)-F(135,1000)/80**2
    assert lower > F('0.15619918401074')
    print('Lower certificate > 0.15619918401074')
if __name__=='__main__':
    main()
```
