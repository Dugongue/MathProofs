# Asymptotic slope stability of complete evaluation kernels in arbitrary rank

*Written research argument. Independent verification is pending. No priority claim is made.*

**Theorem.** Let $X$ be a smooth connected projective variety of dimension at least two over an algebraically closed field of characteristic zero, $H$ an ample line bundle, and $F$ a slope-stable torsion-free sheaf of positive rank for this polarization. Then for every sufficiently large integer $m$, the kernel
$$
M_{F(mH)}=\ker\left(H^0(X,F(mH))\otimes\mathcal O_X\longrightarrow F(mH)\right)
$$
is slope-stable. The threshold is uniform in bounded families of such stable sheaves. In dimension one the corresponding assertion in genus at least two follows from Butler [1].

Using all sections matters for recovering the original moduli without an extra Grassmannian factor. Compare the rank-one theorem and section estimates of Rekuski [2], and the case of del Pezzo surfaces [3]. The argument allows the rank of an auxiliary quotient to grow with $m$. The two ingredients are a restriction estimate retaining the second coefficient of Riemann–Roch and descent across large gaps of the Harder–Narasimhan polygon.

For complex projective K3 surfaces, the passage from Gieseker-stable sheaves of positive-dimensional support to slope-stable kernels after high twists is already supplied by K. Yoshioka, [Stability and the Fourier–Mukai transform II](https://doi.org/10.1112/S0010437X08003758), Proposition 1.5 and Theorem 1.7. See N. Budur and Z. Zhang, [Formality conjecture for K3 surfaces](https://arxiv.org/abs/1803.03974), Theorem 3.4 and the proof of Theorem 1.2, for the specialization to the ideal of the diagonal. With higher cohomology vanishing and surjective evaluation that transform is precisely the complete kernel. The argument here works without a K3 hypothesis.

## 1. Reduction to a generated quotient

Use a very ample power of $H$ and absorb the finitely many residue twists into $F$. Henceforth $H$ is very ample. Write
$$
n=\dim X,\quad h=H^n,\quad \kappa=K_X H^{n-1},
\quad \mu(E)=c_1(E)H^{n-1}/(h\operatorname{rk}E).
$$
Normalize slopes on a complete intersection curve too, dividing ordinary slopes by $h$. Put $r=\operatorname{rk}F$, $x=m+\mu(F)$, $G=F(mH)$, $V=H^0(G)$ and $K=M_G$. For large $m$, evaluation surjects and higher cohomology vanishes. Then $\operatorname{rk} K=\dim V-r$ and $c_1(K)H^{n-1}/h=-rx$.

Suppose stability fails. Take a saturated destabilizing $A\subset K$ of maximal slope and strictly smaller positive rank, using the first filtration term in the unstable case and a same-slope subsheaf in the strictly semistable case. Every subsheaf of $K/A$ has nonpositive slope. Indeed its preimage in $K$ has slope at most $\mu(A)\le0$, since $K$ lies in a trivial bundle. Set
$$
B=(V\otimes\mathcal O_X)/A,\qquad b=c_1(B)H^{n-1}/h.
$$
It is generated and torsion-free, being an extension of $G$ by $K/A$. Every subsheaf of $B$ has slope at most $x$, by intersecting with $K/A$ and mapping to the stable $G$. Since $H^0(K)=0$, $V$ injects into $H^0(B)$. The destabilizing inequality gives
$$
0\le b<rx,\qquad
h^0(B)-\operatorname{rk}B\ \ge\ \operatorname{rk}A
\ \ge\ b\,\frac{\dim V-r}{rx}. \tag{1}
$$
Here $x>0$ and $b<rx$ follows from $\operatorname{rk}A<\operatorname{rk}K$.

## 2. Gaps on a general curve

Take a general flag of hyperplanes down to a smooth connected complete intersection curve $C$. Write $t_1\ge\cdots\ge t_q$ for the normalized Harder–Narasimhan slopes of $B|_C$, repeated by rank. General flags give torsion-free restrictions and $C$ misses the nonfree locus of $B$. For example restrict an embedding into a vector bundle using general hyperplanes avoiding the associated points of the cokernel. We have $t_i\ge0$ and $\sum_i t_i=b$ by generation. Whenever $t_j-t_{j+1}>1$, the filtration subbundle of rank $j$ is the restriction of a saturated rank-$j$ subsheaf of $B$. In particular
$$
\sum_{i\le j}t_i\le jx . \tag{2}
$$
This inequality also holds at the final index.

Here is the descent argument, in the spirit of Grauert–Mülich [4]. Use the incidence of points and ordered tuples of $n-1$ hyperplanes containing the point, with projection $p$ to $X$ and projection to the tuple space. Over a dense open of tuples the filtration subbundle exists relatively, by taking the unique filtration on the geometric generic curve, descending by uniqueness in characteristic zero, and spreading out with semistability open. Along a general curve fibre the relative cotangent bundle of $p$ is a direct sum of $n-1$ globally generated bundles of degree $h$. Indeed each incidence factor is a projective bundle of lines in the evaluation kernel of $H$. The chosen hyperplane gives a constant line inside this kernel on $C$. The corresponding relative cotangent restricted to the curve is the dual of the quotient by that line, up to a constant line factor. This dual is globally generated because the quotient embeds as a subbundle in the constant space modulo the same line.

The second fundamental map of the filtration subbundle along $p$ goes from the subbundle to the quotient tensored with that relative cotangent. Each cotangent summand has normalized maximal slope at most one by generation and degree. The gap therefore forces the map to be zero by additivity of maximal slopes of tensor products on curves in characteristic zero. This map is the derivative of the Grassmannian map on the fibres of $p$. Those fibres are products of projective spaces. Zero derivative implies a constant rational map on the general such fibre in characteristic zero, so the generic subspace descends to $X$ (over its function field the fibre is rational). Saturate it in $B$. On a general $C$ the descended subsheaf and quotient are locally free and the restriction agrees generically with the given subbundle, hence agrees everywhere by saturation. This proves (2).

## 3. Counting sections

Let $g$ be the genus of $C$, so $2g-2=\kappa+(n-1)h$. A semistable bundle on $C$ of normalized slope $u$ has at most $P(u)$ sections per rank, where
$$
P(u)=
\begin{cases}
0 & u<0,\\
hu+1 & 0\le hu\le 2g-2,\\
hu+1-g & u\ge0,\ hu>2g-2 .
\end{cases}
$$
The middle estimate follows by subtracting points until the slope is negative. The last follows by duality and Riemann–Roch. Define, for $t\ge0$,
$$
S(t)=\sum_{j\ge0}\binom{j+n-2}{n-2}P(t-j)-1.
$$
Then
$$
h^0(B)-\operatorname{rk}B\le\sum_i S(t_i). \tag{3}
$$
Indeed apply the hyperplane restriction exact sequence repeatedly, telescoping over negative twists down to the curve at each successive level. Sufficiently negative twists have no sections by torsion freeness, and $j$ is the sum of $n-1$ nonnegative twist indices. On the curve sum the bounds over the filtration factors.

Put $a=h/n!$ and $d=-\kappa/(2(n-1)!)$. We need
$$
S(t)=a t^n+d t^{n-1}+O((1+t)^{n-2}),\qquad
S(t)\le a t^n+C(t+t^{n-1}). \tag{4}
$$
For $T=\lfloor t\rfloor$ and $\theta=t-T$, replacing $P$ on nonnegative inputs by its Riemann–Roch polynomial costs $O((1+t)^{n-2})$ from boundedly many terms. The resulting sum before subtracting one equals
$$
h\binom{T+n-1}{n}+(h\theta+1-g)\binom{T+n-1}{n-1}.
$$
Expansion cancels $\theta$ in the second coefficient and gives (4). The second bound uses also $S(t)\le ht$ for $0\le t<1$. Importantly, arbitrarily many slopes near zero incur no error proportional to the rank. Finally Riemann–Roch on $X$ gives
$$
L:=\frac{\dim V-r}{rx}=a x^{n-1}+d x^{n-2}+O(x^{n-3}). \tag{5}
$$
Indeed the coefficient of $m^{n-1}$ in $\dim V$ is $(c_1(F)H^{n-1}-r\kappa/2)/(n-1)!$, and the substitution $m=x-\mu(F)$ cancels the first term.

## 4. The near-equality case

The slope list can be arbitrarily long, but fewer than $2r$ entries can be at least $x/2$ by (1). Moreover
$$
t_1\le x+2r
$$
for $x$ large. Otherwise follow the initial block until the first gap greater than one or the end. The first $2r$ positions in such a block, if present, would already violate the bound on the number of large entries. Hence the block has length below $2r$ and every member exceeds $x$, contradicting (2).

By (1) and (3) we must have
$$
\sum_i (S(t_i)-Lt_i)\ge0. \tag{6}
$$
For $t_i\le x/2$, (4)–(5) bound the summand above by $-c_1 x^{n-1}t_i$ for a constant $c_1>0$ and all sufficiently large $x$. On $[x/2,x+2r]$ they bound it above by
$$
-c_2 x^{n-1}(x-t_i)_+ + C_2 x^{n-1}
$$
with $c_2>0$. This follows from the leading term $a t_i(t_i^{n-1}-x^{n-1})$ by the mean-value theorem. Thus (6) implies the total of the small slopes is bounded, and every large slope is $x+O(1)$. There is at least one large slope since otherwise (6) forces $b=0$ and (3) contradicts $\operatorname{rk} A>0$.

Let $j$ count the large slopes, $w=\sum_{i>j}t_i$ and $\Delta=jx-\sum_{i\le j}t_i$. The indices up to $j$ give a descended subsheaf $B'\subset B$, since the gap after them exceeds one for large $x$, or the whole sheaf if $j=q$. Thus $\Delta\ge0$. For these boundedly many large entries, expand again, this time retaining the matching second coefficients. Uniformly for bounded $z$,
$$
S(x+z)-L(x+z)=a(n-1)x^{n-1}z+O(x^{n-2}).
$$
Consequently (6) yields
$$
0\le -a(n-1)x^{n-1}\Delta-c_1 x^{n-1}w+O(x^{n-2}).
$$
Both $\Delta$ and $w$ are nonnegative multiples of $1/(hr)$, since degrees of the descended sheaves are integral. For all sufficiently large $x$ both vanish.

Now $\mu(B')=x$. Its kernel in mapping to $G$ has nonpositive slope if nonzero, and its image has slope at most $x$. Since $x>0$ the kernel must vanish. Stability of $G$ forces the image to have full rank $r$. Hence $b=rx$, contradicting (1). This proves the theorem.

All constants are uniform with fixed Hilbert polynomial once generation and vanishing hold. The general flags can depend on the sheaf. A bounded family has finitely many Hilbert polynomials and uniform eventual generation and higher cohomology vanishing by stratification and bounded regularity. This proves the uniform assertion.

## References

1. D. C. Butler, [Normal generation of vector bundles over a curve](https://doi.org/10.4310/jdg/1214454673), Journal of Differential Geometry 39 (1994), Theorem 1.2.
2. N. Rekuski, [Stability of kernel sheaves associated to rank one torsion-free sheaves](https://arxiv.org/abs/2303.13459).
3. N. Rekuski, [Stability of kernel sheaves on del Pezzo surfaces](https://arxiv.org/abs/2305.16306).
4. D. Huybrechts and M. Lehn, [The geometry of moduli spaces of sheaves](https://doi.org/10.1017/CBO9780511711985), second edition, §§3.1 and 7.1.
