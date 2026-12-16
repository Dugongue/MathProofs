# A Chebyshev weight on pair distances

This supplement strengthens the two-root polynomial test for trifferent codes. We use the notation and the weighted projection proof in that argument, following [Girardi, Della Fiore, Lami and Dalai](https://arxiv.org/pdf/2612.20309v1) and [the Davis project](https://itsdavis.com/solved-conjectures/results/trifference/moment/). The additional ingredient is a polynomial in the exponential of the distance. Expanding it inside the sum of squares requires signed estimates at two different tilts simultaneously.

**Theorem.** For every positive integer $n$,

$$
T(n)\le6000000(3/2)^n\exp(-3.25\cdot10^{-6} n).
$$

For $n\ge64000000$ this gives $T(n)\le(3/2)^n\exp(-3\cdot10^{-6} n)$. This remains weaker than the saving announced without proof in footnote 1 of the cited preprint. It leaves the exact growth rate open.

## The distance weight

Let $N=10^6$, $n=Nk$, $x=d/n-1/2$, and $C_0=1/(1-(66/500)^2)$. Write $T_j^{\rm Ch}$ for the Chebyshev polynomial of the first kind to distinguish it from the code size. Replace the tilt multiplying $2^{-d}$ in the original polynomial by

$$
W(x)=e^{-5.85 k}\left(1+T_{22k}^{\rm Ch}(2 C_0 e^{3x}-1)\right).
$$

Write $P,D,F=P-D$ for the resulting polynomial, its diagonal and the remaining terms. As before $P,D$ have nonnegative coefficients and $F(1)=0$.

Call $x$ central if $C_0e^{3x}\ge1$. On the central interval put $\Omega(x)=22\,\operatorname{arcosh}(2C_0e^{3x}-1)$. The function is concave there since

$$
\Omega'(x)=66(1-C_0^{-1}e^{-3x})^{-1/2}.
$$

In particular $\Omega'(0)=500$ and $\Omega(0)<5.85$. At the two endpoints of $[-0.005,0.0016]$ one has $\Omega(x)>5.50+675x$, so the same lower bound holds throughout that interval. The cosine and hyperbolic cosine descriptions of the Chebyshev polynomial now give

$$
\begin{aligned}
0\le W(x)&\le 2e^{-5.85 k} &&\text{outside the central interval},\\
0\le W(x)&\le 2e^{500kx} &&\text{on the central interval},\\
W(x)&\ge\tfrac12 e^{k(675x-0.35)} &&(-0.005\le x\le0.0016).
\end{aligned}
$$

Let $S(t)=M^{-1}\sum_{y\ne z}2^{-d(y,z)} e^{ktx}$, with $x$ evaluated at the pair in the sum. The distance estimates of the original argument give

$$
\mu\le S(675)+e^{-337.5 k},\qquad
S(0)\le1,\qquad S(6400)\le2 e^{5.12 k}.
$$

The first and third follow by using distance parameters $e^{675/N}/2$ and $e^{6400/N}/2$, respectively, and $\log\cosh u\le u^2/2$. Split $S(675)$ at the endpoints above. The lower tail costs at most $e^{-3.375k}S(0)$ and the upper tail costs at most $e^{-(6400-675)0.0016k}S(6400)$. Jensen's inequality for $P(0)$ controls the middle. We obtain

$$
\mu\le e^{-337.5k}+e^{-3.375k}+2e^{-4.04k}
+2e^{0.35k}\sqrt{P(0)} .
$$

## Two tilts in the signed estimate

Expand $W(x)=\sum_{i=0}^{22k}\gamma_i e^{3ix}$, with $i$ an integer index. The nonconstant coefficients of the shifted Chebyshev polynomial alternate in sign since its roots in the variable $e^{3x}$ are positive. Its constant coefficient is positive as the degree is even. Evaluating at the negative argument $-e^{3/2}$ gives

$$
\sum_i |\gamma_i|e^{3i/2}\le2\exp((66.13-5.85)k)
$$

because $22\,\operatorname{arcosh}(2C_0e^{3/2}+1)<66.13$.

In the two factors of a square let $h_1=3i/n$ and $h_2=3j/n$ arise from two of these terms. Put $H=(h_1+h_2)/2$, $J=(h_1-h_2)/2$, $E'=e^H$. The extra coordinate factor as a function of the first letter $a$ and pair $(b,c')$ is

$$
\exp\left(h_1(\mathbf1_{a\ne b}-1/2)+h_2(\mathbf1_{a\ne c'}-1/2)\right).
$$

On two restricted letters its two values are $e^{\pm H}$ or $e^{\pm J}$. Thus the constant and sign coefficient bounds still sum to $E'$. On three free letters the possible values are a permutation of $(e^{-H},e^H,e^H)$ or $(e^J,e^{-J},e^H)$. Their mean is at most $(2E'+1/E')/3$. Each nonconstant Fourier coefficient has modulus at most $(E'-1/E')/3$. Indeed the values lie in $[1/E',E']$ and the maximum of the modulus over this cube occurs at a vertex, where the estimate is immediate.

The original restriction argument therefore applies with free-coordinate cost $L(4E'-1/E')/3$ and restricted cost $E'$. Since $H\le66/N$, put

$$
K_0=L(4-e^{-132/N})/3,\qquad c=0.2543.
$$

For $p=(e^v-1)/2\in[0,1]$ the bound before summing over $i,j$ is $5e^{nH}(1+p(K_0-1))^n$. Since $e^{nH}=e^{3i/2}e^{3j/2}$, the absolute coefficient estimate gives

$$
e^{-cnv}|F(e^v)|\le20 e^{kG(v)},\qquad
G(v)=120.56+N\big(\log(1+p(K_0-1))-cv\big).
$$

## Reusing the two-root test

Use the same polynomial $Q$ as in the original proof with $z_j=\exp(126(j/n-c))$ and the updated center $c=0.2543$. The bound $Q(z_0)\ge10^{-5}e^{-236.6k}$ still holds. For the diagonal estimate use the function $A(v)$ of the original proof with this center and $h=500/N$. The numerical comparisons are

$$
\begin{aligned}
A(-1998/N)&<8.86,& A(70560/N)&<178,\\
G(15876/N)&<-270,&G(57960/N)&<-270-334(2.425).
\end{aligned}
$$

On $0<z\le1$ use

$$
z^{1998k/126}Q(z)\le11e^{-252.67 k}.
$$

This follows by the original integral estimate with $503$ replaced by $1998$. The new strictly concave exponent has its maximum in $(0.376630,0.376631)$, where bounding the logarithms separately gives an upper bound of $-252.67$. The upper-tail test $z^{-560k}Q(z)\le10002e^{-423k}$ is unchanged.

For $z_j\le1$ the central pairs contribute at most $88 e^{(8.86-252.67)k}$ to the tested diagonal, using $W^2\le4e^{1000kx}$. For other pairs $W^2\le4e^{-11.7k}$. Their total contribution on this side is at most $8 e^{-11.7k}Q(z_0)$ because $S(0)\le1$ and $Q(z_j)\le Q(z_0)$ when $z_0\le z_j\le1$.

For $z_j>1$ bound $W^2\le4(e^{1000kx}+1)$ on all pairs. The two summands use the diagonal estimates at $h=500/N$ and $h=0$. For $v>0$ the function $A(v)$ increases with nonnegative $h$, as differentiation shows. Thus this side contributes at most $160032e^{(178-423)k}\le80016e^{-243.8 k}$.

For $F$ the chord estimate of the original proof applies with $-270$ replacing $-261.8$, as $G$ remains convex. Hence the absolute signed contribution costs at most $20 e^{(-270+21.3)k}$. Adding all terms and dividing by $Q(z_0)$ gives

$$
P(0)\le10^{10}e^{-7.2k},\qquad
\mu\le210000e^{-3.25k}.
$$

For general $n$ apply the same random restriction to $N\lfloor n/N\rfloor$ positions as in the original argument, using $210000e^{3.25}<6000000$ and the elementary bound when $n<N$. Finally $6000000<e^{16}$ proves the second assertion.

The accompanying rational certificate checks the changed numerical comparisons. It verifies the hyperbolic inequalities by applying the increasing function $\cosh$ to their nonnegative arguments. The unchanged comparisons use the original certificate.

[Back to overview](README.md)
