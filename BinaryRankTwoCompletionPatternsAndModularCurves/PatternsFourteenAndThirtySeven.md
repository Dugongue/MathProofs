# The patterns $M_{14}$ and $M_{37}$, and a Somos-4 sequence of rational completions

Notation as in [Reduction](ReductionToPointConfigurations.md). For a Weierstrass cubic $E$ and a field $K$, $E(K)$ is the set of $K$-points of the projective cubic, singular point included, and $O=(0:1:0)$ is its only point at infinity.

## 1. $M_{14}$ and the curve $14a4$

Let $E_{14}:\ Y^2+XY+Y=X^3-X$, i.e. $E_{14}(X,Y)=Y^2+XY+Y-X^3+X$. Its discriminant is $-28$ ($b_2=1$, $b_4=-1$, $b_6=1$, $b_8=0$, $\Delta=8-27-9$). This is the curve $14a4$ of Cremona's tables, a model of the modular curve $X_1(14)$; the modular interpretation is not used below. Put $S_{14}=\{O,(0,0),(0,-1),(1,0),(1,-2),(-1,0)\}$, which has $6$ distinct points if $\operatorname{char}K\ne2$ and $4$ if $\operatorname{char}K=2$.

By Lemma 2.1 of [Reduction](ReductionToPointConfigurations.md) the completions of $M_{14}$ correspond to
$$C'_{14}(K)=\{(x,z):G_{14}(x,z)=0,\ x\notin\{0,1,2\},\ z\notin\{0,1\}\},\qquad G_{14}=xz^2-x^2z+xz+x-2z .$$

**Theorem 1.1.** For every field $K$, the maps
$$\varphi_{14}(x,z)=\Big(\frac1{1-x},\ \frac{xz-x^2+2x-2}{(x-1)^2}\Big),\qquad \psi_{14}(X,Y)=\Big(\frac{X-1}{X},\ \frac{X^2+Y+1}{X(X-1)}\Big)$$
are inverse bijections between $C'_{14}(K)$ and $E_{14}(K)\setminus S_{14}$. Hence $N_{14}(q)=\#E_{14}(\mathbb F_q)-6$ for odd $q$ and $N_{14}(q)=\#E_{14}(\mathbb F_q)-4$ for even $q$.

*Proof.* Identities:

(K1) $(x-1)^4E_{14}(\varphi_{14}(x,z))=x\,G_{14}(x,z)$. Put $a=x-1$ and $N=xz-x^2+2x-2=(a+1)z-a^2-1$. Then $(x-1)^4E_{14}(\varphi_{14})=N^2-Na+Na^2+a-a^3=N^2+Na(a-1)-a(a-1)(a+1)$, and expanding in $z$ this is $(a+1)^2z^2-(a+1)(a^2+a+2)z+(a+1)^2$. On the other hand $G_{14}=(a+1)z^2-(a^2+a+2)z+(a+1)$, and $x=a+1$.

(K2) $X^3(X-1)\,G_{14}(\psi_{14}(X,Y))=E_{14}(X,Y)$. Put $Z'=X^2+Y+1$. With $x=(X-1)/X$, $a=x-1=-1/X$ and $a^2+a+2=(2X^2-X+1)/X^2$, the left side is $Z'^2-(2X^2-X+1)Z'+X^2(X-1)^2$, whose terms involving $Y$ add up to $Y^2+(X+1)Y$ and whose remaining terms are $(X^2+1)(X-X^2)+X^2(X-1)^2=X-X^3$.

(K3) $\psi_{14}\circ\varphi_{14}=\mathrm{id}$ where $x\notin\{0,1\}$: for $X=1/(1-x)$, $(X-1)/X=x$, $X^2+Y+1=xz/(x-1)^2$ and $X(X-1)=x/(x-1)^2$.

(K4) $\varphi_{14}\circ\psi_{14}=\mathrm{id}$ where $X\notin\{0,1\}$: $1/(1-x)=X$, and $xz-x^2+2x-2=xz-(x-1)^2-1=(X^2+Y+1)/X^2-1/X^2-1=Y/X^2$, while $(x-1)^2=1/X^2$.

(K5) $E_{14}(0,Y)=Y(Y+1)$, $E_{14}(1,Y)=Y(Y+2)$, $E_{14}(-1,Y)=Y^2$, $E_{14}(X,-X^2-1)=X^2(X-1)^2$, $E_{14}(X,-X-1)=-X(X-1)(X+1)$.

*Into.* On $C'_{14}$, $x\notin\{0,1,2\}$, so $\varphi_{14}$ is defined, lands on $E_{14}$ by (K1), and has $X=1/(1-x)\notin\{0,1,-1\}$; by (K5) every affine point of $S_{14}$ has $X\in\{0,1,-1\}$. Conversely let $Q=(X,Y)\in E_{14}(K)$ be affine, $Q\notin S_{14}$. By (K5) the affine points with $X\in\{0,1,-1\}$ are exactly those of $S_{14}$, so $X\notin\{0,\pm1\}$. Then $x=(X-1)/X\notin\{0,1\}$, and $x\ne2$ as $X\ne-1$. $z=0$ would mean $Y=-X^2-1$, forcing $X\in\{0,1\}$ by (K5); $z=1$ would mean $Y=-X-1$, forcing $X\in\{0,\pm1\}$. Finally $G_{14}(\psi_{14}(Q))=0$ by (K2). By (K3), (K4) the maps are inverse. In characteristic $2$, $(1,-2)=(1,0)=(-1,0)$. ∎

**Corollary 1.2.** $E_{14}(\mathbb Q)=S_{14}$; hence $M_{14}$ has no completion over $\mathbb Q$, while it has completions over $\mathbb R$ and over every $\mathbb Q_p$.

*Proof.* $E_{14}$ has good reduction at $3$ and $5$, with $\#\tilde E_{14}(\mathbb F_3)=6$ (two points over each of $x=0,1$, one over $x=2$, and $O$) and $\#\tilde E_{14}(\mathbb F_5)=6$ (two points over each of $x=0,1$, none over $x=2,3$, one over $x=4$, and $O$). By [Si, Prop. VII.3.1(b)] the order of the torsion subgroup divides $6$, and $S_{14}$ provides six rational points, so $E_{14}(\mathbb Q)_{\mathrm{tors}}=S_{14}$. The rank is $0$ (Cremona's tables [Cr]; conductor $14<37$). The local statement follows as in Corollary 4.1 of [Pattern eleven](PatternElevenAndElevenTorsion.md). ∎

## 2. $M_{37}$ and the curve $37a1$

Let $E_{37}:\ Y^2+Y=X^3-X$, $E(X,Y)=Y^2+Y-X^3+X$; its discriminant is $37$ ($b_2=0$, $b_4=-2$, $b_6=1$, $b_8=-1$, $\Delta=64-27$). This is the curve $37a1$, a model of $X_0^+(37)=X_0(37)/w_{37}$ [MSD], and the elliptic curve over $\mathbb Q$ of positive rank with smallest conductor [Cr]. Let $P=(0,0)$ and
$$S=\{O,(0,0),(0,-1),(1,0),(1,-1),(-1,-1),(-1,0),(2,2)\}.$$
By Lemma 2.1 of [Reduction](ReductionToPointConfigurations.md) the completions of $M_{37}$ correspond to
$$C'_{37}(K)=\{(x,z):G(x,z)=0,\ x\notin\{0,1,2\},\ z\notin\{0,1\},\ xz\ne2x-1\},\qquad G=xz^2-x^2z+x^2-2x+z .$$

**Theorem 2.1.** For every field $K$, the maps
$$\varphi(x,z)=\big(xz-x+1,\ (xz-x+1)(x-1)\big),\qquad\psi(X,Y)=\Big(\frac{X+Y}X,\ \frac{X^2+Y}{X+Y}\Big)$$
are inverse bijections between $C'_{37}(K)$ and $E_{37}(K)\setminus S$. Hence $N_{37}(q)=\#E_{37}(\mathbb F_q)-8$ if $p\ge5$, $-7$ if $p=3$, and $-5$ if $p=2$ ($q=p^k$).

*Proof.* Put $u=xz-x+1$. Identities:

(J1) $E(\varphi(x,z))=-x\,u\,G(x,z)$; (J2) $G=(z+1-x)u-1$. For (J2) expand $(z+1-x)(xz-x+1)$. For (J1), $E(\varphi)=u\big[u(x-1)^2+x-u^2\big]$, and by (J2) and $x(z+1-x)=u+2x-1-x^2$ we get $-xG=-(u+2x-1-x^2)u+x=u(x-1)^2+x-u^2$.

(J3) $(X+Y)\,G(\psi(X,Y))=-E(X,Y)$. For $(x,z)=\psi(X,Y)$ one finds $xz=(X^2+Y)/X$ and $u=X$, so $G=X(z+1-x)-1=X(X^2+Y)/(X+Y)-Y-1$, and $(X+Y)G=X^3-Y^2-X-Y$.

(J4) $\psi(\varphi(x,z))=(x,z)$ when $x\ne0$, $u\ne0$: $X=u$, $X+Y=ux$, and $(X^2+Y)/(X+Y)=(u+x-1)/x=z$.

(J5) $\varphi(\psi(X,Y))=(X,Y)$ when $X\ne0$, $X+Y\ne0$: $u=X$ and $X(x-1)=Y$.

(J6) $E(0,Y)=Y(Y+1)$, $E(X,-X)=-X^2(X-1)$, $E(X,0)=-X(X-1)(X+1)$, $E(X,X)=-X(X-2)(X+1)$, $E(X,-X^2)=X(X-1)^2(X+1)$, $E(X,X^2-X)=X^2(X-1)(X-2)$, $E(1,Y)=Y(Y+1)$. Under $\psi$: $x-1=Y/X$; $x=0\iff X+Y=0$; $x=2\iff Y=X$; $z=0\iff Y=-X^2$; $z=1\iff X^2=X$; $xz=2x-1\iff Y=X^2-X$.

*$\varphi$ maps $C'_{37}$ into $E\setminus S$.* By (J2), $u(z+1-x)=1$, so $X=u\ne0$; also $X+Y=ux\ne0$; by (J1) the point lies on $E$. The points of $S$ with $X\ne0$ and $X+Y\ne0$ are among $(1,0),(-1,0),(-1,-1),(2,2)$, on which the first coordinate of $\psi$ is $1,1,2,2$; but $\psi(\varphi(x,z))=(x,z)$ by (J4) and $x\notin\{1,2\}$.

*$\psi$ maps $E\setminus S$ into $C'_{37}$.* Let $Q=(X,Y)\notin S$ be affine. The points with $X=0$ are $(0,0),(0,-1)$, and those with $X+Y=0$ have $X\in\{0,1\}$, i.e. are $(0,0),(1,-1)$; so $\psi(Q)$ is defined and $G(\psi(Q))=0$ by (J3). Using (J6): $x\ne0$; $x=1$ would give $Y=0$, $Q\in\{(0,0),(\pm1,0)\}$; $x=2$ would give $Q\in\{(0,0),(2,2),(-1,-1)\}$; $z=0$ would give $Q\in\{(0,0),(1,-1),(-1,-1)\}$; $z=1$ would give $X\in\{0,1\}$; $xz=2x-1$ would give $Q\in\{(0,0),(1,0),(2,2)\}$. All these lie in $S$.

By (J4), (J5) the maps are inverse. All identities are over $\mathbb Z$, so this holds in every characteristic. Counting distinct points of $S$ modulo $p$: for $p\ge5$ the $X$-values $0,1,-1,2$ are distinct, giving $8$ points; for $p=3$, $(2,2)=(-1,-1)$, giving $7$; for $p=2$, $(2,2)=(0,0)$, $(-1,-1)=(1,-1)$, $(-1,0)=(1,0)$, giving $5$. ∎

**The multiples of $P$.** On $E_{37}$, $-(X,Y)=(X,-Y-1)$. The tangent at $P$ has slope $(3\cdot0-1)/(2\cdot0+1)=-1$, so $2P=(1,0)$; the chord through $P,2P$ has slope $0$, so $3P=(-1,-1)$; the tangent at $2P$ has slope $(3-1)/1=2$, so $4P=(2,-3)$. All slopes have denominator $1$, so in every characteristic $\ne37$ (where $E_{37}$ is an elliptic curve) $S=\{kP:-4\le k\le3\}$, with $-P=(0,-1)$, $-2P=(1,-1)$, $-3P=(-1,0)$, $-4P=(2,2)$. Over $\mathbb Q$ also $5P=(\frac14,-\frac58)$ (chord through $P$ and $4P$ of slope $-\frac32$).

**Corollary 2.2.** For primes $p\ge5$, $N_{37}(p)=p-7-a_p$, where $a_p$ are the coefficients of the weight-2 newform of level $37$ whose $L$-function vanishes at $s=1$; also $N_{37}(2)=N_{37}(3)=0$, and $|N_{37}(p)-(p-7)|\le2\sqrt p$. For primes $p$, $N_{14}(p)=p-5-a_p(f_{14})$ for odd $p$, with $f_{14}$ the newform of level $14$. Moreover $N_{37}(p)$ is not a quasi-polynomial in $p$.

*Proof.* For $p\nmid N$ (the conductor), $\#E(\mathbb F_p)=p+1-a_p$; for $p\,\|\,N$ the reduction of the minimal model is multiplicative, $\#E_{\mathrm{ns}}(\mathbb F_p)=p-a_p$ with $a_p=\pm1$, and adding the node gives again $p+1-a_p$. The identification of $a_p(E)$ with the newform coefficients is the modularity of these curves [DS, Ch. 8]. Directly, $\#E_{37}(\mathbb F_2)=5$ and $\#E_{37}(\mathbb F_3)=7$, so $N_{37}(2)=N_{37}(3)=0$. The Hasse bound gives the inequality. For the last statement apply Proposition 2.3 of [Pattern eleven](PatternElevenAndElevenTorsion.md): the 2-division cubic of $E_{37}$ is $4x^3-4x+1$, which has no rational root (the candidates $\pm1,\pm\frac12,\pm\frac14$ give $1,1,-\frac12,\frac52,\frac1{16},\frac{31}{16}$) and discriminant $592=16\cdot37$, not a square. ∎

## 3. Translation by $P$

**Proposition 3.1.** Let $\operatorname{char}K\ne37$, $(x,z)\in C'_{37}(K)$, $Q=\varphi(x,z)$, and put $w=x(z-1)/(x-1)$.

- (a) $Q+P=\varphi(T(x,z))$ with $T(x,z)=\big(\tfrac{x-1}{x(z-1)},\ 1-x\big)=\big(\tfrac1w,\ 1-x\big)$. If $Q+P\notin S$, then $\psi(Q+P)=T(x,z)$.
- (b) If $-P-Q\notin S$, the first coordinate of $\psi(-P-Q)$ is $x$.

*Proof.* $Q=(X,Y)=(u,u(x-1))$ with $X\ne0$. The line through $P$ and $Q$ is $Y=\lambda X$ with $\lambda=x-1$; on it the equation of $E$ becomes $X\big(X^2-\lambda^2X-(\lambda+1)\big)=0$, so the third intersection is $R=(\lambda^2-u,\lambda(\lambda^2-u))$ and $Q+P=-R=(x_R,-\lambda x_R-1)$ with $x_R=\lambda^2-u=x(x-1-z)$.

Write $T(x,z)=(x',z')$; it is defined because $x\ne0$, $z\ne1$. Then $u'=x'z'-x'+1=-x'x+1=(z-x)/(z-1)$, and
$$x(x-1-z)(z-1)-(z-x)=-G(x,z),$$
so on $G=0$ the first coordinates agree: $u'=x_R$. For the second coordinates we need $u'(x'-1)=-(x-1)u'-1$, i.e. $u'(x'+x-2)=-1$. Here $x'+x-2=(x^2z-x^2-2xz+3x-1)/(x(z-1))$, and
$$(z-x)(x^2z-x^2-2xz+3x-1)+x(z-1)^2=(x-1)G(x,z),$$
as both sides expand to $x^2z^2-x^3z+x^3+x^2z-xz^2-3x^2+xz+2x-z$. So $\varphi(T(x,z))=Q+P$ on $C'_{37}$. If $Q+P\notin S$, it is affine with nonzero $X$-coordinate $u'$, and $x'=(x-1)/(x(z-1))\ne0$, so (J4) applies to $T(x,z)$ and gives $\psi(Q+P)=\psi(\varphi(T(x,z)))=T(x,z)$.

(b) $-P-Q=R$. If $R\notin S$ then $X_R\ne0$ and $Y_R/X_R=\lambda$, so the first coordinate of $\psi(R)$ is $(X_R+Y_R)/X_R=1+\lambda=x$. ∎

## 4. The rational completions of $M_{37}$

Define rational numbers $W_n$ ($n\in\mathbb Z$) by $W_0=0$, $W_1=W_2=1$, $W_3=-1$, $W_4=1$, $W_{-n}=-W_n$, and
$$W_{n+2}W_{n-2}=W_{n+1}W_{n-1}+W_n^2\qquad(n\ge3),$$
as long as the divisions are possible (we show below that $W_n\ne0$ for all $n\ne0$). The first terms are
$$0,1,1,-1,1,2,-1,-3,-5,7,-4,-23,29,59,129,-314,\dots$$
(These are integers, by the Laurent phenomenon for Somos-4 [FZ]; integrality is not used.) For $m$ with $W_mW_{m+1}\ne0$ put
$$\xi_m=-\frac{W_{m-1}W_{m+2}}{W_mW_{m+1}} .$$

**Theorem 4.1.** (1) For every integer $n$ with $n\ge4$ or $n\le-5$ there is exactly one completion $X^{(n)}$ of $M_{37}$ over $\mathbb Q$ whose label coordinates are
$$x=\xi_n,\quad y=\frac{W_{n-2}W_{n+3}}{W_nW_{n+1}},\quad z=-\frac{W_{n-3}W_{n+2}}{W_{n-1}W_n},\quad w=-\frac{W_{n+1}W_{n+2}}{W_nW_{n+3}},$$
all denominators being nonzero; the $X^{(n)}$ are pairwise distinct, and $X^{(n)}$ corresponds to the point $nP$ under Theorem 2.1. The numbers $x_m=\xi_m$ satisfy $\xi_{m+1}\xi_m\xi_{m-1}=1-\xi_m$ and $\xi_{-1-m}=\xi_m$ wherever defined, and $z=1-\xi_{n-1}$, $w=1/\xi_{n+1}$.

(2) Since $E_{37}(\mathbb Q)=\mathbb Z\cdot P$ [Cr], the $X^{(n)}$ are all the rational completions of $M_{37}$.

*Proof.* *Torsion.* $E_{37}$ has good reduction at $2$ and $3$ with $\#\tilde E(\mathbb F_2)=5$ and $\#\tilde E(\mathbb F_3)=7$. By [Si, Prop. VII.3.1(b)] a rational torsion point of prime order $\ell$ would give $\ell\mid5$ if $\ell\ne2$ and $\ell\mid 7$ if $\ell\ne3$, impossible. So $E_{37}(\mathbb Q)_{\mathrm{tors}}=0$, $P$ has infinite order, the points $nP$ are pairwise distinct, and $nP\notin S$ iff $n\notin[-4,3]$.

For $n\notin[-4,3]$ let $(x(n),z(n))=\psi(nP)\in C'_{37}(\mathbb Q)$. By Proposition 3.1:

- (R1) $z(n)=1-x(n-1)$ whenever $n-1,n\notin[-4,3]$ (apply (a) to $Q=(n-1)P$);
- (R2) $x(n+1)=\dfrac{x(n)-1}{x(n)(z(n)-1)}$ whenever $n,n+1\notin[-4,3]$;
- (R3) $x(-1-n)=x(n)$ for $n\notin[-4,3]$ (apply (b) to $Q=nP$; note $-1-n\notin[-4,3]$).

For $n\ge5$, (R1) and (R2) give $x(n+1)x(n)x(n-1)=1-x(n)$. The initial values are $\psi(4P)=\psi(2,-3)=(-\frac12,-1)$ and $\psi(5P)=\psi(\frac14,-\frac58)=(-\frac32,\frac32)$.

*Identities for $W$.* Put $S_4(c)=W_{c+2}W_{c-2}-W_{c+1}W_{c-1}-W_c^2$ and $D_n=W_{n+3}W_{n-2}+W_{n+2}W_{n-1}+W_{n+1}W_n$.

- (W1) $S_4(c)=0$ for all $c$ for which the terms are defined: for $c\ge3$ by definition; $S_4(2)=0-(-1)-1$, $S_4(1)=(-1)(-1)-0-1$, $S_4(0)=1\cdot(-1)-1\cdot(-1)-0$ all vanish; and oddness of $W$ gives $S_4(-c)=S_4(c)$.
- (W2) $D_nW_{n-1}-D_{n-1}W_{n+1}=W_{n-2}S_4(n+1)-W_{n+2}S_4(n-1)$ identically: both sides equal $W_{n+3}W_{n-2}W_{n-1}+W_{n+2}W_{n-1}^2-W_{n+2}W_{n+1}W_{n-3}-W_{n+1}^2W_{n-2}$.
- (W3) $D_0=1-1+0$, $D_1=-1+0+1$, $D_2=0+1-1$, $D_3=-1+2-1$, $D_4=-3+1+2$ all vanish, and oddness gives $D_{-m}=D_{m-1}$.

*Claim.* For every $n\ge5$: $W_m\ne0$ for $1\le m\le n+2$; $D_m=0$ for $0\le m\le n-1$; $x(n-1)=\xi_{n-1}$ and $x(n)=\xi_n$.

For $n=5$: $W_1,\dots,W_7=1,1,-1,1,2,-1,-3$; $D_0,\dots,D_4=0$; $\xi_4=-W_3W_6/(W_4W_5)=-\frac12=x(4)$ and $\xi_5=-W_4W_7/(W_5W_6)=-\frac32=x(5)$. Step $n\to n+1$: $W_{n+3}$ is defined since $W_{n-1}\ne0$. By (W1), (W2), $D_nW_{n-1}=D_{n-1}W_{n+1}=0$, so $D_n=0$. Then
$$1-\xi_n=\frac{W_nW_{n+1}+W_{n-1}W_{n+2}}{W_nW_{n+1}}=-\frac{W_{n-2}W_{n+3}}{W_nW_{n+1}},\qquad \xi_n\xi_{n-1}=\frac{W_{n-2}W_{n+2}}{W_n^2},$$
so $x(n+1)=(1-\xi_n)/(\xi_n\xi_{n-1})=-W_nW_{n+3}/(W_{n+1}W_{n+2})=\xi_{n+1}$. As $(x(n+1),z(n+1))\in C'_{37}$, $x(n+1)\ne0$, hence $W_{n+3}\ne0$. This proves the claim.

Hence $x(n)=\xi_n$ for $n\ge4$, $W_m\ne0$ for all $m\ne0$, and $D_m=0$ for all $m$ (by (W3) for negative $m$). The same computation gives $\xi_{m+1}\xi_m\xi_{m-1}=1-\xi_m$ for all $m$ where defined. Reversing the four signs shows $\xi_{-1-m}=\xi_m$, so by (R3) $x(n)=\xi_n$ also for $n\le-5$.

*The other coordinates.* For $n\ge5$ or $n\le-5$, (R1) gives $z(n)=1-\xi_{n-1}=-W_{n-3}W_{n+2}/(W_{n-1}W_n)$ (using $D_{n-1}=0$); for $n=4$, $z(4)=-1$, which is the same formula ($-W_1W_6/(W_3W_4)=-1$). So $z-1=-\xi_{n-1}$ in all cases. Then $y=x-1=\xi_n-1=W_{n-2}W_{n+3}/(W_nW_{n+1})$, and
$$w=\frac{x(z-1)}{x-1}=\frac{-\xi_n\xi_{n-1}}{\xi_n-1}=-\frac{W_{n+1}W_{n+2}}{W_nW_{n+3}}=\frac1{\xi_{n+1}} .$$

*Conclusion.* By Theorem 2.1 and Lemma 2.1 of [Reduction](ReductionToPointConfigurations.md), each $nP$ with $n\notin[-4,3]$ gives exactly one completion $X^{(n)}$, with the stated coordinates, and distinct $n$ give distinct completions. For (2), every rational completion corresponds to a point of $E_{37}(\mathbb Q)\setminus S$, and if $E_{37}(\mathbb Q)=\mathbb ZP$ these are the $nP$ with $n\notin[-4,3]$. ∎

The first values of $(x,z)$ for $n=4,\dots,9$ are $(-\frac12,-1)$, $(-\frac32,\frac32)$, $(\frac{10}3,\frac52)$, $(\frac7{15},-\frac73)$, $(\frac{12}{35},\frac8{15})$, $(\frac{115}{28},\frac{23}{35})$. For $n=4$ the label coordinates are $(x,y,z,w)=(-\frac12,-\frac32,-1,-\frac23)$, and the completion is

| | $c_1$ | $c_2$ | $c_3$ | $c_4$ | $c_5$ | $c_6$ | $c_7$ | $c_8$ |
|---|---|---|---|---|---|---|---|---|
| $r_1$ | $1$ | $\frac13$ | $1$ | $\frac12$ | $\frac13$ | $0$ | $-\frac25$ | $-1$ |
| $r_2$ | $1$ | $1$ | $\frac53$ | $1$ | $\frac56$ | $1$ | $0$ | $-1$ |
| $r_3$ | $0$ | $1$ | $1$ | $\frac34$ | $\frac34$ | $\frac32$ | $\frac35$ | $0$ |
| $r_4$ | $3$ | $1$ | $3$ | $\frac32$ | $1$ | $0$ | $-\frac65$ | $-3$ |
| $r_5$ | $1$ | $1$ | $\frac53$ | $1$ | $\frac56$ | $1$ | $0$ | $-1$ |
| $r_6$ | $0$ | $\frac43$ | $\frac43$ | $1$ | $1$ | $2$ | $\frac45$ | $0$ |
| $r_7$ | $-\frac32$ | $\frac16$ | $-\frac56$ | $-\frac14$ | $0$ | $1$ | $1$ | $\frac32$ |
| $r_8$ | $-1$ | $\frac23$ | $0$ | $\frac14$ | $\frac5{12}$ | $\frac32$ | $1$ | $1$ |
| $r_9$ | $-1$ | $\frac13$ | $-\frac13$ | $0$ | $\frac16$ | $1$ | $\frac45$ | $1$ |

One checks directly that it agrees with $M_{37}$ at all $29$ observed positions and has rank $2$: rows $r_2,r_3$ are independent, and $r_1=r_2-\frac23r_3$, $r_4=3r_1$, $r_5=r_2$, $r_6=\frac43r_3$, $r_7=-\frac32r_2+\frac53r_3$, $r_8=-r_2+\frac53r_3$, $r_9=-r_2+\frac43r_3$. The cross-ratio of Remark 1.3 of [Reduction](ReductionToPointConfigurations.md) on rows $r_2,r_3$ returns $x=\frac{(1/2)(-3/5)}{(-1)(-3/5)}=-\frac12$.

**Remarks.** (i) The relation $D_n=0$ says that $W$ also satisfies the Somos-5 relation $W_{n+3}W_{n-2}=-W_{n+2}W_{n-1}-W_{n+1}W_n$, and $\xi_{n+1}\xi_n\xi_{n-1}=1-\xi_n$ is the corresponding QRT-type map; since $z=1-\xi_{n-1}$, the rational orbit lies on the curve $G(b,1-a)=0$ in the variables $(a,b)=(\xi_{n-1},\xi_n)$. That an elliptic divisibility sequence satisfies Somos relations of every order is known [vdPS], [Ho], [Wa]; here the proof is self-contained. (ii) The sequence $|W_{2m-5}|$ ($m\ge1$) is the classical Somos-4 sequence $1,1,1,1,2,3,7,23,59,314,\dots$, which is well known to arise from the odd multiples of $(0,0)$ on $37a1$. (iii) By the quadratic growth of heights in elliptic divisibility sequences [EvdPSW, Ch. 10], the entries of $X^{(n)}$ have height $\exp(\Theta(n^2))$, so rational completions are very sparse; this is quoted, not proved here.

## References

- [Cr] J. E. Cremona, *Algorithms for Modular Elliptic Curves*, 2nd ed., Cambridge University Press, 1997.
- [DS] F. Diamond, J. Shurman, *A First Course in Modular Forms*, Graduate Texts in Mathematics 228, Springer, 2005.
- [EvdPSW] G. Everest, A. van der Poorten, I. Shparlinski, T. Ward, *Recurrence Sequences*, Mathematical Surveys and Monographs 104, AMS, 2003.
- [FZ] S. Fomin, A. Zelevinsky, *The Laurent phenomenon*, Adv. in Appl. Math. 28 (2002), 119–144.
- [Ho] A. N. W. Hone, *Elliptic curves and quadratic recurrence sequences*, Bull. London Math. Soc. 37 (2005), 161–171.
- [MSD] B. Mazur, P. Swinnerton-Dyer, *Arithmetic of Weil curves*, Invent. Math. 25 (1974), 1–61.
- [Si] J. H. Silverman, *The Arithmetic of Elliptic Curves*, 2nd ed., Graduate Texts in Mathematics 106, Springer, 2009.
- [vdPS] A. J. van der Poorten, C. S. Swart, *Recurrence relations for elliptic sequences: every Somos 4 is a Somos $k$*, Bull. London Math. Soc. 38 (2006), 546–554.
- [Wa] M. Ward, *Memoir on elliptic divisibility sequences*, Amer. J. Math. 70 (1948), 31–74.
