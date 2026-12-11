# Proofs — Realization rank is not functorial

## 0. Conventions

From GhostFramesFoundations: frames on $I=(W,C)$; ghosts $G_\alpha(I)$; $\pi_0$ = restriction to the base level $A_0$; $H(C)$ = weak-* closed convex hull of $\{\mathrm{ev}_w|_{A_0}: w\in C\}$ in $A_0^\sharp$; $r(I)=\min\{\alpha:\pi_0(G_\alpha(I))\subseteq H(C)\}$. Since ghosts restrict to ghosts, $\pi_0(G_\beta)\subseteq\pi_0(G_\alpha)$ for $\beta\ge\alpha$, so the condition is monotone in α. A ghost morphism $f: I\to I'$: map $f: W\to W'$ with $f(C)\subseteq C'$, transfer φ with $\mathrm{ev}_{f(w)}=\mathrm{ev}_w\circ\varphi$, $\varphi(A'_\alpha)\subseteq A_{h(\alpha)}$, $\varphi(K'_\alpha)\subseteq K_{h(\alpha)}$, $h$ monotone.

**Lemma 0.** If $\varphi(A'_0)\subseteq A_0$ then $\Lambda\mapsto\Lambda\circ\varphi|_{A'_0}$ maps $H(C)$ into $H(C')$.

*Proof.* The map $A_0^\sharp\to A_0'^\sharp$ is linear and weak-* continuous (each coordinate $\Lambda\mapsto\Lambda(\varphi(a'))$ is an evaluation). It sends $\mathrm{ev}_w|_{A_0}$ to $\mathrm{ev}_{f(w)}|_{A'_0}$, and $f(w)\in C'$ for $w\in C$. Linear continuous maps send closed convex hulls into closed convex hulls of images. ∎

## 1. Theorems C0, C and C1

**C0.** Suppose that for every $E'\in G_\alpha(I')$ there is $\beta\ge r(I)$ and $E\in G_\beta(I)$ with $E'|_{A'_0}=E\circ\varphi|_{A'_0}$, where $\varphi(A'_0)\subseteq A_0$. Then $\pi_0(E)\in H(C)$, so by Lemma 0, $E'|_{A'_0}=\pi_0(E)\circ\varphi\in H(C')$. Hence $r(I')\le\alpha$. ∎

**C.** Let $\alpha\ge\max(h_g(r(I)),\gamma)$ and $E'\in G_\alpha(I')$. Put $E=E'\circ\psi|_{A_{r(I)}}$. Since $\psi(A_{r(I)})\subseteq A'_{h_g(r(I))}\subseteq A'_\alpha$, $\psi(K_{r(I)})\subseteq K'_{h_g(r(I))}\subseteq K'_\alpha$ and ψ is unital, $E\in G_{r(I)}(I)$. For $a'\in A'_0$: $\psi(\varphi(a'))-a'\in K'_\gamma\cap(-K'_\gamma)\subseteq K'_\alpha\cap(-K'_\alpha)$, and $E'$ is non-negative on both, so $E'(\psi\varphi a')=E'(a')$. (Here $\psi\varphi a'\in\psi(A_0)\subseteq A'_{h_g(0)}\subseteq A'_\alpha$.) Thus $E'|_{A'_0}=E\circ\varphi|_{A'_0}$, and C0 applies with $\beta=r(I)$. ∎

*Corollary (isomorphism invariance).* If $f: I\to I'$ and $g: I'\to I$ are both retractions in the sense of C (each composite provably the identity on base observables, at levels $\gamma,\gamma'$, both transfers preserving base levels), then $r(I')\le\max(h_g(r(I)),\gamma)$ and $r(I)\le\max(h_f(r(I')),\gamma')$.

**C1.** If $E\in G_{h(\alpha)}(I)$ and $\pi_0(E\circ\varphi)\notin H(C')$, then $E\circ\varphi|_{A'_\alpha}$ is a level-α ghost of $I'$ outside the hull, so $r(I')>\alpha$. Equivalently, in the language of RealizationRankIsObstructionRankOfCuts, cuts of $I'$ pulled back to $I$ carry obstruction-rank lower bounds forward. Cuts of $I$ that are not pullbacks carry nothing. ∎

## 2. The frames

For a finite $S\subseteq\mathbb R^N$:

* **𝔙(S)** (as in RealizationRankOfPolynomialFrames): $W=\mathbb R^N$, $C=S$, $A=\mathbb R[x_1,\dots,x_N]$, $\mathrm{ev}_w(p)=p(w)$. $A_0=\mathbb R[x]_{\le1}$, $K_0=\mathbb R_{\ge0}\mathbf 1$. For $k\ge1$: $A_k=\mathbb R[x]_{\le 2k}$, $K_k=\Sigma_{2k}+Z_k$, where $\Sigma_{2k}$ is the set of sums of squares of polynomials of degree ≤ k and $Z_k=\{p\in A_k: p|_S=0\}$. Sound since $C=S$.
* **𝔗(S)** (theta frame): $A=\mathbb R^S$ (functions on S, i.e. $\mathbb R[x]/I(S)$), $W=C=S$. $A_0$ = restrictions of affine functions, $K_0=\mathbb R_{\ge0}\mathbf 1$; for $k\ge1$, $A_k$ = restrictions of polynomials of degree ≤ 2k and $K_k=\{\sum_js_j|_S^2:\deg s_j\le k\}$.

In both, $H(C)=\mathrm{conv}\{\mathrm{ev}_s|_{A_0}: s\in S\}$ (finite-dimensional, a polytope, already closed). For $N=1$ and $S=S_n=\{0,\dots,n\}$ an element of $A_0^\sharp$ with value 1 at $\mathbf 1$ is determined by its value at $t$, and $H(C)$ corresponds to $[0,n]$.

## 3. $r(Q_n)=1$

Level 0: $K_0=\mathbb R_{\ge0}\mathbf 1$, so any $E$ on $A_0$ with $E(\mathbf 1)=1$ is a ghost, e.g. $E(x_1)=-1$, which is outside $H=[0,1]^n$. So $r>0$. Level 1, either frame: $x_i^2-x_i$ vanishes on $Q_n$ (in 𝔗 it is 0), so for a ghost $E$ and any real $c$: $0\le E((x_i-c)^2)=E(x_i^2)-2cE(x_i)+c^2=(1-2c)E(x_i)+c^2$. With $c=y:=E(x_i)$ this gives $y-y^2\ge0$, i.e. $y\in[0,1]$. So $\pi_0(E)\in[0,1]^n=H$. Hence $r(Q_n)=1$. ∎

## 4. The positive interpolant (Lemma L)

Let $N$ be odd, $\omega_N(t)=\prod_{i=1}^N(t-i)$, so $\omega_N(0)=-N!$. Let $q(t)=1+\omega_N(t)/N!$; $q(0)=0$, so $L_N(t)=q(t)/t$ is a polynomial of degree $N-1$ with leading coefficient $1/N!$, and $L_N(i)=1/i$ for $1\le i\le N$.

*Claim: $L_N>0$ on ℝ.*
* $t<0$: all $N$ factors $t-i$ are negative and $|t-i|>i$, so $\omega_N(t)<-N!$, $q(t)<0$, $L_N(t)>0$.
* $t\ge N$: $\omega_N(t)\ge0$, so $q(t)\ge1$ and $L_N(t)>0$.
* $0<t<N$, $t\notin\mathbb Z$: let $m=\lceil t\rceil\in\{1,\dots,N\}$, so $m-1<t<m$. For $i<m$: $0<t-i<m-i$. For $i\ge m$: $0<i-t<i-m+1$. Hence $|\omega_N(t)|<(m-1)!\,(N-m+1)!=N!/\binom{N}{m-1}\le N!$, so $q(t)>0$. At integers $t\in\{1,\dots,N-1\}$, $\omega_N(t)=0$ and $q=1$.
* $t=0$: $L_N(0)=q'(0)=\omega_N'(0)/N!$, and $\omega_N'(0)=\omega_N(0)\sum_{i=1}^N\frac1{0-i}=N!\,H_N$, so $L_N(0)=H_N>0$.

*Sum of two squares.* $L_N$ has no real roots and positive leading coefficient $c$, so $L_N=c\prod_{j=1}^{(N-1)/2}(t-z_j)(t-\bar z_j)$ with $z_j\notin\mathbb R$. With $g=\sqrt c\prod_j(t-z_j)\in\mathbb C[t]$, $L_N=g\bar g=(\mathrm{Re}\,g)^2+(\mathrm{Im}\,g)^2$, where $\mathrm{Re}\,g,\mathrm{Im}\,g\in\mathbb R[t]$ have degree ≤ $(N-1)/2$. ∎

## 5. $r(S_n)=\lfloor n/2\rfloor+1$ (n ≥ 1)

Let $k^*=\lfloor n/2\rfloor+1$ and $N=2\lfloor n/2\rfloor+1\in\{n,n+1\}$ (odd, $N\ge n$).

**Upper bound, both frames.** By Lemma L, $L_N=a^2+b^2$ with $\deg a,\deg b\le\lfloor n/2\rfloor=k^*-1$. Then $t-t^2L_N(t)$ vanishes at $t=0$ and at $t=1,\dots,N$, hence on $S_n$, and has degree ≤ $N+1=2k^*$. So
$$t=(ta)^2+(tb)^2+\big(t-t^2L_N(t)\big)\in\Sigma_{2k^*}+Z_{k^*}$$
(in 𝔗 the last term is 0). The affine involution $\tau(t)=n-t$ preserves $S_n$, degrees, squares and $Z_k$, so applying it gives $n-t\in K_{k^*}$. Every level-$k^*$ ghost therefore has $E(t)\ge0$ and $E(n-t)\ge0$, i.e. $E(t)\in[0,n]$, so $\pi_0(E)\in H$ and $r(S_n)\le k^*$.

**Lower bound in 𝔙.** For $1\le k\le\lfloor n/2\rfloor$ we have $2k\le n$, and a polynomial of degree ≤ 2k vanishing at the $n+1$ points of $S_n$ is zero, so $Z_k=0$ and $K_k=\Sigma_{2k}$. Evaluation at $t=-1$ is non-negative on $\Sigma_{2k}$ and unital, so it is a level-k ghost with $E(t)=-1\notin[0,n]$. Level 0 is as in §3. So $r(S_n)>\lfloor n/2\rfloor$.

**Lower bound in 𝔗.** Fix $1\le k\le\lfloor n/2\rfloor$ (level 0 as before).

*(i) $t|_{S_n}\notin K_k$.* Suppose $t=\sum_js_j^2$ on $S_n$ with $\deg s_j\le k$. At 0, $\sum_js_j(0)^2=0$, so $s_j=tu_j$ with $\deg u_j\le k-1$. At $i\in\{1,\dots,n\}$: $i=i^2\sum_ju_j(i)^2$, so $P=\sum_ju_j^2$, a polynomial of degree ≤ $2k-2\le n-2$, satisfies $P(i)=1/i$. The unique interpolant of degree ≤ $n-1$ of these values is $\ell_n(t)=(1-\omega_n(t)/\omega_n(0))/t$, whose leading coefficient $-1/\omega_n(0)$ is non-zero, so it has degree exactly $n-1$. $P-\ell_n$ has degree ≤ $n-1$ and $n$ roots, so $P=\ell_n$, contradicting $\deg P\le n-2$.

*(ii) $K_k$ is closed in $A_k$.* $K_k$ is the image of the cone of positive semidefinite $(k+1)\times(k+1)$ matrices $Q$ under $M(Q)=(i\mapsto m(i)^TQm(i))_{i\in S_n}$, $m(i)=(1,i,\dots,i^k)$. If $Q=\sum_jq_jq_j^T\succeq0$ and $M(Q)=0$, each polynomial with coefficient vector $q_j$ has degree ≤ k ≤ n and vanishes at $n+1$ points, so $Q=0$. A closed cone whose intersection with $\ker M$ is $\{0\}$ has closed image (its intersection with the unit sphere is compact and $M$ does not vanish there).

*(iii) Separation.* By (i), (ii) and finite-dimensional separation, there is a linear $E$ on $A_k$ with $E\ge0$ on $K_k$ and $E(t)<0$. Evaluation at the point $0\in S_n$ is non-negative on $K_k$ and vanishes at $t$. So $E+\delta\,\mathrm{ev}_0$ for small δ > 0 has the same properties and a positive value at $\mathbf 1$; normalising gives a level-k ghost with $E(t)<0$, outside $H$. So $r(S_n)>\lfloor n/2\rfloor$. ∎

## 6. The morphisms

**$f: Q_n\to S_n$, $f(x)=\sum_ix_i$.** Candidates: the linear map $\mathbb R^n\to\mathbb R$ (frame 𝔙) or its restriction $Q_n\to S_n$ (frame 𝔗); witnesses go to witnesses. Transfer $\varphi(p)(x)=p(x_1+\dots+x_n)$. It preserves degree, so $\varphi(A'_k)\subseteq A_k$ and $\varphi(A'_0)\subseteq A_0$; it maps squares to squares of the same degree; it maps a polynomial vanishing on $S_n$ to one vanishing on $Q_n$, of no larger degree (in 𝔗 it is well defined on functions for the same reason). So $\varphi(K'_k)\subseteq K_k$ and $h=\mathrm{id}$. Yet $r(Q_n)=1$ and $r(S_n)=\lfloor n/2\rfloor+1$.

**$g: S_n\to Q_n$, $g(i)=(1^i0^{n-i})$.** Let $u_j\in\mathbb R[t]$ be the interpolant of degree ≤ n of $i\mapsto\mathbf 1[i\ge j]$ on $S_n$. In 𝔙 take candidates $t\mapsto(u_1(t),\dots,u_n(t))$ and transfer $\psi(p)=p(u_1,\dots,u_n)$. It multiplies degrees by at most n, maps squares to squares and polynomials vanishing on $Q_n$ to polynomials vanishing on $S_n$ (because $u(S_n)\subseteq Q_n$). So $h_g(k)=kn$. The composite on the base: $\psi(\varphi(t))=\sum_ju_j(t)$ has degree ≤ n and equals $t$ on the $n+1$ points of $S_n$, so it equals $t$ identically: γ = 0. Theorem C gives $r(S_n)\le h_g(r(Q_n))=n$. ∎

## 7. C2

Along the shift-id morphism $f: Q_n\to S_n$ the realization rank goes from 1 to $\lfloor n/2\rfloor+1$. Along the shift-$kn$ morphism $g: S_n\to Q_n$ it goes from $\lfloor n/2\rfloor+1$ to 1. Both ratios are unbounded in n. In the other direction no general statement holds either: a morphism from any instance to a one-witness instance with $A'=\mathbb R$ has target rank 0. ∎
