# The pattern $M_{11}$: the curve $X_1(11)$ and points of order eleven

We use the notation of [Reduction](ReductionToPointConfigurations.md): the completions of $M_{11}$ over a field $K$ correspond bijectively (Lemma 2.1 there) to
$$C'_{11}(K)=\{(x,z)\in K^2:\ F(x,z)=0,\ x,z\notin\{0,1\}\},\qquad F(x,z)=x^2z-x^2-xz^2+2x-1,$$
where we have dropped the condition $xz\ne2x-1$ because it is automatic: one checks $F=(x-1)^2(z-1)-z(xz-2x+1)$, so $xz=2x-1$ would give $F=(x-1)^2(z-1)\ne0$.

Let $E_{11}$ be the plane cubic $Y^2+Y=X^3-X^2$, i.e. $E(X,Y)=Y^2+Y-X^3+X^2=0$, with its unique point at infinity $O=(0:1:0)$. This is the curve $11a3$ of Cremona's tables [Cr], a model of the modular curve $X_1(11)$; its discriminant is $-11$. For a field $K$, $E_{11}(K)$ denotes the set of $K$-points of the projective cubic (including the singular point if $\operatorname{char}K=11$). Put $S_{11}=\{O,(0,0),(0,-1),(1,0),(1,-1)\}$; these are five distinct points over every field.

## 1. The bijection

**Theorem 1.1.** For every field $K$, the maps
$$\varphi(x,z)=\Big(\frac1z,\ \frac{(z-1)(x-z-1)}{z^2}\Big),\qquad \psi(X,Y)=\Big(\frac{1-X^2+Y}{X(1-X)},\ \frac1X\Big)$$
are inverse bijections between $C'_{11}(K)$ and $E_{11}(K)\setminus S_{11}$. Hence the number $N_{11}(q)$ of completions of $M_{11}$ over $\mathbb F_q$ is
$$N_{11}(q)=\#E_{11}(\mathbb F_q)-5\qquad\text{for every prime power }q.$$

*Proof.* We use the following identities in $\mathbb Z[x,z]$ and $\mathbb Z[X,Y]$ (and their consequences after clearing denominators).

(L1) $z^4E(\varphi(x,z))=(z-1)F(x,z)$. Indeed, with $M=(z-1)(x-z-1)$, $z^4E(\varphi)=M^2+Mz^2-z+z^2=M(M+z^2)+z(z-1)$, and $M+z^2=xz-x+1$, so this is $(z-1)\big[(x-z-1)(xz-x+1)+z\big]$, and $(x-z-1)(xz-x+1)+z=x^2z-x^2+2x-xz^2-1=F$.

(L2) $X^3(1-X)F(\psi(X,Y))=E(X,Y)$. Indeed, write $A=1-X^2+Y$, $x=A/(X(1-X))$, $z=1/X$, and $F=x^2(z-1)-x(z^2-2)-1$ with $z-1=(1-X)/X$, $z^2-2=(1-2X^2)/X^2$. Multiplying by $X^3(1-X)$ gives $A^2-A(1-2X^2)-X^3(1-X)=A(X^2+Y)-X^3+X^4$, and $A(X^2+Y)=X^2+Y-X^4+Y^2$; the sum is $Y^2+Y-X^3+X^2$.

(L3) $\psi(\varphi(x,z))=(x,z)$ for $z\notin\{0,1\}$: with $X=1/z$, $1-X^2+Y=(z^2-1+M)/z^2=x(z-1)/z^2$ and $X(1-X)=(z-1)/z^2$.

(L4) $\varphi(\psi(X,Y))=(X,Y)$ for $X\notin\{0,1\}$: with $z=1/X$, $z-1=(1-X)/X$ and $x-z-1=\big(A-(1-X)-X(1-X)\big)/(X(1-X))=Y/(X(1-X))$, so the second coordinate of $\varphi$ is $X^2\cdot\frac{1-X}{X}\cdot\frac{Y}{X(1-X)}=Y$.

(L5) $E(0,Y)=E(1,Y)=Y(Y+1)$, $E(X,X^2-1)=X^3(X-1)$, $E(X,X-1)=-X(X-1)^2$.

*$\varphi$ maps $C'_{11}(K)$ into $E_{11}(K)\setminus S_{11}$.* For $(x,z)\in C'_{11}$, $\varphi(x,z)$ is defined, lies on $E_{11}$ by (L1), and has $X=1/z\notin\{0,1\}$. By (L5) the affine points of $E_{11}$ with $X\in\{0,1\}$ are exactly the four affine points of $S_{11}$.

*$\psi$ maps $E_{11}(K)\setminus S_{11}$ into $C'_{11}(K)$.* Let $(X,Y)$ be an affine point not in $S_{11}$; then $X\notin\{0,1\}$ by (L5), so $\psi$ is defined, $z=1/X\notin\{0,1\}$, and $F(\psi(X,Y))=0$ by (L2). The first coordinate $x$ is $0$ iff $Y=X^2-1$, and is $1$ iff $Y=X-1$; by (L5) both would force $X\in\{0,1\}$.

By (L3) and (L4) the maps are mutually inverse. Finally $E_{11}(\mathbb F_q)$ consists of $O$ and the affine points, so $|C'_{11}(\mathbb F_q)|=\#E_{11}(\mathbb F_q)-5$. Nothing here uses smoothness. ∎

## 2. Point counts

**Corollary 2.1.** Let $\sum_{n\ge1}a_nq^n=q\prod_{n\ge1}(1-q^n)^2(1-q^{11n})^2$ be the newform of weight $2$ and level $11$. Then $N_{11}(p)=p-4-a_p$ for every prime $p$, and for $p\ne11$ and $k\ge1$, $N_{11}(p^k)=p^k-4-\alpha^k-\beta^k$ where $\alpha+\beta=a_p$, $\alpha\beta=p$. For $q=11^k$, $N_{11}(q)=q-5$.

*Proof.* For $p\ne11$ the curve has good reduction, $\#E_{11}(\mathbb F_p)=p+1-a_p(E_{11})$, and $\#E_{11}(\mathbb F_{p^k})=p^k+1-\alpha^k-\beta^k$ [Si, Thm. V.2.3.1]. The equality $a_p(E_{11})=a_p$ for the level-11 newform is the modularity of $E_{11}$ (Eichler–Shimura for the isogeny class $11a$; see [DS, Ch. 8]; isogenous curves have the same number of points over every finite field [Si, Ch. V §1]). For $p=11$: the point $(8,5)$ is singular modulo $11$ (as $2\cdot5+1\equiv0$, $8(2-3\cdot8)\equiv0$ and $E(8,5)=-418=-38\cdot11$), and the substitution $X=X'+8$, $Y=Y'+5$ turns the equation into $Y'^2=X'^3+X'^2$ modulo $11$. Over $\mathbb F_q$ with $q$ odd this curve has the affine point $(0,0)$ and, for $X'\ne0$, the points $(t^2-1,t(t^2-1))$ with $t=Y'/X'\ne\pm1$; so it has $q-1$ affine points and $\#E_{11}(\mathbb F_{11^k})=11^k$. Since $a_{11}=1$, the formula $N_{11}(11)=11-4-1$ holds as well. ∎

For example $a_2=-2$, $a_3=-1$, $a_5=1$, $a_7=-2$ give $N_{11}(2)=N_{11}(3)=N_{11}(5)=0$ and $N_{11}(7)=5$; directly, $(2y+1)^2=4x^3-4x^2+1$ has $2,2,0,0,2,2,1$ solutions $y$ for $x=0,\dots,6$ over $\mathbb F_7$, so $\#E_{11}(\mathbb F_7)=10$.

**Corollary 2.2.**

- (a) $5\mid N_{11}(q)$ if and only if $11\nmid q$.
- (b) $|N_{11}(q)-(q-4)|\le2\sqrt q$ for all $q$.
- (c) $N_{11}(p)$ is not a quasi-polynomial in $p$: there are no $m\ge1$, polynomials $P_0,\dots,P_{m-1}\in\mathbb Q[t]$ and $p_0$ with $N_{11}(p)=P_{p\bmod m}(p)$ for all primes $p>p_0$.

*Proof.* (a) If $11\nmid q$, $E_{11}$ is an elliptic curve over $\mathbb F_q$ with $O$ as origin. For $P=(0,0)$ the tangent at $P$ has slope $0$, giving $2P=(1,-1)$; the line through $P$ and $2P$ (slope $-1$) is tangent at $2P$, giving $3P=-2P=(1,0)$; the line $Y=0$ through $P$ and $3P$ is tangent at $P$, giving $4P=-P=(0,-1)$; so $5P=O$. All slopes have denominator $1$, so this holds in every characteristic $\ne11$, and $S_{11}$ is a subgroup of order $5$ of $E_{11}(\mathbb F_q)$. Hence $5\mid\#E_{11}(\mathbb F_q)$ and $5\mid N_{11}(q)$. If $q=11^k$ then $N_{11}(q)=q-5\equiv1\pmod 5$.
(b) Hasse's theorem [Si, Thm. V.1.1] for $11\nmid q$; for $q=11^k$, $N_{11}(q)=q-5$.
(c) This is Proposition 2.3 below, since $\#E_{11}(\mathbb F_p)=N_{11}(p)+5$ and the 2-division cubic of $E_{11}$ is $g(x)=4x^3-4x^2+1$. ∎

**Proposition 2.3.** Let $E/\mathbb Q$ be an elliptic curve given by an integral Weierstrass equation, and let $g(x)=4x^3+b_2x^2+2b_4x+b_6$, so that $(2y+a_1x+a_3)^2=g(x)$ on $E$. Suppose that $g$ is irreducible over $\mathbb Q$ with Galois group $S_3$. Then for no integer $k$ is $p\mapsto\#E(\mathbb F_p)-k$ a quasi-polynomial on primes.

*Proof.* Suppose $\#E(\mathbb F_p)-k=P_{p\bmod m}(p)$ for primes $p>p_0$. By Dirichlet's theorem there are infinitely many primes $p\equiv1\pmod m$, and by Hasse's theorem $|P_1(p)-p|\le2\sqrt p+|k|+1$ for them; a polynomial bounded by $O(\sqrt t)$ at infinitely many $t\to\infty$ is constant, so $P_1(t)=t+c$. Hence $\#E(\mathbb F_p)=p+c+k$ has a fixed parity for all large primes $p\equiv1\pmod m$.

For an odd prime $p$ of good reduction, $\#E(\mathbb F_p)$ is even iff $E(\mathbb F_p)$ has a point of order $2$ (Cauchy), iff some point has $2y+a_1x+a_3=0$, iff $g$ has a root in $\mathbb F_p$.

Let $L$ be the splitting field of $g$, with $\operatorname{Gal}(L/\mathbb Q)\cong S_3$. The field $L\cap\mathbb Q(\zeta_m)$ is abelian over $\mathbb Q$, hence contained in the fixed field of $A_3$; so $\operatorname{Gal}(L(\zeta_m)/\mathbb Q(\zeta_m))$, which is isomorphic to $\operatorname{Gal}(L/L\cap\mathbb Q(\zeta_m))$ by restriction, contains the elements of $A_3$. By the Chebotarev density theorem [Ne, Thm. VII.13.4] applied to $L(\zeta_m)/\mathbb Q$, there are infinitely many primes $p$ whose Frobenius is trivial, and infinitely many whose Frobenius lies in $\operatorname{Gal}(L(\zeta_m)/\mathbb Q(\zeta_m))$ and restricts to a $3$-cycle on $L$. All of them satisfy $p\equiv1\pmod m$. For $p$ not dividing $2\operatorname{disc}(g)$ and of good reduction, the factorization of $g$ modulo $p$ has the cycle type of the Frobenius (Dedekind); so $g$ splits completely modulo $p$ for the first family and is irreducible for the second. This contradicts the fixed parity. ∎

For $E_{11}$: $g(x)=4x^3-4x^2+1$ has no rational root (the candidates $\pm1,\pm\frac12,\pm\frac14$ give $1,-7,\frac12,-\frac12,\frac{13}{16},\frac{11}{16}$) and discriminant $-176=-16\cdot11$, not a square; so its Galois group is $S_3$.

## 3. Moduli interpretation

For $b,c\in K$ let $E_{b,c}$ be the cubic in *Tate normal form*
$$y^2+(1-c)xy-by=x^3-bx^2,$$
with the point $P=(0,0)$. Its discriminant is $\Delta(b,c)=b^3\big(16b^2-8bc^2-20bc+b+c(c-1)^3\big)$: with $a_1=1-c$, $a_2=a_3=-b$, $a_4=a_6=0$ one has $b_2=(1-c)^2-4b$, $b_4=-b(1-c)$, $b_6=b^2$, $b_8=-b^3$, and $\Delta=-b_2^2b_8-8b_4^3-27b_6^2+9b_2b_4b_6$ expands to this. The gradient of the equation at $P$ is $(0,-b)$, so $P$ is a nonsingular point iff $b\ne0$. For a Weierstrass cubic $C$ (possibly singular) let $C_{\mathrm{ns}}(K)$ be its group of nonsingular $K$-points with the chord–tangent law and origin $O$ [Si, Prop. III.2.5]. Isomorphisms of Weierstrass cubics are the admissible changes of variables $x=u^2x'+r$, $y=u^3y'+su^2x'+t$ ($u\in K^\times$); for elliptic curves these are all isomorphisms fixing $O$ [Si, Prop. III.3.1(b)].

**Lemma 3.1 (Tate normal form).** Let $C$ be a Weierstrass cubic over $K$ and $P\in C_{\mathrm{ns}}(K)$ with $P,2P,3P\ne O$. Then there is exactly one $(b,c)\in K^2$ such that some admissible change of variables takes $(C,P)$ to $(E_{b,c},(0,0))$; moreover $b\neq0$, and only one change of variables does so.

*Proof.* Translate $P$ to $(0,0)$, so $a_6=0$. The tangent at $P$ is the line $a_3y=a_4x$. It is not vertical, since a vertical tangent would give $2P=O$; so $a_3\ne0$. Replacing $y$ by $y+(a_4/a_3)x$ makes it $y=0$, i.e. $a_4=0$. The line $y=0$ meets $C$ where $x^2(x+a_2)=0$; if $a_2=0$ it meets $C$ only at $P$, so $3P=O$. Hence $a_2\ne0$. The admissible changes fixing $(0,0)$ have $r=t=0$, and they preserve $a_4=0$ iff $s\,a_3=0$ (the transformation rule is $u^4a_4'=a_4-sa_3+2ra_2-(t+rs)a_1+3r^2-2st$), i.e. iff $s=0$; what remains is $a_i'=a_i/u^i$. Now $a_2'=a_3'$ iff $u=a_3/a_2$, which fixes the change, and we set $b=-a_2'=-a_3'\ne0$, $c=1-a_1'$. Any change taking $(C,P)$ to a Tate normal form must be of this kind, which gives uniqueness. ∎

**Lemma 3.2 (the order-eleven condition).** Put $G(r,s)=r^2-rs(s^2-3s+4)+s$. Let $b\ne0$ and $P=(0,0)\in E_{b,c}$. Then $P$ has order $11$ in $(E_{b,c})_{\mathrm{ns}}(K)$ if and only if $c\ne0$, $b\ne c$, and $(r,s)=(b/c,\ c^2/(b-c))$ satisfies $r,s\notin\{0,1\}$ and $G(r,s)=0$. The maps $(b,c)\mapsto(b/c,c^2/(b-c))$ and $(r,s)\mapsto(rs(r-1),s(r-1))$ are inverse bijections between $\{b,c\ne0,\ b\ne c\}$ and $\{r\notin\{0,1\},\ s\ne0\}$.

*Proof.* *Chord rule.* Let $Q=(x_1,y_1)\in(E_{b,c})_{\mathrm{ns}}$ with $x_1\neq0$ (so $Q\ne\pm P$). On the line $y=\lambda x$, $\lambda=y_1/x_1$, the equation becomes $x\big(x^2-(b+\lambda^2+(1-c)\lambda)x+b\lambda\big)=0$, so the third intersection has $x_2=b\lambda/x_1=by_1/x_1^2$, and since $-(x,y)=(x,-y-(1-c)x+b)$,
$$P+Q=\big(x_2,\ b-(\lambda+1-c)x_2\big).$$
*Multiples.* The tangent at $P$ is $y=0$, meeting the cubic again at $(b,0)$, so $2P=(b,bc)$. The chord rule gives $3P=(c,b-c)$. Assume $c\ne0$, $b\ne c$ and write $b=rs(r-1)$, $c=s(r-1)$ (so $b/c=r$, $(b-c)/c=r-1$). Then, applying the chord rule each time to a point with nonzero $x$-coordinate,
$$4P=\big(r(r-1),\ r^2(r-1)(s-1)\big),\qquad 5P=\big(rs(s-1),\ rs^2(r-s)\big),$$
and, if $s\ne1$, $x(6P)=s(r-1)(r-s)/(s-1)^2$. (For $4P$: $\lambda=r-1$, $x_2=r(r-1)$, $y=rs(r-1)-(r-c)r(r-1)=r^2(r-1)(s-1)$. For $5P$: $\lambda=r(s-1)$, $\lambda+1-c=s-r+1$, $x_2=rs(s-1)$, $y=rs\big[(r-1)-(s-r+1)(s-1)\big]=rs^2(r-s)$. For $6P$: $x_2=b\,y(5P)/x(5P)^2$.) Moreover
$$x(5P)-x(6P)=\frac{s\big(r(s-1)^3-(r-1)(r-s)\big)}{(s-1)^2}=-\frac{s\,G(r,s)}{(s-1)^2},$$
since $r(s-1)^3-(r-1)(r-s)=rs^3-3rs^2+4rs-r^2-s$.

*Necessity.* Let $P$ have order $11$. If $c=0$ then $3P=(0,b)=-P$, so $4P=O$. If $b=c$ then $x(3P)=x(2P)$, so $3P=\pm2P$ and $P=O$ or $5P=O$. So $c\ne0$, $b\ne c$, hence $r\notin\{0,1\}$ and $s\ne0$. If $s=1$ then $x(5P)=0$, so $5P=\pm P$ and $4P=O$ or $6P=O$. So $s\ne1$.

*Sufficiency, and $G=0$.* If $r,s\notin\{0,1\}$, then $x(kP)\ne0$ for $k=2,3,4,5$, so $kP\notin\{O,P,-P\}$ for these $k$ and $P$ has order $\ge7$; in particular $6P\ne O$. Then $11P=O$ iff $5P=-6P$ iff $x(5P)=x(6P)$ (as $5P=6P$ is impossible), iff $G(r,s)=0$. An order $\ge7$ dividing $11$ is $11$.

The last statement is a direct computation: $rs(r-1)=b$ and $s(r-1)=c$ for $(r,s)=(b/c,c^2/(b-c))$, and conversely $b/c=r$, $c^2/(b-c)=s^2(r-1)^2/(s(r-1)^2)=s$. ∎

**Lemma 3.3.** The maps $(x,z)\mapsto(r,s)=\big(z/x,\ (z-1)/(x-1)\big)$ and $(r,s)\mapsto(x,z)=\big((s-1)/(s-r),\ r(s-1)/(s-r)\big)$ are inverse bijections between $C'_{11}(K)$ and $\mathcal X(K)=\{(r,s)\in K^2:r,s\notin\{0,1\},\ G(r,s)=0\}$.

*Proof.* We use three identities. Write $d=x-1$, $e=z-1$; then $F(x,z)=d^2e-de^2-e^2-e+d$.

(i) $x^2(x-1)^3\,G\big(z/x,(z-1)/(x-1)\big)=(x-z)^2F(x,z)$. With $r=z/x$, $s=e/d$, the left side is $z^2d^3-xze(e^2-3ed+4d^2)+ex^2d^2$. Substituting $x=d+1$, $z=e+1$, both sides expand to
$$d^4e-3d^3e^2+3d^2e^3-d^2e^2-3d^2e+d^3-de^4+2de^3+3de^2-e^4-e^3$$
(the right side as $(d^2-2de+e^2)(d^2e-de^2-e^2-e+d)$).

(ii) $(r-s)^3F\big((s-1)/(s-r),\,r(s-1)/(s-r)\big)=-(r-1)G(r,s)$. Put $D=s-r$. Then $d=x-1=(r-1)/D$ and $e=z-1=s(r-1)/D=sd$, so $F=d\big[(s-s^2)d^2-s^2d+(1-s)\big]=\frac{r-1}{D^3}\big[s(1-s)(r-1)^2-s^2(r-1)D+(1-s)D^2\big]$, and the bracket expands to $r^2-4rs+s+3rs^2-rs^3=G(r,s)$.

(iii) $F(x,x)=-(x-1)^2$ and $G(r,r)=-r(r-1)^3$.

If $(x,z)\in C'_{11}$ then $x\ne z$ by (iii), so $r=z/x\notin\{0,1\}$, $s=(z-1)/(x-1)\notin\{0,1\}$, and $G(r,s)=0$ by (i). If $(r,s)\in\mathcal X$ then $r\ne s$ by (iii); the image has $x\ne0$ (as $s\ne1$), $x-1=(r-1)/(s-r)\ne0$, $z=rx\ne0$ and $z-1=s(r-1)/(s-r)\ne0$, and $F=0$ by (ii). From $(x,z)$: $s-r=(z-x)/(x(x-1))$ and $s-1=(z-x)/(x-1)$, so $(s-1)/(s-r)=x$ and $r\cdot x=z$. From $(r,s)$: $z/x=r$ and $(z-1)/(x-1)=e/d=s$. ∎

**Lemma 3.4 (degenerate Tate curves).** Let $q$ be a power of a prime $p\ne11$. The number of $(b,c)\in\mathbb F_q^2$ with $b\ne0$, $\Delta(b,c)=0$ and $(0,0)$ of order $11$ in $(E_{b,c})_{\mathrm{ns}}(\mathbb F_q)$ is $5$ if $q\equiv\pm1\pmod{11}$ and $0$ otherwise.

*Proof.* By Lemma 3.1 these $(b,c)$ correspond bijectively to the isomorphism classes of pairs $(C,P)$, where $C$ is a singular Weierstrass cubic over $\mathbb F_q$ and $P\in C_{\mathrm{ns}}(\mathbb F_q)$ has order $11$. A singular Weierstrass cubic has a unique singular point, which is a node or a cusp [Si, Prop. III.1.4]; being unique it is fixed by Galois, hence $\mathbb F_q$-rational. If it is a cusp, $C_{\mathrm{ns}}(\mathbb F_q)\cong(\mathbb F_q,+)$ [Si, Prop. III.2.5] has no element of order $11$. So $C$ is nodal. Translating the node to the origin gives $a_3=a_4=a_6=0$, i.e. $C=C_{a,\beta}:\ y^2+axy+\beta x^2=x^3$, with nondegenerate tangent cone $y^2+axy+\beta x^2$. The node is *split* if the cone factors over $\mathbb F_q$; then $C_{\mathrm{ns}}(\mathbb F_q)\cong\mathbb F_q^\times$, cyclic of order $q-1$ [Si, Prop. III.2.5]. Otherwise it is *non-split*, and $C_{\mathrm{ns}}(\mathbb F_q)$ is isomorphic to the kernel of the norm $\mathbb F_{q^2}^\times\to\mathbb F_q^\times$ [Si, Exercise 3.5], cyclic of order $q+1$.

The changes of variables fixing the node are those with $r=t=0$; they take $C_{a,\beta}$ to $C_{a',\beta'}$ with
$$a'=(2s+a)/u,\qquad \beta'=(s^2+as+\beta)/u^2 .$$

*Two split (resp. two non-split) nodal cubics are isomorphic.* If $p$ is odd, take $s=-a/2$ to reach $a'=0$; then $y^2+\beta x^2=x^3$ and $y^2+\beta_1x^2=x^3$ are isomorphic when $\beta/\beta_1$ is a square (take $s=0$ and $u^2=\beta/\beta_1$), and the node is split iff $-\beta$ is a square. Since $\mathbb F_q^\times$ has exactly two square classes, there is one class of each kind. If $p=2$, nondegeneracy means $a\ne0$ (for $a=0$ the cone is a double line), and $u=a$ gives $a'=1$. With $a=1$ fixed the allowed changes have $u=1$, and $\beta'=\beta+s^2+s$. The cone $y^2+xy+\beta x^2$ factors iff $t^2+t=\beta$ has a solution, i.e. iff $\beta\in\wp(\mathbb F_q)$ where $\wp(t)=t^2+t$. The map $\wp$ is additive with kernel $\{0,1\}$, so $\wp(\mathbb F_q)$ has index $2$ in $\mathbb F_q$, and two values of $\beta$ in the same coset of $\wp(\mathbb F_q)$ give isomorphic curves. Again there is one class of each kind. Both kinds occur over every $\mathbb F_q$ (take $-\beta$ a square or a non-square, resp. $\beta\in\wp(\mathbb F_q)$ or not).

*Each nodal cubic has exactly two automorphisms*, the identity and the negation $(x,y)\mapsto(x,-y-ax)$. An automorphism fixes the node, so $r=t=0$, and we need $2s+a=au$, $s^2+as+\beta=\beta u^2$. If $p$ is odd, $s=a(u-1)/2$ and the second equation becomes $(u^2-1)(a^2-4\beta)/4=0$; nondegeneracy gives $a^2\ne4\beta$, so $u=\pm1$, $s\in\{0,-a\}$. If $p=2$, $a=au$ forces $u=1$, and $s^2+as=0$ gives $s\in\{0,a\}$. In both cases the two solutions are the identity and the negation.

Hence the isomorphism classes of pairs $(C,P)$ with $C$ nodal of a given kind are the orbits of negation on the points of order $11$ of a cyclic group of order $q\mp1$. Negation has no fixed point of order $11$, so each orbit has size $2$. A cyclic group of order $q-1$ (resp. $q+1$) has $10$ elements of order $11$ if $11\mid q-1$ (resp. $11\mid q+1$) and none otherwise. Since $q\equiv1$ and $q\equiv-1\pmod{11}$ exclude each other, the total is $5$ if $q\equiv\pm1\pmod{11}$ and $0$ otherwise. ∎

**Theorem 3.5.** Let $q$ be a power of a prime $p\ne11$. For a completion of $M_{11}$ over $\mathbb F_q$ with label coordinates $x$ (of column $c_2$) and $z$ (of column $c_4$), put
$$r=\frac zx,\qquad s=\frac{z-1}{x-1},\qquad b=rs(r-1),\qquad c=s(r-1).$$
This is a bijection from the completions of $M_{11}$ over $\mathbb F_q$ onto the set of $(b,c)\in\mathbb F_q^2$ with $b\ne0$ for which $(0,0)$ has order $11$ in $(E_{b,c})_{\mathrm{ns}}(\mathbb F_q)$. Exactly $5\cdot[q\equiv\pm1\pmod{11}]$ of these have $\Delta(b,c)=0$; the others correspond bijectively to the $\mathbb F_q$-isomorphism classes of pairs $(E',P')$ of an elliptic curve $E'/\mathbb F_q$ and a point $P'\in E'(\mathbb F_q)$ of exact order $11$. Consequently the number of such isomorphism classes is
$$\#E_{11}(\mathbb F_q)-5-5\cdot[q\equiv\pm1\pmod{11}].$$

*Proof.* Compose Lemma 2.1 of [Reduction](ReductionToPointConfigurations.md), Lemma 3.3 and Lemma 3.2 (note $b=rs(r-1)\ne0$ on $\mathcal X$). The elliptic case is Lemma 3.1 for nonsingular $E_{b,c}$; the degenerate count is Lemma 3.4. The final formula follows from Theorem 1.1. ∎

The final formula is the classical count of $\mathbb F_q$-points of the open modular curve $Y_1(11)$ (the curve $X_1(11)$ has five rational cusps and five cusps defined over $\mathbb Q(\zeta_{11})^+$); the proof above needs only Tate normal form and the structure of nonsingular points of singular cubics.

*Example.* Over $\mathbb F_7$ the point $(x,z)=(2,3)$ satisfies $F(2,3)=12-4-18+4-1=-7=0$, so it gives a completion of $M_{11}$ (with $y=1$, $w=4$). Then $r=3/2=5$, $s=2$, $(b,c)=(5,1)$, and $E_{5,1}$ is $y^2+2y=x^3+2x^2$ over $\mathbb F_7$. Writing it as $(y+1)^2=x^3+2x^2+1$, the right side takes the values $1,4,3,4,6,1,2$ at $x=0,\dots,6$, of which $1,4,4,1,2$ are nonzero squares; so $E_{5,1}(\mathbb F_7)$ has $10+1=11$ points and $(0,0)$ generates it. Since $7\not\equiv\pm1\pmod{11}$ and $N_{11}(7)=5$, the five completions over $\mathbb F_7$ are exactly the five isomorphism classes of elliptic curves over $\mathbb F_7$ with a point of order $11$.

## 4. Rational and local completions

**Corollary 4.1.** $M_{11}$ has no completion over $\mathbb Q$, but it has completions over $\mathbb R$ and over $\mathbb Q_p$ for every prime $p$.

*Proof.* The torsion subgroup $T$ of $E_{11}(\mathbb Q)$: the curve has good reduction at $2$ and $3$, and counting gives $\#\tilde E_{11}(\mathbb F_2)=\#\tilde E_{11}(\mathbb F_3)=5$ (over $\mathbb F_3$, $x=0,1$ give two points each and $x=2$ none). The subgroup of $T$ of order prime to $p$ injects into $\tilde E(\mathbb F_p)$ for $p$ of good reduction [Si, Prop. VII.3.1(b)], so $|T|$ divides $5$, and $T=S_{11}$. The rank of $E_{11}(\mathbb Q)$ is $0$ (Cremona's tables [Cr]; every elliptic curve over $\mathbb Q$ of conductor less than $37$ has rank $0$). So $E_{11}(\mathbb Q)=S_{11}$ and, by Theorem 1.1, there is no rational completion. Over $K=\mathbb R$ or $\mathbb Q_p$ the group $E_{11}(K)$ is infinite (over $\mathbb R$ it contains a circle; over $\mathbb Q_p$ it contains the formal-group points $\hat E(p^n\mathbb Z_p)$, which for large $n$ is isomorphic to the additive group $p^n\mathbb Z_p$ and so is infinite [Si, Prop. VII.2.2 and Thm. IV.6.4]), so $E_{11}(K)\setminus S_{11}\neq\varnothing$. ∎

The first statement is closely related to the theorem of Billing and Mahler (1940) that no elliptic curve over $\mathbb Q$ has a rational point of order $11$; the proof above uses instead the rank of $E_{11}$.

## References

- [Cr] J. E. Cremona, *Algorithms for Modular Elliptic Curves*, 2nd ed., Cambridge University Press, 1997.
- [DS] F. Diamond, J. Shurman, *A First Course in Modular Forms*, Graduate Texts in Mathematics 228, Springer, 2005.
- [Ne] J. Neukirch, *Algebraic Number Theory*, Grundlehren 322, Springer, 1999.
- [Si] J. H. Silverman, *The Arithmetic of Elliptic Curves*, 2nd ed., Graduate Texts in Mathematics 106, Springer, 2009.
