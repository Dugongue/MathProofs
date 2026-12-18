# Commuting matrices and modules: square-zero modules, few matrices, Quot schemes

> Informal written proofs for review; not independently audited, not formalised. Abbreviations: **CU** is the repository package [ConciseUniversality](../ConciseUniversality/); **2P** is the package [MinimalBorderRankOfConciseTensorsIsNPHard](../MinimalBorderRankOfConciseTensorsIsNPHard/) (its Theorem 3.2 is called **H4**); **HI** is the hardness input, the NP-hardness of minimal border rank on concise square-zero tensors proved in CU (Hardness.md) and independently in 2P. "The earlier package" is 2P. Both are unaudited, so every result stated modulo them inherits that status.

Throughout, $k$ is an algebraically closed field. Closures are Zariski closures. Over $\mathbb C$ they agree with Euclidean closures for the constructible sets used here. $C_r(M_d)$ is the variety of commuting $r$-tuples of $d\times d$ matrices. Its **principal component** is the closure of the tuples of simultaneously diagonalizable matrices. A tuple is **principal** if it lies there. A commuting $r$-tuple is the same thing as a module of dimension $d$ over $S=k[y_1,\dots,y_r]$. Rank one means rank exactly one, and "rank $\le1$" allows zero.

**Square-zero modules.** Fix vector spaces $V,W$ with $v=\dim V$, $w=\dim W$, and put $n=v+w$ and $M=V\oplus W$. For $R\in\mathrm{Hom}(V,W)$ let $\iota(R)\in\mathrm{End}(M)$ send $V$ to $W$ by $R$ and kill $W$. A tuple $\tau=(\tau_1,\dots,\tau_r)\in\mathrm{Hom}(V,W)^r$, also read as a tensor in $k^r\otimes\mathrm{Hom}(V,W)$, gives the commuting tuple $\iota(\tau)=(\iota(\tau_1),\dots,\iota(\tau_r))$ of size $n$, with all products zero. Call this the module $M(\tau)$. Every commuting tuple with all pairwise products zero, squares included, is conjugate to some $\iota(\tau)$: take $W$ to be the common kernel. Let $\kappa:\mathrm{End}(M)\to\mathrm{Hom}(V,W)$ be the lower-left block. Define

$$Q_r(v,w)=\Big\{\sum_{k=1}^{n}a_k\otimes R_k:\ a_k\in k^r,\ \operatorname{rank}R_k\le1,\ \sum_kR_k=0\Big\},\qquad P_r(v,w)=\overline{Q_r(v,w)} .$$

## 1. Verdict table

| # | Claim | Status | Rests on | New relative to ConciseUniversality and the earlier package MinimalBorderRankOfConciseTensorsIsNPHard |
|---|---|---|---|---|
| 1 | **Exact criterion for all formats.** $\iota(\tau)$ is principal iff $\tau\in P_r(v,w)$, for all $v,w,r$ | PROVED | §2, self-contained | partly: the second proof has the case $v+w=r+1$ (circuit closure); arbitrary formats and the zero-sum form are new |
| 2 | If $\underline{\mathrm R}(\tau)\le\max(v,w)$, then $\iota(\tau)$ is principal. If $\iota(\tau)$ is principal, then $\underline{\mathrm R}(\tau)\le v+w-1$ and $\dim\mathrm{span}(\tau_i)\le v+w-1$ | PROVED | claim 1 | yes (sufficiency); the necessity part is the second proof's Cor. 2.3 in general format |
| 3 | **Square-zero pairs:** every one is principal (characteristic-free proof) | PROVED | claim 1 | yes (consistent with Motzkin–Taussky) |
| 4 | **Square-zero triples:** every one is principal when $v=w$, $|v-w|=1$, or $\max(v,w)\ge2\min(v,w)$ | PROVED | claims 1, 3 | yes |
| 5 | Square-zero quadruples with $v=w=m\ge6$: the generic one is **not** principal. Square-zero $r$-tuples behave the same for each $r\ge4$ and $m$ large | PROVED | claim 1 and a dimension bound | yes (sharper than the Guralnick-type count, $m\ge7$) |
| 6 | **Algebra invariance and the bounded-count obstruction.** Membership depends only on the unital algebra the tuple generates, whatever the tuple length. A reduction to $r'$ matrices must output modules whose local image algebras have embedding dimension $\le r'$. For the hard instances this rules out keeping the module | PROVED | Jelisiejew–Šivic Lemma 4.21 (read), reproved | yes |
| 7 | **Trivial summands.** Principality is not inherited by direct summands, even zero ones. The $(2,2)$ square-zero quadruple is not principal, but its sum with a one-dimensional zero module is. Every square-zero module becomes principal after adding $\underline{\mathrm R}(\tau)-\max(v,w)$ zero summands | PROVED | claim 1 | yes |
| 8 | Peeling lemma: if a nonzero $\ell\in W^*$ has $\ell\circ\tau_i=u_i\varphi$, then $M(\tau)$ is a limit of $M(\tau\bmod L)\oplus k_{tu}$ | PROVED | direct | yes (side lemma) |
| 9 | **Quot schemes.** Deciding whether a point of $\mathrm{Quot}^d_r(\mathbb A^m)$, given by generators of the submodule, lies in the principal component is NP-hard, with $m$ and $r$ growing | PROVED-MODULO | the NP-hardness of principal membership for square-zero tuples (ConciseUniversality, Hardness.md "Consequences for commuting matrices"; second proof, Cor. 3.4; both unaudited repository packages) and Jelisiejew–Šivic Prop. 3.7 and Lemma 3.16 (statements read; their proofs not checked) | partly (routine transfer) |
| 10 | NP-hardness of principal membership for commuting triples or quadruples | OPEN | §5 | — |
| 11 | The square-zero triples with $2\le|w-v|<\min(v,w)$: all principal? | OPEN (conjectured yes; a parameter count supports it) | — | — |
| 12 | Nilpotent commuting variety: is principal-and-nilpotent equal to the closure of the tuples $(p_i(J))$, with $J$ regular nilpotent? | OPEN | — | — |

## 2. The exact criterion (claim 1)

**Lemma 2.1 (zero-sum dilation).** Let $R_k=\gamma_k\beta_k^{\mathsf T}$ for $k=1,\dots,n$, with $\gamma_k\in W$, $\beta_k\in V^*$ and $\sum_kR_k=0$. There are a one-parameter family of algebras $D(t)\subset\mathrm{End}(M)$, each conjugate to the diagonal algebra for $t\neq0$, and elements $Y_k(t)\in D(t)$ with $Y_k(t)\to\iota(R_k)$ as $t\to0$, all rational in $t$.

*Proof.* Let $B$ be the $v\times n$ matrix with columns $\beta_k$ and $\Gamma$ the $w\times n$ matrix with columns $\gamma_k$. Then $\Gamma B^{\mathsf T}=\sum_k\gamma_k\beta_k^{\mathsf T}=0$, so $\mathrm{row}(B)\perp\mathrm{row}(\Gamma)$ in $k^n$ for the standard bilinear form. Since $\dim\mathrm{row}(B)\le v$ and $\dim\mathrm{row}(\Gamma)^\perp\ge n-w=v$, choose $X$ with $\mathrm{row}(B)\subseteq X\subseteq\mathrm{row}(\Gamma)^\perp$ and $\dim X=v$. Put $Y=X^\perp$, so $\dim Y=w$ and $Y\supseteq\mathrm{row}(\Gamma)$.

Choose $H$ ($v\times n$) whose rows form a basis of $X$, and $G$ ($w\times n$) whose rows form a basis of $Y$. Put $B_s=B+sH$ and $\Gamma_s=\Gamma+sG$. Their rows stay in $X$ and $Y$ respectively, so $\Gamma_sB_s^{\mathsf T}=0$. The determinant of a $v\times v$ minor of $B_s$ is a polynomial in $s$ that is nonzero for large $s$. So $B_s$ has rank $v$ for all but finitely many $s$, and likewise $\Gamma_s$ has rank $w$. For such $s$, $\mathrm{row}(B_s)=X$ and $\ker\Gamma_s=\mathrm{row}(\Gamma_s)^\perp=X=\mathrm{col}(B_s^{\mathsf T})$.

By the elementary lemma in the second proof (Step 3: $\hat B^{\mathsf T}\hat X+\hat Q\hat\Gamma=I_n$ is solvable iff $\ker\hat\Gamma\subseteq\mathrm{col}(\hat B^{\mathsf T})$, a one-line argument), there are $x_k\in V$ and $q_k\in W^*$ with $\beta^{(s)}_i(x_j)+q_i(\gamma^{(s)}_j)=\delta_{ij}$. These depend rationally on $s$: solve by Cramer's rule. Put

$$w_k=(\sigma x_k,\gamma^{(s)}_k)\in M,\qquad z_k=(\beta^{(s)}_k,\sigma q_k)\in M^*.$$

Then $z_i(w_j)=\sigma\delta_{ij}$. So the $e_k=\sigma^{-1}w_kz_k^{\mathsf T}$ are orthogonal rank-one idempotents with sum $\mathrm{Id}$, and $D=\mathrm{span}(e_k)$ is conjugate to the diagonal algebra. In block form,

$$Y_k=\sigma e_k=\begin{pmatrix}\sigma x_k\beta^{(s)\mathsf T}_k&\sigma^2x_kq_k^{\mathsf T}\\ \gamma^{(s)}_k\beta^{(s)\mathsf T}_k&\sigma\gamma^{(s)}_kq_k^{\mathsf T}\end{pmatrix}.$$

Set $s=t$ and $\sigma=t^N$, with $N$ larger than the pole orders of $x_k(t)$ and $q_k(t)$ at $t=0$. Then $Y_k(t)\to\iota(\gamma_k\beta_k^{\mathsf T})=\iota(R_k)$. $\square$

**Theorem 2.2.** $\iota(\tau)$ is principal iff $\tau\in P_r(v,w)$.

*Proof.* ($\Leftarrow$) Suppose $\tau\in Q_r$, so that $\tau_i=\sum_ka_{ik}R_k$ with the $R_k$ as in Lemma 2.1. The tuple $\big(\sum_ka_{ik}Y_k(t)\big)_i$ lies in $D(t)$, so it is commuting and simultaneously diagonalizable, and it tends to $\iota(\tau)$. The map $\tau\mapsto\iota(\tau)$ is linear and the principal component is closed. So the conclusion passes to $P_r$.

($\Rightarrow$) The linear map $\Phi:(X_i)_i\mapsto(\kappa(X_i))_i$ sends a simultaneously diagonalizable tuple into $Q_r$. Indeed, the tuple lies in the algebra $D$ of all operators diagonal in a common eigenbasis. That algebra is spanned by rank-one idempotents $e_k$ with $\sum_ke_k=\mathrm{Id}$. So $X_i=\sum_k\lambda_{ik}e_k$ and $\kappa(X_i)=\sum_k\lambda_{ik}\kappa(e_k)$, with $\operatorname{rank}\kappa(e_k)\le1$ and $\sum_k\kappa(e_k)=\kappa(\mathrm{Id})=0$. By continuity $\Phi$ maps the principal component into $P_r$, and $\Phi(\iota(\tau))=\tau$. $\square$

When $v+w=r+1$ and $\dim\mathrm{span}(\tau_i)=r$, a zero-sum family of $r+1$ rank-$\le1$ matrices spans at most $r$ dimensions. So the condition becomes "$\mathrm{span}(\tau_i)$ is a limit of circuit spans", which is the second proof's Theorem 2.2. The padding there adds zero summands, and §4.3 shows this matters.

**Corollary 2.3 (claim 2).** (i) Suppose $\underline{\mathrm R}(\tau)\le\max(v,w)$. Take $\tau'=\sum_{k=1}^{\rho}a_k\otimes R_k$ with $\rho\le\max(v,w)$ and rank-one $R_k$. The matrix $-\sum_kR_k$ has rank at most $\min(v,w)$, so it is a sum of at most $\min(v,w)$ rank-one matrices $R'_j$. Appending these with zero coefficient vectors gives at most $v+w$ terms of zero sum. Hence $\tau'\in Q_r$, and $\tau\in P_r$ by closure. (ii) Every element of $Q_r$ has rank at most $n$. Its slices lie in a span of $n$ matrices with a nontrivial relation, so that span has dimension at most $n-1$, and the rank is in fact at most $n-1$. Pass to the limit for border rank. A Grassmannian limit of spaces of dimension at most $n-1$ has dimension at most $n-1$. $\square$

## 3. Bounded number of matrices

### 3.1 Algebra invariance and the obstruction (claim 6)

**Lemma 3.1.** Let $X$ be a commuting $r$-tuple and $X'$ a commuting $r'$-tuple of the same size, generating the same unital subalgebra $A\subseteq M_d$. Then $X$ is principal iff $X'$ is.

*Proof.* Write $X'=f(X)$ with $f:\mathbb A^r\to\mathbb A^{r'}$ polynomial. Applying $f$ entrywise to tuples is a morphism $C_r(M_d)\to C_{r'}(M_d)$. It sends simultaneously diagonalizable tuples to simultaneously diagonalizable ones, so by continuity it sends the principal component into the principal component. Use the symmetric statement too. $\square$

(Jelisiejew–Šivic state the case $r=r'$ for all components, as Lemma 4.21 and Corollary 4.22; statements read.)

**Consequence.** Principality is a property of the faithful $A$-module $k^d$. If $A$ is generated by $r'$ elements, then each local factor $A_{\mathfrak m}$ of $A=\prod A_{\mathfrak m}$ has $\dim\mathfrak m/\mathfrak m^2\le r'$. The hard instances of both packages are local with $\mathfrak m^2=0$ and $\dim\mathfrak m=r$. So no reduction to $r'<r$ matrices can keep the module. It must output a different module whose local algebras have embedding dimension $\le r'$.

For $r'=3$ the natural targets are the square-zero modules of §3.2. Claim 4 shows they carry no hardness when $v=w$, when $|v-w|=1$, and when $\max(v,w)\ge2\min(v,w)$. Any hardness proof for triples must therefore use Loewy length at least three, or the unresolved range $2\le|w-v|<\min(v,w)$.

Small sizes are excluded anyway. As read in the introduction of Jelisiejew–Šivic: $C_3(M_d)$ is irreducible for $d\le10$ in characteristic zero (Šivic), and reducible for $d\ge29$ (Holbrook–Omladič). Neither source paper was read.

### 3.2 Square-zero pairs and triples (claims 3, 4)

**Lemma 3.2.** Let $\tau_1$ be any slice. Suppose there are commuting pairs $(Y_2,Y_3)$ in $\mathrm{End}(W)$ and $(X_2,X_3)$ in $\mathrm{End}(V)$ with

$$\tau_i=Y_i\tau_1+\tau_1X_i\qquad(i=2,3).$$

Suppose also that each pair is a limit of simultaneously diagonalizable commuting pairs (by Motzkin–Taussky this holds for every commuting pair in characteristic zero; we use it only in cases where we prove it directly). Then $\iota(\tau_1,\tau_2,\tau_3)$ is principal.

*Proof.* Take diagonalizable commuting pairs $Y(t)\to Y$ and $X(t)\to X$. Let $(p_j)$ be a common eigenbasis of $Y(t)$ on $W$ and $(f_k)$ one of $X(t)$ on $V$, with dual bases $(p_j^*)$ and $(f_k^*)$. The $w+v=n$ matrices

$$Q_j=p_j\otimes(p_j^*\circ\tau_1),\qquad R_k=-(\tau_1f_k)\otimes f_k^*$$

have rank at most one. Their sum is $\tau_1-\tau_1=0$. Their span contains $D_P\tau_1+\tau_1D_F$, where $D_P$ and $D_F$ are the algebras diagonal in those bases. That span contains $\tau_1$ and $\tau_i(t):=Y_i(t)\tau_1+\tau_1X_i(t)$. So $(\tau_1,\tau_2(t),\tau_3(t))\in Q_3$, and it tends to $\tau$. Apply Theorem 2.2. $\square$

**Pairs (claim 3).** Suppose $v\le w$ and $\sigma=(\sigma_2,\sigma_3)$ is generic, with $\sigma_2$ injective. Split $W=\sigma_2(V)\oplus W_3$. Take $Y=\begin{pmatrix}E&0\\F&Z\end{pmatrix}$, where $(E,F)$ expresses $\sigma_3\sigma_2^{-1}$ and $Z$ is diagonal with distinct entries avoiding the eigenvalues of $E$. Generically $E$ has distinct eigenvalues, so $Y$ is diagonalizable and $Y\sigma_2=\sigma_3$.

The family $Q_j=p_j\otimes(p_j^*\sigma_2)$ over an eigenbasis of $Y$, together with $-(\sigma_2f_k)\otimes f_k^*$ over any basis of $V$, has $n$ terms and zero sum, and its span contains $\sigma_2$ and $\sigma_3$. So generic pairs lie in $Q_2$, and $P_2(v,w)$ is everything. For $v>w$, transpose: transposition preserves simultaneous diagonalizability and exchanges the roles of $V$ and $W$. $\square$

**Theorem 3.3 (claim 4).** $P_3(v,w)=k^3\otimes\mathrm{Hom}(V,W)$, so every square-zero triple is principal, in each of the following cases: (a) $v=w$; (b) $w=v+1$ or $v=w+1$; (c) $w\ge2v$ or $v\ge2w$.

*Proof.* Each case reduces by transposition to $v\le w$. It suffices to treat a dense set of $\tau$, since $P_3$ is closed.

(a) Assume $\tau_1$ is invertible. Take $Y=(0,\tau_3\tau_1^{-1})$ and $X=(\tau_1^{-1}\tau_2,0)$. A pair $(X_2,0)$ is a limit of diagonalizable pairs, because every matrix is a limit of diagonalizable ones. Apply Lemma 3.2.

(b) Let $w=v+1$ and write $W=\tau_1(V)\oplus L$ with $\tau_1=\begin{pmatrix}I\\0\end{pmatrix}$, $\tau_i=\begin{pmatrix}A_i\\c_i\end{pmatrix}$ and $c_i$ row vectors. Generically $A_3$ has distinct nonzero eigenvalues and $c_3$ is cyclic: the vectors $c_3,c_3A_3,\dots,c_3A_3^{v-1}$ form a basis. For example, $A_3$ diagonal with distinct nonzero entries and $c_3=(1,\dots,1)$, by Vandermonde. Then $p\mapsto c_3p(A_3)$ is a bijection from polynomials of degree $<v$ to row vectors, so some $p$ has $c_3p(A_3)=c_2A_3$. Put

$$Y_3=\begin{pmatrix}A_3&0\\c_3&0\end{pmatrix},\qquad Y_2=\begin{pmatrix}p(A_3)&0\\c_2&0\end{pmatrix},\qquad X_3=0,\qquad X_2=A_2-p(A_3).$$

Then $Y_2Y_3=\begin{pmatrix}p(A_3)A_3&0\\c_2A_3&0\end{pmatrix}=Y_3Y_2$. $Y_3$ has distinct eigenvalues, so it is diagonalizable, and $Y_2$, which commutes with it, is diagonal in the same basis. Also $Y_i\tau_1+\tau_1X_i=\tau_i$. Apply Lemma 3.2.

(c) Let $w\ge2v$. Generically $\tau_1$ is injective and $\tau_1(V)\cap\tau_3(V)=0$. Choose a complement $W_2\supseteq\tau_3(V)$ of $W_1=\tau_1(V)$, with projections $\pi_1,\pi_2$. Put $A_2=\tau_1^{-1}\pi_1\tau_2$ and $C_i=\pi_2\tau_i$, so $\pi_1\tau_3=0$. On $W=W_1\oplus W_2$ the pair $\hat Y_i=C_i\tau_1^{-1}\pi_1$ is a square-zero pair of format $(v,w-v)$. By claim 3 it is a limit of diagonalizable commuting pairs. With $X=(A_2,0)$ we get $\hat Y_2\tau_1+\tau_1A_2=\tau_2$ and $\hat Y_3\tau_1=\tau_3$. Apply Lemma 3.2. $\square$

*Remaining range.* $v<w<2v$ with $w-v\ge2$. Lemma 3.2 then needs commuting pairs with $\tau_i=Y_i\tau_1+\tau_1X_i$. The unknowns number $v^2+v+w^2+w$, against $2vw$ equations, so the count always allows a solution, but the system is nonlinear and I did not solve it. The dimension bound of §3.3 also gives no obstruction when $r=3$. By Šivic's irreducibility as cited ($d\le10$), the first sizes not covered by anything are $(v,w)=(4,7)$ and $(7,4)$, with $d=11$ (Jelisiejew–Šivic mention unpublished irreducibility at $d=11$), and then $(5,7)$ with $d=12$.

### 3.3 Quadruples are not trivial (claim 5)

Let $Z=\{(R_k)_{k\le n}:\operatorname{rank}R_k\le1,\ \sum R_k=0\}$. It is the image of $\mathcal V=\{(\Gamma,B)\in k^{w\times n}\times k^{v\times n}:\Gamma B^{\mathsf T}=0\}$.

Stratify $\mathcal V$ by $(\rho_B,\rho_\Gamma)=(\operatorname{rank}B,\operatorname{rank}\Gamma)$. A stratum has dimension

$$\rho_B(n-\rho_B)+v\rho_B+\rho_\Gamma(n-\rho_B-\rho_\Gamma)+w\rho_\Gamma .$$

This is nondecreasing in each rank on $\rho_B\le v$, $\rho_\Gamma\le w$, so its maximum is $v^2+w^2+vw$. Every fibre of $\mathcal V\to Z$ has dimension at least $n$: column scalings, or larger fibres where some $R_k=0$. So $\dim Z\le v^2+w^2+vw-n$.

The map $(a,R)\mapsto\sum a_k\otimes R_k$ is constant on the orbits $\big((a_k+c)/\lambda,\ \lambda R\big)$, which have dimension $r+1$ wherever $R\ne0$. Hence

$$\dim P_r(v,w)\le v^2+w^2+vw+(r-1)(v+w)-r-1 .$$

For $r=4$ and $v=w=m$ this is $3m^2+6m-5<4m^2$ once $m\ge6$. So the generic square-zero quadruple with $v=w\ge6$ is not principal. For $r=3$ the bound is $3m^2+4m-4\ge3m^2$, consistent with Theorem 3.3. The same inequality settles every fixed $r\ge4$ when $m$ is large.

## 4. Further structure

### 4.1 Peeling (claim 8)

Let $\ell\in W^*$ be nonzero with $\ell\circ\tau_i=u_i\varphi$ for all $i$, where $u\in k^r\setminus0$ and $\varphi\in V^*$. Choose $\lambda\in W$ with $\ell(\lambda)=1$, put $L=k\lambda$ and $W'=\ker\ell$, and set $E=\lambda\ell$. Then $X_i(t)=\iota(\tau_i)+tu_iE$ commute: the cross terms are $t\lambda(u_j\ell\tau_i-u_i\ell\tau_j)=0$, and $\iota(\cdot)E=0$.

The line $L$ is a submodule isomorphic to $k_{tu}$. The subspace $\{(x,w',-\varphi(x)/t)\}$ of $V\oplus W'\oplus L$ is an invariant complement on which the $X_i$ act as $\tau_i\bmod L$. So $M(\tau)$ is a limit of $M(\tau\bmod L)\oplus k_{tu}$. If $M(\tau\bmod L)$ is principal, so is $M(\tau)$.

Such an $\ell$ exists when $w\ge2v-1$: a linear space of projective dimension $w-1$ meets the Segre variety $\mathbb P^{r-1}\times\mathbb P^{v-1}$ in $\mathbb P(k^r\otimes V^*)$ for $r=3$, or else $\ell\circ\tau=0$. This was not needed for Theorem 3.3.

### 4.2 Quot schemes (claim 9)

Let $\mathrm{Quot}^d_r(\mathbb A^m)$ parametrise quotients $F/K$ of length $d$ of $F=S^r$, with $S=k[y_1,\dots,y_m]$. Jelisiejew–Šivic, Proposition 3.7 (statement read; proof in their appendix, not checked) make the stable locus $U^{st}\subseteq C_m(M_d)\times(k^d)^r$ a principal $\mathrm{GL}_d$-bundle over Quot. Lemma 3.16 says both projections $p_1:U^{st}\to C_m(M_d)$ and $p_2:U^{st}\to\mathrm{Quot}$ are open with irreducible preimages of irreducible sets. They define the principal component of Quot as $p_2(p_1^{-1}(\text{principal}))$.

Let $x\in U^{st}$. If $p_2(x)$ is principal, then $p_2(x)=p_2(x')$ with $p_1(x')$ principal. Then $x'=g\cdot x$, and $p_1$ is equivariant with the principal component conjugation-stable, so $p_1(x)$ is principal. The converse is immediate. So $[F/K]$ is principal iff its tuple of multiplication matrices is.

A tuple of size $d$ is converted into a point by taking $r=d$ generators $e_j\mapsto$ basis vectors. $K$ is then generated by the $md$ linear syzygies $y_ie_j-\sum_l(x_i)_{lj}e_l$. This is polynomial time, and stability holds. Hence the NP-hardness of principal membership for square-zero tuples (both packages) transfers to Quot points with $m=r$ growing. The minimal number of generators of the hard modules is $\dim M/\mathfrak mM=v$, which also grows. Cyclic modules (Hilbert schemes) are not covered.

### 4.3 Trivial summands (claim 7)

For $v=w=2$ and $\tau=(E_{11},E_{12},E_{21},E_{22})$, $\mathrm{span}(\tau_i)=M_2$ has dimension $4>n-1=3$. So $\iota(\tau)$ is not principal by Corollary 2.3(ii); this is Guralnick's example, Jelisiejew–Šivic Example 6.1.

Now enlarge $V$ to $k^3$, with $\tau$ zero on the new vector. This is $M(\tau)\oplus k$ with the zero action, and $n=5$. The matrices $E_{11},E_{12},E_{21},E_{22}$ and $-\begin{pmatrix}1&1&0\\1&1&0\end{pmatrix}$ have rank $\le1$ and sum to zero, and their span contains every $\tau_i$. So the padded module is principal.

In general, appending $s\ge\underline{\mathrm R}(\tau)-\max(v,w)$ zero summands to $V$ makes the module principal, by the argument of Corollary 2.3(i) with $n=v+s+w$. Two consequences follow. A reduction must fix the number of zero summands exactly, as the second proof's padding $a+b=r+1$ does. And a summand-inheritance step ("$M\oplus N$ principal $\Rightarrow M$ principal") is false in general, so it cannot be used in gadget arguments.

## 5. Kills and obstructions

- **Keeping the module while lowering the number of matrices** is impossible (Lemma 3.1 and the embedding-dimension consequence).
- **Loewy length two over three variables** carries no hardness for $v=w$, $|v-w|=1$, or $\max\ge2\min$ (Theorem 3.3), and the parameter count suggests none at all. Bounded-count hardness for triples must use Loewy length $\ge3$ or the open range.
- **Veronese restriction or induction gadgets.** Restricting a $k[x,y,z]$-module to the Veronese subring presents it as a module over $k[y_1,\dots,y_r]$ in which the hard Loewy-two piece appears as one residue class summand. Principality of the whole does give principality of that restricted module. But it does not give principality of the summand (§4.3), and the converse direction has no mechanism. Abandoned.
- **Compression bound.** For any module of dimension $n$, principality implies that the corner block of the image algebra is in the limit of spans of $n$ rank-$\le1$ matrices summing to zero. If a three-variable module has intermediate Loewy layers, $n$ exceeds $v+w$ and the bound gets weaker. So gadgets with large middle layers lose the obstruction that the hard instances need.
- **First check on small sizes.** Instances must have $d\ge11$ (irreducibility of $C_3(M_d)$ for $d\le10$, cited).

## 6. Prior-art notes

- Read: Jelisiejew–Šivic, "Components and singularities of Quot schemes and varieties of commuting matrices", arXiv 2106.13137.  Parts read: abstract; introduction, for the irreducibility facts, which I have only as cited there (Motzkin–Taussky, Gerstenhaber, Guralnick, Holbrook–Omladič, Šivic, Han; none of these sources read); §3.2–3.4, for Lemma 3.4, Proposition 3.7, Lemmas 3.9, 3.15 and 3.16 and the definitions of principal and elementary components (statements, plus the proofs of 3.15 and 3.16); Lemma 4.21 and Corollary 4.22 with proofs; Lemma 4.29 (statement); §6.4 and Examples 6.1–6.7 on square-zero loci (statements). Their square-zero components all have at least four matrices in sizes up to 7, consistent with Theorem 3.3.
- Read: the ConciseUniversality package (README, Hardness.md, Concise.md, Corner.md Lemmas 1–2) and that package (Theorem 2.2 and its proof, Corollaries 2.3 and 3.4, §4). Both are unaudited repository material. Claim 9 rests on them.
- Repository: I grepped the package list for commut, quot, smooth, nilpot, principal, square-zero and module. I read the READMEs of CommutingDistance, CommutingSemisimpleHyperplaneReachability, CommutingThreeByThreeHyperplaneReachability, DiagonalCompletionAndTutteInterpolation and DeterminantalGeometryAndModules. None treats principal components or smoothability.
- arXiv API searches (titles and abstracts): "Quot schemes" with commuting; commuting with triples; "commuting matrices"; "Murphy's law" with Hilbert or Quot (found 1205.0587 and 1812.08531 by title, and a Quot fixed-locus paper; abstracts only); "variety of reductions"; smoothability with modules; commuting matrices with NP. Some later queries returned nothing because of rate limiting. I found no complexity result on principal components, smoothability of modules, or square-zero triples. Not searched exhaustively: Ngo–Šivic on nilpotent commuting varieties, and Holbrook–Omladič.

## 7. Open questions, most promising first

1. **Square-zero quadruples ($r=4$, $v,w$ growing): is membership in $P_4(v,w)$ NP-hard?** This is the natural bounded-count target. The class is nontrivial (claim 5), and by Theorem 2.2 it is a pure tensor problem: a zero-sum border decomposition of a four-slice tensor. A positive answer gives hardness for commuting quadruples and for $\mathrm{Quot}(\mathbb A^4)$.
2. **The remaining square-zero triples, $2\le|w-v|<\min(v,w)$.** Settling them would complete a clean theorem, "all square-zero commuting triples are principal", and pin down Loewy length three as the first possible source of hardness for triples.
3. **Hardness for triples through Loewy length three.** Graded modules over $k[x,y,z]$ with Hilbert function $(a,b,c)$, where the composite maps from degree 0 to degree 2 carry the hard slice space. The compression bound of §5 says the middle layer must stay small relative to the end layers.
4. **Nilpotent commuting variety.** Is principal-and-nilpotent equal to the closure of $\{(p_i(J))\}$? If so, NP-hardness transfers to the curvilinear component of the nilpotent commuting variety and of the punctual Quot scheme.
5. **Fixed number of generators.** The hard Quot points need $v$ generators. A reduction to bounded $r$, and in particular $r=1$ (Hilbert schemes, the algebra), would need the trivial-summand phenomenon of §4.3 to be controlled.
