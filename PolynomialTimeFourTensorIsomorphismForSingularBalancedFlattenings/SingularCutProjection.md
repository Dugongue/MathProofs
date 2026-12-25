# The singular-cut projection and its exact law

Results here are labelled P1.1, P1.2, and so on.

## Setting

Let $k=\mathbb F_q$ have characteristic $p$, and let $V_1,\dots,V_4$ be copies of $k^n$. Put
$$\mathcal V=V_1\otimes V_2\otimes V_3\otimes V_4\quad\text{and}\quad G=\prod_i\mathrm{GL}(V_i).$$
The group $G$ acts on $\mathcal V$ by
$$(g\cdot T)_{abcd}=\sum g_1[a,\alpha]\,g_2[b,\beta]\,g_3[c,\gamma]\,g_4[d,\delta]\,T_{\alpha\beta\gamma\delta}.$$
Let $N=n^2$.

The **balanced flattening** $F_T\in M_N(k)$ has rows indexed by $(a,b)$, columns indexed by $(c,d)$, and entries $T_{abcd}$. It satisfies
$$F_{g\cdot T}=(g_1\otimes g_2)\,F_T\,(g_3\otimes g_4)^{\mathsf T}.$$
Put $c(T)=N-\operatorname{rank}F_T$. Since $T\mapsto F_T$ is a linear bijection, $F_T$ is uniform when $T$ is uniform. So $\Pr[c(T)=0]=c_N(q)$, where $c_m(q):=\prod_{i=1}^m(1-q^{-i})$.

A **kernel pair** of $T$ is a pair $(\ell,r)$ of nonzero vectors with $F_T^{\mathsf T}\ell=0$ and $F_Tr=0$. We read $\ell$ as an $n\times n$ matrix $L$ and $r$ as an $n\times n$ matrix $R$. The two conditions say that for all indices
$$\sum_{a,b}L_{ab}T_{abcd}=0\qquad\text{and}\qquad\sum_{c,d}R_{cd}T_{abcd}=0.\tag{0.1}$$
Put $\rho=\operatorname{rank}L$ and $\sigma=\operatorname{rank}R$; we call $(\rho,\sigma)$ the **profile** of the pair. The radicals are
$$A_1=\ker L^{\mathsf T},\quad A_2=\ker L,\quad A_3=\ker R^{\mathsf T},\quad A_4=\ker R,$$
and we put $U_i=V_i/A_i$. Thus $\dim U_1=\dim U_2=\rho$ and $\dim U_3=\dim U_4=\sigma$.

---

## P1. The projection

**Factorisations.** A *factorisation* of $L$ is a pair $Q_1,Q_2\in k^{\rho\times n}$, both of rank $\rho$, with $Q_1^{\mathsf T}Q_2=L$. Similarly, $Q_3,Q_4\in k^{\sigma\times n}$ of rank $\sigma$ with $Q_3^{\mathsf T}Q_4=R$. Then $\ker Q_i=A_i$, so $Q_i$ is a coordinate form of the quotient map $V_i\to U_i$.

**Lemma P1.1 (gauge).** Any two factorisations of $L$ are related by $(Q_1',Q_2')=(uQ_1,\,u^{-\mathsf T}Q_2)$ for a unique $u\in\mathrm{GL}_\rho(k)$.

*Proof.* Since $Q_1^{\mathsf T}$ has full column rank, the row space of $L$ equals that of $Q_2$, and also that of $Q_2'$. So $Q_2'=wQ_2$ for some invertible $w$. Likewise $Q_1'=uQ_1$. Then $Q_1^{\mathsf T}(u^{\mathsf T}w)Q_2=Q_1^{\mathsf T}Q_2$, and cancelling the full-rank factors gives $u^{\mathsf T}w=I$. ∎

**Definition P1.2.** Fix factorisations. The **singular-cut projection** is the matrix
$$Z=Z(T;\ell,r)\in M_{\rho\sigma}(k)=\mathrm{End}(k^\rho\otimes k^\sigma).$$
Its rows are indexed by $(u_1,u_3)$, its columns by $(u_2,u_4)$, and its entries are
$$Z_{(u_1u_3),(u_2u_4)}=\sum_{a,b,c,d}T_{abcd}\,Q_1[u_1,a]\,Q_2[u_2,b]\,Q_3[u_3,c]\,Q_4[u_4,d].\tag{1.1}$$
In words: push $T$ down to the radical quotients in all four modes, and read the result as an endomorphism using the perfect pairings that $L$ and $R$ induce on those quotients. No invertibility of $L$ or $R$ is needed.

Changing the factorisations by gauges $u\in\mathrm{GL}_\rho$ and $v\in\mathrm{GL}_\sigma$ replaces $Z$ by $(u\otimes v)Z(u\otimes v)^{-1}$. This follows from (1.1) and Lemma P1.1.

**Proposition P1.3 (equivariance).** Let $T'=g\cdot T$, and let $\lambda_L,\lambda_R\in k^\times$. Put
$$\ell'=\lambda_L(g_1\otimes g_2)^{-\mathsf T}\ell,\qquad r'=\lambda_R(g_3\otimes g_4)^{-\mathsf T}r.$$
Then $(\ell',r')$ is a kernel pair of $T'$ with the same profile, and $L'=\lambda_Lg_1^{-\mathsf T}Lg_2^{-1}$. Moreover, for *every* choice of factorisations for $(\ell',r')$ there are $u\in\mathrm{GL}_\rho$ and $v\in\mathrm{GL}_\sigma$ with
$$Q_1'=\lambda_L\,uQ_1g_1^{-1},\quad Q_2'=u^{-\mathsf T}Q_2g_2^{-1},\quad Q_3'=\lambda_R\,vQ_3g_3^{-1},\quad Q_4'=v^{-\mathsf T}Q_4g_4^{-1},\tag{1.2}$$
and then
$$Z(T';\ell',r')=\lambda\,(u\otimes v)\,Z(T;\ell,r)\,(u\otimes v)^{-1},\qquad\lambda=\lambda_L\lambda_R.$$
Every kernel pair of $T'$ arises in this way from a kernel pair of $T$.

*Proof.* The flattening identity gives
$$\ker F_{T'}^{\mathsf T}=(g_1\otimes g_2)^{-\mathsf T}\ker F_T^{\mathsf T}\quad\text{and}\quad\ker F_{T'}=(g_3\otimes g_4)^{-\mathsf T}\ker F_T.$$
This proves the first and last claims. Reshaping $\ell'$ gives the formula for $L'$, and the ranks are unchanged.

The matrices in (1.2) with $u=v=1$ factorise $L'$ and $R'$. By Lemma P1.1 every factorisation is of the form (1.2). Substituting $T'_{a'b'c'd'}=\sum g_1[a',a]\cdots T_{abcd}$ into (1.1), each $Q_i'g_i$ appears, and we obtain the displayed formula for $Z(T';\ell',r')$. ∎

**Proposition P1.4.** Write $\operatorname{Tr}_1$ for the partial trace over the first tensor factor $k^\rho$, and $\operatorname{Tr}_3$ for the partial trace over the second factor $k^\sigma$. Then $\operatorname{Tr}_1Z=0$ and $\operatorname{Tr}_3Z=0$.

*Proof.* We have $\sum_uQ_1[u,a]\,Q_2[u,b]=(Q_1^{\mathsf T}Q_2)_{ab}=L_{ab}$. So
$$(\operatorname{Tr}_1Z)_{u_3,u_4}=\sum_{c,d}\Bigl(\sum_{a,b}L_{ab}T_{abcd}\Bigr)Q_3[u_3,c]\,Q_4[u_4,d]=0$$
by (0.1). The other partial trace is handled in the same way. ∎

---

## P2. The exact conditional law

Put
$$\mathfrak z(\rho,\sigma):=\{Z\in\mathrm{End}(k^\rho\otimes k^\sigma):\operatorname{Tr}_1Z=0,\ \operatorname{Tr}_3Z=0\}.$$

**Lemma P2.1.** $\mathfrak z(\rho,\sigma)=\mathfrak{sl}_\rho\otimes\mathfrak{sl}_\sigma$, so $\dim\mathfrak z(\rho,\sigma)=(\rho^2-1)(\sigma^2-1)$.

Equivalently, write $Z=\sum_{k,l\in[\sigma]}Z_{kl}\otimes E_{kl}$ with blocks $Z_{kl}\in M_\rho$. Then $Z\in\mathfrak z(\rho,\sigma)$ if and only if
$$\operatorname{tr}Z_{kl}=0\ \ \text{for all }k,l,\qquad\text{and}\qquad\sum_kZ_{kk}=0.\tag{2.1}$$

*Proof.* The block description is immediate, since $\operatorname{Tr}_1Z=\sum\operatorname{tr}(Z_{kl})E_{kl}$ and $\operatorname{Tr}_3Z=\sum_kZ_{kk}$. Clearly $\mathfrak{sl}_\rho\otimes\mathfrak{sl}_\sigma\subseteq\mathfrak z$.

Consider the map $Z\mapsto(\operatorname{Tr}_3Z,\operatorname{Tr}_1Z)$. Its image lies in $\{(\mu,\nu):\operatorname{tr}\mu=\operatorname{tr}\nu\}$. It contains:
- $(A,0)$ for every $A\in\mathfrak{sl}_\rho$: take $Z=A\otimes E_{11}$;
- $(0,B)$ for every $B\in\mathfrak{sl}_\sigma$, by symmetry;
- $(E_{11},E_{11})$: take $Z=E_{11}\otimes E_{11}$.

So the image is that whole space, of dimension $\rho^2+\sigma^2-1$. Hence $\dim\mathfrak z=\rho^2\sigma^2-\rho^2-\sigma^2+1=(\rho^2-1)(\sigma^2-1)$, and the inclusion is an equality. ∎

By (2.1), the off-diagonal blocks and $Z_{11},\dots,Z_{\sigma-1,\sigma-1}$ form a free coordinate system on $\mathfrak z(\rho,\sigma)$: each ranges over $\mathfrak{sl}_\rho$, and $Z_{\sigma\sigma}=-\sum_{k<\sigma}Z_{kk}$. Hence under the uniform law on $\mathfrak z(\rho,\sigma)$ these $\sigma^2-1$ blocks are independent and uniform on $\mathfrak{sl}_\rho$.

For nonzero $\ell,r$ put $\mathcal K_{\ell,r}=\{T:F_T^{\mathsf T}\ell=0,\ F_Tr=0\}$.

**Lemma P2.2.** $\mathcal K_{\ell,r}$ is a subspace of codimension $2N-1$.

*Proof.* The two families of linear forms in (0.1) span $\ell\otimes(V_3\otimes V_4)^*$ and $(V_1\otimes V_2)^*\otimes r$. Each has dimension $N$, and their intersection is the line spanned by $\ell\otimes r$. ∎

**Theorem P2.3 (exact conditional law).** Fix nonzero $\ell,r$ of profile $(\rho,\sigma)$, and fix factorisations. Then $T\mapsto Z(T;\ell,r)$ maps $\mathcal K_{\ell,r}$ linearly onto $\mathfrak z(\rho,\sigma)$. Hence, if $T$ is uniform on $\mathcal K_{\ell,r}$, then $Z$ is uniform on $\mathfrak z(\rho,\sigma)$.

*Proof.* By Proposition P1.3 and the gauge rule, we may change bases in each $V_i$ and the factorisations. So we may assume
$$L=\begin{pmatrix}I_\rho&0\\0&0\end{pmatrix},\quad R=\begin{pmatrix}I_\sigma&0\\0&0\end{pmatrix},\quad Q_1=Q_2=(I_\rho\mid0),\quad Q_3=Q_4=(I_\sigma\mid0).$$
Then $Z$ is the restriction of the array $T$ to $B=[\rho]^2\times[\sigma]^2$.

The first family in (0.1) consists of the constraints $\sum_{a\le\rho}T_{aacd}=0$, one for each $(c,d)$. Each such constraint involves only coordinates in $B$ (when $c,d\le\sigma$) or only coordinates outside $B$. The same holds for the second family, $\sum_{c\le\sigma}T_{abcc}=0$, one for each $(a,b)$. Hence $\mathcal K_{\ell,r}=\mathcal K_B\oplus\mathcal K_{B^c}$.

The constraints supported in $B$ say exactly $\operatorname{Tr}_1Z=0$ and $\operatorname{Tr}_3Z=0$. So $T\mapsto T|_B$ maps $\mathcal K_{\ell,r}$ onto $\mathfrak z(\rho,\sigma)$, and all its fibres have equal size. ∎

**Lemma P2.4 (transfer).** Let $\mathcal B(T;\ell,r)$ be a property that depends on $(\ell,r)$ only through the lines $k\ell$ and $kr$. Then
$$\Pr_T\bigl[c(T)\ge1\ \text{and every kernel line pair of }T\text{ has }\mathcal B\bigr]\le\sum_{(\ell,r)}q^{-(2N-1)}\Pr\bigl[\mathcal B\mid T\in\mathcal K_{\ell,r}\bigr],$$
where the sum runs over pairs of lines. In particular the right side is at most $\frac{q}{(q-1)^2}\max_{(\ell,r)}\Pr[\mathcal B\mid\mathcal K_{\ell,r}]$.

*Proof.* On $\{c\ge1\}$ there is at least one kernel line pair, so the indicator of the event is at most the number of kernel line pairs having $\mathcal B$. Take expectations and use Lemma P2.2. The number of pairs of lines is at most $q^{2N}/(q-1)^2$. ∎

**Lemma P2.5 (corank tails).** For $M$ uniform in $M_m(k)$ and $a\ge1$,
$$\Pr[\operatorname{cork}M=a]=q^{-a^2}\frac{c_m(q)^2}{c_a(q)^2\,c_{m-a}(q)}\le\varphi(q)^{-1}q^{-a^2},\qquad\Pr[\operatorname{cork}M\ge a]<7\,q^{-a^2}.$$

*Proof.* The identity is the rank count (0.1) of [the cubic-anchor kernel](CubicAnchorKernel.md), rewritten. Bound $c_m\le c_a$ and $c_{m-a}\ge\varphi(q)$. Then sum, using $j^2-a^2\ge j-a$ for $j\ge a$ and $2/\varphi(q)<7$. ∎

---

## P3. Anchors and lifts

The **anchors** are
$$E^{(t)}:=\operatorname{Tr}_3(Z^t)\in M_\rho\qquad\text{and}\qquad\tilde E^{(t)}:=\operatorname{Tr}_1(Z^t)\in M_\sigma.$$
In blocks,
$$E^{(t)}=\sum_{k_1,\dots,k_t}Z_{k_1k_2}Z_{k_2k_3}\cdots Z_{k_tk_1}.$$
Each anchor is a sum over closed walks of length $t$ on $[\sigma]$.

Leaving one mode unprojected gives four further matrices. All partial traces below are taken over the index of the factor named.
- $Z^{(1)}$: rows $(a,u_3)$ with $a\in[n]$, columns $(u_2,u_4)$, entries $\sum T\,Q_2Q_3Q_4$. Thus $(Q_1\otimes1)Z^{(1)}=Z$.
- $Z^{(2)}$: rows $(b,u_4)$, columns $(u_1,u_3)$, entries $\sum T\,Q_1Q_3Q_4$. Thus $(Q_2\otimes1)Z^{(2)}=Z^{\mathsf T}$.
- $Z^{(3)}$ and $Z^{(4)}$ are defined in the same way, leaving mode $3$, respectively mode $4$, unprojected.

The **lifts** are
$$\zeta_1^{(t)}=\operatorname{Tr}_{U_3}\bigl(Z^{(1)}Z^{t-1}\bigr)\in k^{n\times\rho},\qquad\zeta_2^{(t)}=\operatorname{Tr}_{U_4}\bigl(Z^{(2)}(Z^{\mathsf T})^{t-1}\bigr)\in k^{n\times\rho},$$
and $\zeta_3^{(t)},\zeta_4^{(t)}\in k^{n\times\sigma}$ are defined likewise, using $\operatorname{Tr}_{U_1}$ and $\operatorname{Tr}_{U_2}$.

**Lemma P3.1.** We have
$$Q_1\zeta_1^{(t)}=E^{(t)},\qquad Q_2\zeta_2^{(t)}=(E^{(t)})^{\mathsf T},\qquad Q_3\zeta_3^{(t)}=\tilde E^{(t)},\qquad Q_4\zeta_4^{(t)}=(\tilde E^{(t)})^{\mathsf T}.$$

*Proof.* Apply $Q_i$ to the unprojected mode, and use the fact that a partial trace commutes with transposition. ∎

**Proposition P3.2 (equivariance of anchors and lifts).** Work in the situation of Proposition P1.3. Then
$$E'^{(t)}=\lambda^tuE^{(t)}u^{-1},\qquad\tilde E'^{(t)}=\lambda^tv\tilde E^{(t)}v^{-1},$$
$$\zeta_1'^{(t)}=\lambda_R\lambda^{t-1}g_1\zeta_1^{(t)}u^{-1},\qquad\zeta_2'^{(t)}=\lambda^tg_2\zeta_2^{(t)}u^{\mathsf T},$$
and symmetrically
$$\zeta_3'^{(t)}=\lambda_L\lambda^{t-1}g_3\zeta_3^{(t)}v^{-1},\qquad\zeta_4'^{(t)}=\lambda^tg_4\zeta_4^{(t)}v^{\mathsf T}.$$

*Proof.* Substituting (1.2) into the definitions gives
$$Z'^{(1)}=\lambda_R(g_1\otimes v)\,Z^{(1)}\,(u\otimes v)^{-1},\qquad Z'^{(2)}=\lambda(g_2\otimes v^{-\mathsf T})\,Z^{(2)}\,(u\otimes v)^{\mathsf T},$$
$$Z'^{\mathsf T}=\lambda(u^{-\mathsf T}\otimes v^{-\mathsf T})\,Z^{\mathsf T}\,(u\otimes v)^{\mathsf T}.$$
Multiply these together. The partial trace over $U_3$ (respectively $U_4$) cancels $v$ (respectively $v^{-\mathsf T}$) by cyclicity. Modes $3$ and $4$ follow by the symmetry $(1,2,3,4)\leftrightarrow(3,4,1,2)$, which transposes $F_T$ and exchanges $\ell$ and $r$. ∎

**Remarks P3.3.**
1. $E^{(1)}=0$ and $\zeta_1^{(1)}=0$ identically. The first is Proposition P1.4. For the second, $\zeta^{(1)}_1$ contracts mode $3$ against mode $4$ through $\sum_uQ_3[u,c]\,Q_4[u,d]=R_{cd}$, and so it is a linear image of $F_Tr=0$. Hence linear data from a single kernel pair carry no information on the radicals; this is why the residual cosets in the algorithm are enumerated.
2. $\operatorname{tr}E^{(t)}=\operatorname{tr}(Z^t)$. In characteristic $p$ we have $\operatorname{tr}(M^p)=(\operatorname{tr}M)^p$ for every square matrix $M$ (compare eigenvalues over $\bar k$). Hence $\operatorname{tr}E^{(2)}=0$ when $p=2$, and $\operatorname{tr}E^{(3)}=0$ when $p=3$, because $\operatorname{tr}Z=0$.
3. If $\rho=2$, then $E^{(2)}$ is scalar for every $Z\in\mathfrak z(2,\sigma)$. For traceless $2\times2$ matrices $x,y$ one has $xy+yx=\operatorname{tr}(xy)\,I$ in every characteristic (expand in coordinates). Moreover $E^{(2)}=\sum_kZ_{kk}^2+\sum_{k<l}(Z_{kl}Z_{lk}+Z_{lk}Z_{kl})$.
