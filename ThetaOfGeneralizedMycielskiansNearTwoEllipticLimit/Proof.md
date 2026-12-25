# The near-two limit for the theta function of generalized Mycielskians

We answer the question posed in Section 5.1 of J. P. Traverso Gianini, *The Lovász theta number of generalized Mycielski graphs* (Zenodo preprint, 2026, Zenodo record 24749843), cited below as [TG]. All statements are proved in full; the only external inputs are Cauchy–Schwarz for positive semidefinite matrices, the midpoint rule with remainder, the analytic implicit function theorem, and the logarithmic behaviour of the complete elliptic integral $K(k)$ as $k\to1$.

## 1. The function $F_r$ and the statement

**The program.** Let $r\ge1$ and $0<b\le1$. Index rows and columns of $(r+1)\times(r+1)$ real symmetric matrices by $0,1,\dots,r$ (the index $r$ stands for the apex of the Mycielskian). For $s\ge0$ consider the conditions on $A,B\succeq0$:

$$A_{ii}+B_{ii}=1\ (0\le i\le r),\qquad B_{rr}=0,\qquad A_{r-1,r}=-s,$$
$$A_{00}-bB_{00}=-s,\qquad A_{i,i+1}-bB_{i,i+1}=-s\ \ (0\le i<r-1). \tag{P}$$

Let $s_r(b)$ be the supremum of the $s\ge0$ for which (P) is feasible, and for real $t\ge2$ put

$$F_r(t)=1+\frac1{s_r(1/(t-1))}.$$

This is the program (2.1) of [TG], and [TG, Theorem 1.1] states that $\bar\vartheta(M_r(G))=F_r(\bar\vartheta(G))$ for every graph $G$ with an edge, where $\bar\vartheta(G)$ is the Lovász number of the complement of $G$ and $M_r(G)$ is the generalized Mycielskian. Our results concern the function $F_r$ itself and do not depend on that theorem.

**Notation.** For $t\ge2$ write $b=1/(t-1)\in(0,1]$ and $\eta=1-b=(t-2)/(t-1)\in[0,1)$. For a value $s$ we write $\delta=b-s$.

**The question** [TG, §5.1]. For fixed $\lambda>0$, does $\lim_{r\to\infty}r^2\bigl(F_r(2+\lambda/r^2)-(2+\lambda/r^2)\bigr)$ exist, and how does it depend on $\lambda$? (At $\lambda=0$ the value is $\pi^2/8$.)

**The limit function.** For $\lambda\ge0$ and $\Phi>0$ let

$$I(\lambda,\Phi)=\int_0^{\pi/2}\frac{du}{\sqrt{2(\lambda\sin^2u+\Phi)}}.$$

We show in §4 that for each $\lambda\ge0$ there is a unique $\Phi(\lambda)>0$ with $I(\lambda,\Phi(\lambda))=1$.

**Theorem A.** Fix $\lambda\ge0$ and put $t_r=2+\lambda/r^2$. Then

$$r^2\bigl(F_r(t_r)-t_r\bigr)=\Bigl(\frac{r}{r+\frac12}\Bigr)^2\,\Phi\Bigl(\lambda\bigl(1+\tfrac1{2r}\bigr)^2\Bigr)+O_\lambda(r^{-2})=\Phi(\lambda)-\frac{\Phi(\lambda)K(k)}{E(k)}\cdot\frac1r+O_\lambda(r^{-2}),$$

where $k=k(\lambda)\in[0,1)$ is the modulus defined by $\lambda=\tfrac12k^2K(k)^2$, and $K,E$ are the complete elliptic integrals of the first and second kind. In particular the limit asked for exists and equals $\Phi(\lambda)$, the convergence is from below, and the rate $1/r$ is exact.

**Theorem B.** The function $\Phi$ is real-analytic on $[0,\infty)$ (it extends analytically to a neighbourhood of $0$), and in terms of $k=k(\lambda)$,

$$\lambda=\tfrac12k^2K(k)^2,\qquad \Phi(\lambda)=\tfrac12(1-k^2)K(k)^2,\qquad \Phi'(\lambda)=-\frac{(1-k^2)\,(K(k)-E(k))}{k^2E(k)}\quad(k>0).$$

Moreover $\Phi(0)=\pi^2/8$, $\Phi'(0)=-\tfrac12$, $-1<\Phi'<0$ on $[0,\infty)$, $\lambda\Phi'(\lambda)-\Phi(\lambda)=-\Phi(\lambda)K(k)/E(k)$, and $\Phi(\lambda)=16\lambda e^{-2\sqrt{2\lambda}}(1+o(1))$ as $\lambda\to\infty$.

Theorem A is proved in §3 (Theorems 3.1 and 3.2), Theorem B in §4. In §5 we record the exact value at $t=2$.

## 2. The scalar criterion and a time function

**Lemma 2.1 (scalar criterion).** Let $0<b\le1$ and $0\le s\le b$, $\delta=b-s$. Then (P) is feasible if and only if there are angles $\theta_0,\dots,\theta_r\in[0,\pi/2]$ with

$$\sin^2\theta_0=\frac{\delta}{2-\eta},\qquad\theta_r=\frac\pi2,\qquad C(\theta_i,\theta_{i+1})\ \ (0\le i<r),$$

where $C(\theta,\varphi)$ denotes the condition

$$2\sin\frac{|\varphi-\theta|}2\cdot\sqrt{1-\eta/2}\ \le\ D\Bigl(\frac{\theta+\varphi}2\Bigr),\qquad D(u)=D_{\eta,\delta}(u)=\sqrt{2(\eta\sin^2u+\delta)}.$$

For $s>b$ the program is infeasible. The set of feasible $s$ is an interval $[0,s_r(b)]$ with $0<s_r(b)<b$; equivalently, the set of feasible $\delta\in[0,b]$ is $[\delta^*_r,b]$ with $\delta^*_r=b-s_r(b)>0$.

*Proof.* Step 1 (a form in $x$-coordinates). We show that (P) is feasible if and only if there are $x_0,\dots,x_r\in[0,1]$ with $x_r=1$, $x_0^2=(b-s)/(1+b)$ and, writing $a_i=\sqrt{1-x_i^2}$,

$$f_i:=x_ix_{i+1}+b\,a_ia_{i+1}\ge s\qquad(0\le i<r). \tag{2.1}$$

Necessity. Let $A,B$ be feasible and put $x_i=\sqrt{A_{ii}}$, $a_i=\sqrt{B_{ii}}=\sqrt{1-x_i^2}$. Then $B_{rr}=0$ gives $x_r=1$, $a_r=0$. The condition $A_{00}-bB_{00}=-s$ reads $(1+b)x_0^2-b=-s$, so $s\le b$ and $x_0^2=(b-s)/(1+b)$. For positive semidefinite matrices $|A_{ij}|\le x_ix_j$ and $|B_{ij}|\le a_ia_j$. Hence for $i<r-1$, $-s=A_{i,i+1}-bB_{i,i+1}\ge-(x_ix_{i+1}+ba_ia_{i+1})$, and $-s=A_{r-1,r}\ge-x_{r-1}=-(x_{r-1}x_r+ba_{r-1}a_r)$. This is (2.1).

Sufficiency. Given such $x_i$, put $c_i=s/f_i\in[0,1]$ (and $c_i=0$ if $f_i=0$, in which case $s=0$). Choose unit vectors $v_0,\dots,v_r\in\mathbb R^2$ with $v_i\cdot v_{i+1}=c_i$ (choose their angles one after another). Let $A$ be the Gram matrix of the vectors $(-1)^ix_iv_i$ and $B$ the Gram matrix of $a_iv_i$. Both are positive semidefinite, $A_{ii}+B_{ii}=x_i^2+a_i^2=1$, $B_{rr}=a_r^2=0$, $A_{00}-bB_{00}=(1+b)x_0^2-b=-s$, and for $i<r$, $A_{i,i+1}-bB_{i,i+1}=-c_i(x_ix_{i+1}+ba_ia_{i+1})=-c_if_i=-s$; for $i=r-1$ this gives $A_{r-1,r}=-s$ because $B_{r-1,r}=0$.

Step 2 (angle form). Write $x_i=\sin\theta_i$ with $\theta_i\in[0,\pi/2]$, so $a_i=\cos\theta_i$. For $\theta,\varphi\in[0,\pi/2]$, $\Delta=\varphi-\theta$, $m=(\theta+\varphi)/2$,

$$\sin\theta\sin\varphi+b\cos\theta\cos\varphi=\cos\Delta-\eta\cos\theta\cos\varphi .$$

Since $s=1-\eta-\delta$, the inequality $f\ge s$ is $1-\cos\Delta\le\eta(1-\cos\theta\cos\varphi)+\delta$. From $\cos\theta\cos\varphi=\tfrac12(\cos\Delta+\cos2m)$ we get $1-\cos\theta\cos\varphi=\sin^2m+\tfrac12(1-\cos\Delta)$. So $f\ge s$ is equivalent to $(1-\cos\Delta)(1-\eta/2)\le\eta\sin^2m+\delta$, that is, to $4\sin^2(\Delta/2)(1-\eta/2)\le D(m)^2$, which is $C(\theta,\varphi)$. Finally $x_0^2=(b-s)/(1+b)=\delta/(2-\eta)$ and $x_r=1$ means $\theta_r=\pi/2$.

Step 3 (the feasible set). The feasible triples $(A,B,s)$ form a convex set, and it is compact because all entries of $A,B$ have absolute value at most $1$ and $s\le b$. Hence the feasible $s$ form a closed interval and $s_r(b)$ is attained. The value $s=0$ is feasible (take $x_0=\sqrt{b/(1+b)}$, $x_1=\dots=x_r=1$; all $f_i\ge0$). Small $s>0$ is feasible with the same path as long as $x_0=\sqrt{(b-s)/(1+b)}\ge s$, so $s_r(b)>0$. The value $s=b$ is infeasible: then $\delta=0$, $\theta_0=0$, and $C(0,\varphi)$ with $\delta=0$ reads $2\sin(\varphi/2)\sqrt{1-\eta/2}\le\sqrt{2\eta}\sin(\varphi/2)$, which forces $\varphi=0$ because $4-2\eta>2\eta$ for $\eta<1$; so the path can never leave $0$. Hence $s_r(b)<b$. ∎

**Remark 2.2.** Since $t=1+1/b$ and $F_r(t)=1+1/s_r(b)$,

$$F_r(t)-t=\frac1{s_r(b)}-\frac1b=\frac{\delta^*_r}{b\,(b-\delta^*_r)}. \tag{2.2}$$

**The time function.** Fix $\eta\in[0,1)$ and $\delta\in(0,b]$. Let $h=1/D$ (a smooth positive function, since $D\ge\sqrt{2\delta}>0$), $\Psi(\theta)=\int_0^\theta h(u)\,du$ (strictly increasing), $T=\Psi(\pi/2)$ and $\theta_0=\arcsin\sqrt{\delta/(2-\eta)}$. Define

$$D_{\max}=\sqrt{2(\eta+\delta)},\qquad \bar\Delta=\min\Bigl\{\frac\pi2,\ \frac{\pi}{2\sqrt2}\cdot\frac{D_{\max}}{\sqrt{1-\eta/2}}\Bigr\},\qquad H=\frac{2\eta}{(2\delta)^{3/2}}+\frac{3\eta^2}{(2\delta)^{5/2}},$$
$$E=\frac{\bar\Delta^3H}{24},\qquad E'=\Bigl(1-\frac{\bar\Delta^2}{24}\Bigr)^{-1}\Bigl(1-\frac\eta2\Bigr)^{-1/2}-1+E .$$

*Bound on $h''$.* Write $Q=D^2=2\eta\sin^2u+2\delta\ge2\delta$. Then $Q'=2\eta\sin2u$, $Q''=4\eta\cos2u$, and $h''=-\tfrac12Q''Q^{-3/2}+\tfrac34Q'^2Q^{-5/2}$, so $|h''|\le2\eta Q^{-3/2}+3\eta^2Q^{-5/2}\le H$.

We use the midpoint rule with remainder: for $h\in C^2[\theta,\varphi]$ there is $\xi\in[\theta,\varphi]$ with $\int_\theta^\varphi h=(\varphi-\theta)h(m)+\frac{(\varphi-\theta)^3}{24}h''(\xi)$.

**Lemma 2.3 (one step).**
(a) If $\theta,\varphi\in[0,\pi/2]$ satisfy $C(\theta,\varphi)$, then $|\varphi-\theta|\le\bar\Delta$ and $\Psi(\varphi)-\Psi(\theta)\le1+E'$.
(b) If $\theta\in[0,\pi/2)$, there is $\varphi\in(\theta,\pi/2]$ with $C(\theta,\varphi)$ such that $\varphi=\pi/2$ or $\Psi(\varphi)-\Psi(\theta)\ge1-E$.

*Proof.* (a) Let $\Delta=\varphi-\theta$; trivially $|\Delta|\le\pi/2$. By concavity of $\sin$ on $[0,\pi/4]$, $\sin x\ge(2\sqrt2/\pi)x$ there, so $2\sin(|\Delta|/2)\ge(2\sqrt2/\pi)|\Delta|$. With $C$ and $D(m)\le D_{\max}$ this gives $|\Delta|\le\bar\Delta$. If $\Delta\le0$ then $\Psi(\varphi)-\Psi(\theta)\le0$. If $\Delta>0$, the midpoint rule gives $\int_\theta^\varphi h\le\Delta/D(m)+E$. From $\sin x\ge x-x^3/6$ we get $2\sin(\Delta/2)\ge\Delta(1-\Delta^2/24)>0$, and then $C$ gives $D(m)\ge\Delta(1-\bar\Delta^2/24)\sqrt{1-\eta/2}$, so $\Delta/D(m)\le(1-\bar\Delta^2/24)^{-1}(1-\eta/2)^{-1/2}$. Adding $E$ gives the claim.

(b) Let $g(\varphi)=4\sin^2\frac{\varphi-\theta}2(1-\eta/2)-D(\frac{\theta+\varphi}2)^2$ for $\varphi\in[\theta,\pi/2]$; it is continuous and $g(\theta)=-D(\theta)^2<0$, and $C(\theta,\varphi)$ is equivalent to $g(\varphi)\le0$. If $g(\pi/2)\le0$ take $\varphi=\pi/2$. Otherwise there is $\varphi\in(\theta,\pi/2)$ with $g(\varphi)=0$. Then $D(m)=2\sin(\Delta/2)\sqrt{1-\eta/2}\le\Delta$, so $\Delta/D(m)\ge1$, and by the midpoint rule and (a), $\Psi(\varphi)-\Psi(\theta)\ge\Delta/D(m)-\bar\Delta^3H/24\ge1-E$. ∎

**Lemma 2.4 (the first angle).**

$$\frac12\Bigl(1-\frac\eta2\Bigr)^{-1/2}\Bigl(1+\frac{\eta\theta_0^2}{\delta}\Bigr)^{-1/2}\ \le\ \Psi(\theta_0)\ \le\ \frac12\Bigl(1-\frac\eta2\Bigr)^{-1/2}\Bigl(1-\frac{\delta}{2-\eta}\Bigr)^{-1/2}.$$

*Proof.* Let $y=\sin\theta_0=\sqrt{\delta/(2-\eta)}$. Then $y\le\theta_0\le\tan\theta_0=y/\sqrt{1-y^2}$, and on $[0,\theta_0]$ we have $2\delta\le D(u)^2\le2\delta+2\eta\theta_0^2$ because $\sin^2u\le u^2$. Hence $\theta_0/\sqrt{2\delta+2\eta\theta_0^2}\le\Psi(\theta_0)\le\theta_0/\sqrt{2\delta}$. Finally $y/\sqrt{2\delta}=1/\sqrt{2(2-\eta)}=\tfrac12(1-\eta/2)^{-1/2}$. ∎

**Proposition 2.5 (bracket).** Let $\delta\in(0,b]$.
(i) If $T\le\Psi(\theta_0)+r(1-E)$, then $\delta$ is feasible, i.e. $\delta\ge\delta^*_r$.
(ii) If $\delta$ is feasible, then $T\le\Psi(\theta_0)+r(1+E')$.

*Proof.* (i) Starting from $\theta_0<\pi/2$, apply Lemma 2.3(b) as long as the current angle is below $\pi/2$, and once $\pi/2$ is reached stay there ($C(\pi/2,\pi/2)$ holds since its left side is $0$). If $\theta_r<\pi/2$, every one of the $r$ steps increased $\Psi$ by at least $1-E$, so $\Psi(\theta_r)\ge\Psi(\theta_0)+r(1-E)\ge T=\Psi(\pi/2)$, contradicting strict monotonicity of $\Psi$. So $\theta_r=\pi/2$ and Lemma 2.1 gives feasibility. (ii) Take a path from Lemma 2.1 and sum the bounds of Lemma 2.3(a) over the $r$ steps. ∎

## 3. The asymptotics

**Properties of $I$.** $I$ is continuous on $[0,\infty)\times(0,\infty)$, real-analytic on $\{(\lambda,\Phi):\Phi>0,\ \lambda>-\Phi\}$, strictly decreasing in each variable, and

$$\partial_\Phi I(\lambda,\Phi)=-\int_0^{\pi/2}\bigl(2(\lambda\sin^2u+\Phi)\bigr)^{-3/2}du<0 .$$

$I(\lambda,\Phi)\le(\pi/2)(2\Phi)^{-1/2}\to0$ as $\Phi\to\infty$. Since $\sin^2u\le u^2$, $I(\lambda,\Phi)\ge\int_0^{\pi/2}(2(\lambda u^2+\Phi))^{-1/2}du$, which equals $\pi/(2\sqrt{2\Phi})$ if $\lambda=0$ and $(2\lambda)^{-1/2}\operatorname{arsinh}\bigl(\tfrac\pi2\sqrt{\lambda/\Phi}\bigr)$ if $\lambda>0$; either way $I\to\infty$ as $\Phi\to0^+$. Hence $\Phi(\lambda)$ exists and is unique. Substituting shows the homogeneity

$$I(c^2\lambda,c^2\Phi)=I(\lambda,\Phi)/c\qquad(c>0). \tag{3.1}$$

**Scaling.** Fix $\lambda\ge0$ and let $t_r=2+\lambda/r^2$. Then $b_r=r^2/(r^2+\lambda)$, $\eta_r=\lambda/(r^2+\lambda)$, and $\lambda_r:=r^2\eta_r=\lambda-\lambda^2/(r^2+\lambda)$, so $0\le\lambda-\lambda_r\le\lambda^2/r^2$. Put $\Phi_r=r^2\delta^*_r$. For $\Phi>0$ and $\delta=\Phi/r^2$ we have $D_{\eta_r,\delta}(u)=r^{-1}\sqrt{2(\lambda_r\sin^2u+\Phi)}$, hence

$$T(\eta_r,\Phi/r^2)=r\,I(\lambda_r,\Phi). \tag{3.2}$$

**Lemma 3.0 (uniform bracket).** Let $\mathcal K=[\Phi_-,\Phi_+]\subset(0,\infty)$. There are $C=C(\lambda,\mathcal K)$ and $r_0=r_0(\lambda,\mathcal K)$ such that for all $r\ge r_0$ and $\Phi\in\mathcal K$:

(P1) if $I(\lambda_r,\Phi)\le1+\frac1{2r}-\frac C{r^2}$ then $\Phi\ge\Phi_r$;

(P2) if $\Phi\ge\Phi_r$ then $I(\lambda_r,\Phi)\le1+\frac1{2r}+\frac C{r^2}$.

*Proof.* Take $r_0$ so large that $r_0^2\ge2\lambda$, $\Phi_+/r_0^2\le\min(b_{r_0},\tfrac12)$ and $\bar\Delta^2\le12$ below. With $\eta=\eta_r\le\lambda/r^2\le\frac12$ and $\delta=\Phi/r^2$, $\Phi\in\mathcal K$, $r\ge r_0$:

* $D_{\max}=r^{-1}\sqrt{2(\lambda_r+\Phi)}\le r^{-1}\sqrt{2(\lambda+\Phi_+)}$, and $1-\eta/2\ge\frac34$, so $\bar\Delta\le a_1/r$ with $a_1=\frac{\pi}{\sqrt6}\sqrt{2(\lambda+\Phi_+)}$.
* $H=r\bigl(2\lambda_r(2\Phi)^{-3/2}+3\lambda_r^2(2\Phi)^{-5/2}\bigr)\le a_2r$ with $a_2=2\lambda(2\Phi_-)^{-3/2}+3\lambda^2(2\Phi_-)^{-5/2}$; hence $E\le a_1^3a_2/(24r^2)$.
* Using $(1-u)^{-1}\le1+2u$ for $0\le u\le\frac12$ and $(1-v)^{-1/2}\le1+v$ for $0\le v\le\frac12$, we get $E'\le(1+\bar\Delta^2/12)(1+\eta/2)-1+E\le a_3/r^2$ with $a_3$ depending only on $\lambda,\mathcal K$.
* In Lemma 2.4, $\theta_0^2\le y^2/(1-y^2)\le2\delta$ (as $y^2\le\delta\le\frac12$), so $\eta\theta_0^2/\delta\le2\eta\le2\lambda/r^2$; with $(1+w)^{-1/2}\ge1-w/2$ and $(1-\eta/2)^{-1/2}\ge1$ this gives $\Psi(\theta_0)\ge\frac12-\lambda/(2r^2)$. Similarly $\Psi(\theta_0)\le\frac12(1+\eta/2)(1+\delta)\le\frac12+a_4/r^2$.

By (3.2), Proposition 2.5(i) applies when $rI(\lambda_r,\Phi)\le\frac12-\frac{\lambda}{2r^2}+r-\frac{a_1^3a_2}{24r}$, which holds under the hypothesis of (P1) with $C\ge\lambda+a_1^3a_2/24$; feasibility of $\delta=\Phi/r^2$ means $\Phi\ge\Phi_r$. If $\Phi\ge\Phi_r$ then $\delta$ is feasible (Lemma 2.1, as $\delta\le b_r$), and Proposition 2.5(ii) gives $rI(\lambda_r,\Phi)\le\frac12+\frac{a_4}{r^2}+r+\frac{a_3}r$, which is (P2) for $C\ge a_3+a_4$. ∎

**Theorem 3.1.** For every fixed $\lambda\ge0$, $\Phi_r\to\Phi(\lambda)$ and $r^2(F_r(t_r)-t_r)\to\Phi(\lambda)$.

*Proof.* Let $0<\Phi_-<\Phi(\lambda)<\Phi_+$ and $\mathcal K=[\Phi_-,\Phi_+]$. Since $I$ is decreasing in $\Phi$, $I(\lambda,\Phi_+)<1<I(\lambda,\Phi_-)$. As $\lambda_r\to\lambda$ and $I$ is continuous, for large $r$ we have $I(\lambda_r,\Phi_+)\le1+\frac1{2r}-\frac C{r^2}$, so $\Phi_+\ge\Phi_r$ by (P1); and $I(\lambda_r,\Phi_-)\ge I(\lambda,\Phi_-)>1+\frac1{2r}+\frac C{r^2}$ (using $\lambda_r\le\lambda$), so $\Phi_-<\Phi_r$ by (P2). Hence $\Phi_r\to\Phi(\lambda)$. By (2.2), $r^2(F_r(t_r)-t_r)=\Phi_r/(b_r(b_r-\Phi_r/r^2))$ and the denominator is $1+O(r^{-2})$. ∎

**Theorem 3.2.** For every fixed $\lambda\ge0$, with $c_r=1+\frac1{2r}$,

$$r^2(F_r(t_r)-t_r)=c_r^{-2}\,\Phi(c_r^2\lambda)+O_\lambda(r^{-2})=\Phi(\lambda)+\frac{\lambda\Phi'(\lambda)-\Phi(\lambda)}r+O_\lambda(r^{-2}).$$

Equivalently, along $t=t_r$, $F_r(t)-t=(r+\frac12)^{-2}\,\Phi\bigl((r+\frac12)^2(t-2)\bigr)+O(r^{-4})$.

*Proof.* Let $\mathcal K=[\Phi(\lambda)/2,2\Phi(\lambda)]$, let $C$ be as in Lemma 3.0, and let $\mu>0$ be the minimum of $|\partial_\Phi I|$ over $[0,\lambda]\times\mathcal K$. Let $\tilde\Phi_r$ solve $I(\lambda_r,\tilde\Phi_r)=c_r$. By (3.1), $I(c_r^2\lambda_r,c_r^2\tilde\Phi_r)=1$, so $\tilde\Phi_r=c_r^{-2}\Phi(c_r^2\lambda_r)$; in particular $\tilde\Phi_r\to\Phi(\lambda)$ by continuity of $\Phi$ (§4), and for large $r$ the points $\tilde\Phi_r+C/(\mu r^2)$ and $\tilde\Phi_r-2C/(\mu r^2)$ lie in $\mathcal K$. By the mean value theorem, $I(\lambda_r,\tilde\Phi_r+C/(\mu r^2))\le c_r-C/r^2$, so $\Phi_r\le\tilde\Phi_r+C/(\mu r^2)$ by (P1); and $I(\lambda_r,\tilde\Phi_r-2C/(\mu r^2))\ge c_r+2C/r^2$, so $\tilde\Phi_r-2C/(\mu r^2)<\Phi_r$ by (P2). Thus $\Phi_r=c_r^{-2}\Phi(c_r^2\lambda_r)+O(r^{-2})$. Since $\Phi$ is $C^1$ near $\lambda$ and $|\lambda-\lambda_r|\le\lambda^2/r^2$, this equals $c_r^{-2}\Phi(c_r^2\lambda)+O(r^{-2})$, and multiplying by $1/(b_r(b_r-\delta^*_r))=1+O(r^{-2})$ gives the first formula. With $c_r^2=1+\frac1r+\frac1{4r^2}$ and $\Phi\in C^2$, $\Phi(c_r^2\lambda)=\Phi(\lambda)+\lambda\Phi'(\lambda)/r+O(r^{-2})$ and $c_r^{-2}=1-\frac1r+O(r^{-2})$, which gives the second. The last form is the first rewritten, since $r^2c_r^2=(r+\frac12)^2$ and $\lambda=r^2(t_r-2)$. ∎

Theorem A follows from Theorem 3.2 and the identity $\lambda\Phi'-\Phi=-\Phi K/E$ of Theorem B. Since $K(k)\ge E(k)$, the $1/r$ coefficient is at most $-\Phi(\lambda)<0$: the convergence is from below for large $r$ and the error is of exact order $1/r$.

## 4. The function $\Phi$

*Proof of Theorem B.* **Analyticity.** $I$ is real-analytic on $\{\Phi>0,\lambda>-\Phi\}$ with $\partial_\Phi I<0$, so by the analytic implicit function theorem the solution of $I(\lambda,\Phi)=1$ is a real-analytic function $\Phi(\lambda)$ on an open interval containing $[0,\infty)$.

**Derivative.** Differentiating $I(\lambda,\Phi(\lambda))=1$ gives

$$\Phi'(\lambda)=-\frac{\int_0^{\pi/2}\sin^2u\;w(u)\,du}{\int_0^{\pi/2}w(u)\,du},\qquad w(u)=(\lambda\sin^2u+\Phi(\lambda))^{-3/2}>0 .$$

Since $0<\sin^2u<1$ on $(0,\pi/2)$, $-1<\Phi'<0$. At $\lambda=0$, $w$ is constant and $\Phi'(0)=-\frac{\pi/4}{\pi/2}=-\frac12$; and $I(0,\Phi)=\frac\pi2(2\Phi)^{-1/2}=1$ gives $\Phi(0)=\pi^2/8$.

**Elliptic form.** Replace $u$ by $\pi/2-u$: $\lambda\cos^2u+\Phi=(\lambda+\Phi)(1-k^2\sin^2u)$ with $k^2=\lambda/(\lambda+\Phi)\in[0,1)$. Hence $I(\lambda,\Phi)=K(k)/\sqrt{2(\lambda+\Phi)}$ with $K(k)=\int_0^{\pi/2}(1-k^2\sin^2u)^{-1/2}du$. The equation $I=1$ becomes $\lambda+\Phi=\frac12K(k)^2$, so $\lambda=\frac12k^2K^2$ and $\Phi=\frac12(1-k^2)K^2$. The map $k\mapsto\frac12k^2K(k)^2$ is a continuous increasing bijection $[0,1)\to[0,\infty)$ because $K$ is increasing and $K(k)\to\infty$ as $k\to1$; so $k(\lambda)$ is well defined and the parametrisation is exact.

**Derivative in $k$.** Write $k'^2=1-k^2$ and use $\frac{dK}{dk}=\frac{E-k'^2K}{kk'^2}$, where $E(k)=\int_0^{\pi/2}(1-k^2\sin^2u)^{1/2}du$. Then for $0<k<1$

$$\frac{d\lambda}{dk}=kK^2+k^2K\frac{dK}{dk}=\frac{kKE}{k'^2},\qquad \frac{d\Phi}{dk}=-kK^2+k'^2K\frac{dK}{dk}=\frac{K(E-K)}k,$$

so $\Phi'(\lambda)=-k'^2(K-E)/(k^2E)$. Using $\lambda/k^2=K^2/2$,

$$\lambda\Phi'-\Phi=\frac{K^2}{2}\cdot\frac{k'^2(E-K)}{E}-\frac{k'^2K^2}2=-\frac{k'^2K^2}{2}\cdot\frac KE=-\Phi\,\frac KE ,$$

and the identity also holds at $k=0$ by continuity ($K(0)=E(0)=\pi/2$, and $\lambda\Phi'-\Phi\to-\Phi(0)$).

**Large $\lambda$.** As $k\to1$, $K(k)=\ln(4/k')+o(1)$ (DLMF §19.12). From $\lambda=\frac12k^2K^2$ we get $K=\sqrt{2\lambda}/k=\sqrt{2\lambda}\,(1+O(k'^2))$, and $k'^2\sqrt{2\lambda}=O(k'^2K)=O(k'^2\ln(1/k'))\to0$. Hence $\ln(4/k')=\sqrt{2\lambda}+o(1)$, i.e. $k'=4e^{-\sqrt{2\lambda}}(1+o(1))$, and $\Phi=\frac12k'^2K^2=k'^2\lambda/k^2=16\lambda e^{-2\sqrt{2\lambda}}(1+o(1))$. ∎

## 5. The endpoint $t=2$

**Proposition 5.1.** $F_r(2)=1+\sec\frac{\pi}{2r+1}$ for every $r\ge1$.

*Proof.* At $t=2$ we have $b=1$, $\eta=0$, $D\equiv\sqrt{2\delta}$ and $\sin\theta_0=\sqrt{\delta/2}$, so $2\sin\theta_0=\sqrt{2\delta}$. The condition $C(\theta,\varphi)$ reads $\sin(|\varphi-\theta|/2)\le\sin\theta_0$, i.e. $|\varphi-\theta|\le2\theta_0$ (both half-angles lie in $[0,\pi/2]$). A path from $\theta_0$ reaches $\pi/2$ in $r$ steps if and only if $\theta_0+2r\theta_0\ge\pi/2$ (take $\theta_i=\min(\theta_0+2i\theta_0,\pi/2)$). So $\delta^*_r=2\sin^2\frac{\pi}{2(2r+1)}=1-\cos\frac\pi{2r+1}$, $s_r(1)=\cos\frac{\pi}{2r+1}$, and $F_r(2)=1+\sec\frac\pi{2r+1}$. ∎

This agrees with $\bar\vartheta(C_{2r+1})=1+\sec\frac\pi{2r+1}$ (Lovász), as it must since $M_r(K_2)=C_{2r+1}$. It also agrees with Theorem 3.2 at $\lambda=0$: $\sec\frac\pi{2r+1}-1=\frac{\pi^2}{8}(r+\frac12)^{-2}+O(r^{-4})$.
