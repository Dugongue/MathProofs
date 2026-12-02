# Optimal average mixing for Laplacian stars

Let $L$ be the combinatorial Laplacian and $M_T(i,j)=\mathbb E|(e^{iTL})_{ij}|^2$ for a real random time $T$. Write $\rho(G)=\sup_T\min_{i,j}M_T(i,j)$. The proof uses the shared spectral phase moments of the local path result, with leaf symmetry reducing the number of needed coordinates.

## Uniform mixing with one large Laplacian eigenvalue

Let $G$ be a nonempty finite simple graph with exactly one Laplacian eigenvalue at least its average degree, counted with multiplicity. It admits uniform average mixing if and only if it is $K_1$, $K_2$ or $K_{1,2}$. On $K_{1,2}$ the law putting mass $1/4$ at $0$ and $3/4$ at $\pi$ is uniform. Two atoms are necessary, and the complete criterion on its laws is
$$\mathbb E\cos(3T)=-\tfrac12,\qquad 2\mathbb E\cos T+\mathbb E\cos(2T)=0.$$

**Proof.** Das–Mojallal's classification, reproduced with explicit certificates in ARXM-30022, reduces the graph to a singleton or a star with isolates. Isolates in order greater than one force zero cross-component entries at all times. For the connected star of order $n$ write $m=n-1$. The eigenvalue $0$ has the constant eigenvector, $n$ has an eigenvector with hub entry $m$ and leaf entries $-1$, and the $1$-eigenspace consists of leaf-supported vectors of sum zero. Applying the Laplacian to these vectors gives the eigenvalues, and the three spaces are orthogonal and span. The resulting hub-leaf and distinct leaf-leaf instantaneous probabilities are
$$
A(t)=\frac{2(1-\cos(nt))}{n^2},\qquad
B(t)=\left|\frac1n+\frac{e^{int}}{nm}-\frac{e^{it}}m\right|^2 .
$$
The diagonal probabilities are $1-mA$ and $1-A-(m-1)B$ by stochasticity and leaf symmetry. With $C_j=\mathbb E\cos(jT)$, expansion gives the uniformity criterion for $n\ge3$ from $\mathbb E A=\mathbb E B=1/n$:
$$C_n=1-n/2,\qquad 2mC_1+2C_{n-1}=n(3-n).$$
The first excludes $n\ge5$. For $n=4$ it forces $\cos(4T)=-1$ almost surely, where $B=(5-4\cos T)/36$. A mean of $1/4$ then requires $\cos T=-1$ almost surely, which implies $\cos(4T)=1$.

For $n=3$ the criterion is stated above and the two-atom law satisfies it. A single time would give $x=\cos t$ satisfying $4x^3-3x=-1/2$ and $2x^2+2x-1=0$. The second equation gives $4x^3-3x=3x-2$, forcing $x=1/2$, which fails the second equation. On $K_2$, the probability $\sin^2 t$ reaches $1/2$ at $t=\pi/4$. Every law is uniform on a singleton. $\square$

## Optimal worst entry for every star

For odd $n\ge5$, $\rho(K_{1,n-1})=4/n^2$, attained at time $\pi$. For even $n\ge4$, define the continuous function
$$F_n(x)=\frac{m^2+1+n^2+2mx+2nm\cos(\arccos(x)/n)+2n\cos(m\arccos(x)/n)}{n^2m^2} \qquad (-1\le x\le1).$$
There is a unique $x_*\in(-1,1)$ with $F_n(x_*)=2(1-x_*)/n^2$. The optimum equals this common value and is attained at the single time $t_*=\pi+\arccos(x_*)/n$. Randomizing the time cannot improve this value. It is algebraic since writing $u=\cos(\arccos(x_*)/n)$ replaces $x_*$ and $\cos(m\arccos(x_*)/n)$ by the integer Chebyshev polynomials $T_n(u),T_m(u)$, with $u$ selected by the interval $(\cos(\pi/n),1)$.

**Proof.** For odd $n$, the pointwise upper bound $A(t)\le4/n^2$ holds for every law. At $t=\pi$ both $A$ and $B$ equal $4/n^2$, while the diagonal entries are $1-(n-1)4/n^2\ge4/n^2$.

For even $n$, write $t=\pi+y$, set $x=\cos(ny)$ and let $\theta=\arccos x$. Then
$$n^2m^2 B(t)=m^2+1+n^2+2mx+2n[m\cos y+\cos(my)].$$
At fixed $x$ this is maximized by $y=\theta/n$. By evenness it suffices to take $ny=\theta\bmod 2\pi$. On these angles the bracket is $\operatorname{Re}(e^{-iy}(m+e^{i\theta}))$, maximized by the allowed angle nearest the argument $\phi$ of $m+e^{i\theta}$. We have $0\le\phi\le\theta/n$: the imaginary part after rotating by $-\theta/n$ is $\sin(m\theta/n)-m\sin(\theta/n)\le0$. The sine bound follows by factoring $e^{imy}-e^{-imy}$ by $e^{iy}-e^{-iy}$ and bounding the sum of $m$ unit complex numbers, with continuity at zeros. The difference of the arguments is in $(-\pi/2,\pi/2)$, since $0\le\theta/n\le\pi/4$ and $0\le\phi<\pi/2$. Thus the half-spacing bound $\theta/n-\phi\le\pi/n$ proves that $\theta/n$ is among the nearest allowed angles. This proves $B(t)\le F_n(x)$, with equality on the indicated branch.

The function $f_a(x)=\cos(a\arccos x)$ for $0<a<1$ is increasing and strictly concave. In the interior its derivative is $a\sin(a\theta)/\sin\theta$, positive and strictly increasing in $\theta=\arccos x$. Its logarithmic derivative in $\theta$ is $a\cot(a\theta)-\cot\theta>0$ since $z\cot z$ is strictly decreasing on $(0,\pi)$, with derivative $(\sin z\cos z-z)/\sin^2z<0$. As $x$ increases, $\theta$ decreases, so the derivative in $x$ strictly decreases. Continuity gives concavity including the endpoints. Both nonaffine terms in $F_n$ have this form with positive coefficients.

For any law let $\bar x=\mathbb E\cos(nT)$. We have $\mathbb E A=2(1-\bar x)/n^2$ and Jensen's inequality gives $\mathbb E B\le F_n(\bar x)$. Their minimum is an upper bound on the worst entry. At $x=-1$, the cosine contribution to the numerator is $2n(n-2)\cos(\pi/n)$, strictly smaller than $2n(n-2)$, which would give numerator $4m^2$. Thus $F_n(-1)<4/n^2$. At $x=1$, $F_n(1)=4/m^2>0$. The increasing envelope and the decreasing line cross exactly once in the interior, and their minimum attains its maximum there. At the chosen deterministic time both off-diagonal entries equal that value, which is below $4/n^2\le1/n$. Each diagonal is then $1-(n-1)\rho\ge\rho$. $\square$

Thus for the full one-large-eigenvalue class the optimum is zero when isolates occur at order greater than one. The three uniform cases attain $1/n$, and the remaining connected stars are covered by the formulas above.

## Verification and attribution

These are complete written proofs for the combinatorial Laplacian Hamiltonian. Existing results on random-time uniform mixing for adjacency paths and local instantaneous mixing on stars give nearby precedents. The literature check did not establish priority for the worst-entry formula.

- [ARXM-30022 upstream quadratic-form proof](https://github.com/Okidoki9903/unsolved-science/blob/3924a870f2e90afc335a10e943d37cfaca94fcdc/submissions/solutions/ARXM-30022/artifacts/jakeybakeypants-large-laplacian-eigenvalue/SOLUTION.md)
- [Das and Mojallal, Theorem 4.2](https://arxiv.org/abs/1711.06906v2)
- [Baptista, Coutinho and Marques, Unexpected Averages of Mixing Matrices](https://arxiv.org/abs/2308.16378)
- [Coutinho and Guo, Selected open problems in continuous-time quantum walks](https://doi.org/10.1515/spma-2024-0025)