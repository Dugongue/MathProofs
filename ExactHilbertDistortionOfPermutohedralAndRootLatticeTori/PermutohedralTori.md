# The exact Hilbert distortion of the tori $\mathbb R^n/A_n^*$

We use the tools of [Fourier method](FourierMethod.md) and the circle inequality of [Circle inequality](CircleInequality.md).

## 1. Coordinates

Let $n\ge1$, $N=n+1$, $\mathbf 1=(1,\dots,1)\in\mathbb R^N$, $H=\mathbf 1^\perp$ with the induced inner product, and $\varpi:\mathbb R^N\to H$ the orthogonal projection. Let
$$A_n=\mathbb Z^N\cap H,\qquad A_n^*=\varpi(\mathbb Z^N).$$
These are the root lattice $A_n$ and its dual (Conway and Sloane [SPLAG, Chapter 4, Section 6]). Indeed, for $u\in H$ we have $\langle u,\varpi e_i\rangle=\langle u,e_i\rangle=u_i$, so $u$ is in the dual of $\varpi(\mathbb Z^N)$ if and only if $u\in\mathbb Z^N$. The roots of $A_n$ (its vectors of norm $2$) are the $N(N-1)$ vectors $e_a-e_b$, $a\ne b$. For $n=2$, $A_2^*$ is similar to the hexagonal lattice $A_2$; for $n=3$, $A_3^*$ is the body-centred cubic lattice [SPLAG, Chapter 4, Section 6].

With $Q$, $d_N$, $\Psi_N$, $C_N$ as in [Circle inequality](CircleInequality.md), Section 1, we have $Q(y)=N|y|^2-(\sum_iy_i)^2=N|\varpi y|^2$. Hence, for $x\in H$,
$$d(x)^2:=\operatorname{dist}(x,A_n^*)^2=\min_{m\in\mathbb Z^N}|x-\varpi m|^2=\frac1N\min_{m}Q(x-m)=\frac{d_N(x)^2}N .\tag{1.1}$$
Since $Q$ and $\Psi_N$ are invariant under adding multiples of $\mathbf 1$, (1.1) also holds with $x$ replaced by $\varpi x$ for any $x\in\mathbb R^N$.

## 2. The result

**Theorem 2.1.** For every $n\ge1$,
$$c_2(\mathbb R^n/A_n^*)=\pi\sqrt{C_{n+1}}=\frac{\pi\sqrt{n(n+2)}}{\sqrt3\,(n+1)} .$$
The value is attained by the *root embedding* $x\mapsto(2\pi)^{-1}\big(e^{2\pi i(x_a-x_b)}\big)_{a<b}$, equivalently by uniform weights on the roots of $A_n$ in Proposition 3.1 of [Fourier method](FourierMethod.md). The value increases strictly with $n$ and tends to $\pi/\sqrt3$.

Special cases: $\pi/2$ for the circle ($n=1$), $\pi\sqrt{8/27}$ for the hexagonal torus ($n=2$, due to Moustrou and Vallentin [MV]), $\frac{\sqrt5}4\pi$ for the body-centred cubic torus ($n=3$), and $\frac{2\sqrt2}{5}\pi$ for $n=4$.

## 3. Upper bound

Put $z(u)=\alpha$ on each of the $N(N-1)$ roots $u=e_a-e_b$ and $z(u)=0$ elsewhere, with $\alpha=C_N/(8N)$. For $x\in H$,
$$F_z(x)=4\alpha\sum_{a\ne b}\sin^2(\pi(x_a-x_b))=8\alpha\Psi_N(x).$$
By (1.1) and Theorem 1.1 of [Circle inequality](CircleInequality.md), $F_z(x)=\frac{C_N}{N}\Psi_N(x)\ge\frac{d_N(x)^2}{N}=d(x)^2$ for all $x\in H$. Next,
$$\sum_{a\ne b}(e_a-e_b)(e_a-e_b)^{\mathsf T}=2N\,\mathrm{Id}-2\,\mathbf 1\mathbf 1^{\mathsf T},$$
which acts as $2N\,\mathrm{Id}$ on $H$. So $4\pi^2\sum_uz(u)uu^{\mathsf T}=8\pi^2N\alpha\,\mathrm{Id}=\pi^2C_N\,\mathrm{Id}$ on $H$. Proposition 3.1 of [Fourier method](FourierMethod.md) gives $c_2(\mathbb R^n/A_n^*)^2\le\pi^2C_N$. The map of that proposition is, up to the constant factor $\sqrt\alpha\cdot2\pi$ and a repetition of coordinates, the root embedding.

## 4. Lower bound

**Lemma 4.1 (averaged symbol).** For a bijection $\sigma:\{1,\dots,N\}\to\{0,\dots,N-1\}$ let $p^\sigma=(\sigma(1)/N,\dots,\sigma(N)/N)$. For $k\in A_n\setminus\{0\}$ put $A(k)=\frac1{N!}\sum_\sigma\sin^2(\pi\langle k,p^\sigma\rangle)$. Then $A(k)\le\dfrac{N|k|^2}{4(N-1)}$, with equality for the roots.

*Proof.* $|k|^2\equiv\sum_ik_i=0\pmod2$, so $|k|^2\ge2$, with $|k|^2=2$ exactly for the roots. For a root $k=e_a-e_b$, $\langle k,p^\sigma\rangle=(\sigma(a)-\sigma(b))/N$, and $(\sigma(a),\sigma(b))$ is uniformly distributed over ordered pairs of distinct elements of $\{0,\dots,N-1\}$. For fixed $x$, the difference $x-y$ runs over all non-zero residues modulo $N$ as $y\ne x$ varies, so
$$A(k)=\frac1{N(N-1)}\sum_{x\ne y}\sin^2\frac{\pi(x-y)}N=\frac1{N-1}\sum_{j=1}^{N-1}\sin^2\frac{\pi j}N=\frac{N}{2(N-1)}=\frac{N\cdot2}{4(N-1)},$$
using $\sum_{j=0}^{N-1}\cos(2\pi j/N)=0$. If $|k|^2\ge4$, then $A(k)\le1\le\frac{N\cdot4}{4(N-1)}$. ∎

**Proposition 4.2.** $c_2(\mathbb R^n/A_n^*)^2\ge\pi^2C_N$.

*Proof.* Let $x^\sigma=\varpi(p^\sigma)\in H$. By (1.1) and Lemma 2.4 of [Circle inequality](CircleInequality.md), $d(x^\sigma)^2=d_N(p^\sigma)^2/N=(N^2-1)/(12N)$. For $k\in A_n\subset H$ we have $\langle k,x^\sigma\rangle=\langle k,p^\sigma\rangle$. Let $\mu$ be $\beta=(N-1)/N$ times the uniform probability measure on the $N!$ points $x^\sigma$. Then for $k\in A_n\setminus\{0\}$, by Lemma 4.1,
$$g_\mu(k)=4\beta A(k)\le\beta\frac{N|k|^2}{N-1}=|k|^2,$$
and $g_\mu(0)=0$. Proposition 2.2 of [Fourier method](FourierMethod.md) (with $\dim H=N-1$) gives
$$c_2^2\ge\frac{4\pi^2}{N-1}\cdot\frac{N-1}{N}\cdot\frac{N^2-1}{12N}=\frac{\pi^2(N^2-1)}{3N^2}=\pi^2C_N .\qquad ∎$$

*Proof of Theorem 2.1.* Sections 3 and 4 give $c_2(\mathbb R^n/A_n^*)^2=\pi^2C_{n+1}$, and $\pi^2C_{n+1}=\pi^2\frac{(n+1)^2-1}{3(n+1)^2}=\frac{\pi^2n(n+2)}{3(n+1)^2}$. Since $C_N=\frac13(1-N^{-2})$, the value increases strictly to $\pi/\sqrt3$. ∎

## 5. Remarks

1. **Uniform weights on the roots.** Heimendahl, Lücke, Vallentin and Zimmermann [HLVZ, Remark 7.2] conjectured that their semidefinite program for $A_n^*$ has an optimal solution with uniform weights on the roots of $A_n$, and noted that this was known for $n=2$ by [MV]. Section 3 shows that uniform root weights give an embedding of distortion $\pi\sqrt{C_N}$, and Section 4 shows that no embedding does better; so uniform root weights are optimal for every $n$. In [HLVZ, Theorem 7.1] the analogous statement is proved for the tori $\mathbb R^n/D_n^*$, with the value expressed as a maximum over the Voronoi cell. Since $D_3^*$ is isometric to $A_3^*$ (the isometry of $A_3$ onto $D_3$ in [Root lattice tori](RootLatticeTori.md), Section 4, carries duals to duals), Theorem 2.1 for $n=3$ evaluates that maximum in closed form: $c_2(\mathbb R^3/D_3^*)=\frac{\sqrt5}4\pi$.

2. **Comparison with the general lower bound.** [HLVZ, Theorem 5.1] gives $c_2(\mathbb R^n/L)\ge\pi\lambda(L^*)\mu(L)/\sqrt n$, where $\lambda(L^*)$ is the length of a shortest non-zero vector of $L^*$ and $\mu(L)$ is the covering radius. For $L=A_n^*$ we have $\lambda(A_n)^2=2$, and $\mu(A_n^*)^2\ge d(x^\sigma)^2=(N^2-1)/(12N)$, with equality since by Theorem 1.1 of [Circle inequality](CircleInequality.md) and (1.1) $d(x)^2\le\frac{C_N}N\Psi_N(x)\le\frac{C_NN}4=\frac{N^2-1}{12N}$ for all $x\in H$. So that bound reads $c_2^2\ge\pi^2(N+1)/(6N)$, and Theorem 2.1 is larger by the factor $2(N-1)/N$. The gain comes from testing at all the points $x^\sigma$ simultaneously.

3. **Degenerate configurations.** Theorem 1.1 of [Circle inequality](CircleInequality.md) has equality exactly at the regular $N$-gon (and at coincident points), that is, at the points $x^\sigma$ modulo $A_n^*$. So the root embedding is most contracted precisely on the pairs $(x,x+x^\sigma)$.
