# Long wavelengths required by large stationary oscillations

Use [Periodic intensity](PeriodicIntensity.md) with $v-\alpha u$ constant, $\alpha=4C_{\rm LO}/3$, $f=u^3$, $\langle f\rangle=1$ and $U=-e_{\rm UEG}$. No common period of the point configurations is required. Frequencies are in cycles per length. Write

$$
m=\langle u\rangle,\qquad d=1-m,\qquad V=\langle u^2\rangle-m^2,\qquad
L=\sum_{0<|q|<1/5}|u_q|^2.
$$

**Theorem.** A nonconstant stationary periodic profile satisfies

$$
\boxed{ L>\max\{V-.294,\ V-.389d-.059\}. } \tag{1}
$$

In particular $d\ge .13$ requires $L>.005$. This places a lower bound on the total contribution from wavelengths longer than five mean particle spacings, even when distributed among many modes. The estimate complements [Low modes](LowModes.md) and the [weak first shell exclusion](FirstShellExclusion.md). It does not exclude profiles with substantial long wavelength variation.

The proof uses positive ball smearing of the particle energy and the nonnegative spatial correlation of $u$ and $u^3$ on a sphere of a different radius.

## Ball smearing

For $R>0$ let $\sigma$ be uniform probability on the radius $R$ ball. Define

$$
b(z)=3(\sin z-z\cos z)/z^3,\quad b(0)=1,\qquad
B(R)=\frac{3}{5R}+\frac{2\pi R^2}{5}.
$$

We claim

$$
\sum_{q\ne0}|q|^2 b(2\pi R|q|)^2 |u_q|^2
\le \frac{2(B(R)-U)}{\pi\alpha^2}. \tag{2}
$$

Indeed use the fixed-count approximations of [Periodic intensity](PeriodicIntensity.md), whose negative point energies per volume tend to $J=U$, whose densities converge to the repeated $f$ in essential supremum, and whose mean densities tend to one. On any one of these tori let $G$ be its mean-zero periodic kernel, $W(x)=1/|x|$ the free-space kernel, and $K=W-W*\sigma*\sigma$. By Newton's theorem $K$ is nonnegative and zero outside radius $2R$. Its integral is $4\pi R^2/5$, by the expansion $b(z)=1-z^2/10+O(z^4)$ at zero in the Fourier multiplier $(1-b(2\pi R|q|)^2)/(\pi|q|^2)$. The regular part at zero of $K$ is $-6/(5R)$ by the uniform ball potential.

The periodic kernel is the sum of $G*\sigma*\sigma$ and the periodization of $K$ minus its mean. In the point energy keep the full smeared term, including its diagonal. For the periodized $K$ discard all nonnegative terms, retaining only the central regular part for each point and the constant subtraction. Thus the point energy per volume on a torus of volume $A$, with $N$ points and $r=N/A$, is at least

$$
\sum_{q\ne0}\frac{b(2\pi R|q|)^2}{2\pi |q|^2}
\left|A^{-1}\sum_i e^{-2\pi\mathrm i q\cdot X_i}\right|^2
-\frac{3r}{5R}-\frac{2\pi r^2 R^2}{5}.
$$

Take expectations, retain the frequencies in the original reciprocal lattice, use Jensen and pass to the limit by Fatou. Now $f_q=\pi\alpha |q|^2u_q$ off zero by stationarity. This gives (2).

## A correlation bound

Write $j(z)=\sin(z)/z$, with $j(0)=1$. Since $u,f$ are nonnegative, averaging $\langle u(x)f(x+y)\rangle_x$ over displacements $y$ of length $r$ gives

$$
0\le m+\pi\alpha\sum_{q\ne0}|q|^2 |u_q|^2 j(2\pi r |q|). \tag{3}
$$

Take $R=.61$ and $r=.63$. For every $x>0$ put $b_x=b(2\pi Rx)$, $j_x=j(2\pi r x)$. We use

$$
\begin{aligned}
1 &\le 1_{x<.2}+x^2(.78+30 b_x^2),\\
1 &\le 1_{x<.2}+x^2(.471+30 b_x^2-1.4 j_x).
\end{aligned} \tag{4}
$$

For $x<.2$ these follow from $b_x\ge1-(2\pi Rx)^2/10$ by the cosine bound. For $x\ge2$, use $1/x^2+1.4/(2\pi r x)<.471$. An integer check for the intermediate interval is below.

By [Periodic intensity](PeriodicIntensity.md) and the moment computation of [Low modes](LowModes.md), $E=\sum|q|^2|u_q|^2\le .498d$. Since $C_{\rm LO}\ge U>1.44$,

$$
30\cdot\frac{2(B(.61)-U)}{\pi\alpha^2}<.059,
\qquad 1.4/(\pi\alpha)<.233.
$$

Multiply each inequality of (4) by $|u_q|^2$ at $x=|q|$ and sum over all nonzero modes. Equations (2) and (3) imply

$$
V<L+.389d+.059,\qquad
V<L+.235d+.059+.233m\le L+.294 .
$$

This proves (1). To see the consequence, $V\ge1/(3-2m)-m^2$ by the moment bound $\langle u^4\rangle\le3-2m$ and Cauchy–Schwarz. On $[0,.38]$ this concave lower bound exceeds $.30$ by its endpoint values. On $[.38,.4]$ the lower bound $V>d(1-5d/6)$ from [Low modes](LowModes.md) exceeds $.299$ by concavity. For $.4\le m\le.87$, one has $d(.611-5d/6)>.064$ by the same endpoint check on $[.13,.6]$. In all three intervals (1) gives $L>.005$.

## Integer check of (4)

Divide $[.2,2]$ into intervals $[n/10^4,(n+1)/10^4]$. Bound $x^{-2}$ at the left endpoint. In the other terms use the midpoint. The representations $j(z)=\int_0^1\cos(tz)dt$ and $b(z)=3\int_0^1 t^2 j(tz)dt$ give $|d j_x/dx|\le\pi r$ and $|d b_x/dx|\le 3\pi R/4$. Hence the midpoint error for $-30 b_x^2$ with or without $1.4j_x$ is less than $.0045$.

The code uses the sinc series through degree 62 with $z<8$, multiplying its terms by $3/(2j+3)$ for the ball series. The omitted tail is bounded by $8^{64}/65!$. Rounding the argument changes either value by less than $10/S$. At each recurrence step the error in the scaled terms is amplified by at most $64/((2j+2)(2j+3))$ before a rounding error below one. Products of consecutive amplification factors are at most $e^8$, by bounding with the corresponding factorial denominators. Thus accumulated rounding errors in either scaled sum are below $10^7$ units. Including the final operations, an allowance of $.0001$ more than covers all arithmetic errors. The two bounds checked below therefore suffice.

```python
S = 10**20
pi = 314159265358979323846

def values(n, radius):
    x = (2*n+1)*radius*2*pi//2000000
    term = S
    p = q = 0
    for j in range(32):
        p += term
        q += 3*term//(2*j+3)
        term = -term*x*x//(S*S*(2*j+2)*(2*j+3))
    return p, q

for n in range(2000, 20000):
    p = values(n, 63)[0]
    q = values(n, 61)[1]
    val = S*10000**2//n**2 - 30*q*q//S
    assert 1000*val < 769*S
    assert 1000*(val+7*p//5) < 466*S
```
