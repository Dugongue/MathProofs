# Joint mixing of the two anchors

Results here are labelled M1.1, M1.2, and so on. References K… are to [The cubic-anchor kernel](CubicAnchorKernel.md), and references P… are to [The singular-cut projection](SingularCutProjection.md).

## Setting

Let $\rho,\sigma\ge3$, and let $Z$ be uniform on $\mathfrak z(\rho,\sigma)$. Write $Z=\sum_{k,l\in[\sigma]}Z_{kl}\otimes E_{kl}$. By Lemma P2.1, the off-diagonal blocks together with $Z_{11},\dots,Z_{\sigma-1,\sigma-1}$ are independent and uniform on $\mathfrak{sl}_\rho$, and $Z_{\sigma\sigma}=-\sum_{k<\sigma}Z_{kk}$.

Put
$$E^{(2)}=\sum_{k,l}Z_{kl}Z_{lk},\qquad E^{(3)}=\sum_{k,l,m}Z_{kl}Z_{lm}Z_{mk},$$
and let $\mu$ be the law of $(E^{(2)},E^{(3)})$ on $\mathcal G=M_\rho\times M_\rho$.

Fix a nontrivial additive character $\psi$ of $k$. For $(P,Q)\in\mathcal G$ set
$$\hat\mu(P,Q)=\mathbb E\,\psi\bigl(\operatorname{tr}(PE^{(2)})+\operatorname{tr}(QE^{(3)})\bigr).$$
The pairing $\bigl((P,Q),(X,Y)\bigr)\mapsto\psi(\operatorname{tr}(PX)+\operatorname{tr}(QY))$ identifies $\mathcal G$ with its character group.

**Lemma M0.1 (inversion).** Let $H\le\mathcal G$ be a subgroup containing the support of $\mu$, and let $H^\perp$ be its annihilator. Then
$$\|\mu-\mathrm{Unif}(H)\|_1\le\sum_{(P,Q)\notin H^\perp}|\hat\mu(P,Q)|.$$

*Proof.* Put $f=\mu-\mathrm{Unif}(H)$ on $H$. Its trivial Fourier coefficient vanishes, so by inversion
$$|f(x)|\le|H|^{-1}\sum_{\chi\ne1}|\hat\mu(\chi)|\qquad\text{for each }x\in H.$$
Sum over $x\in H$. Each nontrivial character of $H$ is the restriction of some $(P,Q)\notin H^\perp$. ∎

---

## M1. The quadratic anchor

**Lemma M1.1.**
1. If $P\in M_\rho\setminus kI$, then $\dim C(P)\le\rho^2-2\rho+2$, where $C(P)$ is the centraliser of $P$.
2. $\dim\{X:PX+XP=0\}\le\dim C(P)$.

*Proof.* (1) Let $n_1\le\dots\le n_s$ be the degrees of the nonconstant invariant factors of $P$. Then $\dim C(P)=\sum_{i,j}\min(n_i,n_j)$, and so
$$\rho^2-\dim C(P)=\sum_{i,j}\min(n_i,n_j)\bigl(\max(n_i,n_j)-1\bigr)\ge(n_s-1)(2\rho-n_s),$$
where we kept only the terms with $\max(i,j)=s$. Since $P$ is not scalar, $n_s\ge2$. The right side is concave in $n_s$ on $[2,\rho]$, so it is minimised at an endpoint; at $n_s=2$ it equals $2\rho-2$, and at $n_s=\rho$ it equals $\rho(\rho-1)\ge2\rho-2$.

(2) The space in question is $\operatorname{Hom}_{k[t]}(M_{-P},M_P)$. Decompose both modules into primary components. For a prime $\pi$ let $\alpha$ and $\beta$ be the partitions of the $\pi$-primary parts of $M_{-P}$ and $M_P$, and let $\alpha'$ and $\beta'$ be their conjugates. Then
$$\dim\operatorname{Hom}=\sum_\pi\deg\pi\sum_m\alpha'_m\beta'_m\le\sum_\pi\deg\pi\sum_m\tfrac12\bigl(\alpha_m'^2+\beta_m'^2\bigr)=\tfrac12\bigl(\dim C(-P)+\dim C(P)\bigr)=\dim C(P).\qquad ∎$$

**Theorem M1.2 (quadratic anchor).** For $P\in M_\rho$ put
$$b(P)=\Pr_{X\in\mathfrak{sl}_\rho}[PX+XP\in kI].$$
Then $|\hat\mu(P,0)|\le b(P)^{\sigma(\sigma-1)/2}$. Moreover:
- $b(P)\le q^{-(2\rho-4)}$ if $P\notin kI$;
- $b(cI)\le q^{2-\rho^2}$ if $c\ne0$ and $p\ne2$.

Finally, if $Q$ is a trivial label, that is, $Q=0$, or $p=3$ and $Q\in kI$, then $\hat\mu(P,Q)=\hat\mu(P,0)$.

*Proof.* Condition on the diagonal blocks. Then
$$\operatorname{tr}(PE^{(2)})=\mathrm{const}+\sum_{k<l}\operatorname{tr}\bigl((PZ_{kl}+Z_{kl}P)\,Z_{lk}\bigr),$$
and the pairs $(Z_{kl},Z_{lk})$ for $k<l$ are independent. Let $Y$ be uniform on $\mathfrak{sl}_\rho$. The trace form is nondegenerate and $\mathfrak{sl}_\rho^\perp=kI$, so
$$\mathbb E_Y\,\psi(\operatorname{tr}(MY))=\mathbf 1[M\in kI].$$
Hence each pair contributes a factor of absolute value $b(P)$.

The set $\{X\in M_\rho:PX+XP\in kI\}$ has at most $q^{1+\dim C(P)}$ elements by Lemma M1.1(2). For $P\notin kI$, Lemma M1.1(1) bounds this by $q^{\rho^2-2\rho+3}$; divide by $|\mathfrak{sl}_\rho|=q^{\rho^2-1}$. For $P=cI$ with $p\ne2$, the condition $PX+XP=2cX\in kI$ leaves at most $q$ solutions.

For the last claim: if $p=3$ then $\operatorname{tr}(cE^{(3)})=c\operatorname{tr}(Z^3)=c(\operatorname{tr}Z)^3=0$ by Remark P3.3(2). ∎

---

## M2. Slot decoupling and the product bias bound

**Lemma M2.1 (decoupling).** Let $J,L\subseteq[\sigma]$ be disjoint. A monomial of $E^{(2)}$ or $E^{(3)}$ never contains two factors $Z_{jl}$ with $(j,l)\in J\times L$. This includes the case of the same factor twice.

*Proof.* The monomials are closed walks $(a_1,a_2),(a_2,a_3),\dots$ of length $2$ or $3$. In such a walk any two arcs are cyclically consecutive, so they have the form $(x,y),(y,z)$. If both lay in $J\times L$, then $y\in L\cap J=\emptyset$, which is impossible. An arc $(j,l)$ with $j\ne l$ cannot occur twice in a closed walk of length at most $3$. ∎

**Lemma M2.2 (coefficient).** Let $(j,l)\in J\times L$. The coefficient matrix $M^{(jl)}$ of $Z_{jl}$, defined by writing the phase as $\mathrm{const}+\operatorname{tr}(M^{(jl)}Z_{jl})$, is
$$M^{(jl)}=PZ_{lj}+Z_{lj}P+R_{lj}Q+QR_{lj}+\sum_{j'}Z_{lj'}\,Q\,Z_{j'j},\qquad R_{lj}=\sum_mZ_{lm}Z_{mj}.$$

*Proof.* Collect the monomials containing $Z_{jl}$, and move $Z_{jl}$ to the right by cyclicity of the trace.
- From $E^{(2)}$ we get the terms $Z_{jl}Z_{lj}$ and $Z_{lj}Z_{jl}$.
- From $E^{(3)}$, the factor $Z_{jl}$ occupies position $1$, $2$ or $3$ of the walk. These give $R_{lj}Q$, $\sum_{j'}Z_{lj'}QZ_{j'j}$ and $QR_{lj}$ respectively.

By Lemma M2.1 no monomial is counted twice. ∎

**Theorem M2.3 (product bias bound).** Let $t=\lfloor(\sigma-1)/2\rfloor$. For every $(P,Q)\in\mathcal G$,
$$|\hat\mu(P,Q)|\le\Bigl(\min\bigl(1,\ q^{2-\rho^2}\mathcal K_\rho(Q)\bigr)\Bigr)^{t},$$
uniformly in $P$.

*Proof.* Choose disjoint $J,L\subseteq[\sigma-1]$ of size $t$, and a bijection $\tau\colon J\to L$. The slot blocks $Z_{jl}$, $(j,l)\in J\times L$, are off-diagonal and free. By Lemmas M2.1 and M2.2, conditionally on all other blocks the phase is
$$\mathrm{const}+\sum_{J\times L}\operatorname{tr}(M^{(jl)}Z_{jl}),$$
where the $M^{(jl)}$ do not involve slot blocks. Averaging over the slot blocks gives
$$|\hat\mu|\le\Pr[\forall(j,l)\in J\times L:\ M^{(jl)}\in kI]\le\Pr[\forall j\in J:\ M^{(j\tau(j))}\in kI].$$

Now fix $j$ and put $l=\tau(j)$, $Y=Z_{lj}$, $D=Z_{jj}$ and $E=Z_{ll}$. These are free blocks: $Y$ is off-diagonal, and $j,l\le\sigma-1$. By Lemma M2.2, $M^{(jl)}$ involves only blocks in row $l$ or column $j$. The blocks $Z_{l'j'}$, $Z_{j'j'}$, $Z_{l'l'}$ belonging to other indices $j'\in J$ with $l'=\tau(j')$, and the block $Z_{\sigma\sigma}$, lie in neither. So the events for distinct $j$ are conditionally independent given the remaining blocks.

The terms of $M^{(jl)}$ that contain $D$ are $YDQ+QYD+YQD$. Write
$$\mathcal N_{Y,Q}(D)=QYD+YQD+YDQ.$$
For fixed $Y$, $E$ and other blocks, the set of $D\in\mathfrak{sl}_\rho$ with $M^{(jl)}\in kI$ is contained in at most $q$ cosets of $\ker\mathcal N_{Y,Q}$. Hence its probability is at most $q^{2-\rho^2+\dim\ker\mathcal N_{Y,Q}}$.

Transposition gives $\mathcal N_{Y,Q}(D)^{\mathsf T}=\mathfrak M_{Y^{\mathsf T},Q^{\mathsf T}}(D^{\mathsf T})$. Since $Y^{\mathsf T}$ is uniform on $\mathfrak{sl}_\rho$, Lemma K1.1 gives
$$\mathbb E_Y\,q^{\dim\ker\mathcal N_{Y,Q}}=\mathcal K_\rho(Q^{\mathsf T})=\mathcal K_\rho(Q).$$
Multiply the $t$ factors. ∎

---

## M3. The exact support group

Put
$$\Lambda_0=\begin{cases}\{(cI,0):c\in k\}&p=2,\\ \{(0,cI):c\in k\}&p=3,\\ \{(0,0)\}&p\ge5,\end{cases}\qquad H_\rho:=\Lambda_0^\perp=\begin{cases}\{(X,Y):\operatorname{tr}X=0\}&p=2,\\ \{(X,Y):\operatorname{tr}Y=0\}&p=3,\\ M_\rho\times M_\rho&p\ge5.\end{cases}$$
By Remark P3.3(2), $\mu$ is supported on $H_\rho$.

---

## M4. The mixing theorem

**Theorem M4.1 (joint mixing).** There is an absolute constant $\rho_0$ with the following property. Let $q$ be any prime power, $\rho\ge\rho_0$ and $\sigma\ge3\rho/4$. Then
$$\operatorname{TV}\bigl(\mu,\ \mathrm{Unif}(H_\rho)\bigr)\le q^{-\rho^2/9}.$$
In particular the support of $\mu$ generates $H_\rho$.

*Proof.* By Lemma M0.1 it suffices to show that
$$S:=\sum_{(P,Q)\notin\Lambda_0}|\hat\mu(P,Q)|\le2q^{-\rho^2/9}.$$
Throughout we use $t\ge(\sigma-2)/2\ge3\rho/8-1$, and we let $\rho_0$ be large; all inequalities "for large $\rho$" below are absolute. Let $\varepsilon(Q):=\min(1,q^{2-\rho^2}\mathcal K_\rho(Q))$. We split the labels into five classes.

*(a) $Q$ trivial.* Then $(P,Q)\notin\Lambda_0$ forces either $P\notin kI$, or $P=cI$ with $c\ne0$ and $p\ne2$. By Theorem M1.2,
$$|\hat\mu|\le q^{-(2\rho-4)\sigma(\sigma-1)/2}\le q^{-(2\rho-4)\rho^2/4},$$
using $\sigma(\sigma-1)/2\ge\rho^2/4$ for $\rho\ge12$. There are at most $q^{\rho^2+1}$ such labels. Their total contribution is $q^{-\Omega(\rho^3)}$.

For nontrivial $Q$, let $r=r(Q)$, attained at $\lambda^*$. By Theorem M2.3,
$$\sum_P|\hat\mu(P,Q)|\le q^{\rho^2}\varepsilon(Q)^t.$$

*(b) $r\ge\rho/16$.* Here $c_{t-\lambda}(Q)=\rho-\operatorname{rank}(Q-\lambda I)\le15\rho/16$, while primes of degree at least $2$ have $c_\pi\le\rho/2$. So $\mu(Q)\le15\rho/16$. Theorem K5.2 gives
$$\varepsilon(Q)\le\varphi(q)^{-1}(\rho+1)\,q^{3-63\rho^2/1024}\le q^{-\rho^2/17}$$
for large $\rho$. With at most $q^{\rho^2}$ choices of $Q$, the class contributes at most $q^{2\rho^2-\rho^2t/17}=q^{-\Omega(\rho^3)}$.

When $r<\rho/16$, the minimiser $\lambda^*$ is unique. Indeed, two eigenvalues with eigenspaces of dimension greater than $\rho/2$ cannot coexist.

*(c) $r<\rho/16$ and $3\lambda^*\ne0$.* This class includes the nonzero scalars when $p\ne3$. Theorem K5.5 gives $\mathcal K_\rho(Q)\le7\rho\,q^{3\rho^2/16+\rho^2/4}$. Hence $\varepsilon(Q)\le7\rho\,q^{2-9\rho^2/16}\le q^{-\rho^2/2}$, and the class contributes $q^{-\Omega(\rho^3)}$.

*(d) $r=1$ and $3\lambda^*=0$.* Theorem K5.3 gives $\varepsilon(Q)\le5q^{7-3\rho}\le q^{10-3\rho}$. There are at most $q^{2\rho+1}$ such $Q$. The class contributes at most
$$q^{\rho^2+2\rho+1+(10-3\rho)(3\rho/8-1)}=q^{-\rho^2/8+35\rho/4-9}.$$

*(e) $2\le r<\rho/16$ and $3\lambda^*=0$.* Then $Q-\lambda^*I$ has rank $r$. By Theorem K5.4 and $5r^2<5r\rho/16$,
$$\varepsilon(Q)\le25\rho^2q^{3-27r\rho/16}\le q^{-3r\rho/2}$$
for large $\rho$. The number of such $Q$ with a given $r$ is at most $4q^{1+2r\rho}$. So this $r$ contributes at most
$$4q^{\rho^2+1+2r\rho-(3r\rho/2)(3\rho/8-1)}\le4q^{\rho^2-9r\rho^2/16+7r\rho/2+1}.$$
Summing over $r\ge2$ gives at most $8q^{-\rho^2/8+7\rho+1}$.

Adding the five classes gives $S\le q^{-\rho^2/8+10\rho}\le2q^{-\rho^2/9}$ for large $\rho$.

Finally, if the support of $\mu$ lay in a proper subgroup of $H_\rho$, then its total variation distance from $\mathrm{Unif}(H_\rho)$ would be at least $1/2$. ∎

---

## M5. Consequences for the anchors

**Proposition M5.1 (commuting pairs; Feit–Fine).** Let $P(\rho)$ be the number of commuting pairs in $M_\rho(\mathbb F_q)$. Then
$$P(\rho)\le\gamma(q)\,q^{\rho^2+\rho},\qquad\gamma(q):=\prod_{k\ge1}(1-q^{-k})^{-(k+1)}<\infty.$$

*Proof.* By the theorem of Feit and Fine,
$$\sum_{m\ge0}\frac{P(m)\,x^m}{|\mathrm{GL}_m(q)|}=\prod_{i\ge1}\prod_{j\ge0}\bigl(1-q^{1-j}x^i\bigr)^{-1}.$$
Put $x=y/q$. The right side becomes $(1-y)^{-1}G(y)$, where
$$G(y)=\prod_{(i,j)\ne(1,0)}\bigl(1-q^{1-i-j}y^i\bigr)^{-1}$$
has nonnegative coefficients. Grouping the factors by $m=i+j\ge2$ (there are $m$ pairs for each $m$) gives
$$G(1)=\prod_{m\ge2}(1-q^{1-m})^{-m}=\gamma(q).$$
The coefficient of $y^\rho$ in $(1-y)^{-1}G(y)$ is a partial sum of the coefficients of $G$, so it is at most $G(1)$. Hence $P(\rho)\,q^{-\rho}/|\mathrm{GL}_\rho(q)|\le\gamma(q)$. ∎

**Proposition M5.2.** Let $(X,Y)$ be uniform on a subgroup $H\le M_\rho^2$ of index at most $q$, and let $\rho\ge2$. Then:
1. $\Pr[\dim C(X,Y)\ge2]\le\gamma(q)\,q^{2-\rho}$, where $C(X,Y)$ is the common centraliser;
2. $\Pr[\operatorname{im}X+\operatorname{im}Y\ne k^\rho]\le q^{1-\rho}$;
3. $\Pr[\ker X\cap\ker Y\ne0]\le q^{1-\rho}$.

*Proof.* The index bound gives $\Pr_H\le q\cdot\Pr_{M_\rho^2}$ for every event.

(1) We have $\mathbb E\,q^{\dim C(X,Y)}=\sum_W\Pr[X,Y\in C(W)]$. The $q$ scalar matrices $W$ contribute $q$. A nonscalar $W$ contributes at most $q\cdot q^{-2(\rho^2-\dim C(W))}$, and $\rho^2-\dim C(W)\ge2\rho-2$ by Lemma M1.1. Hence the nonscalar $W$ contribute at most
$$q^{3-2\rho}\sum_Wq^{\dim C(W)-\rho^2}=q^{3-2\rho}P(\rho)\,q^{-\rho^2}\le\gamma(q)\,q^{3-\rho}.$$
Since $q^{\dim C}\ge q+(q^2-q)\mathbf 1[\dim C\ge2]$, the claim follows.

(2) The event means that some nonzero row vector $w$ has $wX=wY=0$. Each $w$ has probability at most $q\cdot q^{-2\rho}$, and there are fewer than $q^\rho$ vectors $w$.

(3) Dual to (2). ∎

**Definition M5.3.** A pair $(X,Y)\in M_\rho^2$ is **rigid** if $C(X,Y)=kI$, $\operatorname{im}X+\operatorname{im}Y=k^\rho$ and $\ker X\cap\ker Y=0$.

Every pair generating $M_\rho$ as a unital algebra is rigid. Indeed, the common centraliser of a generating set is the centre, which is $kI$. Moreover, the non-unital algebra generated by $X$ and $Y$ is a nonzero two-sided ideal of $M_\rho$, hence contains $I$; so $I$ is a combination of words of length at least one in $X,Y$, and the image and kernel conditions follow.

**Corollary M5.4.** Assume $\rho\ge\rho_0$ and $\sigma\ge3\rho/4$. Then
$$\Pr[(E^{(2)},E^{(3)})\text{ is not rigid}]\le q^{-\rho^2/9}+\gamma(q)\,q^{2-\rho}+2q^{1-\rho}.$$
By the symmetry exchanging the two tensor factors, the same bound holds for $(\tilde E^{(2)},\tilde E^{(3)})$ when $\sigma\ge\rho_0$ and $\rho\ge3\sigma/4$, with $\rho$ replaced by $\sigma$.

*Proof.* Total variation transfers events. Apply Theorem M4.1 and Proposition M5.2 with $H=H_\rho$, whose index is at most $q$. ∎

## References

- W. Feit and N. J. Fine, *Pairs of commuting matrices over a finite field*, Duke Math. J. 27 (1960), 91–94.
