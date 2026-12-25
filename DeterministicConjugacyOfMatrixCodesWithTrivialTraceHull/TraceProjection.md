# Canonical trace projections and conjugacy of matrix codes

Results are labelled T1.1, T1.2, and so on.

## Notation

- $k=\mathbb F_q$ is a finite field.
- $W=M_n(k)$, $N=n^2$, and $\beta(X,Y)=\operatorname{tr}(XY)$, the trace form on $W$.
- A **code** is a subspace $\mathcal C\subseteq W$. Its dual is $\mathcal C^\perp=\{X:\beta(X,Y)=0\ \forall Y\in\mathcal C\}$, and its **hull** is $H(\mathcal C)=\mathcal C\cap\mathcal C^\perp$.
- Two codes $\mathcal C,\mathcal D$ are **conjugate** if $S\mathcal CS^{-1}=\mathcal D$ for some $S\in\mathrm{GL}_n(k)$.
- $C(X_1,\dots,X_r)$ is the common centraliser of the $X_i$ in $W$.
- $[a]=q^a-1$ for an integer $a\ge1$, and $\binom{a}{b}_q$ is the Gaussian binomial coefficient.
- $\varphi(q)=\prod_{i\ge1}(1-q^{-i})$ and $\psi(q)=\prod_{i\ge1}(1-q^{-2i})=\varphi(q^2)$.
- $\gamma(q)=\prod_{k\ge1}(1-q^{-k})^{-(k+1)}$.

The form $\beta$ is symmetric and nondegenerate. Since $\beta(SXS^{-1},SYS^{-1})=\beta(X,Y)$, conjugation is an isometry of $(W,\beta)$.

---

## T1. The problem

**Lemma T1.1 (tensors and codes).** Let $\mathrm{GL}_n\times\mathrm{GL}_m$ act on tuples $(A_1,\dots,A_m)\in W^m$ as follows: $S$ conjugates every $A_i$, and $T$ replaces the tuple by $\bigl(\sum_jT_{ij}A_j\bigr)_i$. Then two tuples lie in the same orbit if and only if their spans are conjugate codes.

*Proof.* The "only if" direction is clear. Conversely, let $\phi_A:k^m\to W$ send $e_i\mapsto A_i$, and similarly $\phi_B$. Suppose $S\operatorname{im}\phi_AS^{-1}=\operatorname{im}\phi_B$. Then $X\mapsto S\phi_A(X)S^{-1}$ and $\phi_B$ are two surjections of $k^m$ onto the same space, so their kernels have equal dimension. Choose bases of the two kernels and of complements to them, matched so that the two maps agree on the complements. This yields $T\in\mathrm{GL}_m$ with $S\phi_A(\cdot)S^{-1}=\phi_B\circ T$. ∎

**Lemma T1.2 (duality).** $S\mathcal CS^{-1}=\mathcal D$ if and only if $S\mathcal C^\perp S^{-1}=\mathcal D^\perp$. Moreover $H(\mathcal C^\perp)=H(\mathcal C)$, and $H(S\mathcal CS^{-1})=SH(\mathcal C)S^{-1}$.

*Proof.* Conjugation is an isometry, so it carries $\mathcal C^\perp$ to $(S\mathcal CS^{-1})^\perp$. Also $\mathcal C^{\perp\perp}=\mathcal C$. ∎

---

## T2. The trace projection

Assume $H(\mathcal C)=0$. Then $\beta|_{\mathcal C}$ is nondegenerate and $W=\mathcal C\oplus\mathcal C^\perp$. Let $\pi_{\mathcal C}:W\to\mathcal C$ be the projection along $\mathcal C^\perp$. Define
$$Z_1(\mathcal C)=\pi_{\mathcal C}(I),\qquad Z_2(\mathcal C)=\pi_{\mathcal C}\bigl(Z_1(\mathcal C)^2\bigr).$$
Equivalently, $Z_1$ is the unique element of $\mathcal C$ with $\beta(Z_1,Y)=\operatorname{tr}Y$ for all $Y\in\mathcal C$. It is obtained by solving one nonsingular linear system with the Gram matrix of a basis of $\mathcal C$.

**Lemma T2.1 (equivariance).** For $S\in\mathrm{GL}_n(k)$ and $r=1,2$:
- $\pi_{S\mathcal CS^{-1}}(SXS^{-1})=S\pi_{\mathcal C}(X)S^{-1}$;
- $Z_r(S\mathcal CS^{-1})=SZ_r(\mathcal C)S^{-1}$.

*Proof.* Conjugation by $S$ is an isometry. It therefore carries the decomposition $W=\mathcal C\oplus\mathcal C^\perp$ onto $W=S\mathcal CS^{-1}\oplus(S\mathcal CS^{-1})^\perp$, and intertwines the two projections.

The claim for $Z_1$ then follows from $SIS^{-1}=I$. The claim for $Z_2$ follows from $(SZ_1S^{-1})^2=SZ_1^2S^{-1}$. ∎

Two consequences of the definitions will be used:
- $Z_1=0$ if and only if $I\in\mathcal C^\perp$;
- $Z_1=I$ if and only if $I\in\mathcal C$.

---

## T3. The algorithm

The input is a pair of codes $\mathcal C,\mathcal D\subseteq W$, each given by a spanning set. The output is *conjugate* together with a witness $S$, or *not conjugate*, or *declined*.

1. If $\dim\mathcal C\ne\dim\mathcal D$, output *not conjugate*. If $\mathcal C=0$ or $\mathcal C=W$, output *conjugate* with $S=I$.
2. If $H(\mathcal C)\ne0$, output *declined*. If $H(\mathcal D)\ne0$, output *not conjugate*.
3. Compute $Z_r(\mathcal C)$ and $Z_r(\mathcal D)$ for $r=1,2$.
   - If $Z_1(\mathcal C)=0$, output *declined*.
   - If $Z_1(\mathcal D)=0$, output *not conjugate*.
4. If $\dim C(Z_1(\mathcal C),Z_2(\mathcal C))\ne1$, output *declined*.
5. Compute $\Sigma=\{S\in W:SZ_r(\mathcal C)=Z_r(\mathcal D)S,\ r=1,2\}$. If $\dim\Sigma\ne1$, output *not conjugate*. Otherwise let $S$ span $\Sigma$.
6. If $S$ is invertible and $S\mathcal CS^{-1}=\mathcal D$, output *conjugate* with witness $S$. Otherwise output *not conjugate*.

Each step consists of Gaussian elimination and matrix products over $k$, on systems of size polynomial in $n$ and in the number of given generators. The algorithm is deterministic and runs in time polynomial in $n$, $m$ and $\log q$, where $m$ is the number of generators.

**Theorem T3.1 (correctness).** For all $q$, $n$ and every pair of inputs, each output other than *declined* is correct. If $\mathcal C$ passes the three tests of steps 2–4 (that is, $H(\mathcal C)=0$, $Z_1(\mathcal C)\ne0$ and $C(Z_1(\mathcal C),Z_2(\mathcal C))=kI$), then the algorithm does not decline on $(\mathcal C,\mathcal D)$ for any $\mathcal D$.

*Proof.* The output *conjugate* is checked directly in steps 1 and 6.

Now suppose $S_0\mathcal CS_0^{-1}=\mathcal D$ for some invertible $S_0$; we show that the algorithm then either declines or outputs *conjugate*.
- Dimension is invariant, so step 1 does not answer wrongly.
- By Lemma T1.2, $H(\mathcal D)\ne0$ cannot happen once $H(\mathcal C)=0$, so step 2 does not answer wrongly.
- By Lemma T2.1, $Z_1(\mathcal D)=0$ cannot happen once $Z_1(\mathcal C)\ne0$, so step 3 does not answer wrongly.
- In step 5, Lemma T2.1 gives $Z_r(\mathcal D)=S_0Z_r(\mathcal C)S_0^{-1}$. Hence $S\in\Sigma$ if and only if $S_0^{-1}S$ commutes with both $Z_r(\mathcal C)$. So
$$\Sigma=S_0\,C(Z_1(\mathcal C),Z_2(\mathcal C))=kS_0,$$
by the test in step 4. Thus $\dim\Sigma=1$, and the spanning vector $S$ is a nonzero multiple of $S_0$. It is therefore invertible and satisfies $S\mathcal CS^{-1}=\mathcal D$.

The *declined* outputs occur only in steps 2, 3 and 4, and only when the corresponding test on $\mathcal C$ fails. ∎

---

## T4. Probabilistic tools

**Lemma T4.1.** If $X\in M_n(k)$ is not scalar, then $\dim C(X)\le n^2-2n+2$.

*Proof.* Since $X$ is not scalar, not every vector is an eigenvector of $X$. So there is a column vector $v$ with $v$ and $Xv$ independent. Likewise, since $X^{\mathsf T}$ is not scalar, there is a row vector $w$ with $w$ and $wX$ independent.

Every $Y\in C(X)$ satisfies $YXv=XYv$ and $wXY=wYX$. In terms of the trace pairing this says that $Y$ is orthogonal to the following two spaces:
$$F_1=\{(Xv)a-v(aX):a\text{ a row vector}\},\qquad F_2=\{b(wX)-(Xb)w:b\text{ a column vector}\}.$$
Indeed, $a(YXv-XYv)=\operatorname{tr}\bigl(Y((Xv)a-v(aX))\bigr)$, and similarly for $F_2$.

- $\dim F_1=n$: since $v$ and $Xv$ are independent, $(Xv)a=v(aX)$ forces $a=0$.
- $\dim F_2=n$, for the same reason.
- $\dim(F_1\cap F_2)\le2$. An element $(Xv)a-v(aX)$ of $F_1$ has row space $\operatorname{span}(a,aX)$. Every element of $F_2$ has row space inside $\operatorname{span}(w,wX)$. So an element of $F_1\cap F_2$ has $a\in\operatorname{span}(w,wX)$, which is a $2$-dimensional condition on $a$.

Hence $\dim(F_1+F_2)\ge2n-2$, and $C(X)\subseteq(F_1+F_2)^\perp$ has dimension at most $n^2-2n+2$. ∎

**Proposition T4.2 (Feit–Fine).** The number $P(n)$ of commuting pairs in $M_n(k)$ satisfies $P(n)\le\gamma(q)\,q^{n^2+n}$. Moreover $\gamma(q)\le e^6$ for every $q$.

*Proof.* Feit and Fine proved that
$$\sum_{m\ge0}\frac{P(m)x^m}{|\mathrm{GL}_m(q)|}=\prod_{i\ge1}\prod_{j\ge0}(1-q^{1-j}x^i)^{-1}.$$
Substitute $x=y/q$. The factor with $(i,j)=(1,0)$ is $(1-y)^{-1}$, so the right side becomes $(1-y)^{-1}G(y)$, where
$$G(y)=\prod_{(i,j)\ne(1,0)}(1-q^{1-i-j}y^i)^{-1}.$$
The series $G$ has nonnegative coefficients. Group the factors by $m=i+j$: for each $m\ge2$ there are $m$ pairs. Hence
$$G(1)=\prod_{m\ge2}(1-q^{1-m})^{-m}=\gamma(q).$$
The coefficient of $y^n$ in $(1-y)^{-1}G(y)$ is a partial sum of the coefficients of $G$, so it is at most $G(1)$. Therefore $P(n)\le\gamma(q)\,q^n|\mathrm{GL}_n(q)|\le\gamma(q)\,q^{n^2+n}$.

For the bound on $\gamma$, use $-\log(1-x)\le2x$ for $0\le x\le1/2$:
$$\log\gamma(q)\le2\sum_{k\ge1}(k+1)q^{-k}\le2\Bigl(\frac1{(1-1/2)^2}-1\Bigr)=6.\ ∎$$

**Proposition T4.3.** Let $X,Y\in M_n(k)$ be independent and uniform, with $n\ge2$. Then
$$\Pr[C(X,Y)\ne kI]\le\frac{\gamma(q)\,q^{1-n}}{q-1}.$$

*Proof.* We have $\mathbb E\,q^{\dim C(X,Y)}=\sum_{U\in W}\Pr[X,Y\in C(U)]$, since both sides count pairs $(U,(X,Y))$ with $U$ commuting with $X$ and $Y$.
- The $q$ scalar matrices $U$ contribute $q$.
- A nonscalar $U$ contributes $q^{-2(N-\dim C(U))}$. By Lemma T4.1, this is at most $q^{-(2n-2)}q^{\dim C(U)-N}$.

Moreover $\sum_Uq^{\dim C(U)-N}=P(n)\,q^{-N}\le\gamma(q)\,q^n$ by Proposition T4.2. Hence $\mathbb E\,q^{\dim C}\le q+\gamma(q)\,q^{2-n}$.

Finally, $q^{\dim C}\ge q+(q^2-q)\,\mathbf 1[\dim C\ge2]$. ∎

**Lemma T4.4.** Fix a monic quadratic $f\in k[t]$. Then the number of $Y\in M_n(k)$ with $f(Y)=0$ is at most $(n+1)\,q^{N/2}/\varphi(q)$.

*Proof.* We use $\binom{n}{r}_q\le q^{r(n-r)}/\varphi(q)$ and $2r(n-r)\le N/2$.

- *Case $f=(t-a)(t-b)$ with $a\ne b$.* Here $Y$ is determined by the decomposition $k^n=\ker(Y-a)\oplus\ker(Y-b)$. For each $r$, there are $\binom nr_q\,q^{r(n-r)}\le q^{2r(n-r)}/\varphi(q)$ ordered complementary pairs with the first space of dimension $r$.
- *Case $f=(t-a)^2$.* Here $Y-a$ is a matrix $M$ with $M^2=0$. If $\operatorname{im}M=U$ has dimension $r$, then $M$ kills $U$ and induces a surjection $k^n/U\to U$. There are at most $\binom nr_q\,q^{r(n-r)}$ such $M$.
- *Case $f$ irreducible.* Here $n$ is even (or there is no such $Y$), and all such $Y$ are conjugate, with centraliser $\mathrm{GL}_{n/2}(q^2)$. So there are at most
$$q^{N}/\bigl(\varphi(q^2)\,q^{N/2}\bigr)\le q^{N/2}/\varphi(q)$$
of them.

In each case, summing over at most $n+1$ values of $r$ gives the bound. ∎

**Lemma T4.5 (incidence ratios).** Let $\mathcal C$ be uniform among $m$-dimensional subspaces of $W$, and let $U\subseteq P$ be fixed subspaces with $\dim U=u$ and $\dim P=N-p$. Then
$$\Pr[U\subseteq\mathcal C\subseteq P]\le\binom{N-u-p}{m-u}_q\Big/\binom Nm_q.$$
If $N\ge8$ and $u,p\le2$, $u\le m$ and $p\le N-m$, this is at most $2q^{-u(N-m)-pm+up}$.

*Proof.* The subspaces $\mathcal C$ with $U\subseteq\mathcal C\subseteq P$ correspond to the $(m-u)$-subspaces of $P/U$. In factorial form, the ratio equals
$$\frac{[m][m-1]\cdots[m-u+1]\cdot[N-m][N-m-1]\cdots[N-m-p+1]}{[N][N-1]\cdots[N-u-p+1]}.$$
- The numerator is at most $q^{um+p(N-m)-\binom u2-\binom p2}$.
- The denominator is at least $q^{(u+p)N-\binom{u+p}2}(1-q^{3-N})^4\ge\tfrac12\,q^{(u+p)N-\binom{u+p}2}$.

Since $\binom{u+p}2-\binom u2-\binom p2=up$, the bound follows. ∎

**Proposition T4.6 (nondegenerate codes).** Let $V$ be a nondegenerate symmetric bilinear space of dimension $M$ over $k$. If $q$ is even, assume $V$ has an orthonormal basis. Let $\mathcal C$ be a uniform $s$-dimensional subspace, $0\le s\le M$. Then
$$\Pr[\beta|_{\mathcal C}\text{ nondegenerate}]\ \ge\ \begin{cases}9\varphi(q)/64\ \ge\ 5/64,&q\text{ odd},\\ \varphi(q)\,\psi(q)\ \ge\ 11/64,&q\text{ even}.\end{cases}$$

*Proof.* Let $e_1,\dots,e_M$ be an orthogonal basis of $V$ with $\beta(e_i,e_i)\ne0$. One exists for $q$ odd, and by hypothesis for $q$ even. Put $E_0=\operatorname{span}(e_1,\dots,e_s)$, so that $E_0^\perp=\operatorname{span}(e_{s+1},\dots,e_M)$. Let $\Omega$ be the set of nondegenerate $s$-subspaces $E$ with $E\cong E_0$ and $E^\perp\cong E_0^\perp$.

The group $O(V)$ acts transitively on $\Omega$: given $E\in\Omega$, isometries $E_0\to E$ and $E_0^\perp\to E^\perp$ glue to an isometry of $V=E_0\perp E_0^\perp=E\perp E^\perp$. The stabiliser of $E_0$ also preserves $E_0^\perp$, so it is $O(E_0)\times O(E_0^\perp)$. Hence
$$|\Omega|=\frac{|O(V)|}{|O(E_0)|\,|O(E_0^\perp)|}.$$

Write $|O(V_d)|=h(d)\,q^{d(d-1)/2}$ for a nondegenerate space $V_d$ of dimension $d$ of the relevant kind. Then
$$|\Omega|=\frac{h(M)}{h(s)h(M-s)}\,q^{s(M-s)},\qquad\binom Ms_q\le\frac{q^{s(M-s)}}{\varphi(q)}.$$
So the probability is at least $\varphi(q)\,h(M)/(h(s)h(M-s))$.

*Case $q$ odd.* The standard order formulas (see the references) are:
- $|O_{2t+1}|=2q^{t^2}\prod_{i=1}^t(q^{2i}-1)$;
- $|O^\pm_{2t}|=2q^{t(t-1)}(q^t\mp1)\prod_{i=1}^{t-1}(q^{2i}-1)$;
- $|O_0|=1$.

They give
- $h(2t+1)=2\prod_{i\le t}(1-q^{-2i})$;
- $h(2t)=2(1\mp q^{-t})\prod_{i<t}(1-q^{-2i})$ for $t\ge1$;
- $h(0)=1$.

So $h\le2(1+q^{-1})\le8/3$. Also $h\ge\min\bigl(1,\tfrac43\psi(3)\bigr)=1$, because $\psi(3)\ge1-\sum_i9^{-i}=7/8$. Finally, $\varphi(q)\ge1-q^{-1}-q^{-2}\ge5/9$: by Euler's pentagonal number theorem, the terms after $1-x-x^2$ come in pairs of alternating sign and decreasing size.

*Case $q$ even.* By MacWilliams, the group $O(I_d)=\{A:AA^{\mathsf T}=I\}$ has order
- $q^{t^2}\prod_{i=1}^{t}(q^{2i}-1)$ for $d=2t+1$;
- $q^{t^2}\prod_{i=1}^{t-1}(q^{2i}-1)$ for $d=2t$.

So $h(d)=\prod_{i=1}^{\lfloor(d-1)/2\rfloor}(1-q^{-2i})\in[\psi(q),1]$. The probability is therefore at least $\varphi(q)\psi(q)\ge\varphi(2)\varphi(4)\ge\tfrac14\cdot\tfrac{11}{16}$. ∎

**Lemma T4.7.** For every $n\ge1$, $(W,\beta)$ is nondegenerate. If $q$ is even, it has an orthonormal basis.

*Proof.* The basis $\{E_{ii}\}\cup\{E_{ij},E_{ji}:i<j\}$ exhibits $(W,\beta)$ as an orthogonal sum of $n$ lines $\langle1\rangle$ and $n(n-1)/2$ hyperbolic planes. These are nondegenerate.

Now let $q$ be even. Let $f$ span a line $\langle1\rangle$, and let $a,b$ span a hyperbolic plane orthogonal to it, with $\beta(a,a)=\beta(b,b)=0$ and $\beta(a,b)=1$. In characteristic $2$, the vectors $f+a$, $f+b$ and $f+a+b$ are pairwise orthogonal, each of norm $1$, and form a basis of $\operatorname{span}(f,a,b)$. Absorb the hyperbolic planes one at a time into the line spanned by $E_{11}$. ∎

---

## T5. The density of non-declined inputs

**Theorem T5.1.** Let $n\ge3$, $2\le m\le N-2$ and $\mu=\min(m,N-m)$. Let $\mathcal C$ be uniform among $m$-dimensional subspaces of $M_n(\mathbb F_q)$, and let $\rho(m)=\Pr[H(\mathcal C)=0]$. Then
$$\Pr[\text{the algorithm does not decline on }\mathcal C]\ \ge\ \rho(m)-6q^{3-\mu}-\frac{2(n+1)\,q^{3-N/2}}{\varphi(q)}-\frac{2\gamma(q)\,q^{5-n}}{q-1}.$$
Moreover $\rho(m)\ge5/64$, by Proposition T4.6 and Lemma T4.7.

*Proof.* The algorithm declines only if one of three things happens: $H(\mathcal C)\ne0$, or $Z_1=0$, or $C(Z_1,Z_2)\ne kI$. On the event $H(\mathcal C)=0$ the following equivalences hold:
- $Z_1=Y_1$ if and only if $Y_1\in\mathcal C$ and $I-Y_1\in\mathcal C^\perp$;
- $Z_2=Y_2$ if and only if $Y_2\in\mathcal C$ and $Y_1^2-Y_2\in\mathcal C^\perp$.

Let $\Delta$ be the set of pairs $(Y_1,Y_2)$ for which $\dim\langle Y_1,Y_2\rangle\le1$ or $\dim\langle I-Y_1,\,Y_1^2-Y_2\rangle\le1$.

*Off $\Delta$.* Here
$$\langle Y_1,Y_2\rangle\subseteq\mathcal C\subseteq\langle I-Y_1,\,Y_1^2-Y_2\rangle^\perp,$$
with dimensions $2$ and $N-2$. Lemma T4.5 with $u=p=2$ gives
$$\Pr[H(\mathcal C)=0,\ (Z_1,Z_2)=(Y_1,Y_2)]\le2q^{4-2N}.$$
Summing over the pairs with $C(Y_1,Y_2)\ne kI$ and applying Proposition T4.3 gives a contribution of at most $2q^4\cdot\gamma(q)\,q^{1-n}/(q-1)$.

*On $\Delta$, with $H(\mathcal C)=0$.* We split into five cases.
1. $Z_1=0$. Then $\mathcal C\subseteq I^\perp$, which has probability $\binom{N-1}{m}_q/\binom Nm_q\le q^{-m}$.
2. $Z_1=I$. Then $I\in\mathcal C$, which has probability at most $q^{m-N}$.
3. $Z_1=Y_1\notin\{0,I\}$, $Z_2=\lambda Y_1$, and $I-Y_1$, $Y_1^2-\lambda Y_1$ are independent. Then $Y_1\in\mathcal C\subseteq P$ with $\dim P=N-2$. There are at most $q^{N+1}$ choices of $(Y_1,\lambda)$, and each has probability at most $2q^{2-N-m}$ by Lemma T4.5. The total is at most $2q^{3-m}$.
4. $Z_1=Y_1\notin\{0,I\}$, $Z_2=\lambda Y_1$, and $Y_1^2-\lambda Y_1=\nu(I-Y_1)$. Then $Y_1$ is annihilated by the monic quadratic $t^2+(\nu-\lambda)t-\nu$, and $Y_1\in\mathcal C\subseteq(I-Y_1)^\perp$. There are at most $q^2$ choices of $(\lambda,\nu)$, and for each at most $(n+1)q^{N/2}/\varphi(q)$ choices of $Y_1$ (Lemma T4.4). Each has probability at most $2q^{1-N}$. The total is at most $2(n+1)q^{3-N/2}/\varphi(q)$.
5. $Y_1,Y_2$ independent, $Y_1\ne I$, and $Y_1^2-Y_2=\nu(I-Y_1)$. Then $Y_2$ is determined by $(Y_1,\nu)$, and $\langle Y_1,Y_2\rangle\subseteq\mathcal C\subseteq(I-Y_1)^\perp$. There are at most $q^{N+1}$ choices, each of probability at most $2q^{m+2-2N}$. The total is at most $2q^{3-(N-m)}$.

These five cases exhaust $\Delta$. Indeed, if $\dim\langle Y_1,Y_2\rangle\le1$, then either $Y_1=0$ (which forces $Y_2=0$) or $Y_2\in kY_1$. Each of the five bounds is at most a multiple of $q^{3-\mu}$, except the fourth, and adding them gives the stated estimate. ∎

**Corollary T5.2.** For $n\ge20$ and $\mu\ge12$, the algorithm declines on at most a $1-1/25$ fraction of the $m$-dimensional codes. It therefore answers correctly, against every second input, on at least $1/25$ of the first inputs.

*Proof.* Insert into Theorem T5.1 the bounds $\rho\ge5/64$, $\gamma\le e^6<404$, $\varphi\ge1/4$ and $q\ge2$:
- $6q^{3-\mu}\le6\cdot2^{-9}<0.012$;
- $808\cdot2^{-15}<0.025$;
- the third term is negligible.

Then $5/64-0.037-10^{-50}>1/25$. ∎

**Corollary T5.3 (random tensors).** Let $(A_1,\dots,A_m)$ be uniform in $W^m$, with $2\le m\le N-2$. Then the code $\operatorname{span}(A_i)$ is declined with probability at most
$$\Pr_{\mathcal C}[\text{declined}]+q^{m-N}/(q-1),$$
where $\mathcal C$ is uniform of dimension $m$.

*Proof.* The $A_i$ are dependent with probability at most $\sum_{i\le m}q^{i-1-N}\le q^{m-N}/(q-1)$. The law of their span is invariant under $\mathrm{GL}(W)$, so conditional on having dimension $m$ it is uniform. ∎

**Remark T5.4.** The bound $\rho\ge5/64$ is crude. For the standard inner product on $\mathbb F_q^N$, the limiting law of the hull dimension of a uniformly random code was determined by Sendrier. In the limit, the probability of a trivial hull is $\prod_{i\ge1}(1+q^{-i})^{-1}$. By Lemma T4.7, $(W,\beta)$ is isometric to the standard space when $q$ is even. Nothing in this file depends on that limit.

---

## T6. Codes of dimension or codimension one

For $m=N-1$ the trace projection is useless. Write $\mathcal C=\langle Z\rangle^\perp$ with $H(\mathcal C)=0$. Then:
- $Z_1=I-\pi_{\langle Z\rangle}(I)$ lies in $\operatorname{span}(I,Z)$;
- $Z_2$ lies in $k[Z]$;
- so $C(Z_1,Z_2)\supseteq k[Z]$.

If $Z$ is scalar, then $Z_1=0$; otherwise $k[Z]$ has dimension at least $2$. Either way the algorithm declines.

The case $m=1$ is dual to this one by Lemma T1.2, and both are easy in the worst case.

**Proposition T6.1.** Conjugacy of $1$-dimensional codes $kH$ and $kK$ can be decided, with a witness, by a randomised algorithm in time polynomial in $n$ and $\log q$. The same holds for codes of codimension one.

*Proof.* The two lines are conjugate if and only if $H$ is similar to $\lambda K$ for some $\lambda\in k^\times$. Write $c_H(t)=\sum a_it^i$ and $c_K(t)=\sum b_it^i$, with $a_n=b_n=1$. Since $c_{\lambda K}(t)=\lambda^nc_K(t/\lambda)$, any valid $\lambda$ satisfies $a_i=b_i\lambda^{n-i}$ for all $i$. There are three cases.
- If some $i<n$ has exactly one of $a_i,b_i$ nonzero, the answer is negative.
- If some $i<n$ has $a_ib_i\ne0$, then $\lambda$ is one of the at most $n$ roots of $t^{n-i}-a_i/b_i$. These roots are found by randomised polynomial factorisation, and each candidate is tested for similarity.
- Otherwise $H$ and $K$ are both nilpotent. Scaling preserves the Jordan type, so it suffices to test whether $H$ is similar to $K$.

Similarity with a witness is computed deterministically through rational canonical forms. For codimension one, apply Lemma T1.2. ∎

## References

- W. Feit and N. J. Fine, *Pairs of commuting matrices over a finite field*, Duke Math. J. 27 (1960), 91–94.
- P. Kleidman and M. Liebeck, *The Subgroup Structure of the Finite Classical Groups*, London Math. Soc. Lecture Note Ser. 129, Cambridge Univ. Press, 1990, §2.1 (orders of the orthogonal groups).
- F. J. MacWilliams, *Orthogonal matrices over finite fields*, Amer. Math. Monthly 76 (1969), 152–164.
- N. Sendrier, *On the dimension of the hull*, SIAM J. Discrete Math. 10 (1997), 282–293.
