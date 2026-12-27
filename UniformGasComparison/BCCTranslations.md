# Nonuniform global translations of a periodic BCC crystal

This informal proof concerns one periodic family. It leaves open both optimality among crystal structures and the general Lieb–Oxford comparison.

Let $a=2^{1/3}$ and $\Lambda=a(\mathbb Z^3\cup(\mathbb Z^3+\mathbf1/2))$. On the volume-one torus $\mathbb R^3/\Lambda$ let $G$ have mean zero and satisfy $-\Delta G=4\pi(\delta_0-1)$. Put $D(f)=\int f(G*f)/2$ and $C_*=-\lim_{x\to0}(G(x)-1/|x|)/2$. For every probability density $f\in L^{4/3}$ we prove

$$
D(f)\le 1.44\left(\int f^{4/3}-1\right),\qquad C_*>1.44.
$$

Including the regular self-energy, one translated lattice point per primitive cell has periodic energy $-C_*$ regardless of translation. A random global translation with density $f$ thus gives normalized gain $(C_*+D(f))/\int f^{4/3}$. By strict Jensen this is smaller than $C_*$ unless $f=1$ almost everywhere. See [Lewin, Lieb and Seiringer](https://arxiv.org/pdf/1905.09138) for periodic energy and the uniform gas.

## A localized kernel

Set $R=.545$, so $2R<a\sqrt3/2$. Periodize

$$
K_0(r)=\left(1/r-3/(4R)+r^2/(16R^3)\right)1_{r<2R}
$$

to obtain $K$. Its mean is $M=8\pi R^2/5$. Its Laplacian before periodization is $4\pi$ times the difference of the uniform probability on the radius $2R$ ball and the point mass at zero. Thus for dual frequencies $q=n/a$, where $n\in\mathbb Z^3$ has even coordinate sum, the nonconstant Fourier coefficients of $G-K$ are

$$
\frac{3(\sin z-z\cos z)}{\pi |q|^2 z^3},\qquad z=4\pi R|q|.
$$

Here are details for $\|G\|_2^2<1.63$ and $\|G-K+M\|_\infty<.16$.

* Sum $2.52/(\pi^2 |n|^4)$ over the above indices with $0<|n|<38$. This upper bound on the partial squared norm is below $1.576$. For a rational check loop over triples in $[-37,37]^3$ with even sum, accumulate $1/j^2$ for $0<j=n\cdot n<1444$, and multiply by $2.52/3.14159^2$.
* The dual Voronoi cells have volume one and radius at most one. Round in integer coordinates and correct parity in the coordinate with largest absolute residual $t\le1/2$ if necessary. The squared distance before division by $a^2$ is at most $(1-t)^2+2t^2\le1$. For the tail $|q|>30$, integrate $1/(\pi^2|x|^4)$ on these cells with factor $(31/30)^4$. The bound is $(31/30)^4\,4/(29\pi)<.051$.
* Shells $|n|^2=2,4,6$ have multiplicities $12,6,24$ and contribute more than $1.03$ to the squared norm. Their absolute contributions to the Fourier sum of $G-K+M$ are below $.006,.001,.024$ respectively. Enclose $z$ in $[7.68737,7.68738]$, $[10.87158,10.87160]$, $[13.31492,13.31493]$ respectively. Taylor expansion at zero through degree 80 at each midpoint with error $14^{81}/81!$, then adding the half-width for each trigonometric function, gives $|\sin z-z\cos z|<.290,.354,9.076$ respectively.
* On the rest $|\sin z-z\cos z|\le\sqrt{1+z^2}\le1.01z$. The absolute sum is at most $.600\cdot3\cdot1.01/(16\pi R^2)<.123$. This proves both claims.

Consequently $G\le K-1.33$ and $G(x)\ge 1/|x|-3.1$ for $|x|<1/7$. For nonnegative $k$ of mass $m$,

$$
D(k)\le1.152m^{2/3}\int k^{4/3}-.665m^2. \tag{1}
$$

Indeed $rK_0(r)$ is the fraction of overlap of two radius $R$ balls at separation $r$. Integrate the Euclidean Hartree energy of the periodic lift restricted to such a ball over centers in one cell and divide by the ball volume. Unfolding gives exactly the energy with kernel $K$. Each ball projects injectively and contains mass at most $m$. [Lieb's sharp Hardy–Littlewood–Sobolev inequality](https://annals.math.princeton.edu/1983/119-2/p05) and interpolation between $L^1$ and $L^{4/3}$ give the coefficient $2^{7/3}/(3\pi^{1/3})<1.152$ on each ball. Averaging proves (1).

## Truncation and scalar comparison

Put $p=4/3$, $h=\min(f,5)$, $k=f-h$, $u=\int h=1-m$ and $x=\|h-u\|_2\le\sqrt{u(5-u)}$. The first nonzero frequency gives $D(h)\le a^2 x^2/(4\pi)\le.127x^2$. With $\psi=(1/r-7)_+$ in the injective ball,

$$
\int\psi=2\pi/147,\quad \int\psi^2=4\pi/21,\quad
\int G\psi\ge(1.5-3.1/14)4\pi/21 .
$$

Thus $\|G-1.28\psi\|_2<.81$. Using the centered $h-u$ in the convolution and $h-u\le5-u$ gives $\int h(G*k)\le m(.81x+.055(5-u))$.

The decreasing second derivative of $t^p$ gives by Taylor's integral formula

$$
\int h^p\ge u^p+Q(u)x^2,\qquad
Q(u)=\frac{5^p-u^p-pu^{1/3}(5-u)}{(5-u)^2}.
$$

The same formula shows $Q$ decreases with $u$. For $m=0$ the result follows from $1.44Q(1)>.127$. Otherwise put $g(m)=(1-u^p)/m$ with $g(0)=p$. This secant slope decreases with $m$. We claim

$$
\int(f^p-h^p-.8m^{2/3}k^p)
\ge m(5/u)^{1/3}\min\{p(1-.8m),g(m)-.8m\}. \tag{2}
$$

Take $c(t)=(1+t)^p-1-.8m^{2/3}t^p$ and $T=m/u$. Its second derivative changes from negative to positive at $t/(1+t)=.8^{3/2}m<m$. Hence $c(t)-c'(T)t$ has minimum at zero or $T$ on the nonnegative axis. Apply this bound to $t=k/5$ on its support, whose measure is at most $u/5$ since $h=5$ there. Multiply by $5^p$ and integrate. Using the smaller of the two intercepts gives (2).

Since $1.44\cdot.8=1.152$, the high powers of $k$ cancel in (1) and (2). For each $i=0,\ldots,998$ set

$$
a_0=i/1000,\quad b=(i+1)/1000,\quad U=1-a_0,\quad V=1-b,
\quad A=1.44Q(U)-.127,\quad X=\min\{\sqrt{U(5-U)},.81b/(2A)\}.
$$

For $m\in[a_0,b]$ positive, monotonicity and minimizing $Ax^2/b-.81x$ on the allowed interval give the following lower bound for $(1.44(\int f^p-1)-D(f))/m$.

$$
1.44[-g(a_0)+(5/U)^{1/3}\min\{p(1-.8b),g(b)-.8b\}]
+.665a_0-.055(5-V)+AX^2/b-.81X .
$$

The minimum lower bound exceeds $.021$. The following rational check rounds each root outward. The upper square root enlarges the minimization interval. For $m\ge.999$ the minimum in (2) is at least $.2$, $(5/u)^{1/3}>17$, $g(m)\le4/3$ and $x<.071$, giving positive slack directly.

```python
from fractions import Fraction as F
def root(x,k):
    lo,hi=0,100*10**9
    while hi-lo>1:
        m=(lo+hi)//2
        if m**k*x.denominator<=10**(9*k)*x.numerator:lo=m
        else:hi=m
    return F(lo,10**9)
eps=F(1,10**9)
def g(a,top):
    if not a:return F(4,3)
    return (1-(1-a)*(root(1-a,3)+(0 if top else eps)))/a
def check(i):
    a,b=F(i,1000),F(i+1,1000)
    U,V=1-a,1-b
    A=F('1.44')*(5*root(F(5),3)-(U+F(4,3)*(5-U))*(root(U,3)+eps))/(5-U)**2-F('.127')
    assert A>0
    X=min(root(U*(5-U),2)+eps,F('.81')*b/(2*A))
    return F('1.44')*(-g(a,True)+root(5/U,3)*min(F(4,3)*(1-F('.8')*b),g(b,False)-F('.8')*b))+F('.665')*a-F('.055')*(5-V)+A*X**2/b-F('.81')*X
v,i=min((check(i),i) for i in range(999))
print(float(v),i)
assert v>F('.021')
```

## Regular part at the origin

Split the mean-zero heat kernel integral $4\pi\int_0^\infty(p_t-1)\,dt$ at $t=1/16$. Using the Gaussian image sum below the split and Fourier modes above gives

$$
2C_*=\frac4{\sqrt\pi}+\frac\pi4-
\sum_{v\in\Lambda\setminus\{0\}}\frac{\operatorname{erfc}(2|v|)}{|v|}
-\sum_{q\ne0}\frac{e^{-\pi^2|q|^2/4}}{\pi|q|^2}.
$$

The leading terms sum to more than $3.042$. Bound the direct summand by $e^{-4r^2}/(2\sqrt\pi r^2)$ by Gaussian tail integration. The first two shells at $a\sqrt3/2,a$ with counts $8,6$ contribute less than $.0163,.0019$. The first three dual shells listed above contribute less than $.1355,.0016,.0002$. Each remaining tail is below $.0001$. Start at $r=1.78$ and $2.24$ respectively and use annuli of width $.25$. Multiply the respective summand bound at the inner radius by $(1+2(r+.25)/1.09)^3$ by disjoint ball packing in either lattice. The first bounds are below $.000030$ and $.000047$ and successive ratios are below $.1$. These exponential bounds can be checked with $e^t\ge\sum_{j=0}^{60}t^j/j!$ for positive $t$. Thus $2C_*>2.88$.
