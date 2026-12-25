# Border subrank of $W\oplus W$ and $W\oplus W\oplus W$

We prove that the border subrank of the direct sum of $k$ copies of the W-tensor equals $k$ for $k=1,2,3$, over every algebraically closed field. The proof uses auxiliary linear functionals ("corners") that are carried through the limit by compactness of projective space, and a determinantal contraction that vanishes on every restriction but not at the unit tensor.

---

## 1. Definitions and statement

Throughout, $\mathbb F$ is an algebraically closed field of arbitrary characteristic. For $n\ge 1$ let $e_1,\dots,e_n$ be the standard basis of $\mathbb F^n$ and $e^1,\dots,e^n$ the dual basis of $(\mathbb F^n)^*$. We write $[n]=\{1,\dots,n\}$.

**Contractions.** For $T\in\mathbb F^{n}\otimes\mathbb F^{n}\otimes\mathbb F^{n}$ and $u,v,w\in(\mathbb F^n)^*$ we write $T(u,\cdot,\cdot)\in\mathbb F^n\otimes\mathbb F^n$ for the contraction of the first factor with $u$, and similarly $T(\cdot,v,\cdot)$, $T(\cdot,\cdot,w)$, $T(u,v,\cdot)\in\mathbb F^n$, and so on. Thus $(x\otimes y\otimes z)(u,\cdot,\cdot)=u(x)\,y\otimes z$.

**Restriction and degeneration.** Let $S\in\mathbb F^{m_1}\otimes\mathbb F^{m_2}\otimes\mathbb F^{m_3}$ and $T\in\mathbb F^{n_1}\otimes\mathbb F^{n_2}\otimes\mathbb F^{n_3}$.

- $S\le T$ ($S$ is a *restriction* of $T$) if $S=(A\otimes B\otimes C)T$ for some linear maps $A:\mathbb F^{n_1}\to\mathbb F^{m_1}$, $B:\mathbb F^{n_2}\to\mathbb F^{m_2}$, $C:\mathbb F^{n_3}\to\mathbb F^{m_3}$.
- $S\trianglelefteq T$ ($S$ is a *degeneration* of $T$) if $S$ lies in the Zariski closure of the set of restrictions of $T$ of format $m_1\times m_2\times m_3$.

**Unit tensor, subrank, border subrank.** $\langle r\rangle=\sum_{t=1}^r e_t\otimes e_t\otimes e_t\in(\mathbb F^r)^{\otimes 3}$, and $\langle 0\rangle=0$. The subrank $Q_{\mathbb F}(T)$ is the largest $r$ with $\langle r\rangle\le T$ over $\mathbb F$, and the border subrank $\underline Q(T)$ is the largest $r$ with $\langle r\rangle\trianglelefteq T$. For a field that is not algebraically closed, $\underline Q$ is computed after extending scalars to an algebraic closure. Over $\mathbb C$ the Zariski closure may be replaced by the Euclidean closure; we do not need this.

**The W-tensor.** In $\mathbb F^2\otimes\mathbb F^2\otimes\mathbb F^2$ with basis $f_0,f_1$,
$$W=f_0\otimes f_0\otimes f_1+f_0\otimes f_1\otimes f_0+f_1\otimes f_0\otimes f_0 .$$
It is the structure tensor of the algebra $\mathbb F[x]/(x^2)$ (after exchanging $f_0$ and $f_1$ in the third factor) and, over $\mathbb C$, the three-qubit W-state. The direct sum $W^{\oplus k}\in\mathbb F^{2k}\otimes\mathbb F^{2k}\otimes\mathbb F^{2k}$ has basis $f_{j,0},f_{j,1}$ ($1\le j\le k$) in each factor and equals $\sum_{j=1}^k\big(f_{j,0}f_{j,0}f_{j,1}+f_{j,0}f_{j,1}f_{j,0}+f_{j,1}f_{j,0}f_{j,0}\big)$, juxtaposition denoting $\otimes$.

> **Theorem 1.** Let $k\in\{1,2,3\}$. Over every algebraically closed field, $\langle k+1\rangle\not\trianglelefteq W^{\oplus k}$. Consequently $\underline Q(W^{\oplus k})=k$, and $Q_{F}(W^{\oplus k})=k$ for every field $F$.

The case $k=2$ answers the question, raised in *Graph Tensors and the Complexity of Geometric, Partition and Analytic Rank* (Hexagon 2612.04195), whether $\underline Q(W\oplus W)$ equals $2$ or $3$; the case $k=3$ answers the next case. Consequences for graph tensors are derived in the companion file of this package.

**Lemma 1.1 (monotonicity).** If $\langle r\rangle\trianglelefteq T$ and $s\le r$, then $\langle s\rangle\trianglelefteq T$.

*Proof.* Let $\rho:\mathbb F^r\to\mathbb F^s$ be the projection onto the first $s$ coordinates. The map $X\mapsto(\rho\otimes\rho\otimes\rho)X$ is linear, hence Zariski continuous, and it sends restrictions of $T$ of format $r\times r\times r$ to restrictions of format $s\times s\times s$. So it maps the closure of the former into the closure of the latter, and it sends $\langle r\rangle$ to $\langle s\rangle$. ∎

---

## 2. Restrictions of $W^{\oplus k}$ are sums of tangent tensors

Fix $k$ and put $n=k+1$. For $a,b,c,a',b',c'\in\mathbb F^n$ let
$$\mathcal W(a,b,c;a',b',c')=a\otimes b\otimes c'+a\otimes b'\otimes c+a'\otimes b\otimes c .$$
This is the derivative at $t=0$ of $(a+ta')\otimes(b+tb')\otimes(c+tc')$, a tangent vector to the cone of rank-one tensors. We call $a,b,c$ its *base vectors*.

A *configuration* is a tuple $p=(a_j,b_j,c_j,a'_j,b'_j,c'_j)_{j=1}^k$ of vectors of $\mathbb F^n$; the set of configurations is the affine space $\Pi=(\mathbb F^n)^{6k}$. Put
$$\Phi(p)=\sum_{j=1}^k\mathcal W(a_j,b_j,c_j;a'_j,b'_j,c'_j),\qquad X_k=\Phi(\Pi)\subseteq(\mathbb F^n)^{\otimes3},\qquad Y_k=\overline{X_k}\ \text{(Zariski closure)}.$$

**Lemma 2.1.** $X_k$ is exactly the set of restrictions of $W^{\oplus k}$ of format $n\times n\times n$. Hence $\langle n\rangle\trianglelefteq W^{\oplus k}$ if and only if $\langle n\rangle\in Y_k$.

*Proof.* Linear maps $A,B,C:\mathbb F^{2k}\to\mathbb F^n$ are the same as arbitrary choices of the images $a_j=Af_{j,0}$, $a'_j=Af_{j,1}$, $b_j=Bf_{j,0}$, $b'_j=Bf_{j,1}$, $c_j=Cf_{j,0}$, $c'_j=Cf_{j,1}$. Applying $A\otimes B\otimes C$ to the $j$-th block of $W^{\oplus k}$ gives $a_jb_jc'_j+a_jb'_jc_j+a'_jb_jc_j=\mathcal W(a_j,b_j,c_j;a'_j,b'_j,c'_j)$. ∎

---

## 3. Corners and compression

**Definition.** A *corner* of a configuration $p$ is a triple $(u,v,w)$ of nonzero functionals in $(\mathbb F^n)^*$ with
$$u(a_j)=0,\qquad v(b_j)=0,\qquad w(c_j)=0\qquad\text{for all }j=1,\dots,k .$$

Every configuration has a corner: each of $u,v,w$ must satisfy $k<n$ homogeneous linear conditions on $(\mathbb F^n)^*$, which have a nonzero common solution.

**Lemma 3.1.** Let $(u,v,w)$ be a corner of $p$ and $T=\Phi(p)$. Then

1. $T(u,\cdot,\cdot)=\sum_j u(a'_j)\,b_j\otimes c_j$, $\quad T(\cdot,v,\cdot)=\sum_j v(b'_j)\,a_j\otimes c_j$, $\quad T(\cdot,\cdot,w)=\sum_j w(c'_j)\,a_j\otimes b_j$;
2. (compression) $T(u,v,\cdot)=0$, $T(u,\cdot,w)=0$ and $T(\cdot,v,w)=0$.

*Proof.* (1) Contracting the first factor of $\mathcal W(a_j,b_j,c_j;a'_j,b'_j,c'_j)$ with $u$ gives $u(a_j)\,b_j\otimes c'_j+u(a_j)\,b'_j\otimes c_j+u(a'_j)\,b_j\otimes c_j=u(a'_j)\,b_j\otimes c_j$. The other two formulas are obtained in the same way.

(2) Contract the first formula of (1) with $v$ in its first factor: $T(u,v,\cdot)=\sum_j u(a'_j)v(b_j)c_j=0$. Contracting it with $w$ in its second factor gives $T(u,\cdot,w)=\sum_ju(a'_j)w(c_j)b_j=0$. Contracting the second formula with $w$ gives $T(\cdot,v,w)=\sum_jv(b'_j)w(c_j)a_j=0$. ∎

---

## 4. Determinantal contractions

For a subset $H=\{h_1<\dots<h_d\}\subseteq[n]$ and vectors $x_1,\dots,x_d\in\mathbb F^n$ let $\det_H(x_1,\dots,x_d)$ be the determinant of the $d\times d$ matrix whose $(\alpha,\beta)$ entry is the $h_\alpha$-th coordinate of $x_\beta$. It is multilinear and alternating in $x_1,\dots,x_d$; in particular it vanishes when two arguments coincide.

Let $H=(H_1,H_2,H_3)$ be a triple of subsets of $[n]$, each of size $k$.

**The case $k=2$ ($n=3$).** By the universal property of the tensor product there is a unique trilinear form $\Gamma_H$ on $(\mathbb F^3\otimes\mathbb F^3)^3$ with
$$\Gamma_H\big(b\otimes c,\ a\otimes c',\ a'\otimes b'\big)=\det\nolimits_{H_1}(a,a')\,\det\nolimits_{H_2}(b,b')\,\det\nolimits_{H_3}(c,c')$$
for all vectors, because the right-hand side is bilinear in each of the pairs $(b,c)$, $(a,c')$, $(a',b')$. Put
$$f_H(T;u,v,w)=\Gamma_H\big(T(u,\cdot,\cdot),\,T(\cdot,v,\cdot),\,T(\cdot,\cdot,w)\big).$$

**The case $k=3$ ($n=4$).** Likewise there is a unique $4$-linear form $\Gamma_H$ on $(\mathbb F^4\otimes\mathbb F^4)^3\times(\mathbb F^4)^{\otimes3}$ with
$$\Gamma_H\big(b\otimes c,\ a\otimes c',\ a'\otimes b',\ a''\otimes b''\otimes c''\big)=\det\nolimits_{H_1}(a,a',a'')\,\det\nolimits_{H_2}(b,b',b'')\,\det\nolimits_{H_3}(c,c',c''),$$
and we put
$$f_H(T;u,v,w)=\Gamma_H\big(T(u,\cdot,\cdot),\,T(\cdot,v,\cdot),\,T(\cdot,\cdot,w),\,T\big).$$

In both cases $f_H$ is a polynomial with integer coefficients in the entries of $T,u,v,w$; it is homogeneous of degree $k+1$ in $T$ and of degree $1$ in each of $u$, $v$, $w$, because $\Gamma_H$ is multilinear and each contraction is bilinear.

In words: the first slot of $\Gamma_H$ takes a tensor in the second and third factors, the second slot a tensor in the first and third factors, the third slot a tensor in the first and second factors, and (for $k=3$) the fourth slot a full tensor; all vectors coming from the first factor are fed into one determinant $\det_{H_1}$, and similarly for the other two factors.

**Lemma 4.1 (vanishing).** Let $k\in\{2,3\}$, let $p$ be a configuration with corner $(u,v,w)$ and $T=\Phi(p)$. Then $f_H(T;u,v,w)=0$ for every triple $H$ of $k$-subsets of $[n]$.

*Proof.* Insert the formulas of Lemma 3.1(1) and, for $k=3$, also $T=\sum_{j}\big(a_jb_jc'_j+a_jb'_jc_j+a'_jb_jc_j\big)$, and expand by multilinearity. Every resulting term is, up to a scalar factor, of the following form. There are indices $j_R,j_Q,j_P\in[k]$ (the summation indices of $T(u,\cdot,\cdot)$, $T(\cdot,v,\cdot)$, $T(\cdot,\cdot,w)$), and for $k=3$ an index $j_S\in[k]$ together with one of the three terms $x\otimes y\otimes z$ of the $j_S$-th tangent. The term equals

- for $k=2$: $\det_{H_1}(a_{j_Q},a_{j_P})\,\det_{H_2}(b_{j_R},b_{j_P})\,\det_{H_3}(c_{j_R},c_{j_Q})$;
- for $k=3$: $\det_{H_1}(a_{j_Q},a_{j_P},x)\,\det_{H_2}(b_{j_R},b_{j_P},y)\,\det_{H_3}(c_{j_R},c_{j_Q},z)$, where $(x,y,z)$ is one of $(a_{j_S},b_{j_S},c'_{j_S})$, $(a_{j_S},b'_{j_S},c_{j_S})$, $(a'_{j_S},b_{j_S},c_{j_S})$.

We show every such term is $0$. There are $k+1$ indices ($j_R,j_Q,j_P$, and $j_S$ if $k=3$) taking values in $[k]$, so two of them coincide.

- If $j_R=j_Q$, the vector $c_{j_R}=c_{j_Q}$ occurs twice in $\det_{H_3}$.
- If $j_R=j_P$, the vector $b_{j_R}$ occurs twice in $\det_{H_2}$.
- If $j_Q=j_P$, the vector $a_{j_Q}$ occurs twice in $\det_{H_1}$.
- If $k=3$ and $j_S=j_R=:j$: the term $(x,y,z)$ contains at most one primed vector, so $y=b_j$ or $z=c_j$. In the first case $b_j$ occurs twice in $\det_{H_2}$, in the second $c_j$ occurs twice in $\det_{H_3}$.
- If $k=3$ and $j_S=j_Q=:j$: $x=a_j$ or $z=c_j$, so $\det_{H_1}$ or $\det_{H_3}$ has a repeated argument.
- If $k=3$ and $j_S=j_P=:j$: $x=a_j$ or $y=b_j$, so $\det_{H_1}$ or $\det_{H_2}$ has a repeated argument.

In each case the term vanishes, so $f_H(T;u,v,w)=0$. No genericity assumption was used. ∎

---

## 5. Passing to the limit

Let $\mathbb P^{k}=\mathbb P((\mathbb F^n)^*)$ and, for nonzero $u$, let $[u]\in\mathbb P^k$ be its class. Consider the subset
$$\mathcal G=\{(\Phi(p),[u],[v],[w])\ :\ p\in\Pi,\ (u,v,w)\text{ a corner of }p\}\subseteq(\mathbb F^n)^{\otimes3}\times(\mathbb P^k)^3$$
and its Zariski closure $\mathcal Z$. Let $q:(\mathbb F^n)^{\otimes3}\times(\mathbb P^k)^3\to(\mathbb F^n)^{\otimes3}$ be the projection.

**Lemma 5.1.** Let $k\in\{1,2,3\}$. If $\langle n\rangle\in Y_k$, then there are nonzero $u,v,w\in(\mathbb F^n)^*$ such that

1. $\langle n\rangle(u,v,\cdot)=\langle n\rangle(u,\cdot,w)=\langle n\rangle(\cdot,v,w)=0$, and
2. if $k\in\{2,3\}$: $f_H(\langle n\rangle;u,v,w)=0$ for every triple $H$ of $k$-subsets of $[n]$.

*Proof.* Since $(\mathbb P^k)^3$ is a projective variety, the projection $q$ is a closed map (the main theorem of elimination theory; see Hartshorne, *Algebraic Geometry*, Theorem II.4.9, or Shafarevich, *Basic Algebraic Geometry 1*, Chapter I, Section 5.2). Hence $q(\mathcal Z)$ is closed. Since every configuration has a corner, $q(\mathcal Z)\supseteq q(\mathcal G)=X_k$, and therefore $q(\mathcal Z)\supseteq Y_k\ni\langle n\rangle$. Choose $([u],[v],[w])$ with $(\langle n\rangle,[u],[v],[w])\in\mathcal Z$.

Each condition in (1) and (2) is the vanishing of polynomials in $(T,u,v,w)$ that are homogeneous in each of $u$, $v$, $w$ separately; hence it defines a Zariski closed subset of $(\mathbb F^n)^{\otimes3}\times(\mathbb P^k)^3$. By Lemma 3.1(2) and Lemma 4.1 these closed sets contain $\mathcal G$, hence they contain $\mathcal Z$, and in particular the point $(\langle n\rangle,[u],[v],[w])$. ∎

The role of projective space is essential: along a family of configurations approaching $\langle n\rangle$, the corner functionals might tend to $0$ in $(\mathbb F^n)^*$, but in $\mathbb P^k$ they always have a limit.

---

## 6. Evaluation at the unit tensor

Write $u=\sum_t u_te^t$, $v=\sum_tv_te^t$, $w=\sum_tw_te^t$ and let $\operatorname{supp}u=\{t:u_t\ne0\}$, and similarly for $v,w$.

**Lemma 6.1.** Let $u,v,w\in(\mathbb F^n)^*$ be nonzero with $\langle n\rangle(u,v,\cdot)=\langle n\rangle(u,\cdot,w)=\langle n\rangle(\cdot,v,w)=0$. Then:

1. $\operatorname{supp}u$, $\operatorname{supp}v$, $\operatorname{supp}w$ are nonempty and pairwise disjoint; in particular $n\ge3$.
2. Suppose $n\in\{3,4\}$. Choose $r_0\in\operatorname{supp}u$, $q_0\in\operatorname{supp}v$, $p_0\in\operatorname{supp}w$, and put $H=(H_1,H_2,H_3)$ with
$$H_1=[n]\setminus\{r_0\},\qquad H_2=[n]\setminus\{q_0\},\qquad H_3=[n]\setminus\{p_0\}.$$
Then $f_H(\langle n\rangle;u,v,w)=\pm\,u_{r_0}v_{q_0}w_{p_0}\neq0$.

*Proof.* (1) $\langle n\rangle(u,v,\cdot)=\sum_tu_tv_te_t$, so $u_tv_t=0$ for all $t$; likewise $u_tw_t=v_tw_t=0$. Nonzero functionals have nonempty supports. Three nonempty pairwise disjoint subsets of $[n]$ require $n\ge3$.

(2) The indices $r_0,q_0,p_0$ are distinct by (1), so each $H_m$ has $n-1=k$ elements. We have $\langle n\rangle(u,\cdot,\cdot)=\sum_ru_r\,e_r\otimes e_r$, $\langle n\rangle(\cdot,v,\cdot)=\sum_qv_q\,e_q\otimes e_q$, $\langle n\rangle(\cdot,\cdot,w)=\sum_pw_p\,e_p\otimes e_p$, and $\langle n\rangle=\sum_se_s\otimes e_s\otimes e_s$. By multilinearity,

- for $n=3$: $f_H=\sum_{r,q,p}u_rv_qw_p\,\det_{H_1}(e_q,e_p)\det_{H_2}(e_r,e_p)\det_{H_3}(e_r,e_q)$;
- for $n=4$: $f_H=\sum_{r,q,p,s}u_rv_qw_p\,\det_{H_1}(e_q,e_p,e_s)\det_{H_2}(e_r,e_p,e_s)\det_{H_3}(e_r,e_q,e_s)$.

A determinant $\det_{H}(e_{x_1},\dots,e_{x_k})$ with $|H|=k$ is nonzero (and then equal to $\pm1$) exactly when $\{x_1,\dots,x_k\}=H$.

*Case $n=3$.* By (1) the three supports are pairwise disjoint nonempty subsets of a $3$-element set, so they are the singletons $\{r_0\},\{q_0\},\{p_0\}$, and the only term with $u_rv_qw_p\ne0$ is $(r,q,p)=(r_0,q_0,p_0)$. For it, $\{q_0,p_0\}=H_1$, $\{r_0,p_0\}=H_2$, $\{r_0,q_0\}=H_3$, so all three determinants are $\pm1$.

*Case $n=4$.* Consider a term with nonzero value. Then $r\in\operatorname{supp}u$, $q\in\operatorname{supp}v$, $p\in\operatorname{supp}w$, so $r,q,p$ are distinct by (1); moreover $\{q,p,s\}=H_1$, $\{r,p,s\}=H_2$, $\{r,q,s\}=H_3$, so $s\notin\{r,q,p\}$ and $\{r,q,p,s\}=[4]$. From $\{q,p,s\}=[4]\setminus\{r_0\}$ we get $r=r_0$; similarly $q=q_0$ and $p=p_0$, and then $s$ is the fourth index $s_0$. So exactly one term survives, namely $u_{r_0}v_{q_0}w_{p_0}$ times a product of three determinants of permutation matrices, each $\pm1$.

In both cases $f_H(\langle n\rangle;u,v,w)=\pm u_{r_0}v_{q_0}w_{p_0}$, which is nonzero in every characteristic. ∎

---

## 7. Proof of Theorem 1

*Upper bound.* Let $k\in\{1,2,3\}$, $n=k+1$, and suppose $\langle n\rangle\trianglelefteq W^{\oplus k}$. By Lemma 2.1, $\langle n\rangle\in Y_k$, and Lemma 5.1 gives nonzero $u,v,w$ satisfying its conclusions.

- If $k=1$, then $n=2$, contradicting Lemma 6.1(1).
- If $k\in\{2,3\}$, Lemma 6.1(2) produces a triple $H$ with $f_H(\langle n\rangle;u,v,w)\ne0$, contradicting Lemma 5.1(2).

Hence $\langle k+1\rangle\not\trianglelefteq W^{\oplus k}$, and by Lemma 1.1 $\langle r\rangle\not\trianglelefteq W^{\oplus k}$ for every $r\ge k+1$. So $\underline Q(W^{\oplus k})\le k$.

*Lower bound.* Let $A=B:\mathbb F^{2k}\to\mathbb F^k$ send $f_{j,0}\mapsto e_j$ and $f_{j,1}\mapsto0$, and let $C$ send $f_{j,1}\mapsto e_j$ and $f_{j,0}\mapsto0$. Then $(A\otimes B\otimes C)W^{\oplus k}=\sum_je_j\otimes e_j\otimes e_j=\langle k\rangle$. This restriction is defined over every field.

*Subrank over arbitrary fields.* For a field $F$ with algebraic closure $\overline F$, every restriction over $F$ is one over $\overline F$, and restrictions are degenerations. So $k\le Q_F(W^{\oplus k})\le Q_{\overline F}(W^{\oplus k})\le\underline Q(W^{\oplus k})=k$. ∎

---

## 8. Remarks

**8.1. What the theorem says geometrically.** $Y_2$ is the affine cone over the join of the tangential variety of the Segre variety $\mathrm{Seg}(\mathbb P^2\times\mathbb P^2\times\mathbb P^2)$ with itself, and $Y_3$ is the cone over the threefold join of the tangential variety of $\mathrm{Seg}(\mathbb P^3\times\mathbb P^3\times\mathbb P^3)$. Theorem 1 says that the unit tensor $\langle3\rangle$, respectively $\langle4\rangle$, does not lie on these varieties. Since every tangent vector has border rank at most $2$, $Y_k$ lies in the secant variety $\sigma_{2k}$ of the Segre variety; the unit tensor $\langle k+1\rangle$ has rank $k+1\le 2k$ and also lies in $\sigma_{2k}$, so the obstruction is finer than any border rank condition. The proof never determines equations of $Y_k$ in the tensor entries alone; the auxiliary corner functionals replace such equations.

**8.2. The case $k=1$.** For $k=1$ the compression equations alone suffice, since three nonzero functionals on $\mathbb F^2$ cannot have pairwise disjoint supports. This recovers the classical fact $\underline Q(W)=1$.

**8.3. Why the argument stops at $k=3$.** For $k\ge4$, $n=k+1$, the analogue of $\Gamma_H$ would feed $k-2$ copies of $T$ into determinants of size $k$. Lemma 4.1 extends verbatim (two copies of $T$ attached to the same tangent always share a base vector in the same determinant, since $2+2>3$). However, the resulting polynomial vanishes identically in $T$: exchanging two of the identical slots occupied by $T$ changes the sign of each of the three determinants, hence of the product, and the terms cancel in pairs (terms using the same entry of $T$ twice contain a repeated column and vanish). So a different idea is needed for $\underline Q(W^{\oplus4})$.

**8.4. Comparison with simpler bounds.** The fractional cover bound proved in the companion file gives $\underline Q(W^{\oplus k})\le\lfloor 3k/2\rfloor$, which equals $3$ for $k=2$ and $4$ for $k=3$; and, as observed in Hexagon 2612.04195, upper bounds coming from Strassen's asymptotic spectrum cannot do better than $3$ for $W\oplus W$. Theorem 1 therefore needs an obstruction of a different nature, which the corner functionals provide.
