# The cubic-anchor kernel $QCX+CQX+CXQ$

This file studies one linear operator. It controls how strongly the cubic anchor mixes. In the file [Joint mixing of the two anchors](JointAnchorMixing.md) the bias of a Fourier coefficient is bounded by a power of the average $\mathcal K_\rho(Q)$ defined below. Results are labelled K1.1, K1.2, and so on.

## Notation

Throughout, $k=\mathbb F_q$ with $q=p^e$, and $\rho\ge 2$. Write $M_\rho=M_\rho(k)$ and $\mathfrak{sl}_\rho=\{X\in M_\rho:\operatorname{tr}X=0\}$. For $X,Q\in M_\rho$ put

$$\mathfrak M_{X,Q}\colon M_\rho\to M_\rho,\qquad \mathfrak M_{X,Q}(C)=QCX+CQX+CXQ,\qquad N=N_{X,Q}:=QX+XQ,$$

so that $\mathfrak M_{X,Q}(C)=QCX+CN$. The central quantity is the average

$$\mathcal K_\rho(Q):=\mathbb E_{X\in\mathfrak{sl}_\rho}\Bigl[q^{\dim\ker\mathfrak M_{X,Q}}\Bigr],$$

with $X$ uniform on $\mathfrak{sl}_\rho$.

Let $M_Q$ be $k^\rho$ regarded as a $k[t]$-module, with $t$ acting as $Q$. Let $f_1\mid\cdots\mid f_\rho$ be the invariant factors of $Q$. These are monic, $\sum_j\deg f_j=\rho$, and $M_Q\cong\bigoplus_j k[t]/(f_j)$. For a monic irreducible $\pi\in k[t]$ put

$$c_\pi(Q):=\#\{j:\pi\mid f_j\}=\dim_k\ker\pi(Q)/\deg\pi,\qquad \mu(Q):=\max_\pi c_\pi(Q).$$

For $\pi=t-\lambda$ we have $c_\pi(Q)=\dim\ker(Q-\lambda I)$. For $\deg\pi\ge2$ we have $c_\pi(Q)\le\rho/2$.

We use $\varphi(q)=\prod_{i\ge1}(1-q^{-i})$, which satisfies $\varphi(q)\ge\varphi(2)>0.288$. We write $N_\rho(r)$ for the number of matrices of rank $r$ in $M_\rho$. We use two classical facts about these numbers:

$$N_\rho(r)=\binom{\rho}{r}_{\!q}\prod_{i=0}^{r-1}(q^\rho-q^i),\qquad \varphi(q)\,q^{r(2\rho-r)}\le N_\rho(r)\le\varphi(q)^{-1}q^{r(2\rho-r)}.\tag{0.1}$$

The bounds follow from
$$N_\rho(r)=q^{r(2\rho-r)}\,\frac{\prod_{i=1}^{r}\bigl(1-q^{-(\rho-r+i)}\bigr)^2}{\prod_{i=1}^{r}(1-q^{-i})}.$$
For the upper bound, the numerator is at most $1$ and the denominator is at least $\varphi(q)$. For the lower bound, cancel one numerator factor against the denominator, using $1-q^{-(\rho-r+i)}\ge1-q^{-i}$. What remains is at least $\varphi(q)$.

---

## K1. Three identities

**Lemma K1.1 (invariance).** Let $g\in\mathrm{GL}_\rho(k)$ and $\alpha,\beta\in k^\times$. Then
$$\mathfrak M_{gXg^{-1},gQg^{-1}}(gCg^{-1})=g\,\mathfrak M_{X,Q}(C)\,g^{-1}\quad\text{and}\quad \mathfrak M_{\alpha X,\beta Q}=\alpha\beta\,\mathfrak M_{X,Q}.$$
Hence $\dim\ker\mathfrak M_{X,Q}$ is invariant under simultaneous conjugation and under nonzero scalings of $X$ and of $Q$. The uniform measure on $\mathfrak{sl}_\rho$ is invariant under conjugation and transposition. So $\mathcal K_\rho(Q)$ depends only on the conjugacy class of $Q$ up to nonzero scalars, and $\mathcal K_\rho(Q^{\mathsf T})=\mathcal K_\rho(Q)$, because $Q^{\mathsf T}$ is conjugate to $Q$.

*Proof.* Each of the three terms is a product in which each of $Q$, $C$, $X$ occurs once. Substitute, and use $g^{-1}g=1$. ∎

**Lemma K1.2 (shift law).** For $c\in k$ we have $\mathfrak M_{X,Q+cI}=\mathfrak M_{X,Q}+3c\,R_X$, where $R_X(C)=CX$.

*Proof.* $\mathfrak M_{X,cI}(C)=3c\,CX$, and $\mathfrak M_{X,Q}$ is linear in $Q$. ∎

**Lemma K1.3 (trivial labels).** We have $\mathfrak M_{X,Q}=0$ for all $X\in M_\rho$ if and only if $3Q=0$ and $Q\in kI$. That is, $Q=0$ when $p\ne3$, and $Q\in kI$ when $p=3$.

*Proof.* If $Q=cI$ with $3c=0$, then Lemma K1.2 gives $\mathfrak M_{X,Q}=0$. Conversely, suppose $\mathfrak M_{I,Q}(C)=QC+2CQ$ vanishes for all $C$. Taking $C=I$ gives $3Q=0$. If $p\ne3$ this forces $Q=0$. If $p=3$ the condition reads $QC=CQ$ for all $C$, so $Q\in kI$. ∎

We call such $Q$ **trivial labels**; every other $Q$ is **nontrivial**. We also put
$$r(Q):=\min_{\lambda\in k}\operatorname{rank}(Q-\lambda I).$$

---

## K2. The pencil law

Let $\operatorname{vec}$ stack columns, so that $\operatorname{vec}(ACB)=(B^{\mathsf T}\otimes A)\operatorname{vec}C$.

**Lemma K2.1.** $\mathfrak M_{X,Q}=X^{\mathsf T}\otimes Q+N^{\mathsf T}\otimes I$.

*Proof.* The three terms give $X^{\mathsf T}\otimes Q$, $(QX)^{\mathsf T}\otimes I$ and $(XQ)^{\mathsf T}\otimes I$. ∎

In the second tensor factor only $Q$ and $I$ occur, and they commute. Hence $\operatorname{vec}$ identifies $M_\rho$ with $M_Q^{\oplus\rho}$: the first factor indexes the summand, and $t$ acts as $Q$ in the second factor. Under this identification, $\mathfrak M_{X,Q}$ is multiplication by the matrix
$$tX^{\mathsf T}+N^{\mathsf T}\in M_\rho(k[t]).$$

For a $k[t]$-module $M$ and $d\in k[t]$ put $M[d]=\{m\in M:dm=0\}$, so that $M[0]=M$. Recall that
$$\dim_k\bigl(k[t]/(f)\bigr)[d]=\deg\gcd(d,f),\qquad\text{with }\gcd(0,f)=f.$$

**Theorem K2.2 (pencil law).** Let $d_1\mid\cdots\mid d_\rho$ be the invariant factors of the pencil $tX+N$ in its Smith normal form over $k[t]$. They are monic, and any zero factors are listed last. Then
$$\dim_k\ker\mathfrak M_{X,Q}=\sum_{i=1}^\rho\dim_k\ker d_i(Q)=\sum_{i=1}^\rho\sum_{j=1}^\rho\deg\gcd(d_i,f_j).$$

*Proof.* Transposition preserves Smith normal forms. So there are unimodular $U,V\in\mathrm{GL}_\rho(k[t])$ with $U\,(tX^{\mathsf T}+N^{\mathsf T})\,V=D=\operatorname{diag}(d_1,\dots,d_\rho)$. Since $U$ and $V$ act as $k[t]$-automorphisms of $M_Q^{\oplus\rho}$, the kernel of $tX^{\mathsf T}+N^{\mathsf T}$ is $V$ applied to $\ker D=\bigoplus_iM_Q[d_i]$. Finally, $M_Q[d]=\ker d(Q)$ has dimension $\sum_j\deg\gcd(d,f_j)$. ∎

Let $z:=\#\{i:d_i=0\}=\rho-\operatorname{rank}_{k(t)}(tX+N)$.

**Lemma K2.3.**
1. For $\lambda\in k$, $\#\{i:(t-\lambda)\mid d_i\}=\rho-\operatorname{rank}_k(\lambda X+N)$. The count includes the indices with $d_i=0$.
2. $\sum_{i:d_i\ne0}\deg d_i\le\min(\rho-z,\operatorname{rank}X)$.
3. $z\le\rho-\operatorname{rank}X$.

*Proof.* (1) Evaluate $U(tX+N)V=D$ at $t=\lambda$. A unimodular matrix has constant nonzero determinant, so $U(\lambda)$ and $V(\lambda)$ are invertible. Hence $\operatorname{rank}(\lambda X+N)=\#\{i:d_i(\lambda)\ne0\}$.

(2) Expand an $m\times m$ minor $\det(tX_S+N_S)$ multilinearly in its columns. A term containing $t^{e}$ uses $e$ columns of $X_S$, and it vanishes unless those columns are independent. So every minor has degree at most $\operatorname{rank}X$. The product $d_1\cdots d_{\rho-z}$ is the gcd of the $(\rho-z)$-minors, and at least one of these minors is nonzero. Hence its degree is at most $\min(\rho-z,\operatorname{rank}X)$.

(3) Some $r\times r$ minor of $X$ with $r=\operatorname{rank}X$ is nonzero. The corresponding minor of $tX+N$ has leading term $t^{r}$ times that minor, so it is nonzero. ∎

---

## K3. Special labels

**Corollary K3.1 (invertible $X$).** If $X$ is invertible, then $tX+N=X(tI-A)$ with $A=-(Q+X^{-1}QX)$. Hence
$$\dim\ker\mathfrak M_{X,Q}=\dim\operatorname{Hom}_{k[t]}(M_A,M_Q).$$

*Proof.* Since $X\in\mathrm{GL}_\rho(k)$, the pencil has the Smith form of $tI-A$. Its invariant factors $a_i$ are those of $A$. Apply Theorem K2.2, together with $\dim\operatorname{Hom}(k[t]/(a),k[t]/(f))=\deg\gcd(a,f)$. ∎

**Corollary K3.2 (scalar labels).** If $p\ne3$ and $c\ne0$, then $\mathfrak M_{X,cI}=3c\,R_X$, and so
$$\dim\ker\mathfrak M_{X,cI}=\rho\,(\rho-\operatorname{rank}X).$$

*Proof.* Lemma K1.2 with $Q=0$. Moreover $\ker R_X=\{C:CX=0\}$ has dimension $\rho(\rho-\operatorname{rank}X)$. ∎

**Corollary K3.3 (rank-one labels).**
1. Let $Q=E_{11}$. Then $\dim\ker\mathfrak M_{X,Q}=(\rho-1)(\rho-\operatorname{rank}N)+(\rho-\operatorname{rank}(X+N))$.
2. Let $Q=E_{12}$. Then $\dim\ker\mathfrak M_{X,Q}=(\rho-1)(\rho-\operatorname{rank}N)+\dim\bigl(\ker N\cap X^{-1}(\operatorname{im}N)\bigr)$.

*Proof.* (1) $M_{E_{11}}\cong(k[t]/(t))^{\rho-1}\oplus k[t]/(t-1)$. Hence $\dim\ker d(Q)=(\rho-1)[t\mid d]+[(t-1)\mid d]$ for every $d$, including $d=0$. Sum over the $d_i$ and apply Lemma K2.3(1) with $\lambda=0$ and with $\lambda=1$.

(2) $M_{E_{12}}\cong k[t]/(t^2)\oplus(k[t]/(t))^{\rho-2}$. Hence $\dim\ker d(Q)=(\rho-2)[t\mid d]+\min(v_t(d),2)$, where $v_t(0)=\infty$. By Smith form, $\sum_i\min(v_t(d_i),2)$ is the dimension of the kernel of the pencil acting on $(k[t]/(t^2))^\rho$.

Write $v=v_0+tv_1$. Then $(tX+N)v\equiv Nv_0+t(Xv_0+Nv_1)\pmod{t^2}$. So the kernel consists of the pairs with $v_0\in\ker N$, $Xv_0\in\operatorname{im}N$, and $v_1$ in a coset of $\ker N$. Its dimension is therefore $\dim(\ker N\cap X^{-1}\operatorname{im}N)+(\rho-\operatorname{rank}N)$. Finally, $\#\{i:t\mid d_i\}=\rho-\operatorname{rank}N$ by Lemma K2.3(1). ∎

---

## K4. Pointwise bounds

**Lemma K4.1.** Let $\lambda\in k$, $r=\operatorname{rank}(Q-\lambda I)$ and $\pi=t-\lambda$. Then for every $d\in k[t]$,
$$\dim\ker d(Q)\le(\rho-r)\,[\pi\mid d]+r .$$

*Proof.* Write $M_Q=M_\pi\oplus M'$, where $M_\pi$ is the $\pi$-primary component. Since $\ker(Q-\lambda I)\subseteq M_\pi$, we have $\dim M_\pi\ge\rho-r$, and so $\dim M'\le r$.

If $\pi\mid d$, the bound is $\rho$, which holds trivially.

If $\pi\nmid d$, then $d(Q)$ is invertible on $M_\pi$, so $\ker d(Q)\subseteq M'$, which has dimension at most $r$. ∎

**Theorem K4.2 (the $\mu$-bound).** For all $X,Q$,
$$\dim\ker\mathfrak M_{X,Q}\le\rho z+\mu(Q)\min(\rho-z,\operatorname{rank}X)\le\rho^2-\operatorname{rank}(X)\,(\rho-\mu(Q)).$$

*Proof.* Let $d\ne0$, and write $v_\pi$ for the $\pi$-adic valuation. Then
$$\dim\ker d(Q)=\sum_\pi\deg\pi\sum_j\min(v_\pi d,v_\pi f_j)\le\sum_\pi\deg\pi\,v_\pi(d)\,c_\pi(Q)\le\mu(Q)\deg d .$$
The $z$ zero factors contribute $\rho$ each. Lemma K2.3(2) bounds the rest by $\mu(Q)\min(\rho-z,\operatorname{rank}X)$.

For the second inequality, put $r=\operatorname{rank}X$, so that $z\le\rho-r$ by Lemma K2.3(3). Then $\rho z+\mu r\le\rho(\rho-r)+\mu r$. ∎

**Lemma K4.3.** $\mu(Q)=\rho$ if and only if $Q\in kI$.

*Proof.* If $\mu(Q)=\rho$, all $\rho$ invariant factors are divisible by one prime $\pi$. Since $\sum_j\deg f_j=\rho$, each $f_j$ equals $\pi$ and has degree $1$. Thus $Q=\lambda I$. The converse is clear. ∎

**Theorem K4.4 (non-degenerate eigenvalue).** Let $\lambda\in k$ with $3\lambda\ne0$, and let $r=\operatorname{rank}(Q-\lambda I)$. Then for every $X\in M_\rho$,
$$\dim\ker\mathfrak M_{X,Q}\le\rho\,(\rho-\operatorname{rank}X)+3r\rho .$$

*Proof.* Write $Q=\lambda I+Q_0$ with $\operatorname{rank}Q_0=r$, and let $\pi=t-\lambda$. Then
$$\lambda X+N=3\lambda X+Q_0X+XQ_0,$$
which has rank at least $\operatorname{rank}X-2r$. By Lemma K2.3(1), $\#\{i:\pi\mid d_i\}\le\rho-\operatorname{rank}X+2r$. Theorem K2.2 and Lemma K4.1 then give
$$\dim\ker\mathfrak M_{X,Q}\le(\rho-r)(\rho-\operatorname{rank}X+2r)+r\rho\le\rho(\rho-\operatorname{rank}X)+3r\rho. \qquad ∎$$

**Theorem K4.5 (degenerate eigenvalue: floor and ceiling).** Let $\lambda\in k$ with $3\lambda=0$, and write $Q=\lambda I+Q_0$ with $r=\operatorname{rank}Q_0$. Put $N_0=Q_0X+XQ_0$. Then for every $X$,
$$(\rho-r)(\rho-\operatorname{rank}N_0)\ \le\ \dim\ker\mathfrak M_{X,Q}\ \le\ (\rho-r)(\rho-\operatorname{rank}N_0)+r\rho .$$
In particular, if $2r<\rho$ then $\dim\ker\mathfrak M_{X,Q}\ge(\rho-r)(\rho-2r)$ for every $X$.

*Proof.* Here $\lambda X+N=3\lambda X+N_0=N_0$. So by Lemma K2.3(1), exactly $\rho-\operatorname{rank}N_0$ of the $d_i$ are divisible by $\pi=t-\lambda$, the zero ones included.

Upper bound: use Lemma K4.1 for each $d_i$.

Lower bound: exactly $\rho-r$ of the $f_j$ are divisible by $\pi$. For each pair $(i,j)$ in which both $d_i$ and $f_j$ are divisible by $\pi$, we have $\deg\gcd(d_i,f_j)\ge1$. This includes the case $d_i=0$, where $\gcd(0,f_j)=f_j$. Theorem K2.2 gives the lower bound.

Finally, $\operatorname{rank}N_0\le2r$. ∎

---

## K5. Averages

**Proposition K5.1 (the scalar law).** For $\rho\ge2$,
$$\sum_{X\in\mathfrak{sl}_\rho}q^{\rho(\rho-\operatorname{rank}X)}=|\mathrm{GL}_\rho(k)|+\sum_{r=0}^{\rho-1}N_\rho(r)\,q^{\rho(\rho-r)-1},$$
and
$$\varphi(q)\,q^{\lfloor\rho^2/4\rfloor}\le\mathbb E_{X\in\mathfrak{sl}_\rho}\bigl[q^{\rho(\rho-\operatorname{rank}X)}\bigr]\le q+\varphi(q)^{-1}\rho\,q^{\lfloor\rho^2/4\rfloor}.$$
Consequently, if $p\ne3$ and $c\ne0$, then $\mathcal K_\rho(cI)$ equals this expectation (Corollary K3.2).

*Proof.* We have $q^{\rho(\rho-\operatorname{rank}X)}=\#\{V\in M_\rho:XV=0\}$. So the sum counts the pairs $(X,V)\in\mathfrak{sl}_\rho\times M_\rho$ with $XV=0$.

Fix $V$ of rank $r$. The space $\{X:XV=0\}=\{X:X|_{\operatorname{im}V}=0\}$ has dimension $\rho(\rho-r)$.
- If $r<\rho$, choose $v\notin\operatorname{im}V$ and a linear form $\phi$ with $\phi|_{\operatorname{im}V}=0$ and $\phi(v)=1$. Then $X=v\phi$ lies in this space and has trace $1$. So the trace is a nonzero linear form on the space, and the number of solutions in $\mathfrak{sl}_\rho$ is $q^{\rho(\rho-r)-1}$.
- If $r=\rho$, the only solution is $X=0$.

This proves the identity.

Now divide by $q^{\rho^2-1}$ and use (0.1). The term for rank $r<\rho$ lies between $\varphi(q)q^{r(\rho-r)}$ and $\varphi(q)^{-1}q^{r(\rho-r)}$. The largest value of $r(\rho-r)$ is $\lfloor\rho^2/4\rfloor$, attained at $r=\lfloor\rho/2\rfloor<\rho$. This term gives the lower bound. The $\rho$ terms with $r<\rho$, together with $|\mathrm{GL}_\rho|\,q^{1-\rho^2}\le q$, give the upper bound. ∎

**Theorem K5.2 (general upper bound).** For every $Q$,
$$\mathcal K_\rho(Q)\le\varphi(q)^{-1}(\rho+1)\,q^{1+\lfloor(\rho+\mu(Q))^2/4\rfloor}.$$
In particular $\mathcal K_\rho(Q)\le\varphi(q)^{-1}(\rho+1)\,q^{\rho^2-\rho+1}$ for every $Q\notin kI$.

*Proof.* The number of $X\in\mathfrak{sl}_\rho$ of rank $r$ is at most $\varphi(q)^{-1}q^{r(2\rho-r)}$. Theorem K4.2 bounds $q^{\dim\ker}$ by $q^{\rho^2-r(\rho-\mu)}$. Hence
$$\mathcal K_\rho(Q)\le\varphi(q)^{-1}q\sum_{r=0}^\rho q^{r(\rho+\mu-r)}.$$
Each exponent is an integer of size at most $(\rho+\mu)^2/4$. For $Q\notin kI$, Lemma K4.3 gives $\mu\le\rho-1$. ∎

**Theorem K5.3 (labels with $r(Q)=1$ and $3\lambda=0$).** Suppose $Q=\lambda I+Q_0$ with $3\lambda=0$ and $\operatorname{rank}Q_0=1$. Then
$$q^{(\rho-1)(\rho-2)}\le\mathcal K_\rho(Q)\le 5\,q^{\rho^2-3\rho+5}.$$
For the lower bound we assume $\rho\ge3$.

*Proof.* The lower bound is the floor of Theorem K4.5 with $r=1$, which holds pointwise.

For the upper bound, Lemma K1.2 gives $\mathfrak M_{X,Q}=\mathfrak M_{X,Q_0}$. Since $Q_0$ has rank one, after scaling and conjugation (Lemma K1.1) it is either $E_{11}$ (if $\operatorname{tr}Q_0\ne0$) or $E_{12}$ (if $\operatorname{tr}Q_0=0$, so that $Q_0^2=0$). Write $m=\rho-1$.

*Case $Q_0=E_{11}$.* Write $X=\begin{pmatrix}x&y\\ z&W\end{pmatrix}$ with $x\in k$, $y\in k^{1\times m}$, $z\in k^{m\times1}$, and $\operatorname{tr}W=-x$. Then
$$N=\begin{pmatrix}2x&y\\ z&0\end{pmatrix},\qquad X+N=\begin{pmatrix}3x&2y\\ 2z&W\end{pmatrix}.$$
By Corollary K3.3(1),
$$\sum_{X\in\mathfrak{sl}_\rho}q^{\dim\ker}=\sum_{x,y,z}q^{(\rho-1)(\rho-\operatorname{rank}N)}\,T(x,y,z),$$
where
$$T(x,y,z)=\#\{(W,v):\operatorname{tr}W=-x,\ (X+N)v=0\}.$$

Write $v=(v_0,u)$ with $v_0\in k$ and $u\in k^m$. For $u\ne0$, the condition $Wu=-2zv_0$ leaves at most $q^{m^2-m}$ choices of $W$, and there are at most $q^{m+1}$ choices of $(v_0,u)$. For $u=0$ there are at most $q$ choices of $v_0$ and $q^{m^2-1}$ choices of $W$. Hence $T\le2q^{m^2+1}$.

Next we bound the number of triples $(x,y,z)$ in each rank stratum of $N$:
- $\operatorname{rank}N=2$: at most $q^{2m+1}$ triples;
- $\operatorname{rank}N=1$: this requires $y=0$ or $z=0$, so at most $2q^{m+1}$ triples;
- $\operatorname{rank}N=0$: this requires $y=z=0$, so at most $q$ triples.

In each stratum, adding the exponent of $T$ to the exponent of the stratum gives $2\rho^2-3\rho+3$. Therefore
$$\sum_X q^{\dim\ker}\le2(1+2+1)\,q^{2\rho^2-3\rho+3},$$
and dividing by $q^{\rho^2-1}$ gives $\mathcal K_\rho\le8q^{\rho^2-3\rho+4}\le4q^{\rho^2-3\rho+5}$.

*Case $Q_0=E_{12}$.* Let $a=e_2^{\mathsf T}X$ be the second row of $X$, and $b=Xe_1$ its first column. Then $N=e_1a+be_2^{\mathsf T}$.

By Corollary K3.3(2), $\dim\ker=(\rho-1)(\rho-\operatorname{rank}N)+A$ with $A=\dim(\ker N\cap X^{-1}\operatorname{im}N)$. Since
$$\dim X^{-1}(\operatorname{im}N)=\dim\ker X+\dim(\operatorname{im}X\cap\operatorname{im}N),$$
we have $A\le\operatorname{cork}X+\operatorname{rank}N$, where $\operatorname{cork}X:=\rho-\operatorname{rank}X$. Moreover, if $N=0$ then $A=\operatorname{cork}X$.

The rank of $N$ is $2$ unless $b\in ke_1$ or $a\in ke_2^{\mathsf T}$. Also $N=0$ exactly on
$$S_0=\{x_{i1}=0\ (i\ge2),\ x_{2j}=0\ (j\ne2),\ x_{22}=-x_{11}\},$$
a space of dimension $(\rho-1)^2+1$.

We use the identity $\sum_{X\in S}q^{\operatorname{cork}X}=\#\{(X,v):X\in S,\ Xv=0\}$. Counting fibres over $v$ gives:
- $\sum_{X\in\mathfrak{sl}_\rho}q^{\operatorname{cork}X}<2q^{\rho^2-1}$. For $v\ne0$, the trace is a nonzero linear form on $\{X:Xv=0\}$ (here we use $\rho\ge2$).
- For $S=\{X:Xe_1\in ke_1\}$, the sum is at most $3q^{\rho^2-\rho+1}\le\tfrac32q^{\rho^2-\rho+2}$. For $v\notin ke_1$ the fibre has dimension $\rho^2-2\rho+1$.
- For $S'=\{X:e_2^{\mathsf T}X\in ke_2^{\mathsf T}\}$, the sum is at most $q^{\rho^2-\rho+1}+q^{\rho^2-\rho+2}\le\tfrac32q^{\rho^2-\rho+2}$. For $v\ne0$ the fibre has dimension at most $\rho^2-2\rho+2$.
- For $S_0$, the sum is at most $2q^{\rho^2-2\rho+3}$. If $(v_2,\dots,v_\rho)\ne0$, then the $\rho-1$ rows other than row $2$ give independent conditions, so the fibre has dimension at most $\rho^2-3\rho+3$. If $v\in ke_1\setminus0$, the fibre has dimension $\rho^2-2\rho+1$.

Now sum over the three strata of $\operatorname{rank}N$:
- $\operatorname{rank}N=2$: at most $q^{(\rho-1)(\rho-2)+2}\cdot2q^{\rho^2-1}$;
- $\operatorname{rank}N=1$: at most $q^{(\rho-1)^2+1}\cdot3q^{\rho^2-\rho+2}$;
- $N=0$, where $\dim\ker=\rho^2-\rho+\operatorname{cork}X$: at most $q^{\rho^2-\rho}\cdot2q^{\rho^2-2\rho+3}$.

The total is at most $(4/q+3)\,q^{2\rho^2-3\rho+4}\le5q^{2\rho^2-3\rho+4}$. Divide by $q^{\rho^2-1}$. ∎

**Theorem K5.4 (rank-$r$ labels with $3\lambda=0$).** Suppose $Q=\lambda I+Q_0$ with $3\lambda=0$, $\operatorname{rank}Q_0=r$ and $1\le r<\rho/2$. Then
$$\mathcal K_\rho(Q)\le2\varphi(q)^{-2}(r+1)^2\,q^{\rho^2-2r\rho+5r^2+1}.$$

*Proof.* By Theorem K4.5, $q^{\dim\ker}\le q^{r\rho}\,q^{(\rho-r)(\rho-\operatorname{rank}N_0)}$ with $N_0=Q_0X+XQ_0$. We need the law of $\operatorname{rank}N_0$.

Write $Q_0=UV^{\mathsf T}$ with $U,V\in k^{\rho\times r}$ of rank $r$. Choose $W,Y\in k^{\rho\times(\rho-r)}$ of rank $\rho-r$ with $W^{\mathsf T}U=0$ and $V^{\mathsf T}Y=0$. Complete them to invertible matrices $[W\ S]$ and $[Y\ Y']$. Then $S^{\mathsf T}U$ and $V^{\mathsf T}Y'$ are invertible. Since
$$N_0=U(V^{\mathsf T}X)+(XU)V^{\mathsf T},$$
we get
$$[W\ S]^{\mathsf T}\,N_0\,[Y\ Y']=\begin{pmatrix}0&W^{\mathsf T}XU\,V^{\mathsf T}Y'\\ S^{\mathsf T}U\,V^{\mathsf T}XY&*\end{pmatrix}.$$
A matrix of the form $\begin{pmatrix}0&B\\ C&*\end{pmatrix}$ has rank at least $\operatorname{rank}B+\operatorname{rank}C$: choose a nonsingular minor of $B$ and one of $C$, and together they span a block anti-triangular nonsingular minor. Hence
$$\operatorname{rank}N_0\ge\operatorname{rank}(W^{\mathsf T}XU)+\operatorname{rank}(V^{\mathsf T}XY).$$

The map $\Phi\colon X\mapsto(W^{\mathsf T}XU,\,V^{\mathsf T}XY)$ is linear into a space of dimension $2r(\rho-r)$. Its coordinate forms span the subspaces $\operatorname{col}(U)\otimes\operatorname{col}(W)$ and $\operatorname{col}(Y)\otimes\operatorname{col}(V)$ of $k^\rho\otimes k^\rho$. These meet in a space of dimension at most $r^2$, because $(A\otimes B)\cap(A'\otimes B')=(A\cap A')\otimes(B\cap B')$. Thus $\Phi$ has image of codimension at most $r^2$.

For uniform $X\in M_\rho$, $\Phi(X)$ is uniform on its image. Hence, for any set $\Sigma$ of pairs, $\Pr[\Phi(X)\in\Sigma]\le q^{r^2}\Pr[(B,C)\in\Sigma]$, where $B$ and $C$ are independent and uniform. Restricting to $X\in\mathfrak{sl}_\rho$ costs at most a further factor $q$.

For $B$ uniform in $k^{(\rho-r)\times r}$, (0.1)-type counting gives
$$\Pr[\operatorname{rank}B=r-a]\le\varphi(q)^{-1}q^{-a(\rho-2r+a)}\le\varphi(q)^{-1}q^{-a(\rho-2r)},$$
and likewise for $C$. Therefore
$$\Pr_{X\in\mathfrak{sl}_\rho}[\operatorname{rank}N_0\le2r-u]\le q^{1+r^2}\varphi(q)^{-2}(r+1)^2\,q^{-u(\rho-2r)}\qquad(0\le u\le2r).$$
Since $\operatorname{rank}N_0\le2r$, this gives
$$\mathbb E\bigl[q^{(\rho-r)(\rho-\operatorname{rank}N_0)}\bigr]\le\varphi(q)^{-2}(r+1)^2q^{1+r^2+(\rho-r)(\rho-2r)}\sum_{u=0}^{2r}q^{ur}\le2\varphi(q)^{-2}(r+1)^2q^{1+3r^2+(\rho-r)(\rho-2r)}.$$
Multiplying by $q^{r\rho}$ gives the claim, because $(\rho-r)(\rho-2r)+r\rho=\rho^2-2r\rho+2r^2$. ∎

**Theorem K5.5 (non-degenerate eigenvalue, average).** Let $\lambda\in k$ with $3\lambda\ne0$, and let $r=\operatorname{rank}(Q-\lambda I)$. Then
$$\mathcal K_\rho(Q)\le q^{3r\rho}\bigl(q+\varphi(q)^{-1}\rho\,q^{\lfloor\rho^2/4\rfloor}\bigr).$$

*Proof.* Combine Theorem K4.4 with Proposition K5.1. ∎

**Corollary K5.6 (there is no uniform exponent).** There is no constant $c>0$, even one allowed to depend on $q$, such that $\mathcal K_\rho(Q)\le q^{(1-c)\rho^2}$ for all $\rho\ge3$ and all nontrivial $Q$. More precisely, every label with $r(Q)=1$ attained at some $\lambda$ with $3\lambda=0$ has $\mathcal K_\rho(Q)=q^{\rho^2-3\rho+O(1)}$.

*Proof.* Theorem K5.3. ∎

**Remark K5.7.** The question of the true order of $\mathcal K_\rho(Q)$ for labels $Q=\lambda I+Q_0$ with $3\lambda=0$ and $2\le\operatorname{rank}Q_0\le\rho/2$ remains open.
- The floor of Theorem K4.5 gives $q^{(\rho-r)(\rho-2r)}=q^{\rho^2-3r\rho+2r^2}$.
- Theorem K5.4 gives $q^{\rho^2-2r\rho+O(r^2)}$.

For the mixing application, Theorem K5.4 is enough (see Theorem M4.1).
