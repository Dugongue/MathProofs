# Analytic rank versus geometric rank in codimension at most four

## 1. Setting

Let $\mathbb F=\mathbb F_q$ and let $T$ be a $3$-tensor over $\mathbb F$, viewed as a bilinear map $B:\mathbb F^a\times\mathbb F^b\to\mathbb F^c$. Write $M(x)$ for the $c\times b$ matrix with $M(x)y=B(x,y)$ and $N(y)$ for the $c\times a$ matrix with $N(y)x=B(x,y)$; their entries are linear forms with coefficients in $\mathbb F$. Let
$$Z=Z_T=\{(x,y)\in\mathbb A^a\times\mathbb A^b: B(x,y)=0\},$$
an affine variety over $\overline{\mathbb F}$ (we identify varieties with their $\overline{\mathbb F}$-points). The *geometric rank* is $\operatorname{GR}(T)=a+b-\dim Z$ (S. Kopparty, G. Moshkovitz and J. Zuiddam, *Geometric rank of tensors and subrank of matrix multiplication*, Discrete Analysis 2023, arXiv:2002.09472). Counting by fibres,
$$\#Z(\mathbb F_q)=\sum_{x\in\mathbb F^a}q^{\,b-\operatorname{rk}M(x)}=\sum_{y\in\mathbb F^b}q^{\,a-\operatorname{rk}N(y)},$$
and the analytic rank is $\operatorname{AR}_{\mathbb F_q}(T)=a+b-\log_q\#Z(\mathbb F_q)$. A *top component* is an irreducible component of $Z$ of dimension $a+b-\operatorname{GR}(T)$.

Frobenius $\operatorname{Fr}$ acts on $\overline{\mathbb F}$-points coordinatewise. A closed subvariety $D\subseteq\mathbb A^a\times\mathbb A^b$ is called *rational* if it is irreducible (over $\overline{\mathbb F}$) and $\operatorname{Fr}(D)=D$, i.e. it is defined over $\mathbb F$ and geometrically irreducible.

The question we study is:

> **(Q)** If $Z_T$ has a rational top component, is $\#Z_T(\mathbb F_q)\ge q^{a+b-\operatorname{GR}(T)}$, i.e. $\operatorname{AR}_{\mathbb F_q}(T)\le\operatorname{GR}(T)$?

The preprint *Analytic rank oscillation of order-three tensors* (Hexagon 2612.04006) asks whether, for tensors with a rational top component and fixed $q$, $\operatorname{AR}_{\mathbb F_q}(T)\le\operatorname{GR}(T)+o(1)$. This is equivalent to (Q): for the direct sum $T^{\oplus k}$ one has $Z_{T^{\oplus k}}=Z_T^k$, so $\#Z$ is multiplied and $\operatorname{GR}$, $\operatorname{AR}$ are added, and $C^k$ is a rational top component of $Z_T^k$ if $C$ is one of $Z_T$; a fixed positive excess $\operatorname{AR}-\operatorname{GR}$ therefore grows linearly in $k$.

Our main result is the following statement about arbitrary rational subvarieties of $Z$.

**Theorem 5.1.** Let $D\subseteq Z_T$ be a rational closed subvariety of codimension $h\le4$ in $\mathbb A^a\times\mathbb A^b$. Then $\#Z_T(\mathbb F_q)\ge q^{a+b-h}$.

**Corollary 5.2.** If $\operatorname{GR}(T)\le4$ and $Z_T$ has a rational top component, then $\operatorname{AR}_{\mathbb F_q}(T)\le\operatorname{GR}(T)$. This holds over every finite field, including $\mathbb F_2$.

## 2. Saturated subvarieties and basic counts

For an irreducible closed $D\subseteq Z$ let $Y_X$, $Y_Y$ be the closures of its projections to $\mathbb A^a$, $\mathbb A^b$, with codimensions $d_X,d_Y$. Let $\rho_X$ be the generic (maximal) rank of $M$ on $Y_X$, and $Y_X^\circ\subseteq Y_X$ the dense open set where $\operatorname{rk}M=\rho_X$. Put
$$E_X(D)=\{(x,y): x\in Y_X^\circ,\ M(x)y=0\},$$
and define $\rho_Y$, $Y_Y^\circ$, $E_Y(D)=\{(x,y):y\in Y_Y^\circ,\ N(y)x=0\}$ symmetrically. Finally let $R_X$, $R_Y$ be the generic ranks of $M$ on all of $\mathbb A^a$ and of $N$ on all of $\mathbb A^b$.

**Lemma 2.1.** $E_X(D)$ is irreducible, contained in $Z$, and its closure contains $D$. If $D$ is rational, so is $\overline{E_X(D)}$. The same holds for $E_Y(D)$.

*Proof.* $E_X(D)$ is a vector bundle of rank $b-\rho_X$ over the irreducible variety $Y_X^\circ$, hence irreducible, and clearly $E_X(D)\subseteq Z$. The projection of $D$ is constructible and dense in $Y_X$, so $D\cap(Y_X^\circ\times\mathbb A^b)$ is a non-empty open subset of $D$; it lies in $E_X(D)$ because the fibre of $D$ over $x$ lies in $\ker M(x)$. As $D$ is irreducible, $D\subseteq\overline{E_X(D)}$. If $\operatorname{Fr}(D)=D$, then $\operatorname{Fr}(Y_X)=Y_X$, and since $M$ has coefficients in $\mathbb F$ we have $\ker M(\operatorname{Fr}x)=\operatorname{Fr}(\ker M(x))$ and $\operatorname{Fr}(Y_X^\circ)=Y_X^\circ$; so $\operatorname{Fr}(E_X(D))=E_X(D)$. ∎

Call $D$ *saturated* if $D=\overline{E_X(D)}=\overline{E_Y(D)}$.

**Lemma 2.2.** Every irreducible component of $Z$ is saturated. Every rational $D\subseteq Z$ is contained in a saturated rational $D^*\subseteq Z$ with $\operatorname{codim}D^*\le\operatorname{codim}D$.

*Proof.* If $D$ is a component, $\overline{E_X(D)}$ is an irreducible closed subset of $Z$ containing $D$, hence equal to $D$; similarly for $E_Y$. In general, alternately replace $D$ by $\overline{E_X(D)}$ and $\overline{E_Y(D)}$. Each step gives a rational irreducible closed subset of $Z$ containing the previous one (Lemma 2.1); the dimension never decreases and is bounded by $\dim Z$, and a step that does not raise the dimension does not change the set. So the process stabilises at a saturated $D^*$. ∎

**Lemma 2.3 (structure of saturated subvarieties).** Let $D\subseteq Z$ be saturated, of codimension $h$, and put $r_X=h-d_X$, $r_Y=h-d_Y$. Then:

1. $\rho_X=r_X$, so $\operatorname{rk}M(x)\le r_X$ for all $x\in Y_X$, with equality on $Y_X^\circ$; symmetrically $\rho_Y=r_Y$.
2. For $x\in Y_X^\circ$ the linear space $W_x=\ker M(x)$, of dimension $b-r_X$, is contained in $Y_Y$; symmetrically $\ker N(y)\subseteq Y_X$ for $y\in Y_Y^\circ$.
3. $Y_X$ and $Y_Y$ are cones (stable under scalar multiplication).
4. $d_X+d_Y\le h$, and if equality holds then $Y_X$ and $Y_Y$ are linear subspaces and $D=Y_X\times Y_Y$.

*Proof.* (1) $\dim D=\dim E_X(D)=(a-d_X)+(b-\rho_X)$, so $\rho_X=h-d_X$; the rank condition is closed. (2) $\{x\}\times\ker M(x)\subseteq E_X(D)\subseteq D$, so $\ker M(x)\subseteq\pi_Y(D)\subseteq Y_Y$. (3) $E_Y(D)$ is stable under $x\mapsto sx$, hence so is $D=\overline{E_Y(D)}$ and therefore $Y_X$; similarly for $Y_Y$. (4) By (2), $b-r_X\le\dim Y_Y=b-d_Y$, i.e. $d_X+d_Y\le h$. If equality holds, the linear space $W_x$ and the irreducible $Y_Y$ have the same dimension, so $W_x=Y_Y$ is linear, $E_X(D)=Y_X^\circ\times Y_Y$ and $D=Y_X\times Y_Y$; by symmetry $Y_X$ is linear too. ∎

**Lemma 2.4 (projection bound).** Let $D$ be saturated and rational. Then $Y_X$ and $Y_Y$ are rational cones and
$$\#Z(\mathbb F_q)\ge\#Y_X(\mathbb F_q)\,q^{\,b-r_X},\qquad \#Z(\mathbb F_q)\ge\#Y_Y(\mathbb F_q)\,q^{\,a-r_Y}.$$

*Proof.* Rationality of $Y_X$ is clear. Every $x\in Y_X(\mathbb F_q)$ has $\operatorname{rk}M(x)\le r_X$ (Lemma 2.3(1)) and contributes at least $q^{b-r_X}$ to the first expression for $\#Z(\mathbb F_q)$. ∎

**Lemma 2.5 (standing reduction).** Let $D\subseteq Z$ be saturated, rational, of codimension $h$. Then $\#Z(\mathbb F_q)\ge q^{a+b-h}$ in each of the following cases: (i) $d_X=0$ or $d_Y=0$; (ii) $Y_X$ or $Y_Y$ is a linear subspace; (iii) $d_X+d_Y=h$; (iv) $R_X\le h$ or $R_Y\le h$. Hence, when proving $\#Z(\mathbb F_q)\ge q^{a+b-h}$, we may assume
$$d_X,d_Y\ge1,\qquad d_X+d_Y\le h-1,\qquad Y_X,Y_Y\text{ not linear},\qquad R_X,R_Y\ge h+1,$$
and in particular $a,b,c\ge h+1$.

*Proof.* (ii) A Frobenius-stable linear subspace is defined over $\mathbb F$, so $\#Y_X(\mathbb F_q)=q^{a-d_X}$ and Lemma 2.4 gives $q^{a-d_X+b-h+d_X}$. Case (i) is the special case $Y_X=\mathbb A^a$. Case (iii) reduces to (ii) by Lemma 2.3(4). (iv) If $R_Y\le h$, every $y$ contributes at least $q^{a-h}$, so $\#Z(\mathbb F_q)\ge q^{a+b-h}$. Finally $R_X\le\min(b,c)$ and $R_Y\le\min(a,c)$. ∎

## 3. Quadrics over finite fields

**Lemma 3.1 (quadric cones).** Let $H$ be a geometrically irreducible quadratic form on $\mathbb F_q^b$. Then either $\#\{H=0\}(\mathbb F_q)\ge q^{b-1}$, or $H$ is an *elliptic cone of rank $2s$*: there are an $\mathbb F$-rational subspace $V$ of dimension $b-2s$ (the vertex), $s\ge2$, and a non-degenerate elliptic form $\bar H$ on $\mathbb F^b/V$ with $H=\bar H\circ\pi$, where $\pi:\mathbb F^b\to\mathbb F^b/V$; in that case
$$\#\{H=0\}(\mathbb F_q)=q^{b-1}\big(1-(q-1)q^{-s}\big).$$

*Proof.* Every quadratic form over $\mathbb F_q$ is the orthogonal sum of a non-degenerate form $H_0$ in $k$ variables and the zero form on its singular radical $V$ (of dimension $b-k$), and $\#\{H=0\}=q^{b-k}\#\{H_0=0\}$. A non-degenerate form has $q^{k-1}$ zeros if $k$ is odd, and $q^{2s-1}\pm(q^s-q^{s-1})$ zeros if $k=2s$, the sign $+$ for the hyperbolic and $-$ for the elliptic type (R. Lidl and H. Niederreiter, *Finite Fields*, Encyclopedia of Mathematics and its Applications 20, Chapter 6, §2). Geometric irreducibility forces $k\ge3$, since forms in at most two variables factor over $\overline{\mathbb F}$. In the odd and hyperbolic cases the count is $\ge q^{b-1}$; in the elliptic case $s\ge2$ and the count is $q^{b-2s}(q^{2s-1}-q^s+q^{s-1})=q^{b-1}(1-(q-1)q^{-s})$. ∎

**Lemma 3.2 (Frobenius swaps the rulings).** Let $\bar H$ be a non-degenerate elliptic quadratic form on $\mathbb F_q^{2s}$, $s\ge1$. Over $\overline{\mathbb F}$, the maximal totally singular subspaces (of dimension $s$) form two families, each a closed and connected subvariety, and two of them lie in the same family if and only if their intersection has dimension $\equiv s\pmod 2$. Frobenius interchanges the two families. Consequently, if $U$ is an irreducible variety with $\operatorname{Fr}(U)=U$ and $\varphi$ is a morphism from $U$ to the variety of maximal totally singular subspaces with $\varphi\circ\operatorname{Fr}=\operatorname{Fr}\circ\varphi$, then $U=\varnothing$.

*Proof.* The structure of the two families and the parity criterion are classical in every characteristic (see C. Chevalley, *The Algebraic Theory of Spinors*, Columbia University Press, 1954, and R. Elman, N. Karpenko and A. Merkurjev, *The Algebraic and Geometric Theory of Quadratic Forms*, AMS Colloquium Publications 56, 2008, Chapter XVI). For $s=2$, the only case needed for Theorem 5.1, here is a direct argument: over $\overline{\mathbb F}$ the form is equivalent to the determinant on $2\times2$ matrices; a totally singular $2$-space is a $2$-dimensional space of singular matrices. Its non-zero elements have rank one, $A=u\varphi^{\mathsf T}$, and for two independent ones $\det(u\varphi^{\mathsf T}+u'\varphi'^{\mathsf T})=\det[u\ u']\det[\varphi\ \varphi']$, so $u\parallel u'$ or $\varphi\parallel\varphi'$. Hence the totally singular $2$-spaces are exactly the spaces $\{A: A\ell=0\}$ and $\{A:\operatorname{im}A\subseteq\ell\}$ for lines $\ell$, two families each isomorphic to $\mathbb P^1$. Two distinct such spaces of the same kind meet in $0$, and two of different kinds meet in a line, which is the parity criterion for $s=2$.

An elliptic form over $\mathbb F_q$ is the orthogonal sum of $s-1$ copies of the binary hyperbolic form $y_1y_2$ and the norm form of $\mathbb F_{q^2}/\mathbb F_q$, so over $\overline{\mathbb F}$ we can write $\bar H=l_1l_2+\sum_{i=1}^{s-1}y_{2i-1}y_{2i}$ with $y_j$ rational linear forms and $l_2=\operatorname{Fr}(l_1)$ (coefficients raised to the $q$-th power). The space $P=\{l_1=0,\ y_1=y_3=\dots=y_{2s-3}=0\}$ is totally singular of dimension $s$, and $\operatorname{Fr}(P)=\{l_2=0,\ y_{\mathrm{odd}}=0\}$, so $P\cap\operatorname{Fr}(P)=\{l_1=l_2=0,\ y_{\mathrm{odd}}=0\}$ has dimension $s-1$. Hence $P$ and $\operatorname{Fr}(P)$ lie in different families. Frobenius is a bijection on maximal totally singular subspaces that preserves dimensions of intersections, hence preserves the relation "same family"; so it permutes the two families, and by the example it interchanges them.

For the last statement: $\varphi(U)$ is irreducible, hence lies in one family $\mathcal F_1$. But $\varphi(U)=\varphi(\operatorname{Fr}U)=\operatorname{Fr}(\varphi(U))$ lies in the other family. So $U=\varnothing$. ∎

## 4. Hypersurface projections

**Proposition 4.1 (degree bound).** Let $D$ be saturated and rational of codimension $h$, with $d_Y=1$ and $R_Y\ge h+1$. Then $Y_Y=\{H=0\}$ for a geometrically irreducible form $H$ with coefficients in $\mathbb F$, every $R_Y\times R_Y$ minor of $N(y)$ is divisible by $H^{R_Y-h+1}$, and
$$(R_Y-h+1)\deg H\le R_Y,\qquad\text{in particular}\qquad \deg H\le\frac{h+1}2.$$

*Proof.* $Y_Y$ is an irreducible hypersurface and a cone (Lemma 2.3), so its ideal is $(H)$ with $H$ irreducible and homogeneous. Since $\operatorname{Fr}(Y_Y)=Y_Y$, the polynomial obtained by raising the coefficients of $H$ to the $q$-th power is $\lambda H$ for some $\lambda\in\overline{\mathbb F}^\times$; choosing $\mu$ with $\mu^{q-1}=\lambda^{-1}$, the form $\mu H$ has coefficients fixed by Frobenius, i.e. in $\mathbb F$.

Let $\mathcal O$ be the local ring of $\overline{\mathbb F}[y]$ at the prime $(H)$, a discrete valuation ring with uniformiser $H$, and $R=R_Y$. By the Smith normal form over $\mathcal O$, $N=P\operatorname{diag}(H^{e_1},\dots,H^{e_R},0,\dots)Q$ with $P,Q$ invertible over $\mathcal O$ and $e_i\ge0$. The rank of $N$ modulo $H$, i.e. over the function field of $Y_Y$, equals the generic rank of $N$ on $Y_Y$, which is $r_Y=h-1$ by Lemma 2.3. So at least $R-h+1$ of the $e_i$ are positive. The ideal of $\mathcal O$ generated by the $R\times R$ minors is $(H^{\sum e_i})\subseteq(H^{R-h+1})$. If an $R\times R$ minor $f$ (a form of degree $R$) satisfies $f\in H^k\mathcal O$, then $vf=H^ku$ with $u,v\in\overline{\mathbb F}[y]$ and $H\nmid v$, so $H^k\mid f$ by unique factorisation. Some $R\times R$ minor is non-zero, so $(R-h+1)\deg H\le R$. Since $R\mapsto R/(R-h+1)$ decreases for $R\ge h$, $\deg H\le(h+1)/2$. ∎

**Corollary 4.2 (no hypersurface without rational points).** Let $D$ be saturated and rational of codimension $h$ with $d_Y=1$, and suppose $Y_Y(\mathbb F_q)=\{0\}$. Then $\#Z(\mathbb F_q)\ge q^{a+b-h}$. More generally, if $d_Y=1$ and $R_Y\ge h+1$, then $\#Y_Y(\mathbb F_q)\ge q^{\,b-(h+1)/2}$.

*Proof.* If $R_Y\le h$ use Lemma 2.5(iv). Otherwise $\deg H\le(h+1)/2$ by Proposition 4.1. If $\deg H<b$, the Chevalley–Warning theorem shows that the number of zeros of $H$ in $\mathbb F_q^b$ is divisible by $p$, so there is a non-zero zero; hence $Y_Y(\mathbb F_q)=\{0\}$ forces $b\le\deg H\le h$, and then $\#Z(\mathbb F_q)\ge q^a\ge q^{a+b-h}$ (the points $(x,0)$). The last claim is Warning's second theorem: a polynomial of degree $d<b$ in $b$ variables with at least one zero has at least $q^{b-d}$ zeros. ∎

The preprint cited in Section 1 suggests a kernel bundle over a hypersurface without non-zero rational points as a candidate counterexample to (Q); Corollary 4.2 shows that this candidate cannot work.

**Lemma 4.3 (counting criterion).** Let $D$ be saturated and rational of codimension $h$ with $d_Y=1$ and $e:=R_Y-h\ge1$, and put $\varrho=\#Y_Y(\mathbb F_q)/q^{b-1}$. Then
$$\frac{\#Z(\mathbb F_q)}{q^{a+b-h}}>\varrho\,(1-q^{-e-1})+q^{-e}.$$
In particular $\#Z(\mathbb F_q)>q^{a+b-h}$ if $\varrho\ge1$, or if $Y_Y$ is an elliptic cone of rank $2s$ with $s\ge e+1$.

*Proof.* On $Y_Y$ we have $\operatorname{rk}N\le h-1$, everywhere $\operatorname{rk}N\le R_Y$, and $y=0\in Y_Y$ contributes $q^a$. Hence
$$\#Z(\mathbb F_q)\ge\#Y_Y(\mathbb F_q)\,q^{a-h+1}+\big(q^b-\#Y_Y(\mathbb F_q)\big)q^{a-R_Y}+\big(q^a-q^{a-h+1}\big).$$
Dividing by $q^{a+b-h}$, the first two terms give $\varrho+q^{-e}(1-\varrho/q)$, and the last term is positive because $h\ge2$. For an elliptic cone, $\varrho=1-(q-1)q^{-s}$ by Lemma 3.1, and a direct expansion gives
$$\varrho(1-q^{-e-1})+q^{-e}-1=(q-1)\big(q^{-e-1}-q^{-s}+q^{-s-e-1}\big),$$
which is positive when $s\ge e+1$. ∎

## 5. Codimension at most four

**Theorem 5.1.** Let $D\subseteq Z_T$ be a rational closed subvariety of codimension $h\le4$. Then $\#Z_T(\mathbb F_q)\ge q^{a+b-h}$.

*Proof.* By Lemma 2.2 we may replace $D$ by a saturated rational $D^*$ of codimension $h^*\le h$; since $q^{a+b-h^*}\ge q^{a+b-h}$, we may assume $D$ saturated. Apply Lemma 2.5. If $h\le2$, the conditions $d_X,d_Y\ge1$ and $d_X+d_Y\le h-1$ are incompatible, so we are done. Let $h\in\{3,4\}$. Then $d_X+d_Y\le3$ with both $\ge1$, so one of them equals $1$; exchanging the roles of $x$ and $y$ we may assume $d_Y=1$. Also $R_Y\ge h+1$ and $Y_Y$ is not linear.

By Proposition 4.1, $\deg H\le R_Y/(R_Y-h+1)$, which is at most $2$ for $h=3$, $R_Y\ge4$, and at most $5/2$ for $h=4$, $R_Y\ge5$. Since $Y_Y$ is not linear, $\deg H=2$, and $2(R_Y-h+1)\le R_Y$ gives $R_Y\le2h-2$. So $R_Y=4$ if $h=3$, and $R_Y\in\{5,6\}$ if $h=4$.

By Lemma 3.1, either $\#Y_Y(\mathbb F_q)\ge q^{b-1}$, and Lemma 2.4 gives $\#Z(\mathbb F_q)\ge q^{b-1}q^{a-h+1}=q^{a+b-h}$; or $Y_Y$ is an elliptic cone of rank $2s$, $s\ge2$, with rational vertex $V$. By Lemma 4.3 we are done if $s\ge R_Y-h+1$. This covers $h=3$ (where $R_Y-h+1=2$) and $h=4$, $R_Y=5$. It remains to treat
$$h=4,\qquad R_Y=6,\qquad s=2,\qquad \dim V=b-4,\qquad d_X\in\{1,2\}.$$

For $x\in Y_X^\circ$ the space $W_x=\ker M(x)$ has dimension $b-4+d_X$ and lies in $Y_Y$ (Lemma 2.3). Hence $\pi(W_x)\subseteq\mathbb F^b/V\cong\overline{\mathbb F}^4$ is totally singular for $\bar H$, so $\dim\pi(W_x)\le2$. Let $k$ be the maximum of $\dim\pi(W_x)$ over $Y_X^\circ$, attained on a dense open subset $U\subseteq Y_X^\circ$ (the condition $\dim(W_x+V)\ge\dim V+k$ is open). Both $Y_X^\circ$ and $V$ are Frobenius-stable and $W_{\operatorname{Fr}x}=\operatorname{Fr}(W_x)$, so $U$ is Frobenius-stable and irreducible. If $k=2$, then $x\mapsto\pi(W_x)$ is a morphism from $U$ to the variety of totally singular $2$-spaces of $\bar H$ commuting with Frobenius, which is impossible by Lemma 3.2. So $k\le1$, and for every $x\in Y_X^\circ$
$$\dim(W_x\cap V)=\dim W_x-\dim\pi(W_x)\ge b-5+d_X.$$
As $\dim V=b-4$, this forces $d_X=1$ and $V\subseteq W_x$, i.e. $B(x,v)=0$ for all $x\in Y_X^\circ$ and $v\in V$. The set of $x$ with $B(x,V)=0$ is a linear subspace containing $Y_X^\circ$, hence containing the linear span of $Y_X$.

If $Y_X$ spans $\mathbb A^a$, then $N(v)=0$ for every $v\in V$, and the points $v\in V(\mathbb F_q)$ alone give $\#Z(\mathbb F_q)\ge q^{b-4}\cdot q^a=q^{a+b-h}$. Otherwise the irreducible hypersurface $Y_X$ lies in a proper linear subspace and is therefore a linear subspace of codimension one, which was excluded by Lemma 2.5(ii). ∎

**Corollary 5.2.** If $\operatorname{GR}(T)\le4$ and $Z_T$ has a rational top component, then $\#Z_T(\mathbb F_q)\ge q^{a+b-\operatorname{GR}(T)}$, i.e. $\operatorname{AR}_{\mathbb F_q}(T)\le\operatorname{GR}(T)$.

*Proof.* Apply Theorem 5.1 to the top component, which has codimension $\operatorname{GR}(T)$. ∎

**Corollary 5.3 (degenerate projections).** Let $D\subseteq Z_T$ be rational of codimension $h$, and suppose $\pi_Y(D)$ lies in an $\mathbb F$-rational linear subspace $V\subseteq\mathbb A^b$ of codimension $k\ge h-4$. Then $\#Z_T(\mathbb F_q)\ge q^{a+b-h}$. The same holds with the roles of $x$ and $y$ exchanged. In particular this applies when the linear span of $\pi_Y(D)$ (which is Frobenius-stable, hence rational) is a proper subspace and $h\le5$.

*Proof.* Let $\beta$ be the restriction of $T$ to $\mathbb F^a\times V$. Then $D\subseteq Z_\beta=Z_T\cap(\mathbb A^a\times V)$, with codimension $(a+b-k)-(a+b-h)=h-k\le4$ in $\mathbb A^a\times V$. Theorem 5.1 gives $\#Z_T(\mathbb F_q)\ge\#Z_\beta(\mathbb F_q)\ge q^{a+(b-k)-(h-k)}=q^{a+b-h}$. ∎

## 6. Quadric projections in higher codimension

**Proposition 6.1.** Let $D$ be saturated and rational of codimension $h$, with $d_Y=1$ and $Y_Y$ a quadric. Then $\#Z(\mathbb F_q)\ge q^{a+b-h}$, unless $Y_Y$ is an elliptic cone of rank $2s$ with $s\le R_Y-h$ and $s\le h-6$. In particular, as $s\ge2$, the conclusion holds whenever $h\le7$.

*Proof.* By Lemma 2.5(iv), Lemma 3.1 with Lemma 2.4, and Lemma 4.3, we may assume that $R_Y\ge h+1$ and $Y_Y$ is an elliptic cone of rank $2s$ with $2\le s\le R_Y-h$ and vertex $V$ of dimension $b-2s$. Assume also $s\ge h-5$; we show the bound holds.

For $x\in Y_X^\circ$, $W_x\subseteq Y_Y$ has dimension $b-h+d_X$ and $\pi(W_x)$ is totally singular for $\bar H$, so $\dim\pi(W_x)\le s$. Exactly as in the proof of Theorem 5.1, Lemma 3.2 shows $\dim\pi(W_x)\le s-1$ for all $x\in Y_X^\circ$. Hence $\dim(W_x\cap V)\ge b-h+d_X-s+1$, and the restriction $M(x)|_V$, whose kernel is $W_x\cap V$, has rank at most $\gamma:=h-d_X-s-1$ for $x\in Y_X^\circ$, hence for all $x\in Y_X$. (If $\gamma<0$ this is already a contradiction, so this configuration cannot occur.)

Let $\beta$ be the restriction of $T$ to $\mathbb F^a\times V$, let $\gamma'\le\gamma$ be the generic rank of $M(x)|_V$ on $Y_X$, and let $Y'\subseteq Y_X$ be the dense open set where this rank is attained. The closure $D'$ of $\{(x,v): x\in Y',\ v\in V,\ M(x)v=0\}$ is a rational closed subvariety of $Z_\beta$ (as in Lemma 2.1) of dimension $(a-d_X)+(b-2s-\gamma')$, i.e. of codimension $d_X+\gamma'\le h-s-1\le4$ in $\mathbb A^a\times V$. By Theorem 5.1,
$$\sum_{v\in V(\mathbb F_q)}q^{a-\operatorname{rk}N(v)}=\#Z_\beta(\mathbb F_q)\ge q^{a+b-2s-(h-s-1)}=q^{a+b-h}\,q^{1-s}.$$
The points $y\in Y_Y(\mathbb F_q)\smallsetminus V(\mathbb F_q)$ have $\operatorname{rk}N(y)\le h-1$. Using Lemma 3.1,
$$\frac{\#Z(\mathbb F_q)}{q^{a+b-h}}\ge q^{1-s}+\Big(1-(q-1)q^{-s}-q^{1-2s}\Big)=1+q^{-s}\big(1-q^{1-s}\big)\ge1.$$
So the bound fails only if $s\le h-6$. ∎

Proposition 6.1 for $h\ge5$ uses Theorem 5.1 only in codimension $h-s-1\le4$, so there is no circularity.

## 7. The first open case: geometric rank five

Let now $C$ be a rational top component with $\operatorname{GR}(T)=5$ (so $h=5$; $C$ is saturated by Lemma 2.2), and suppose $\#Z(\mathbb F_q)<q^{a+b-5}$.

**Corollary 7.1.** Under these assumptions, after possibly exchanging $x$ and $y$:

1. $a,b,c\ge6$, $R_X,R_Y\ge6$, $d_X,d_Y\ge1$, $d_X+d_Y\le4$, and $Y_X,Y_Y$ are not linear and not contained in any proper linear subspace;
2. either **(i)** $d_Y=1$, $Y_Y=\{H=0\}$ with $H$ a geometrically irreducible cubic form, $R_Y=6$, every $6\times6$ minor of $N(y)$ is a constant multiple of $H^2$, and $\#Y_Y(\mathbb F_q)<q^b/(q+1)$; moreover if $d_X=1$ the same holds on the $x$-side, and otherwise $d_X\in\{2,3\}$;
3. or **(ii)** $d_X=d_Y=2$ and $r_X=r_Y=3$.

*Proof.* Item 1 is Lemma 2.5 and Corollary 5.3 (with $k\ge1=h-4$). If one of $d_X,d_Y$ is $1$, say $d_Y=1$, Proposition 4.1 gives $\deg H\le R_Y/(R_Y-4)$ with $R_Y\ge6$, so $\deg H\le3$, with $\deg H=3$ only if $R_Y=6$. Quadrics are excluded by Proposition 6.1 ($h=5\le7$), so $\deg H=3$, $R_Y=6$, and the $6\times6$ minors, of degree $6$ and divisible by $H^2$, are constant multiples of $H^2$. Lemma 4.3 with $e=1$ forces $\varrho<(1-q^{-1})/(1-q^{-2})=q/(q+1)$. If neither $d_X$ nor $d_Y$ is $1$, then both are $\ge2$ with sum $\le4$, so both equal $2$ and $r_X=r_Y=5-2=3$. ∎

**Proposition 7.2 (the cubic case).** In case (i) of Corollary 7.1:

1. After a rational linear change of coordinates, deleting the directions of a subspace of $\mathbb F^a$ on which $B$ vanishes identically and restricting the target to the span of the values of $B$, which changes neither $\operatorname{GR}$, nor the validity of the bound, nor the existence of a rational top component, we have $a=c=6$, $N(y)$ is a square matrix and $\det N(y)=\lambda H(y)^2$ with $\lambda\in\mathbb F^\times$.
2. If moreover $d_X=1$, then also $b=6$. For $q=2$ this case does not occur; so for $q=2$ case (i) forces $d_X\in\{2,3\}$.
3. Let $q=2$. Then $\#Z(\mathbb F_2)<2^{a+b-5}$ holds if and only if $\operatorname{rk}M(x)=6$ for every non-zero $x\in\mathbb F_2^6$. In that case $\#Z(\mathbb F_2)=127\cdot2^{b-6}$, so $\operatorname{AR}_{\mathbb F_2}(T)=5+\log_2(128/127)$; every $\mathbb F_2$-point of $Y_Y$ has $\operatorname{rk}N(y)\le3$; $2^{b-3}\le\#Y_Y(\mathbb F_2)\le9\cdot2^{b-6}-8$; hence $b\ge9$, and for $b=9$ one has $\#Y_Y(\mathbb F_2)=64$ with every non-zero $\mathbb F_2$-point of $Y_Y$ of rank exactly $3$.

*Proof.* (1) The $6\times6$ minors give $\Lambda^6N(y)=H(y)^2\,\Xi$ for a constant matrix $\Xi$, with entries in $\mathbb F$ because $N$ and $H$ are defined over $\mathbb F$. Where $H(y)\ne0$, $N(y)$ has rank exactly $6$, so $\Xi$ has rank $1$, and the column space and row space of $\Lambda^6N(y)$, which determine $\operatorname{im}N(y)$ and $\ker N(y)$, do not depend on $y$. So there are rational subspaces $J\subseteq\mathbb F^c$ of dimension $6$ and $K\subseteq\mathbb F^a$ of codimension $6$ with $\operatorname{im}N(y)=J$, $\ker N(y)=K$ on the dense set $H\ne0$, hence $N(y)K=0$ and $\operatorname{im}N(y)\subseteq J$ for all $y$. Thus $B(K,\cdot)=0$ and $B$ takes values in $J$. Let $T'$ be the restriction to a rational complement of $K$, with target $J$. Then $Z_T=Z_{T'}\times K$, so $\#Z_T(\mathbb F_q)=q^{\dim K}\#Z_{T'}(\mathbb F_q)$, $\operatorname{GR}(T)=\operatorname{GR}(T')$, and rational top components correspond.

(2) If $d_X=1$, the $x$-side is also a cubic with $R_X=6$ whose $6\times6$ minors are multiples of $H_X^2$, and the argument of (1) applied to $M(x)$ removes $b-6$ coordinates of $\mathbb F^b$; so the format is $6\times6\times6$. Then $y=0$ contributes $q^6$, each $y\in Y_Y(\mathbb F_q)\smallsetminus0$ has rank $\le4$ and contributes $\ge q^2$, and each $y\notin Y_Y$ contributes $1$. With $\#Y_Y(\mathbb F_q)\ge q^3$ (Warning's second theorem), for $q=2$:
$$\#Z(\mathbb F_2)\ge 2^6+4(\#Y_Y-1)+(2^6-\#Y_Y)=124+3\,\#Y_Y\ge148>2^7=2^{a+b-5}.$$

(3) Now $a=6$ and $\#Z(\mathbb F_2)=\sum_{x\in\mathbb F_2^6}2^{b-\operatorname{rk}M(x)}$ with $\operatorname{rk}M(x)\le6$; the target is $2^{b+1}$. If all non-zero $x$ have rank $6$, then $\#Z=2^b+63\cdot2^{b-6}<2^{b+1}$. If some non-zero $x$ has rank $\le5$, then $\#Z\ge2^b+62\cdot2^{b-6}+2^{b-5}=2^{b+1}$.

Assume all non-zero $x$ have rank $6$. If $y\in Y_Y^\circ(\mathbb F_2)$, i.e. $\operatorname{rk}N(y)=r_Y=4$, then $\ker N(y)$ is a rational space of dimension $2$ contained in $Y_X$ (Lemma 2.3), so it contains a non-zero $x\in\mathbb F_2^6$ with $\operatorname{rk}M(x)\le r_X=5-d_X\le4$, a contradiction. So every $\mathbb F_2$-point of $Y_Y$ has rank $\le3$, while points off $Y_Y$ have rank $6$. Counting over $y$:
$$127\cdot2^{b-6}=\#Z(\mathbb F_2)\ge(2^b-\#Y_Y)+8(\#Y_Y-1)+2^6,$$
which gives $\#Y_Y(\mathbb F_2)\le9\cdot2^{b-6}-8$. Warning's second theorem gives $\#Y_Y(\mathbb F_2)\ge2^{b-3}=8\cdot2^{b-6}$. Together, $2^{b-6}\ge8$, i.e. $b\ge9$; and for $b=9$ both bounds equal $64$, so every inequality used is an equality and every non-zero rational point of $Y_Y$ has rank exactly $3$. ∎

Whether configurations (i) or (ii) of Corollary 7.1 can occur is open.
