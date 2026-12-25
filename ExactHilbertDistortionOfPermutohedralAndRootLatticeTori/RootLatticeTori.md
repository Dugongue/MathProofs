# Hilbert distortion of root lattice tori: $A_n$, $D_n$, the face-centred cubic torus, $D_n^*$ and $E_6$

We use the tools of [Fourier method](FourierMethod.md): Lemma 2.1, Proposition 2.2, Corollary 2.4, Proposition 3.1, Proposition 4.1 and Lemma 5.1. Jordan's inequality (J) and (S) are as there.

## 1. Results

- **Theorem 2.3.** $c_2(\mathbb R^n/A_n)^2\ge\pi^2\theta_{n+1}$ with $\theta_N=\frac1{N^2(N-1)}\sum_{j=1}^{N-1}\frac{j(N-j)}{\sin^2(\pi j/N)}$, and $\pi^2\theta_N\ge2\ln(N/2)-1$. So $c_2(\mathbb R^n/A_n)\to\infty$.
- **Theorem 2.4.** $c_2(\mathbb R^n/A_n)=\pi\sqrt{\theta_{n+1}}$ holds if and only if one explicit trigonometric inequality $(\star\star)_{n+1}$ holds on the Voronoi cell; this is the case for $n\le3$.
- **Theorem 3.5.** For $D_n$: $\frac{\pi^2(n-1)}{2n}\le c_2(\mathbb R^n/D_n)^2\le\frac{\pi^2(n-1)}{n}$ ($n\ge4$); the lower bound is attained if and only if finitely many one-variable inequalities hold; it is attained for $n=3,4$, and it is not attained for $n\ge256$.
- **Corollary 4.1.** The face-centred cubic torus has $c_2(\mathbb R^3/A_3)=c_2(\mathbb R^3/D_3)=\pi/\sqrt3$, and $c_2(\mathbb R^4/D_4)=c_2(\mathbb R^4/D_4^*)=\pi\sqrt{3/8}$.
- **Proposition 5.1.** Lower bounds for $c_2(\mathbb R^n/D_n^*)$, attained for $n\le4$.
- **Proposition 6.1.** $c_2(\mathbb R^6/E_6)\ge\frac{4\sqrt2}{9}\pi$.
- **Corollary 7.1.** A family of root lattices has unbounded Hilbert distortion if and only if the ranks of its $A_k$ components are unbounded.

## 2. The tori $\mathbb R^n/A_n$

Let $N=n+1$, $H=\mathbf 1^\perp\subset\mathbb R^N$, $\varpi$ the orthogonal projection onto $H$, $A_n=\mathbb Z^N\cap H$ and $A_n^*=\varpi(\mathbb Z^N)$ (see [Permutohedral tori](PermutohedralTori.md), Section 1). For $S\subseteq[N]=\{1,\dots,N\}$ write $g_S=\varpi(1_S)$ and, for $y\in H$, $y(S)=\sum_{i\in S}y_i=\langle g_S,y\rangle$.

**Lemma 2.1 (glue data of $A_n$).** The coset of $\varpi(m)$ in $A_n^*/A_n$ is determined by $\sum_im_i\bmod N$, and $A_n^*/A_n\cong\mathbb Z/N$.
(a) For $0<s<N$ the minimal norm of the coset $s$ is $N_s=s(N-s)/N$, attained exactly by the vectors $g_S$ with $|S|=s$.
(b) $b(s,j)\equiv-sj/N\pmod1$.
(c) $V(A_n)=\{x\in H:\max_ix_i-\min_ix_i\le1\}$.

*Proof.* $\varpi(m)=m-\frac{\sum m}N\mathbf 1$ lies in $\mathbb Z^N$ if and only if $N\mid\sum_im_i$, and $\varpi(m)=\varpi(m+t\mathbf 1)$; this gives the first claims.
(a) Every vector of the coset $s$ is $\varpi(m)$ with $\sum_im_i=s$ (adjust by a multiple of $\mathbf 1$). Then $|\varpi(m)|^2=\sum_im_i^2-s^2/N\ge\sum_i|m_i|-s^2/N\ge s-s^2/N$. Equality forces $m_i\in\{0,1\}$, that is $m=1_S$ with $|S|=s$.
(b) $\langle g_S,g_T\rangle=|S\cap T|-|S||T|/N$.
(c) Let $x\in H$ have spread at most $1$ and $m\in A_n$; put $P=\sum_{m_i>0}m_i=\sum_{m_i<0}|m_i|$. Then $\langle x,m\rangle\le P(\max x-\min x)\le P\le|m|^2/2$, since $\sum m_i^2\ge\sum|m_i|=2P$; so $|x-m|\ge|x|$. Conversely, if $x_i-x_j>1$ then $|x-(e_i-e_j)|^2=|x|^2-2(x_i-x_j)+2<|x|^2$. ∎

**Lemma 2.2 (Fejér identity).** For integers $0\le s\le N$, $\displaystyle\sum_{j=1}^{N-1}\frac{\sin^2(\pi sj/N)}{\sin^2(\pi j/N)}=s(N-s)$.

*Proof.* Let $\omega=e^{2\pi i/N}$. Parseval on $\mathbb Z/N$ for the indicator of $\{0,\dots,s-1\}$ gives $\sum_{j=0}^{N-1}\big|\sum_{k=0}^{s-1}\omega^{jk}\big|^2=Ns$. The term $j=0$ is $s^2$, and for $j\ne0$, $\big|\sum_k\omega^{jk}\big|^2=|1-\omega^{js}|^2/|1-\omega^j|^2=\sin^2(\pi js/N)/\sin^2(\pi j/N)$. ∎

**Theorem 2.3.** For every $n\ge1$, with $N=n+1$,
$$c_2(\mathbb R^n/A_n)^2\ge\pi^2\theta_N,\qquad\theta_N=\frac1{N^2(N-1)}\sum_{j=1}^{N-1}\frac{j(N-j)}{\sin^2(\pi j/N)} .$$
Moreover $\pi^2\theta_N\ge2H_m-1\ge2\ln(N/2)-1$, where $m=\lfloor(N-1)/2\rfloor$ and $H_m=\sum_{j\le m}1/j$. In particular $c_2(\mathbb R^n/A_n)\ge\sqrt{2\ln((n+1)/2)-1}\to\infty$.

*Proof.* Apply Corollary 2.4 of [Fourier method](FourierMethod.md) with $\beta_j=\big(4N\sin^2(\pi j/N)\big)^{-1}$, $j=1,\dots,N-1$. By Lemmas 2.1(b) and 2.2, for every coset $s\ne0$,
$$4\sum_j\beta_j\sin^2(\pi sj/N)=\frac1N\sum_j\frac{\sin^2(\pi sj/N)}{\sin^2(\pi j/N)}=\frac{s(N-s)}N=N_s ,$$
so the constraints hold with equality, and the bound is $\frac{4\pi^2}{N-1}\sum_j\beta_jN_j=\pi^2\theta_N$.

For the estimate, $\sin(\pi j/N)\le\pi\min(j,N-j)/N$, so each term satisfies $j(N-j)/\sin^2(\pi j/N)\ge\frac{N^2}{\pi^2}\max(j,N-j)/\min(j,N-j)$. Pairing $j$ with $N-j$ for $1\le j\le m$ (and dropping the term $j=N/2$ if $N$ is even),
$$\sum_{j=1}^{N-1}\frac{j(N-j)}{\sin^2(\pi j/N)}\ge\frac{2N^2}{\pi^2}\sum_{j=1}^m\frac{N-j}j=\frac{2N^2}{\pi^2}(NH_m-m).$$
Hence $\pi^2\theta_N\ge\frac{2(NH_m-m)}{N-1}\ge2H_m-\frac{2m}{N-1}\ge2H_m-1$. Finally $H_m\ge\ln(m+1)\ge\ln(N/2)$. ∎

*Examples.* $\theta_2=\frac14$, $\theta_3=\frac8{27}$, $\theta_4=\frac13$ and $\theta_5=\frac25-\frac{2\sqrt5}{125}$ (use $\sin^2\frac\pi5=\frac{5-\sqrt5}8$ and $\sin^2\frac{2\pi}5=\frac{5+\sqrt5}8$). So $c_2(\mathbb R^4/A_4)\ge\pi\sqrt{(50-2\sqrt5)/125}>1.89>\pi/\sqrt3$.

*Remark.* The optimal test measure charges every glue class $j$, with weight proportional to $1/\sin^2(\pi j/N)$; most of the weight is on the shallow holes $j=1,N-1$. The general bound $\pi^2\lambda(L^*)^2\mu(L)^2/n$ of [HLVZ, Theorem 5.1], which tests only at a deep hole, gives for $L=A_n$ (with $\lambda(A_n^*)^2=n/(n+1)$ and $\mu(A_n)^2=N_{\lfloor N/2\rfloor}$) only $\pi^2\lfloor N/2\rfloor\lceil N/2\rceil/N^2\le\pi^2/4$.

**The hole-tight embedding.** Put $z(g_S)=\big(4N\sin^2(\pi|S|/N)\binom N{|S|}\big)^{-1}$ for $\emptyset\ne S\subsetneq[N]$ and $z=0$ elsewhere on $A_n^*$; since $-g_S=g_{[N]\setminus S}$, $z$ is even. Then
$$F_N(x):=F_z(x)=\frac1N\sum_{s=1}^{N-1}\frac1{\sin^2(\pi s/N)}\binom Ns^{-1}\sum_{|S|=s}\sin^2(\pi x(S)) .$$
The $N\times N$ matrix $M_s=\sum_{|S|=s}g_Sg_S^{\mathsf T}$ commutes with all permutation matrices, so $M_s=a\,\mathrm{Id}+b\,\mathbf 1\mathbf 1^{\mathsf T}$, and it acts on $H$ as $a\,\mathrm{Id}$; comparing traces on $H$ gives $a=\binom Ns\frac{s(N-s)}{N(N-1)}$. Hence $4\pi^2\sum_uz(u)uu^{\mathsf T}=\pi^2\theta_N\,\mathrm{Id}$ on $H$. At a vector $g_T$ with $|T|=j$, $x(S)=\langle g_S,g_T\rangle\equiv-sj/N\pmod1$ for every $|S|=s$, so $F_N(g_T)=\frac1N\sum_s\sin^2(\pi sj/N)/\sin^2(\pi s/N)=N_j$ by Lemma 2.2.

**$(\star\star)_N$.** $F_N(x)\ge|x|^2$ for all $x\in H$ with $\max_ix_i-\min_ix_i\le1$.

**Theorem 2.4.** For every $N\ge2$: $c_2(\mathbb R^{N-1}/A_{N-1})=\pi\sqrt{\theta_N}$ if and only if $(\star\star)_N$ holds. In that case the embedding of Proposition 3.1 of [Fourier method](FourierMethod.md) with the weights $z$ is optimal.

*Proof.* "If": by Lemma 2.1(c), $(\star\star)_N$ says $F_z\ge|\cdot|^2$ on $V(A_n)$, so Proposition 3.1 of [Fourier method](FourierMethod.md) gives $c_2^2\le\pi^2\theta_N$, and Theorem 2.3 gives equality.

"Only if": apply Proposition 4.1 of [Fourier method](FourierMethod.md) with $\mu=\sum_j\beta_j\delta_{g_{[j]}}$ from the proof of Theorem 2.3 (here $[j]=\{1,\dots,j\}$) and $G=S_N\times\{\pm1\}$ acting on $H$ by permuting coordinates and by $\pm\mathrm{Id}$. For $u$ in the coset $s\ne0$ we have $g_\mu(u)=N_s$, and $g_\mu=0$ on $A_n$. So by (iii) the numbers $a_u$ vanish except on the vectors $g_S$ (Lemma 2.1(a)). By $G$-invariance, $a_{g_S}=w_s$ depends only on $s=|S|$, and $w_s=w_{N-s}$. As every $\beta_j>0$, (i) gives $I(g_{[j]})=d(g_{[j]})^2=N_j$ for all $j$, that is
$$\sum_{s=1}^{N-1}\binom Nsw_s\,4\sin^2(\pi sj/N)=\frac{j(N-j)}N\qquad(j=1,\dots,N-1).$$
The weights $z$ solve this system. The solution with $w_s=w_{N-s}$ is unique: if $v_s=v_{N-s}$ ($1\le s\le N-1$), $v_0:=0$, and $\sum_sv_s\sin^2(\pi sj/N)=0$ for all $j$, then, since $2\sin^2(\pi sj/N)=1-\cos(2\pi sj/N)$ and $v$ is symmetric, the discrete Fourier transform $\hat v(j)=\sum_sv_s\omega^{sj}$ equals $\sum_sv_s=\hat v(0)$ for every $j$; so $\hat v$ is constant, $v$ is a multiple of the indicator of $0$, and $v=0$. Hence $a=z$, $I=F_z$, and (i) gives $F_z\ge d^2$ everywhere, which contains $(\star\star)_N$. ∎

## 3. The tori $\mathbb R^n/D_n$

Let $n\ge3$, $D_n=\{y\in\mathbb Z^n:\sum_iy_i\text{ even}\}$, $D_n^*=\mathbb Z^n\cup(\mathbb Z^n+h)$ with $h=(\frac12,\dots,\frac12)$. The discriminant group has the non-zero cosets $1=[e_1]$, $2=[h]$, $3=[h']$ with $h'=(\frac12,\dots,\frac12,-\frac12)$. Their minimal norms are $N_1=1$ (attained exactly by $\pm e_k$) and $N_2=N_3=n/4$ (attained exactly by the $2^n$ vectors $(\pm\frac12,\dots,\pm\frac12)$, split between the two cosets). Moreover $b(1,1)=0$, $b(1,2)=b(1,3)=\frac12$, $b(2,2)=b(3,3)=\frac n4$ and $b(2,3)=\frac{n-2}4$ modulo $1$.

**Lemma 3.1.** $V(D_n)=\{y:|y_i|+|y_j|\le1\text{ for all }i\ne j\}$.

*Proof.* "$\subseteq$": for $v=\pm e_i\pm e_j\in D_n$, $|y|\le|y-v|$ means $\langle y,v\rangle\le1$. "$\supseteq$": let $y$ satisfy the inequalities (so $|y_i|\le1$ for all $i$), $v\in D_n$, and $O=\{i:v_i\text{ odd}\}$, a set of even size. For $i\notin O$, $|v_i||y_i|\le|v_i|\le v_i^2/2$. For $i\in O$, $|v_i||y_i|\le|y_i|+(|v_i|-1)$ and $v_i^2/2\ge\frac12+(|v_i|-1)$. Pairing the elements of $O$ gives $\sum_{i\in O}|y_i|\le|O|/2$. So $\langle y,v\rangle\le|v|^2/2$, that is $|y-v|\ge|y|$. ∎

**The hole-tight function.** Let $a=a_n=\frac14-\frac1{2n}$ and put the weight $w_1=a/8$ on each of the $2n$ vectors $\pm e_k$ and $w_2=2^{-n-2}$ on each of the $2^n$ vectors $(\pm\frac12,\dots,\pm\frac12)$. Using $\sum_\varepsilon\sin^2(\pi\langle\varepsilon,y\rangle/2)=2^{n-1}\big(1-\prod_k\cos\pi y_k\big)$ (sum over $\varepsilon\in\{\pm1\}^n$; write $\cos$ of a sum as the real part of $\prod_ke^{i\pi\varepsilon_ky_k}$), the function of Proposition 3.1 of [Fourier method](FourierMethod.md) is
$$F_n(y)=a\sum_k\sin^2(\pi y_k)+\frac12\Big(1-\prod_k\cos(\pi y_k)\Big),\qquad4\pi^2\sum_uz(u)uu^{\mathsf T}=\pi^2\Big(a+\frac14\Big)\mathrm{Id}=\frac{\pi^2(n-1)}{2n}\mathrm{Id}.$$
Also $F_n(e_1)=1=N_1$ and $F_n(h)=F_n(h')=n/4=N_2$.

For $1\le m\le n$ and $v\in[0,\frac12]$ define the *corner functions*
$$\Phi^{(n)}_m(v)=(F_n-|\cdot|^2)(1-v,\underbrace{v,\dots,v}_{m-1},0,\dots,0)=ma_n\sin^2(\pi v)+\frac12-(1-v)^2-(m-1)v^2+\frac12\cos^m(\pi v),$$
and $\psi_m=\Phi^{(m)}_m$, that is
$$\psi_m(v)=m\Big(\frac14\sin^2\pi v-v^2\Big)+2v-1+\frac12\big(\cos^m\pi v+\cos^2\pi v\big).$$
Since $a_n$ increases with $n$, $\Phi^{(n)}_m\ge\psi_m$ for $m\le n$.

**Lemma 3.2 (reduction to corners).** Let $n\ge3$. Then $F_n(y)\ge|y|^2$ for all $y\in V(D_n)$ if and only if $\Phi^{(n)}_m(v)\ge0$ for all $1\le m\le n$ and $v\in[0,\frac12)$.

*Proof.* The corner points lie in $V(D_n)$ by Lemma 3.1, which gives "only if". For "if", note that $F_n$ and $|\cdot|^2$ are invariant under signed permutations of the coordinates, so we may take $y_k\ge0$; by Lemma 3.1 at most one coordinate exceeds $\frac12$.

*Region A: all $y_k\le\frac12$.* Then $c_k=\cos\pi y_k\in[0,1]$, and by the inequality of arithmetic and geometric means $\prod_kc_k\le\frac1n\sum_kc_k^n$. Using $a\sin^2=\frac14\sin^2-\frac1{2n}(1-c^2)$,
$$F_n-|y|^2\ge\sum_k\Big[\frac14\sin^2(\pi y_k)-y_k^2+\frac{c_k^2-c_k^n}{2n}\Big]\ge0$$
by (J) and $c^2\ge c^n$.

*Region B: $y_1=1-v>\frac12$, so $v\in[0,\frac12)$ and $y_k\in[0,v]$ for $k\ge2$.* Fix $v$ and all coordinates but one, $y_k=t\in[0,v]$ with $k\ge2$. Then $F_n-|y|^2=f(t)+\mathrm{const}$ with $f(t)=\frac{\alpha P}2\cos\pi t+a\sin^2\pi t-t^2$, where $\alpha=\cos\pi v>0$ and $P=\prod_{j\ge2,j\ne k}\cos\pi y_j\in[0,1]$. Differentiating three times,
$$f'''(t)=\pi^3\sin(\pi t)\Big[\frac{\alpha P}2-8a\cos\pi t\Big].$$
On $(0,v]$, $8a\cos\pi t\ge8a\alpha>\frac\alpha2\ge\frac{\alpha P}2$, because $8a=2-\frac4n>\frac12$. So $f'''<0$ there and $f''$ is strictly decreasing on $[0,v]$. As $f'(0)=0$: if $f''(0)\le0$ then $f'<0$ on $(0,v]$; otherwise $f'$ first increases from $0$ and then decreases, changing sign at most once, from $+$ to $-$. In both cases $f$ has no interior strict local minimum on $[0,v]$, so $\min_{[0,v]}f=\min(f(0),f(v))$. Take a minimiser of $F_n-|\cdot|^2$ on the compact box $\{1-v\}\times[0,v]^{n-1}$ and move its coordinates one at a time to the better endpoint; the value does not increase. So the minimum on the box is attained at a point with all $y_k\in\{0,v\}$ ($k\ge2$), where by symmetry it equals $\Phi^{(n)}_m(v)$, $m-1$ being the number of coordinates equal to $v$. ∎

**Lemma 3.3 (small corner functions).** $\psi_1,\psi_2,\psi_3,\psi_4\ge0$ on $[0,\frac12]$.

*Proof.* Write $r=\frac12-v\in[0,\frac12]$; then $\cos\pi v=\sin\pi r$ and $\frac14\sin^2\pi v-v^2=r-r^2-\frac14\sin^2\pi r$.

*A small-$v$ bound.* For $0\le v\le\sqrt2/\pi$ and every $m$: $\frac14\sin^2\pi v\ge v^2$ by (J); $\cos\pi v\ge1-\pi^2v^2/2\ge0$, so by Bernoulli's inequality $\cos^m\pi v\ge1-m\pi^2v^2/2$; and $\cos^2\pi v\ge1-\pi^2v^2$. Hence $\psi_m(v)\ge2v-(m+2)\pi^2v^2/4$, which is $\ge0$ for $v\le8/((m+2)\pi^2)$.

*$\psi_1$.* Here $\psi_1=-r-r^2+\frac14\sin^2\pi r+\frac12\sin\pi r\ge-r+\frac12\sin\pi r$ by (J). With $\sin x\ge x-x^3/6$ this is $\ge r\big(\frac\pi2-1-\frac{\pi^3r^2}{12}\big)$. With $3.14<\pi<3.15$ we have $\frac\pi2-1>0.57$ and $\pi^3<31.26$, so the bracket is positive for $r^2\le0.2025<12\cdot0.57/31.26$, that is for $r\le0.45$ ($v\ge0.05$). For $v\le0.05$ the small-$v$ bound applies, since $8/(3\pi^2)>8/29.8>0.26$.

*$\psi_2$.* $\psi_2=\frac12\sin^2\pi r-2r^2\ge0$ by (J).

*$\psi_3$.* With $c=\cos\pi v$, $\psi_3=-\frac14+2v-3v^2-\frac14c^2+\frac12c^3$. Substituting $v=\frac12-r$ and $s=\sin\pi r=c$ gives $\psi_3=r(1-3r)+\frac14s^2(2s-1)$.
- $0\le r\le\frac16$: $s\le\frac12$, so $\frac14s^2(2s-1)\ge-\frac14s^2\ge-\frac{\pi^2r^2}4$, and $\psi_3\ge r\big(1-(3+\frac{\pi^2}4)r\big)\ge0$ because $(3+\frac{\pi^2}4)\cdot\frac16<\frac{3+2.49}6<1$.
- $\frac16\le r\le\frac13$: both terms are $\ge0$, since $s\ge\frac12$.
- $\frac13\le r\le\frac12$: put $t=\frac12-r\in[0,\frac16]$ and $\omega=\pi^2t^2/2\le\pi^2/72<\frac16$. Then $s=\cos\pi t\ge1-\omega\ge\frac13$; since $s\mapsto s^2(2s-1)$ is increasing for $s\ge\frac13$, $s^2(2s-1)\ge(1-\omega)^2(1-2\omega)=1-4\omega+5\omega^2-2\omega^3\ge1-4\omega$. Also $r(1-3r)=2t-\frac14-3t^2$. Hence $\psi_3\ge2t-3t^2-\frac{\pi^2t^2}2=t\big(2-(3+\frac{\pi^2}2)t\big)\ge0$, because $(3+\frac{\pi^2}2)\cdot\frac16<\frac{3+4.97}6<2$.

*$\psi_4$.* Using $\cos^2=1-\sin^2$, $\psi_4=2v-4v^2-\frac12\cos^2\pi v\,(1-\cos^2\pi v)=2v(1-2v)-\frac18\sin^2(2\pi v)$. With $x=2v\in[0,1]$ this is $x(1-x)-\frac18\sin^2\pi x$, symmetric under $x\mapsto1-x$; for $x\le\frac12$, $x(1-x)\ge\frac x2$ and $\sin^2\pi x\le\min(\pi^2x^2,1)\le4x$ (the first for $x\le4/\pi^2$, which exceeds $0.4$, the second for $x\ge\frac14$). ∎

**Lemma 3.4 (failure for large $n$).** For $n\ge256$, $\psi_n\big(1/(3\sqrt n)\big)<0$.

*Proof.* Let $v=1/(3\sqrt n)\le\frac1{48}$. By (S), $n(\frac14\sin^2\pi v-v^2)\le nv^2(\frac{\pi^2}4-1)=\frac19(\frac{\pi^2}4-1)<\frac19(2.4675-1)<0.16306$, using $\pi^2<9.87$. On $[0,\frac\pi2)$ we have $(\ln\cos)''=-\sec^2\le-1$ and $\ln\cos0=(\ln\cos)'(0)=0$, so $\cos x\le e^{-x^2/2}$ and $\cos^n\pi v\le e^{-n\pi^2v^2/2}=e^{-\pi^2/18}$. For $x\ge0$, $e^{-x}\le p(x):=1-x+\frac{x^2}2-\frac{x^3}6+\frac{x^4}{24}$ (Taylor's theorem with a negative remainder), and $p$ is decreasing on $[0,1]$ since $p'(x)=-(1-x)-\frac{x^2}2(1-\frac x3)<0$. As $\pi^2/18>9.8596/18>0.5477$, $e^{-\pi^2/18}\le p(0.5477)<0.5787$. Finally $\cos^2\le1$ and $2v\le\frac1{24}<0.04167$. Altogether
$$\psi_n(v)<0.16306+0.04167-1+\tfrac12(0.5787+1)<0.16306+0.04167-1+0.78935<0 .\qquad∎$$

**Theorem 3.5 (the $D_n$ tori).**
(a) For every $n\ge3$, $c_2(\mathbb R^n/D_n)^2\ge\pi^2(n-1)/(2n)$.
(b) For every $n\ge4$, $c_2(\mathbb R^n/D_n)^2\le\pi^2(n-1)/n<\pi^2$.
(c) For $n\ge3$, $c_2(\mathbb R^n/D_n)^2=\pi^2(n-1)/(2n)$ if and only if $\Phi^{(n)}_m\ge0$ on $[0,\frac12)$ for all $1\le m\le n$.
(d) Equality in (a) holds for $n=3$ and $n=4$: $c_2(\mathbb R^3/D_3)=\pi/\sqrt3$ and $c_2(\mathbb R^4/D_4)=\pi\sqrt{3/8}$.
(e) Equality in (a) fails for every $n\ge256$.

*Proof.* (a) Apply Corollary 2.4 of [Fourier method](FourierMethod.md) with $\beta_1=\frac n{16}-\frac18>0$ and $\beta_2=\beta_3=\frac18$. Coset $1$: $4(\beta_1\sin^20+\beta_2+\beta_3)=1=N_1$. Cosets $2$ and $3$: since $\sin^2(\pi(n-2)/4)=\cos^2(\pi n/4)$, we get $4(\beta_1+\beta_2\sin^2\frac{\pi n}4+\beta_3\cos^2\frac{\pi n}4)=4(\beta_1+\frac18)=\frac n4$. The bound is $\frac{4\pi^2}n(\beta_1+\frac n4(\beta_2+\beta_3))=\frac{4\pi^2}n\cdot\frac{n-1}8$.

(b) In Region A of the proof of Lemma 3.2, $F_n\ge|y|^2$. In Region B, $\prod_k\cos\pi y_k\le0$, so by (J) and $y_1\le1$, $F_n\ge a\sum_{k\ge2}\sin^2\pi y_k+\frac12\ge4a\sum_{k\ge2}y_k^2+\frac12y_1^2\ge\frac12|y|^2$, because $4a=1-\frac2n\ge\frac12$ for $n\ge4$. Hence $2F_n\ge|\cdot|^2$ on $V(D_n)$, and Proposition 3.1 of [Fourier method](FourierMethod.md) with the weights $2z$ gives $c_2^2\le2\cdot\frac{\pi^2(n-1)}{2n}$.

(c) "If": Lemma 3.2, Proposition 3.1 of [Fourier method](FourierMethod.md) and (a). "Only if": apply Proposition 4.1 of [Fourier method](FourierMethod.md) with $\mu=\beta_1\delta_{e_1}+\beta_2\delta_h+\beta_3\delta_{h'}$ and $G$ the group of signed permutations. The constraints in (a) hold with equality, so $g_\mu(u)=N_\kappa$ for $u$ in a non-zero coset $\kappa$, and $g_\mu=0$ on $D_n$. By (iii), $a_u=0$ unless $u=\pm e_k$ or $u=(\pm\frac12,\dots,\pm\frac12)$; by $G$-invariance ($G$ is transitive on each of these two sets) $a_u=w_1'$ on the first set and $a_u=w_2'$ on the second. Since $\beta_1,\beta_2>0$, (i) gives $I(e_1)=1$ and $I(h)=n/4$, that is $2^{n+2}w_2'=1$ and $8nw_1'+2^{n+1}w_2'=n/4$. So $w_1'=a/8$, $w_2'=2^{-n-2}$, $I=F_n$, and (i) gives $F_n\ge d^2=|\cdot|^2$ on $V(D_n)$. Lemma 3.2 gives the corner inequalities.

(d) For $n\in\{3,4\}$ and $m\le n$, $\Phi^{(n)}_m\ge\psi_m\ge0$ by Lemma 3.3. Apply (c).

(e) The point $(1-v,v,\dots,v)$ lies in $V(D_n)$ and $\Phi^{(n)}_n=\psi_n$; apply Lemma 3.4 and (c). ∎

## 4. The face-centred cubic torus and $D_4$

The map $x\mapsto y=(x_1+x_2,x_1+x_3,x_1+x_4)$ is an isometry from $H\subset\mathbb R^4$ onto $\mathbb R^3$: since $x_2+x_3+x_4=-x_1$, $|y|^2=3x_1^2+2x_1(x_2+x_3+x_4)+\sum_{k\ge2}x_k^2=|x|^2$. It maps $A_3$ onto $D_3$: an integer $x\in H$ gives an integer $y$ with $\sum_ky_k=2x_1$ even, and conversely $y\in D_3$ comes from $x_1=\frac12\sum_ky_k$, $x_{k+1}=y_k-x_1$. The lattice $D_3\cong A_3$ is the face-centred cubic lattice [SPLAG, Chapter 4], and the isometry carries $A_3^*$ onto $D_3^*$, the body-centred cubic lattice.

**Corollary 4.1.** (a) $c_2(\mathbb R^3/A_3)=c_2(\mathbb R^3/D_3)=\pi/\sqrt3$; an optimal embedding into $\mathbb C^{14}$ uses the weights $\frac1{32}$ on the eight vectors $(\pm\frac12,\pm\frac12,\pm\frac12)$ and $\frac1{96}$ on the six vectors $\pm e_k$ of the body-centred cubic lattice $D_3^*$.
(b) $c_2(\mathbb R^4/D_4)=c_2(\mathbb R^4/D_4^*)=\pi\sqrt{3/8}$.
(c) $(\star\star)_N$ holds for $N=2,3,4$, so $c_2(\mathbb R^n/A_n)=\pi\sqrt{\theta_{n+1}}$ for $n\le3$.

*Proof.* (a) is Theorem 3.5(d) for $n=3$ ($a_3=\frac1{12}$, so $w_1=\frac1{96}$, $w_2=\frac1{32}$), together with the isometry. (b) The lattice $\sqrt2D_4^*$ is even, integral, of determinant $4$, generated by its $24$ vectors of norm $2$ (the vectors $\sqrt2(\pm e_k)$ and $\sqrt2(\pm\frac12,\dots,\pm\frac12)$), so it is a root lattice of rank $4$ with $24$ roots. Among the root lattices of rank $4$ ($A_4$, $D_4$, $A_3\oplus A_1$, $A_2\oplus A_2$, $A_2\oplus A_1^2$, $A_1^4$, with $20,24,14,12,10,8$ roots) only $D_4$ has $24$ roots; see also [SPLAG, Chapter 4, Section 7]. Hence $D_4^*$ is similar to $D_4$, and Theorem 3.5(d) applies. (c) By Theorem 2.4 it suffices that $c_2=\pi\sqrt{\theta_N}$. For $N=4$ this is (a), as $\theta_4=\frac13$. For $N=3$: $A_2$ is similar to $A_2^*$, and $c_2(\mathbb R^2/A_2^*)=\pi\sqrt{8/27}=\pi\sqrt{\theta_3}$ by Theorem 2.1 of [Permutohedral tori](PermutohedralTori.md). For $N=2$: $A_1^*$ is similar to $A_1$, and the same theorem gives $\pi/2=\pi\sqrt{\theta_2}$. ∎

## 5. The dual tori $\mathbb R^n/D_n^*$

**Proposition 5.1.** For every $n\ge2$,
$$c_2(\mathbb R^n/D_n^*)^2\ge\frac{\pi^2(n-1)}{2n}\ (n\text{ even}),\qquad c_2(\mathbb R^n/D_n^*)^2\ge\frac{\pi^2(2n-1)}{4(n+1)}\ (n\text{ odd}).$$
Equality holds for $n=2$ (the square torus), $n=3$ (where $D_3^*\cong A_3^*$ and the value is $\frac{\sqrt5}4\pi$) and $n=4$.

*Proof.* Let $W$ be the group of signed permutations; it preserves $D_n$ and $D_n^*$. Since $D_n^*=\mathbb Z^n\cup(\mathbb Z^n+h)$, $d(x)^2=\min\big(\sum_i\|x_i\|^2,\sum_i\|x_i-\frac12\|^2\big)$, where $\|t\|$ is the distance to $\mathbb Z$. Let $x^*=(\frac12,\dots,\frac12,0,\dots,0)$ with $k=n/2$ halves if $n$ is even, and $x^*=(\frac12,\dots,\frac12,\frac14,0,\dots,0)$ with $k=(n-1)/2$ halves and $k$ zeros if $n$ is odd. Then $d(x^*)^2=n/8$, respectively $(2n-1)/16$. Let $R$ be the set of the $2n(n-1)$ roots $\pm e_i\pm e_j$ of $D_n=(D_n^*)^*$, and
$$G(x)=4\sum_{r\in R}\sin^2(\pi\langle r,x\rangle)=8\sum_{i<j}\big(1-\cos2\pi x_i\cos2\pi x_j\big),$$
using $\sin^2(\alpha+\beta)+\sin^2(\alpha-\beta)=1-\cos2\alpha\cos2\beta$. Counting pairs, $G(x^*)=4n^2$ ($n$ even) and $G(x^*)=4(n^2-1)$ ($n$ odd). Let $\mu$ be $\beta$ times the uniform probability measure on the orbit $Wx^*$. Since $W$ is transitive on $R$, $g_\mu(r)=\beta G(x^*)/|R|$ for every root $r$. Choose $\beta=2|R|/G(x^*)$, which is $(n-1)/n$ for even and $n/(n+1)$ for odd $n$. Then $g_\mu(r)=2=|r|^2$ on $R$, and for every other $u\in D_n\setminus\{0\}$, $|u|^2\ge4\ge4\beta\ge g_\mu(u)$. Proposition 2.2 of [Fourier method](FourierMethod.md) gives $c_2^2\ge\frac{4\pi^2}n\beta\,d(x^*)^2$, which is the stated value.

Equality: for $n=2$, $D_2^*$ is similar to $\mathbb Z^2$ and $c_2=\pi/2$ (weights $\frac1{32}$ on $\pm e_1,\pm e_2$ in Proposition 3.1 of [Fourier method](FourierMethod.md), with (J)). For $n=3$, the bound is $\frac{5\pi^2}{16}$, which is $c_2(\mathbb R^3/A_3^*)^2$ by Theorem 2.1 of [Permutohedral tori](PermutohedralTori.md), and $D_3^*\cong A_3^*$ (Section 4). For $n=4$, the bound is $\frac{3\pi^2}8$, which is $c_2(\mathbb R^4/D_4^*)^2$ by Corollary 4.1(b). ∎

*Remark.* By [HLVZ, Theorem 7.1], uniform weights on the roots of $D_n$ are optimal for $\mathbb R^n/D_n^*$, and $c_2^2$ equals a maximum over the Voronoi cell of a ratio of the form $d(x)^2/G(x)$ (up to normalisation). Proposition 5.1 is the value of that ratio at the single point $x^*$; our proof does not use [HLVZ, Theorem 7.1]. Whether $x^*$ is a maximiser for every $n$ is open.

## 6. The torus $\mathbb R^6/E_6$

**Proposition 6.1.** $c_2(\mathbb R^6/E_6)^2\ge\frac{32\pi^2}{81}$, that is $c_2(\mathbb R^6/E_6)\ge\frac{4\sqrt2}9\pi\approx1.9746$.

*Proof.* $E_6$ is an even lattice of determinant $3$ with $E_6^*/E_6\cong\mathbb Z/3$, and each of the two non-zero cosets has minimal norm $\frac43$ [SPLAG, Chapter 4, Section 8]. If $g$ is a minimal vector of the coset $1$, then $-g$ is one of the coset $2$, so $b(1,1)=b(2,2)\equiv\frac43\equiv\frac13$ and $b(1,2)\equiv-\frac43\equiv\frac23\pmod1$; all the relevant values $\sin^2(\pi b)$ equal $\frac34$. Corollary 2.4 of [Fourier method](FourierMethod.md) with $\beta_1=\beta_2=\frac29$: $4\cdot\frac29\big(\frac34+\frac34\big)=\frac43=N_a$, and the bound is $\frac{4\pi^2}6\cdot\frac49\cdot\frac43=\frac{32\pi^2}{81}$. ∎

## 7. Families of root lattices

**Corollary 7.1.** Every root lattice is an orthogonal sum of irreducible root lattices $A_k$ ($k\ge1$), $D_k$ ($k\ge4$), $E_6$, $E_7$, $E_8$ [SPLAG, Chapter 4]. A family of root lattices has unbounded Hilbert distortion if and only if the ranks of the $A_k$ components occurring in it are unbounded. So $A_n$ is the only irreducible family of root lattices with unbounded distortion, while all the tori $\mathbb R^n/A_n^*$ have $c_2<\pi/\sqrt3$.

*Proof.* By Lemma 5.1 of [Fourier method](FourierMethod.md), $c_2$ of an orthogonal sum is the maximum of the $c_2$ of the summands. If all $A_k$ components have $k\le K$, this maximum is at most the maximum of $c_2(\mathbb R^k/A_k)$ for $k\le K$, of $\pi$ (Theorem 3.5(b) and (d)), and of the three numbers $c_2$ of $E_6$, $E_7$, $E_8$, which are finite as for every flat torus (the map $x\mapsto(e^{2\pi i\langle u_k,x\rangle})_k$, for a basis $(u_k)$ of $L^*$, is a smooth embedding of the compact Riemannian manifold $\mathbb R^n/L$, hence bi-Lipschitz). Conversely, an $A_k$ component forces $c_2\ge\sqrt{2\ln((k+1)/2)-1}$ by Theorem 2.3. The last statement is Theorem 2.1 of [Permutohedral tori](PermutohedralTori.md). ∎

## References

- [HLVZ] A. Heimendahl, M. Lücke, F. Vallentin, M. C. Zimmermann, *A semidefinite program for least distortion embeddings of flat tori into Hilbert spaces*, Math. Programming Ser. B, to appear; arXiv:2210.11952.
- [SPLAG] J. H. Conway, N. J. A. Sloane, *Sphere Packings, Lattices and Groups*, 3rd ed., Springer, 1999.
