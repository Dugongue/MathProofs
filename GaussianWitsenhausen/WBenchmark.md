# A rational certificate at the Gaussian benchmark

For centered normal $X$ with standard deviation 5 and independent standard normal $V$, we obtain

$$
 \inf_{f,g}\mathbb E\left[\frac{(f(X)-X)^2}{25}+
 (f(X)-g(f(X)+V))^2\right] < 0.166922310114 .
$$

We specify one admissible pair and evaluate an upper bound by rational arithmetic. [Tseng and Tang](https://people.ece.cornell.edu/atang/pub/17/CDC17.pdf) report a smaller simulation result. We make no numerical record claim. [Mergen's preprint](https://www.gokhanmergen.com/agentic-information-theory/papers/witsenhausen-certified-lower-bound.html) reports a lower bound of 0.151612 by a separate computer-assisted argument. The proof here is independent of that calculation.

## The maps

The first state $f$ is odd, zero outside $[-40,40]$, and uses seven positive branches. Scale each branch linearly to $r\in[-1,1]$. Endpoints are consecutive entries of the edges array divided by $10^7$. Evaluate the corresponding row in the Legendre basis $P_0,\ldots,P_4$ normalized by $P_j(1)=1$, dividing coefficients by $10^8$. Use either adjacent branch at endpoints. The first action is $f(x)-x$.

The second estimate is odd, zero outside $[-50,50]$. For each positive odd integer $y\le799$ and observation $(y+z)/16$, $-1\le z\le1$, evaluate the cubic with coefficients given by the array dec divided by $16Q$, $Q=10^{42}$. Clip to $[-40,40]$. Subtract this estimate from the state. The bin procedure defines all coefficients by four linear equations or a zero fallback. Only the cost of the rounded answer matters. The proof needs no assumption about conditioning of the fit.

The initial search used collocation of the encoder's stationarity equation and matching conditional costs across neighboring branches. Only the rational data below enter the proof.

## Upper integration

Let $T_M(t)=\sum_{i=0}^M(-t)^i/i!$, $M=200$. For $t\ge0$ Taylor's theorem gives $T_M(t)\ge e^{-t}$. The code checks $C>1/\sqrt{2\pi}$ by Machin's formula and alternating arctangent sums. Use $C T_M(x^2/50)/5$ for the source density. The first loss on the covered region is integrated exactly against this upper density. On each branch round the integrals of $(a/16-f)^j$ against that density to multiples of $1/Q$, $0\le j\le21$, with $a$ the nearest integer to 16 times the scaled constant Legendre coefficient. The code checks $|f|\le40$ and $|a/16-f|\le3/16$ by coefficient sums. The unrounded moments have absolute value below 2, since the upper density integrates on this region to less than 2 by $T_M(t)-e^{-t}\le32^{201}/201!$ and $C<2/5$.

For each branch and bin let $D=y-a$. Retain $|D|\le160$. The noise argument is $D/16+h$ with $h=z/16+a/16-f$ and $|h|\le1/4$. For the function $e^{-v^2/2}$ the degree 19 Taylor polynomial about $D/16$ has absolute error bounded by

$$
 (1/4)^{20}\mathbb E |V|^{20}/20!
 =1/(4^{20}2^{10}10!)<10^{-20}
$$

by differentiating the normal characteristic function. The kernel recurrence follows by differentiating this exponential. Before adding the constant $10^{-20}$ the computed polynomial equals the Taylor polynomial times a common factor between $1/\sqrt{2\pi}$ and 1. Indeed the constant coefficient is rounded upward from $C T_M(D^2/512)$ and the relative error of the exponential sum is at most $e^{50}50^{201}/201!$, with at most $e^{50}/Q$ additional rounding in the factor. Thus even if the polynomial takes negative values the correction suffices to majorize the density. This concerns the coefficients before rounding the binomial expansion.

The three accumulated polynomials approximate the integrals over $x$ of the joint density times $1,16f,(16f)^2$ at the fixed observation. Multiplying moment $j$ by $16f$ uses $a$ times that moment minus 16 times the next. The quadratic loss is integrated in $z$ before division by $16^3$ for the Jacobian and squared scaling. Clipping can only decrease it. The integer $L$ clears the integration denominators since the maximum degrees in the branch and bin variables are 484 and 25.

## Error allowance

* The source moments and expanded kernel coefficients have rounding errors at most $1/Q$. Each unrounded expanded coefficient has absolute value below $10^8$ by the checked sum of 100 and $2^{19}$. Each product of a coefficient and a moment changes by at most $2\cdot10^8/Q$. The squared residual in scaled units contributes a sum of absolute multipliers at most $(640+16+16000)^2$, using the checked decoder coefficient bound. Sum over 14 branches, 210 terms per kernel, 800 bins and integration length 2. Even without dividing by $16^3$ this costs less than $10^{-18}$.
* For covered inputs every omitted branch and bin, including outside the observation grid, requires $|V|>9$. With clipping the total omitted loss there is at most $6400\cdot 2\phi(9)/9<10^{-14}$, where $\phi$ denotes the standard normal density.
* Outside the source grid $f=0$. The two losses together contribute at most $2(8+1/8)\phi(8)+1600\cdot2\phi(8)/8<3\cdot10^{-12}$ by integration by parts. The code gives lower exponential sums for both tail checks.

The replay adds $12\cdot10^{-12}$ for all errors. The final comparison is rational. Diagnostic floating-point printouts of the upper integrals before the allowance are approximately 0.13483541076157 and 0.03208689933986.

## Replay

Use Python 3.11 or later with assertions enabled. The final integer is 166922310114, the upward rounding of the padded rational total in units of $10^{-12}$.

~~~python
"""Rational upper certificate. Run with Python 3.11 or newer, assertions on."""
from math import comb, factorial, lcm
from fractions import Fraction as F
from functools import lru_cache

Q = 10**42
C = F(39894228040143267793994605994,10**29)
M = 200
N = 19
L = lcm(*range(1, 2*M+150))
edges = [0,32946246,99636103,168723171,241688412,319720151,370000000,400000000]
rows = [
 [5850005,5848339,-2080,-412,2],
 [656806624,11701177,53132,-2945,-81],
 [1331217637,11771286,99687,-2284,-129],
 [2038703116,12005414,142475,-1983,-174],
 [2791859569,12424115,188925,-2084,-251],
 [3595235249,7596259,89014,-269,-48],
 [3600000000,0,0,0,0]]
def mul(v,w):
    out=[0]*(len(v)+len(w)-1)
    for i,a in enumerate(v):
        for j,b in enumerate(w):
            out[i+j]+=a*b
    return out

def source(lo,hi,row):
    d=2*10**7
    x=[hi+lo,hi-lo]
    den=50*d*d
    # Integer polynomial for M! den^M times the even exponential sum
    h=[1]
    term=1
    neg=[-i for i in mul(x,x)]
    for i in range(M,0,-1):
        h=mul(h,neg)
        term*=i*den
        h[0]+=term
    scale=C*(hi-lo)/(5*d*L*term)
    integrals=[sum(h[j]*(2*L//(j+i+1)) for j in range(i%2,len(h),2))
               for i in range(4*(N+2)+1)]
    def avg(p):
        return scale*sum(a*b for a,b in zip(p,integrals))
    a,b,c,e,g=row
    f=[8*a-4*c+3*g,8*b-12*e,12*c-30*g,20*e,35*g]
    H=8*10**8
    center=round(F(16*a,10**8))
    diff=[-v for v in f]
    diff[0]+=center*(H//16)
    assert sum(map(abs,f))<=40*H and sum(map(abs,diff))*16<=3*H
    moment=[]
    p=[1]
    for j in range(N+3):
        moment.append(round(Q*avg(p)/H**j))
        p=mul(p,diff)
    err=f.copy()
    for i in range(2):
        err[i]-=x[i]*(H//d)
    return center,moment,avg(mul(err,err))/(25*H**2)

@lru_cache(None)
def kernel(D):
    # exp(-D^2/512), upper bound rounded upwards
    h=term=1
    for i in range(M,0,-1):
        term*=512*i
        h=term-D*D*h
    base=F(-((-Q*C*h)//term),Q)
    assert 0<base<1
    c=[base,-F(D,16)*base]
    for j in range(2,N+1):
        c.append((-F(D,16)*c[-1]-c[-2])/j)
    c[0]+=F(1,10**20)
    assert sum(map(abs,c))<=100
    return [[round(Q*c[j]*comb(j,r)/16**(j-r)) for r in range(j+1)]
            for j in range(N+1)]

def solve(A):
    for i in range(4):
        pivot=A[i][i]
        assert pivot>0
        A[i]=[F(t,pivot) for t in A[i]]
        for j in range(4):
            if i!=j:
                A[j]=[a-A[j][i]*b for a,b in zip(A[j],A[i])]
    return [round(Q*r[-1]) for r in A]

def bin_loss(y,branches):
    polys=[[0]*(N+1) for _ in range(3)]
    for a,mu in branches:
        if abs(y-a)>160:
            continue
        # 16 f = a - 16 (a/16-f)
        for j,co in enumerate(kernel(y-a)):
            for r,v in enumerate(co):
                t=v*mu[r]
                u=a*t-16*v*mu[r+1]
                polys[0][j-r]+=t
                polys[1][j-r]+=u
                polys[2][j-r]+=a*u-16*v*(a*mu[r+1]-16*mu[r+2])
    def integ(k,i):
        return sum(polys[k][j]*(2*L//(j+i+1)) for j in range(i%2,N+1,2))
    mat=[[integ(0,i+j) for j in range(4)]+[integ(1,i)] for i in range(4)]
    if mat[0][0]<=10**(84-22)*L:
        dec=[0]*4
    else:
        dec=solve([r[:] for r in mat])
    assert sum(map(abs,dec))<=16000*Q
    return (integ(2,0)*Q**2+sum(dec[i]*(sum(dec[j]*mat[i][j] for j in range(4))
            -2*Q*mat[i][4]) for i in range(4)))

def check():
    assert __debug__
    def atan_sum(n):
        return sum(F((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(31))
    pi_lo=16*(atan_sum(5)-F(1,63*5**63))-4*atan_sum(239)
    assert 2*pi_lo*C*C>1 and C<F(2,5)
    assert F(1,4**20*2**10*factorial(10))<F(1,10**20)
    assert sum(F(32**i,factorial(i)) for i in range(100))>7*10**13
    assert sum(F(81**i,2**i*factorial(i)) for i in range(120))>3*10**17
    first=0
    branches=[]
    for i,row in enumerate(rows):
        a,mu,r=source(edges[i],edges[i+1],row)
        first+=2*r
        branches.extend([(a,mu),(-a,[v*(-1)**j for j,v in enumerate(mu)])])
    second=2*sum(bin_loss(y,branches) for y in range(1,801,2))
    second=F(second,16**3*L*Q**4)
    total=first+second+F(12,10**12)
    print(float(first),float(second),float(total))
    print(-((-total*10**12)//1))
    assert total<F(166922310114,10**12)
if __name__=='__main__':
    check()
~~~
