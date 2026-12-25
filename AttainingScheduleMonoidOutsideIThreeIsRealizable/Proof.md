# A semilinear attaining set outside the intersection class is realised by three graphs

## 1. Setting

Graphs are finite and simple. Write $x\simeq y$ if $x=y$ or $x\sim y$ (*confusable*). The strong product $F_1\boxtimes F_2$ has vertex set $V(F_1)\times V(F_2)$ and $(x_1,x_2)\simeq(y_1,y_2)$ iff $x_1\simeq y_1$ and $x_2\simeq y_2$. A *code* is an independent set. $\alpha$ is the independence number, $\omega$ the clique number, $\Theta(F)=\lim_k\alpha(F^{\boxtimes k})^{1/k}$ the Shannon capacity, and $\vartheta$ the Lovász number. $E_c$ is the edgeless graph on $c$ vertices, so $E_c\boxtimes F$ is $c$ disjoint copies of $F$. $F_1\vee F_2$ is the complete join: the disjoint union with all edges between the two parts added.

For a list $\mathcal{X}=(X_1,\dots,X_s)$ and $n\in\mathbb{N}^s$ put $X(n)=X_1^{\boxtimes n_1}\boxtimes\cdots\boxtimes X_s^{\boxtimes n_s}$. Suppose $T\in\mathbb{R}_{>0}^s$ satisfies the multiplicativity condition $\Theta(X(n))=T^n:=\prod_iT_i^{n_i}$ for all $n$. The *attaining set* is $\mathcal{S}(\mathcal{X})=\{n\in\mathbb{N}^s:\alpha(X(n))=T^n\}$.

In *Exact attainment of Shannon capacity on several channels* (Hexagon 2612.06949) the following is shown. Let $\mathcal{I}_s$ be the class of finite intersections of sets $U\cup(A+M)\subseteq\mathbb{N}^s$ with $U,M$ affine monoids and $A$ finite. Every member of $\mathcal{I}_s$ is an attaining set, and the semilinear monoid
$$S_{\mathrm{out}}=\{0\}\cup\{(x,0,1):x\ge0\}\cup\{(0,y,1):y\ge0\}\cup\{(x,y,z):z\ge2\}$$
does not belong to $\mathcal{I}_3$. Whether $S_{\mathrm{out}}$ is an attaining set is left open there. We prove that it is (Theorem 6.1 and §7). Combined with the results just quoted, attaining sets in $\mathbb{N}^3$ form a strictly larger class than $\mathcal{I}_3$.

## 2. Facts about the Lovász number

We use the following results of Lovász [Lo]: $\alpha(F)\le\Theta(F)\le\vartheta(F)$; $\vartheta(F_1\boxtimes F_2)=\vartheta(F_1)\vartheta(F_2)$; and $\vartheta(F)\vartheta(\overline F)=|V(F)|$ for vertex-transitive $F$. We also use the definition $\vartheta(F)=\min\max_x(c\cdot u_x)^{-2}$, the minimum over unit vectors $c$ and *orthonormal representations* $(u_x)$: unit vectors with $u_x\perp u_y$ whenever $x\ne y$ are non-adjacent. From the definition:

- (2.1) If $V(F)$ is partitioned into $N$ cliques, then $\vartheta(F)\le N$: give every vertex of the $k$-th clique the vector $e_k\in\mathbb{R}^N$, and take $c=N^{-1/2}(1,\dots,1)$.
- (2.2) $\vartheta(F_1\vee F_2)\le\max(\vartheta(F_1),\vartheta(F_2))$: put optimal representations of $F_1$ and $F_2$ in one space with a common handle $c$; vertices in different parts are adjacent, so no orthogonality between the parts is needed.

The capacity is supermultiplicative, $\Theta(F_1\boxtimes F_2)\ge\Theta(F_1)\Theta(F_2)$, since $\alpha((F_1\boxtimes F_2)^{\boxtimes k})\ge\alpha(F_1^{\boxtimes k})\alpha(F_2^{\boxtimes k})$. A product of codes is a code of the strong product. A code of $F_1\vee F_2$ lies in one part, so $\alpha(F_1\vee F_2)=\max(\alpha(F_1),\alpha(F_2))$.

**Lemma 2.3 (clique restriction).** Let $\mathcal{K}$ be a family of $N$ cliques of $F_2$ such that every vertex of $F_2$ lies in exactly $r$ members of $\mathcal{K}$. Then $\alpha(F_1\boxtimes F_2)\le(N/r)\,\alpha(F_1)$.

*Proof.* Let $C$ be a code. Two words of $C$ whose $F_2$-letters lie in a common clique are confusable in the $F_2$-coordinate, so their $F_1$-letters are distinct and non-adjacent. Hence $|C\cap(V(F_1)\times K)|\le\alpha(F_1)$ for each $K\in\mathcal{K}$. Summing over $K$ counts each word $r$ times: $r|C|\le N\alpha(F_1)$. ∎

## 3. The even alphabet

Let $q=p^e$ be a power of an odd prime $p$. Put $d=4q-1$, $b=4q$, $t=2^{d-1}$, and $a=\sum_{i=0}^{q-1}\binom di$. Let $V$ be the set of subsets of $[d]$ of even size, so $|V|=t$. It is a group under symmetric difference $\triangle$, acting on itself by translations. Let $P$ be the graph on $V$ with $x\sim y$ iff $|x\triangle y|=2q$, and $H=\overline P$. For $x\ne y$ in $V$, $|x\triangle y|$ is even and lies in $[2,4q-2]$. Translations are automorphisms of $P$ and of $H$, so both are vertex-transitive.

For $x\in V$ let $\sigma_x=(1,(-1)^{[1\in x]},\dots,(-1)^{[d\in x]})\in\mathbb{R}^b$ and $z_x=\sigma_x/\sqrt b$. Then $\sigma_x\cdot\sigma_y=1+d-2|x\triangle y|=4q-2|x\triangle y|$, so:

**Lemma 3.1.** The $z_x$ are unit vectors with $z_x\perp z_y$ iff $x\sim_P y$. The entries of $z_xz_x^{\mathsf T}$ are $\pm1/b$, and $(e_1\cdot z_x)^2=1/b$. Consequently $\omega(P)\le b$ and $\vartheta(H)\le b$.

*Proof.* The first two statements are immediate. Pairwise orthogonal unit vectors in $\mathbb{R}^b$ number at most $b$. For $H$, distinct non-adjacent vertices are $P$-adjacent, so $(z_x)$ with handle $e_1$ is an orthonormal representation of $H$ of value $b$. ∎

**Lemma 3.2.** If a Hadamard matrix of order $b=4q$ exists, then $\omega(P)=b$.

*Proof.* Normalise a Hadamard matrix so that its first row and first column consist of $+1$'s, and index its columns $2,\dots,b$ by $[d]$. For each row $\rho$ let $x_\rho$ be the set of $i\in[d]$ with entry $-1$ in column $i+1$. The first row gives $\emptyset$. Every other row is orthogonal to the first, so it has exactly $2q$ entries $-1$, none in the first column; hence $|x_\rho|=2q$ is even. Two distinct rows are orthogonal and agree in the first column, so they differ in exactly $2q$ of the columns $2,\dots,b$, that is, $|x_\rho\triangle x_{\rho'}|=2q$. So the $x_\rho$ form a clique of size $b$; with Lemma 3.1, $\omega(P)=b$. ∎

**Lemma 3.3.** $\alpha(P)=a$.

*Proof.* *Lower bound.* For $y\subseteq[d]$ with $|y|\le q-1$ put $\hat y=y$ if $|y|$ is even and $\hat y=[d]\setminus y$ if $|y|$ is odd; then $\hat y\in V$. The map $y\mapsto\hat y$ is injective, since even $\hat y$ have size $\le q-1$ and complemented ones have size $\ge d-(q-2)=3q+1$. Take $y\ne y'$. If both or neither are complemented, $|\hat y\triangle\hat y'|=|y\triangle y'|\le2q-2$. If exactly one is, $|\hat y\triangle\hat y'|=d-|y\triangle y'|\ge4q-1-(2q-3)=2q+2$, because an odd set of size $\le q-1$ has size $\le q-2$ ($q-1$ is even). In all cases $|\hat y\triangle\hat y'|\ne2q$, so we get an independent set of size $a$.

*Upper bound (Haemers' method).* If $N$ is a matrix over a field, indexed by $V$, with $N_{xx}\ne0$ and $N_{xy}=0$ for distinct non-adjacent $x,y$, then an independent set $I$ gives a nonsingular diagonal submatrix $N[I,I]$, so $\alpha(P)\le\operatorname{rank}N$. Define over $\mathbb{F}_p$
$$N_{xy}=\sum_{j=0}^{q-1}(-1)^{q-1-j}\binom{|x\triangle y|}{j}.$$
From Pascal's rule, $\sum_{j=0}^{k}(-1)^{k-j}\binom sj=\binom{s-1}{k}$ for $s\ge1$, and the sum is $(-1)^k$ for $s=0$. So $N_{xx}=(-1)^{q-1}=1$, and for $x\ne y$ with $|x\triangle y|=2k$ we have $N_{xy}=\binom{2k-1}{q-1}\bmod p$. The base-$p$ digits of $q-1$ in positions $0,\dots,e-1$ all equal $p-1$. So by Lucas' theorem $\binom m{q-1}\not\equiv0\pmod p$ iff $m\equiv q-1\pmod q$. For odd $m=2k-1\in[1,4q-3]$ this means $m=2q-1$, as $q-1$ and $3q-1$ are even. Thus $N_{xy}\ne0$ for $x\ne y$ iff $x\sim_Py$.

For rank, identify $x$ with its indicator vector in $\{0,1\}^d$. For a $0/1$ vector $w$ we have $\binom{|w|}{j}=\sum_{|J|=j}\prod_{i\in J}w_i$, and the indicator of $x\triangle y$ has entries $x_i+y_i-2x_iy_i$. So for fixed $y$, $x\mapsto N_{xy}$ is an $\mathbb{F}_p$-combination of the functions $x\mapsto\prod_{i\in J}x_i$ with $|J|\le q-1$. There are $a$ such functions, so $\operatorname{rank}N\le a$. ∎

## 4. The relay and the endpoint

Let $J$ (the *relay*) be the graph on $V\times V$ with $(u,v)\sim(u',v')$ iff $(u,v)\ne(u',v')$ and ($u\sim_Pu'$ or $v\sim_Hv'$). Let $B=H\boxtimes P$ (the *endpoint*). For $g\in V$ put $K_g=\{(x,x\triangle g):x\in V\}$.

**Lemma 4.1.** Assume a Hadamard matrix of order $4q$ exists.

1. The $K_g$, $g\in V$, are $t$ cliques of $J$ partitioning $V\times V$. Hence $\vartheta(J)\le t$, and $\alpha(F\boxtimes J)\le t\,\alpha(F)$ for every graph $F$.
2. $\alpha(J)=ab$, and $\alpha(J^{\boxtimes m})\le ab\,t^{m-1}$ for $m\ge1$.
3. $\alpha(J^{\boxtimes m}\boxtimes B^{\boxtimes k})\ge t^{m+k}$ for $m\ge0$, $k\ge1$.
4. $\Theta(J)=t$, $\vartheta(B)\le t$, $\alpha(B)=\Theta(B)=t$.
5. $B$ has a clique $I\times K$ of size $ab$, and its translates $(I\triangle r)\times(K\triangle r')$, $(r,r')\in V^2$, cover every vertex of $B$ exactly $ab$ times.

*Proof.* 1. For $x\ne x'$, the sets $(x\triangle g)\triangle(x'\triangle g)$ and $x\triangle x'$ are equal, so exactly one of $x\sim_Px'$, $x\triangle g\sim_Hx'\triangle g$ holds; thus $K_g$ is a clique. Each $(u,v)$ lies in $K_{u\triangle v}$ only. Then use (2.1) and Lemma 2.3.

2. If $(u,v)\ne(u',v')$ are in a code of $J$, then $u\not\sim_Pu'$ and $v\not\sim_Hv'$. So the first coordinates of a code form an independent set of $P$, the second coordinates a clique of $P$, and the code lies in their product: $\alpha(J)\le\alpha(P)\omega(P)=ab$ (Lemmas 3.2, 3.3). Conversely, the product of an independent set and a clique of $P$ is a code of $J$. The bound for $J^{\boxtimes m}$ follows from statement 1 applied $m-1$ times.

3. For $x_0,\dots,x_m\in V$ consider the word
$$\big((x_0,x_1),(x_1,x_2),\dots,(x_{m-1},x_m);\ (x_0,x_m)\big)\in J^{\boxtimes m}\boxtimes B,$$
where the last letter has $H$-coordinate $x_0$ and $P$-coordinate $x_m$. There are $t^{m+1}$ such words. Suppose the words of $(x_i)$ and $(y_i)$ are confusable and different, and let $k$ be the first index with $x_k\ne y_k$. If $k=0$, confusability of the last letters gives $x_0\simeq_Hy_0$, so $x_0\sim_Hy_0$. If $k>0$, the letters $(x_{k-1},x_k)$ and $(x_{k-1},y_k)$ are distinct and confusable in $J$, which forces $x_k\sim_Hy_k$. If $x_i\sim_Hy_i$ and $i<m$, then $x_i\ne y_i$ and $x_i\not\sim_Py_i$, so the confusable distinct letters $(x_i,x_{i+1})$, $(y_i,y_{i+1})$ force $x_{i+1}\sim_Hy_{i+1}$. By induction $x_m\sim_Hy_m$, contradicting $x_m\simeq_Py_m$ from the last letters. So these words form a code. For $k>1$ multiply by the diagonal code $\{(x,x)\}$ of $B$ in each further $B$-factor; it is a code of size $t$, since $(x,x)\simeq(y,y)$ requires $x\simeq_Hy$ and $x\simeq_Py$, hence $x=y$.

4. By Lemma 3.1 and Lovász's theorem for the vertex-transitive graph $P$, $\vartheta(P)=t/\vartheta(H)\le t/\alpha(H)\le t/\omega(P)=t/b$. Hence $\vartheta(B)=\vartheta(H)\vartheta(P)\le t$. The diagonal code gives $\alpha(B)\ge t$, so $\alpha(B)=\Theta(B)=t$. Also $\Theta(J)\le\vartheta(J)\le t$. Conversely, a code of $J^{\boxtimes m}\boxtimes B$ has at least $t^{m+1}/|V(B)|=t^{m-1}$ words with a common $B$-letter, and these project to a code of $J^{\boxtimes m}$; so $\alpha(J^{\boxtimes m})\ge t^{m-1}$ and $\Theta(J)\ge t$.

5. Let $I$ be an independent set of $P$ of size $a$ and $K$ a clique of $P$ of size $b$. Distinct elements of $I$ are $H$-adjacent, so $I\times K$ is a clique of $H\boxtimes P$. Translations are automorphisms of $H$ and $P$, and $(h,w)$ lies in $(I\triangle r)\times(K\triangle r')$ iff $r\in I\triangle h$ and $r'\in K\triangle w$, which happens for exactly $ab$ pairs. ∎

## 5. Two bounds for mixed products

Now consider two odd prime powers $q<q'$, with primes $p$ and $p'$. Write $(t,a,b,P,H,J,B)$ and $(t',a',b',P',H',J',B')$ for the data of §§3–4. Assume that Hadamard matrices of orders $4q$ and $4q'$ exist.

**Lemma 5.1 (prime obstruction).** If $p\nmid b'$, then $\alpha(J\boxtimes B')<tt'$.

*Proof.* Suppose $C\subseteq V(J)\times V(H')\times V(P')$ is a code of $J\boxtimes H'\boxtimes P'$ with $|C|=tt'$. Fix a clique $K'$ of $P'$ of size $b'$ and a clique $K$ of $P$ of size $b$ (Lemma 3.2).

*Step 1 (exact covering).* For $g\in V$ and $s\in V'$ let $C_{g,s}$ be the set of words whose $J$-letter lies in $K_g$ and whose $P'$-letter lies in $K'\triangle s$. Two distinct words of $C_{g,s}$ are confusable in the $J$- and $P'$-coordinates, so their $H'$-letters $h\ne h'$ are not $H'$-confusable, that is, $h\sim_{P'}h'$. By Lemma 3.1 (for $q'$), the rank-one projections $\pi_h=z'_h{z'_h}^{\mathsf T}$ on $\mathbb{R}^{b'}$ of the words of $C_{g,s}$ are pairwise orthogonal, so $|C_{g,s}|\le b'$ and $\sum_{C_{g,s}}\pi_h\le I$. Each word lies in exactly one $K_g$ and in exactly $b'$ translates $K'\triangle s$, so $\sum_{g,s}|C_{g,s}|=b'|C|=b'\cdot tt'$, while there are $tt'$ pairs $(g,s)$. Hence $|C_{g,s}|=b'$ for all $(g,s)$, and then $\sum_{C_{g,s}}\pi_h=I_{b'}$.

*Step 2.* Fix $s$. For $(u,v)\in V\times V$ let $S_{uv}$ be the sum of $\pi_h$ over the words of $C$ with $J$-letter $(u,v)$ and $P'$-letter in $K'\triangle s$. By Step 1: each $S_{uv}$ is an orthogonal projection; $S_{uv}S_{u'v'}=0$ whenever $(u,v)\sim_J(u',v')$ (the corresponding $H'$-letters are $P'$-adjacent); and $\sum_uS_{u,u\triangle g}=I$ for every $g$. Hence
$$\textstyle\sum_{u,v}S_{uv}=tI. \tag{5.1}$$

*Step 3.* For $v\in V$ let $C_v$ be the orthogonal projection onto the span of the ranges of the $S_{uv}$, $u\in V$.

(a) For $r\in V$ the vertices $(u,v)$, $u\in K\triangle r$, are pairwise $J$-adjacent, so $\sum_{u\in K\triangle r}S_{uv}$ is a projection with range inside that of $C_v$; thus $\sum_{u\in K\triangle r}S_{uv}\le C_v$. Each $u$ lies in exactly $b$ of the $t$ translates of $K$, so averaging over $r$ gives $\frac bt\sum_uS_{uv}\le C_v$.

(b) If $v\sim_Hv'$ then $(u,v)\sim_J(u',v')$ for all $u,u'$, so $C_vC_{v'}=0$. If $v\sim_Pv'$ then $z_v\perp z_{v'}$. Hence the operators $C_v\otimes z_vz_v^{\mathsf T}$ on $\mathbb{R}^{b'}\otimes\mathbb{R}^b$ are pairwise orthogonal projections, and their sum is $\le I$. Compressing with $I\otimes e_1$ and using $(e_1\cdot z_v)^2=1/b$ gives $\sum_vC_v\le bI$.

By (a) and (5.1), $\sum_vC_v\ge\frac bt\cdot tI=bI$. With (b), $\sum_v\big(C_v-\frac bt\sum_uS_{uv}\big)=0$ is a sum of positive semidefinite operators, so
$$C_v=\frac bt\sum_uS_{uv}\qquad\text{for every }v.$$

*Step 4.* The entries of each $\pi_h$ are $\pm1/b'$, so the entries of $S_{uv}$ lie in $\frac1{b'}\mathbb{Z}\subseteq\mathbb{Z}_{(p)}$, as $p\nmid b'$. The $p$-adic valuation of $b/t=4q/2^{d-1}$ is $e\ge1$. So all entries of $C_v$ lie in $p\mathbb{Z}_{(p)}$. If all entries of $C_v$ lie in $p^k\mathbb{Z}_{(p)}$, then those of $C_v=C_v^2$ lie in $p^{2k}\mathbb{Z}_{(p)}$; hence every entry, a rational number, is divisible by arbitrarily high powers of $p$, and $C_v=0$. Then $\sum_uS_{uv}=0$ and, as each $S_{uv}\ge0$, all $S_{uv}=0$, contradicting $\sum_uS_{u,u\triangle g}=I$. ∎

**Lemma 5.2 (lossy relay).** $\alpha(J'\boxtimes B)\le a'b'\,t^2/(ab)$.

*Proof.* Lemma 2.3 with the $t^2$ cliques of Lemma 4.1.5 (each vertex covered $ab$ times) gives $\alpha(J'\boxtimes B)\le(t^2/ab)\,\alpha(J')$, and $\alpha(J')=a'b'$ by Lemma 4.1.2. ∎

## 6. The theorem

**Theorem 6.1.** Let $q<q'$ be odd prime powers, $p$ the prime of $q$, with data as above. Assume:

- (H1) Hadamard matrices of orders $4q$ and $4q'$ exist;
- (H2) $p\nmid b'=4q'$;
- (H3) $ab<t$, $a'b'<t'$, and $t'ab>t^2a'b'$.

Let $c=t'/t=2^{4(q'-q)}$ and
$$X_1=J,\qquad X_2=J',\qquad X_3=(E_c\boxtimes B)\vee B'.$$
Then $\Theta(X(n))=t^{n_1}t'^{\,n_2+n_3}$ for all $n\in\mathbb{N}^3$, and $\mathcal{S}(X_1,X_2,X_3)=S_{\mathrm{out}}$.

*Proof.* *Multiplicativity.* By §2 and Lemma 4.1, $\vartheta(X_3)\le\max(c\,\vartheta(B),\vartheta(B'))\le\max(ct,t')=t'$, using $\vartheta(E_c)=c$. So $\Theta(X(n))\le\vartheta(X(n))\le t^{n_1}t'^{\,n_2+n_3}$. Conversely $\Theta(J)=t$, $\Theta(J')=t'$ and $\Theta(X_3)\ge\alpha(X_3)\ge\alpha(E_c\boxtimes B)=ct=t'$, and $\Theta$ is supermultiplicative. Write $T^n=t^xt'^{\,y+z}$ for $n=(x,y,z)$. Note also $\alpha(X_3)=\max(ct,t')=t'$.

*(i) $z=0$, $n\ne0$: not attaining.* If $x\ge1$, Lemma 4.1.1 (for $J'$, applied $y$ times) and Lemma 4.1.2 give $\alpha(J^{\boxtimes x}\boxtimes J'^{\boxtimes y})\le ab\,t^{x-1}t'^{\,y}<t^xt'^{\,y}$. If $x=0<y$, then $\alpha(J'^{\boxtimes y})\le a'b'\,t'^{\,y-1}<t'^{\,y}$.

*(ii) $(x,0,1)$ and $(0,y,1)$ attain.* $\alpha(J^{\boxtimes x}\boxtimes X_3)\ge\alpha(J^{\boxtimes x}\boxtimes E_c\boxtimes B)=c\,\alpha(J^{\boxtimes x}\boxtimes B)\ge ct^{x+1}=t^xt'$ by Lemma 4.1.3, and $\alpha(J'^{\boxtimes y}\boxtimes X_3)\ge\alpha(J'^{\boxtimes y}\boxtimes B')\ge t'^{\,y+1}$.

*(iii) $z\ge2$ attains.* $X_3^{\boxtimes z}$ contains $(E_c\boxtimes B)\boxtimes B'\boxtimes X_3^{\boxtimes(z-2)}$ as an induced subgraph. The product of the codes from (ii) with maximum codes of $X_3$ gives $\alpha(X(n))\ge(t^xt')(t'^{\,y}t')\,t'^{\,z-2}=T^n$.

*(iv) $x,y\ge1$, $z=1$: not attaining.* Suppose $C$ is a code of $J^{\boxtimes x}\boxtimes J'^{\boxtimes y}\boxtimes X_3$ with $|C|=t^xt'^{\,y}\cdot t'$.

*Cells.* Each $J$-letter lies in exactly one $K_g$, and each $J'$-letter in exactly one $K'_{g'}$. The *cell* of a word is the vector $(g_1,\dots,g_x,g'_1,\dots,g'_y)$ of these indices; there are $t^xt'^{\,y}$ cells. Two words in one cell are confusable in every relay coordinate, so their $X_3$-letters are distinct and non-adjacent. Hence each cell holds at most $\alpha(X_3)=t'$ words, and by the size of $C$ exactly $t'$, forming a maximum code of $X_3$. A code of a join lies in one part, so every cell is of *type 1* (all its $X_3$-letters in $E_c\boxtimes B$) or of *type 2* (all in $B'$).

*Lines.* A *$J$-line in direction $i$* is the set of $t$ cells obtained by letting $g_i$ vary and fixing all other indices; *$J'$-lines* are defined likewise and have $t'$ cells. Two words whose cells lie on a common line are confusable in every relay coordinate except the varying one. So projecting the words of a line onto (the varying coordinate, $X_3$) is injective, with image a code.

*Every $J$-line contains a type-1 cell:* otherwise its $tt'$ words project onto a code of $J\boxtimes B'$ of size $tt'$, contradicting Lemma 5.1 (which applies by (H1), (H2)).

*Every $J'$-line contains at most $a'b't/(ab)$ type-1 cells:* if it contains $n_1$ of them, their $n_1t'$ words project onto a code of $J'\boxtimes E_c\boxtimes B$, which has independence number $c\,\alpha(J'\boxtimes B)\le c\,a'b't^2/(ab)$ by Lemma 5.2. As $t'=ct$, this gives $n_1\le a'b't/(ab)$.

*Double counting.* Let $N_1$ be the number of type-1 cells. The $J$-lines in direction $1$ partition the cells into $t^{x-1}t'^{\,y}$ lines, so $N_1\ge t^{x-1}t'^{\,y}$. The $J'$-lines in direction $1$ partition them into $t^xt'^{\,y-1}$ lines, so $N_1\le t^xt'^{\,y-1}\cdot a'b't/(ab)$. Together, $t'ab\le t^2a'b'$, contradicting (H3).

By (i)–(iv), and since $n=0$ attains trivially, $\mathcal{S}=S_{\mathrm{out}}$. ∎

## 7. An explicit instance: $(q,q')=(3,25)$

**Proposition 7.1.** The hypotheses of Theorem 6.1 hold for $q=3$ and $q'=25$. More generally they hold for $q=3$ and every odd prime power $q'\ge25$ with $3\nmid q'$ for which a Hadamard matrix of order $4q'$ exists.

*Proof.* (H1) Paley's first construction gives a Hadamard matrix of order $\ell+1$ for every prime power $\ell\equiv3\pmod4$, and his second gives order $2(\ell+1)$ for every prime power $\ell\equiv1\pmod4$ [Pa]. With $\ell=11$ we get order $12=4\cdot3$; with $\ell=49$ we get order $100=4\cdot25$.

(H2) $p=3$ and $3\nmid4q'$.

(H3) For $q=3$: $d=11$, $t=2^{10}=1024$, $a=1+11+55=67$, $b=12$, $ab=804<t$.

For $q'$: $d'=4q'-1$, $t'=2^{4q'-2}$, $b'=4q'$, $a'=\sum_{i=0}^{q'-1}\binom{d'}{i}$. For $1\le i\le q'-1$ we have $\binom{d'}{i-1}/\binom{d'}{i}=i/(d'-i+1)\le(q'-1)/(3q'+1)<1/3$, so $a'\le\frac32\binom{d'}{q'-1}$. Next, $\binom{4q'-1}{q'-1}=\frac14\binom{4q'}{q'}$. From $N^N=(K+(N-K))^N\ge\binom NKK^K(N-K)^{N-K}$ we get $\binom{4q'}{q'}\le\frac{(4q')^{4q'}}{q'^{\,q'}(3q')^{3q'}}=\big(\tfrac{256}{27}\big)^{q'}$. Hence $a'\le\frac38\big(\frac{256}{27}\big)^{q'}$, and with $t'=16^{q'}/4$,
$$\frac{t'}{a'b'}\ \ge\ \frac{16^{q'}/4}{\frac38\left(\frac{256}{27}\right)^{q'}\cdot4q'}\ =\ \frac{(27/16)^{q'}}{6q'}.$$
The right side increases with $q'$ for $q'\ge2$, since the ratio of consecutive values is $\frac{27}{16}\cdot\frac{q'}{q'+1}>1$. At $q'=25$: $(27/16)^4=531441/65536>8$, so $(27/16)^{25}>8^6\cdot\frac{27}{16}=27\cdot2^{14}$, and
$$\frac{(27/16)^{25}}{150}>\frac{27\cdot2^{14}}{150}>\frac{2^{20}}{804},$$
because $804\cdot27=21708>150\cdot2^6=9600$. Hence $t'/(a'b')>2^{20}/804=t^2/(ab)>1$ for all $q'\ge25$. This is $a'b'<t'$ and $t'ab>t^2a'b'$. ∎

For $(q,q')=(3,25)$ the three graphs have $2^{20}$, $2^{196}$ and $2^{108}+2^{196}$ vertices.

## References

- [Lo] L. Lovász, On the Shannon capacity of a graph, *IEEE Trans. Inform. Theory* 25 (1979), 1–7.
- W. H. Haemers, On some problems of Lovász concerning the Shannon capacity of a graph, *IEEE Trans. Inform. Theory* 25 (1979), 231–232.
- [Pa] R. E. A. C. Paley, On orthogonal matrices, *J. Math. Phys.* 12 (1933), 311–320.
- D. E. Knuth, The sandwich theorem, *Electron. J. Combin.* 1 (1994), A1.
- *Exact attainment of Shannon capacity on several channels*, Hexagon 2612.06949.
