# A narrower observation grid from posterior quantiles

For independent $X\sim N(0,25)$ and $V\sim N(0,1)$ write $T=f(X)$.
A computer-assisted upper bound for the minimum of
$E[(X-T)^2/25+(T-g(T+V))^2]$ is

$$
J_* < 0.166922310095540647682618268095949385256673596196106783.
$$

This is a feasible-policy bound using Arb ball arithmetic and the analytic
estimates below. It establishes no matching lower bound, optimality of the
sender, uniqueness or formal Lean verification.

## Input and reproduction

The endpoint integers and Legendre coefficients come from the 19-panel
sender of Quartz, Shevchenko, De Sterck and Liu, [companion numerical
data](https://raw.githubusercontent.com/UnicornMayo/witsenhausen-counterexample/0f0d8103cbfe31fa2babbee5d7fe004338ef4ee3/verification/current/checks/Upper.py)
to [arXiv 2612.29310](https://arxiv.org/abs/2612.29310). Save that file
as Upper.py **outside the script directory**. With Python and
python-flint 0.9.0, run

    python -X utf8 upper.py path/to/Upper.py

The checker validates the LF-normalized input SHA-256 and reads just
the literal arrays Q and C. It does not execute the data file. The
policies share the inner table. We replace the exterior by zero and
use a posterior conditioned on the inner event. We use the same general
Gauss quadrature and blocked exponential-sum ideas as the data authors.
The change is to bound the analytic strip for the discrete law via local
posterior quantiles. The resulting mesh uses 120 subdivisions per unit
and 50 source nodes per panel, versus 800 and 80 in the linked checker.

## The policy and its cost

Divide both arrays by $10^{42}$. Put $b=Q_9$ in these units and restrict
to $|X|\le b$ without renormalizing the source. On $[-Q_0,Q_0]$ and then
$[Q_{i-1},Q_i]$, $1\le i\le9$, use the corresponding row as coefficients
of the Legendre polynomials in the increasing affine coordinate on
$[-1,1]$. Reflect oddly. Ties at endpoints have measure zero.
Use $T=0$ outside. All states have modulus below 77.

For the restricted distribution let $m_j(y)$ be the integral of
$T^j\phi(y-T)$, where $\phi$ is the standard normal density.
Use $g=m_1/m_0$ everywhere. This function is continuous, bounded by
77, and admissible. Expanding the square, the inner cost is
$B-\int F(y)\,dy$ where $B$ integrates $(X-T)^2/25+T^2$ over the
restricted source and $F=m_1^2/m_0$. Outside, the unconditional charge
is at most $2\phi(h)[h+(1+77^2)/h]$ for $h=81/5<b/5$, by integration
by parts and the normal tail bound.

## Transfer from source quadrature

Use the positive 50-node Gauss-Legendre rule separately on all 19 panels.
Tildes below denote this finite measure. The gain is the maximum over
$|a|\le77$ of the integral of $(2aT-a^2)\phi(y-T)$ for either measure.
Consequently a uniform error bound at every fixed $a$ transfers to the
maxima without dividing by a small density.

On the Bernstein ellipse of parameter 5, the rescaled argument has
modulus at most 2.6 and imaginary part at most 2.4. Each Legendre
polynomial of order $j$ is bounded by $5^j$. Indeed the generating
function at $z=(w+w^{-1})/2$ factors as
$(1-wt)^{-1/2}(1-t/w)^{-1/2}$. The coefficients of each resulting
Laurent polynomial are nonnegative and sum to one.
The coefficient checks therefore give $|T|<77$ and $|\Im T|<1$.
The half-length is below 6, so $|X|<98$, $|\Im X|\le14.4$, and
the source density times Jacobian has modulus below 31. For real $y$,
$|\phi(y-T)|<1$. Both integrands including the source weight have
modulus below $10^6$ there.

The degree 99 Chebyshev truncation error is bounded by
$2\cdot10^6\sum_{j\ge100}5^{-j}$ by the Laurent coefficient bound.
Integration and quadrature each have mass two and agree through degree
99. Thus a per-panel allowance of $10^7/5^{100}$ suffices. For $B$ and
the gain on $[-96,96]$ combined the allowance is $19(1+192)10^7/5^{100}$.
To bound the true cost from above we can discard its positive gain
outside this interval. The extra gain of the discrete law there is at
most $4\cdot77^2\phi(19)/19$, since its mass is below two.

## Posterior concentration and aliasing

Under the discrete law with atoms $(t,p)$, the posterior weights at
real $u$ are proportional to $p\exp(-t^2/2+ut)$. Increasing $u$ moves
the posterior rightward in stochastic order. Indeed the derivative of
an upper tail is the covariance of $t$ and its upper-tail indicator,
nonnegative by taking two independent copies and multiplying differences.

For each integer $j=0,\ldots,96$ the script finds endpoints $l_j,r_j$
such that the posterior mass strictly below $l_j$ and strictly above
$r_j$ are each at most $1/50$. On $[j,j+1]$ at least $48/50$ therefore
lies in $[l_j,r_{j+1}]$. Beyond 96 take $[l_{96},\max t]$, and use
reflection on the negative half-line. Every such interval has certified
width less than 12. The floating-point sort is checked by strict ball
comparisons. The printed approximate diameter is diagnostic only.

At $u+iv$, $|v|\le1/5$, removing the factor $\exp(v^2/2-iuv)$ from
the mixed density leaves phases $\exp(ivt)$. Rotate by the negative
phase of the midpoint of the relevant interval. The resulting normalized
real part exceeds $(48/50)\cos(6/5)-2/50>1/6$. Hence the denominator
never vanishes there and
$|\widetilde F(u+iv)|\le6\cdot77^2\exp(v^2/2)\widetilde m_0(u)$.
This bound has Gaussian decay and integral below $12\cdot77^2\exp(1/50)$.
Shifting the Fourier integral to either strip boundary and summing the
nonzero Fourier modes of the periodization bounds infinite trapezoid
error at step $1/120$ by

$$
\frac{24\cdot77^2\exp(1/50)}{\exp(48\pi)-1}.
$$

The omitted lattice terms at $|u|>96$ are nonnegative gains. Symmetry
gives zero gain at the origin. At positive nodes $u=j/120$ the code
splits $j=120i+k+1$ and evaluates both exponential sums by matrix
multiplication. Each atom contributes $p\exp(-t^2/2+ut)$ and $t$ times
that quantity, with the common factor $\phi(u)$ restored after division.
All divisions are checked for positive denominators.

## Numerical check

The quadrature price before allowances is in
$0.166922310095540647682618268095949385256673596196106782325881618674
\pm10^{-65}$. The four allowances sum to less than
$3.135\cdot10^{-55}$. The final strict comparison in the checker
uses 248-bit Arb arithmetic. Replacing the exterior by zero is the
dominant error allowance at this precision.

## Arithmetic checker

Save as `upper.py` and run with assertions enabled.

```python
"""Pass the pinned Upper.py as first argument. Requires python-flint 0.9.0."""
import ast,hashlib,sys
from pathlib import Path
from flint import arb as R, arb_mat, ctx
if not __debug__: raise RuntimeError("Enable assertions")
raw=Path(sys.argv[1]).read_bytes().replace(b'\r\n',b'\n')
assert hashlib.sha256(raw).hexdigest()=='01ffe8da3f0f2e251cc02a6abaa0d16ab1d2faee7701e755690cdfbcc320c848'
inputs={s.targets[0].id:ast.literal_eval(s.value) for s in ast.parse(raw).body
        if isinstance(s,ast.Assign) and s.targets[0].id in ('Q','C')}
q,rows=inputs['Q'],inputs['C']
ctx.prec=248
N,G,H=50,120,96
scale=10**42
K=(2*R.pi()).rsqrt()
def density(x): return K*(-x*x/2).exp()
assert len(rows)==len(q)==10 and all(v==0 for v in rows[0][::2])
assert 81*scale<q[-1]<82*scale
rule=[R.legendre_p_root(N,i,weight=True) for i in range(N)]
atoms=[]
base=R(0)
for i,co in enumerate(rows):
    assert abs(co[0])<76*scale
    assert sum(abs(c)*5**j for j,c in enumerate(co) if j)<scale
    a,b=(-q[0] if i==0 else q[i-1]),q[i]
    assert 0<b-a<12*scale
    for z,w in rule:
        assert w>0 and -1<z<1
        x=(a+b+(b-a)*z)/(2*scale)
        t=sum(c*z.legendre_p(j) for j,c in enumerate(co))/scale
        p=w*(b-a)/(10*scale)*density(x/5)
        assert abs(t)<77 and p>0
        base+=(1 if not i else 2)*p*(t*t+(x-t)**2/25)
        atoms.append((t,p))
        if i: atoms.append((-t,p))
assert sum(p for t,p in atoms)<2
A=sorted(atoms,key=lambda pair:float(pair[0]))
assert all(t<u for (t,p),(u,r) in zip(A,A[1:]))
def bracket(y):
    masses=[p*density(y-t) for t,p in A]
    threshold=sum(masses)/50
    def endpoint(ordered):
        total=R(0)
        for (t,p),weight in ordered:
            if not total+weight < threshold: return t
            total+=weight
        raise ValueError("empty")
    return endpoint(zip(A,masses)),endpoint(zip(reversed(A),reversed(masses)))
limits=[bracket(j) for j in range(H+1)]
diameters=[v-u for (u,_),(_,v) in zip(limits,limits[1:])]
diameters.append(A[-1][0]-limits[-1][0])
print('tilt diameters up to',max(float(z) for z in diameters),flush=True)
assert all(z<12 for z in diameters)
strip=R(1)/5
assert R(48)/50*(6*strip).cos()-R(2)/50>R(1)/6
B=120
L=H*G//B
assert B*L==H*G
def geom(a,r,n):
    result=[a]
    for _ in range(n-1): result.append(result[-1]*r)
    return result
F=arb_mat([geom(p*(-t*t/2+t/G).exp(),(t/G).exp(),B) for t,p in atoms])
def mixed(deg):
    return arb_mat([geom(t**deg,(t*B/G).exp(),L) for t,p in atoms]).transpose()*F
P,M=mixed(0),mixed(1)
gain=R(0)
for j in range(H*G):
    u=divmod(j,B)
    assert P[u]>0
    gain+=density(R(j+1)/G)*M[u]**2/P[u]
price=base-2*gain/G
print('price',price,flush=True)
alias=2*12*77**2*(strip**2/2).exp()/((2*R.pi()*strip*G).exp()-1)
nodes=19*(1+2*H)*10**6*10/R(5)**(2*N)
h=R(81)/5
outside=2*density(h)*(h+(1+77**2)/h)
print('alias',alias,'source',nodes,'tails',outside)
tailgain=4*77**2*density(R(19))/19
upper=price+alias+nodes+outside+tailgain
assert 6*K/5*(R('14.4')**2/50).exp()<31
assert K*(R(1)/2).exp()<1
assert 31*(77**2+35**2)<10**6
assert 31*3*77**2<10**6
assert upper<R('0.166922310095540647682618268095949385256673596196106783')
print('tailgain',tailgain)
print('upper',upper)
```
