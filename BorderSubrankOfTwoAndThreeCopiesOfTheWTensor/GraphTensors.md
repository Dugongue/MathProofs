# Slice removal, the fractional cover bound, and graph tensors with matching number at most two

We use the notation of [Border subrank of W⊕W and W⊕W⊕W](Proof.md): $\mathbb F$ is algebraically closed of arbitrary characteristic, $\le$ is restriction, $\trianglelefteq$ is degeneration (Zariski closure of restrictions of the same format), $Q_F$ is subrank over a field $F$ and $\underline Q$ is border subrank. We prove two general upper bounds for border subrank (removal of a slice of rank one, and a bound by the fractional cover number of the support), and combine them with Theorem 1 of the companion file to determine the border subrank of graph tensors in several new cases, in particular for every graph with matching number at most $2$.

Both general bounds are known in substance (see Section 7); we give complete proofs because the rest of the file depends on them.

---

## 1. Two invariance properties

**Lemma 1.1.** Let $T\in\mathbb F^{n_1}\otimes\mathbb F^{n_2}\otimes\mathbb F^{n_3}$.

1. For $g_m\in GL_{n_m}(\mathbb F)$, the tensors $T$ and $(g_1\otimes g_2\otimes g_3)T$ have the same restrictions of every format.
2. Let $\iota_m:\mathbb F^{n_m}\to\mathbb F^{n'_m}$ be coordinate inclusions and $T'=(\iota_1\otimes\iota_2\otimes\iota_3)T$ ("padding by zeros"). Then $T$ and $T'$ have the same restrictions of every format.

In particular $Q_F$ and $\underline Q$ are unchanged by change of bases, by permutation of coordinates and by zero padding.

*Proof.* (1) $(A\otimes B\otimes C)(g_1\otimes g_2\otimes g_3)T=(Ag_1\otimes Bg_2\otimes Cg_3)T$ and $A\mapsto Ag_1$ is a bijection. (2) $(A'\otimes B'\otimes C')T'=(A'\iota_1\otimes B'\iota_2\otimes C'\iota_3)T$, and every linear map $A$ on $\mathbb F^{n_1}$ is of the form $A'\iota_1$ (take $A'=A\pi_1$ with $\pi_1$ the coordinate projection, $\pi_1\iota_1=\mathrm{id}$). ∎

---

## 2. Removing a slice of rank one

We say $S$ is a *slice of rank one* if $S=x\otimes M$ with $x\in\mathbb F^{n_1}$ and $M\in\mathbb F^{n_2}\otimes\mathbb F^{n_3}$, or the analogous form with the vector in the second or third factor.

**Lemma 2.1 (slice removal).** If $S$ is a slice of rank one, then $\underline Q(T+S)\le\underline Q(T)+1$.

*Proof.* By symmetry of the three factors we may assume $S=x\otimes M$ with $x$ in the first factor. Let $r=\underline Q(T+S)$; if $r=0$ there is nothing to prove, so let $r\ge1$. We show $\langle r-1\rangle\trianglelefteq T$.

Write $V_r=(\mathbb F^r)^{\otimes 3}$ and let $\mathcal R'$ be the set of restrictions of $T$ of format $(r-1)\times r\times r$. Consider
$$\mathcal G=\{((A\otimes B\otimes C)(T+S),[y])\ :\ A,B,C\text{ linear},\ y\in\mathbb F^r\setminus0,\ Ax\in\mathbb Fy\}\subseteq V_r\times\mathbb P^{r-1}$$
and its closure $\mathcal Z$. Every $(A,B,C)$ admits such a $y$ (take $y=Ax$ if $Ax\ne0$, any $y$ otherwise), and the projection $V_r\times\mathbb P^{r-1}\to V_r$ is closed because $\mathbb P^{r-1}$ is projective. As in Lemma 5.1 of the companion file, its image of $\mathcal Z$ is closed and contains all restrictions of $T+S$ of format $r\times r\times r$, hence contains $\langle r\rangle$. Fix $[y]$ with $(\langle r\rangle,[y])\in\mathcal Z$, and an index $i$ with $y_i\ne0$.

On the open chart $U_i=\{[y]:y_i\ne0\}$ normalise $y_i=1$ and define $\pi_y:\mathbb F^r\to\mathbb F^{[r]\setminus\{i\}}$ by $\pi_y(z)_j=z_j-y_jz_i$. Its entries are polynomial in the chart coordinates, $\pi_y(y)=0$, and $\pi_y(e_k)=e_k$ for $k\neq i$. The set
$$\mathcal Z_i=\{(S',[y])\in V_r\times U_i\ :\ (\pi_y\otimes1\otimes1)S'\in\overline{\mathcal R'}\}$$
is closed in $V_r\times U_i$, being the preimage of a closed set under a morphism. For a point of $\mathcal G$ over $U_i$ we have $\pi_y(Ax)=0$, hence
$$(\pi_y\otimes1\otimes1)(A\otimes B\otimes C)(T+x\otimes M)=(\pi_yA\otimes B\otimes C)T\in\mathcal R'.$$
So $\mathcal G\cap(V_r\times U_i)\subseteq\mathcal Z_i$. Since $U_i$ is open, $\mathcal Z\cap(V_r\times U_i)$ lies in the closure of $\mathcal G\cap(V_r\times U_i)$ in $V_r\times U_i$, hence in $\mathcal Z_i$. Therefore $(\pi_y\otimes1\otimes1)\langle r\rangle=\sum_k\pi_y(e_k)\otimes e_k\otimes e_k\in\overline{\mathcal R'}$.

Finally let $\rho:\mathbb F^r\to\mathbb F^{[r]\setminus\{i\}}$ delete the $i$-th coordinate. Then $(1\otimes\rho\otimes\rho)\sum_k\pi_y(e_k)\otimes e_k\otimes e_k=\sum_{k\ne i}e_k\otimes e_k\otimes e_k$, a copy of $\langle r-1\rangle$. The linear map $1\otimes\rho\otimes\rho$ sends $\mathcal R'$ into the restrictions of $T$ of format $(r-1)^{3}$, hence $\overline{\mathcal R'}$ into their closure. So $\langle r-1\rangle\trianglelefteq T$ and $\underline Q(T)\ge r-1$. ∎

---

## 3. The fractional cover bound

For $T\in\mathbb F^{n_1}\otimes\mathbb F^{n_2}\otimes\mathbb F^{n_3}$ let $\Sigma(T)=\{(i,j,k):T_{ijk}\ne0\}$ be its support. A *fractional cover* of a set $\Sigma\subseteq[n_1]\times[n_2]\times[n_3]$ is a triple of functions $x_m:[n_m]\to\mathbb R_{\ge0}$ with $x_1(i)+x_2(j)+x_3(k)\ge1$ for all $(i,j,k)\in\Sigma$; its total is $\sum_m\sum_ix_m(i)$, and $\tau^*(\Sigma)$ is the least total. This is the value of a linear program with rational data, so it is attained at a rational point.

**Lemma 3.1 (the unit tensor has no light support).** Let $h_1,h_2,h_3\in GL_r(\mathbb F)$, $D=(h_1\otimes h_2\otimes h_3)\langle r\rangle$, and let $w_1,w_2,w_3:[r]\to\mathbb R$ be arbitrary weights. Then there is $(l_1,l_2,l_3)\in\Sigma(D)$ with
$$w_1(l_1)+w_2(l_2)+w_3(l_3)\le\frac1r\sum_{m=1}^3\sum_{l=1}^rw_m(l).$$

*Proof.* We have $D_{l_1l_2l_3}=\sum_t(h_1)_{l_1t}(h_2)_{l_2t}(h_3)_{l_3t}$. Let $z_1,\dots,z_r$ be indeterminates and $\gamma_t(z)=\sum_l(h_3)_{lt}z_l$; these $r$ linear forms are linearly independent because $h_3$ is invertible. The $r\times r$ matrix $L(z)$ with entries $L_{l_1l_2}(z)=\sum_{l_3}D_{l_1l_2l_3}z_{l_3}$ equals $h_1\,\mathrm{diag}(\gamma_1(z),\dots,\gamma_r(z))\,h_2^{T}$, so
$$\Delta(z):=\det L(z)=\det h_1\det h_2\prod_{t=1}^r\gamma_t(z).$$
On the other hand, expanding the determinant and then each product of linear forms,
$$\Delta(z)=\sum_{\sigma\in\mathfrak S_r}\operatorname{sgn}\sigma\sum_{\kappa:[r]\to[r]}\Big(\prod_{l=1}^rD_{l,\sigma(l),\kappa(l)}\Big)\prod_{l=1}^rz_{\kappa(l)} .$$
Hence for every monomial $z^\mu$ occurring in $\Delta$ with nonzero coefficient there are $\sigma$ and $\kappa$ with $(l,\sigma(l),\kappa(l))\in\Sigma(D)$ for all $l$ and $\prod_lz_{\kappa(l)}=z^\mu$.

Fix a total order $\prec$ on monomials that is compatible with multiplication and refines the weight $\mathrm{wt}(z^\mu)=\sum_l\mu_lw_3(l)$ (compare weights first, break ties lexicographically). For a nonzero polynomial let $\operatorname{in}(\cdot)$ be its $\prec$-least monomial. Since $\mathbb F[z]$ is a domain, $\operatorname{in}(fg)=\operatorname{in}(f)\operatorname{in}(g)$, so $\operatorname{in}(\Delta)=\prod_t\operatorname{in}(\gamma_t)=\prod_tz_{i_t}$ for some indices $i_t$.

We claim $\mathrm{wt}(\operatorname{in}\Delta)=\sum_tw_3(i_t)\le\sum_lw_3(l)$. List the variables decreasingly, $z_{(1)}\succ z_{(2)}\succ\dots\succ z_{(r)}$; their weights are nonincreasing. If $z_{i_t}=z_{(p)}$ with $p\le k$, every variable of $\gamma_t$ is $\succeq z_{(p)}$, so $\gamma_t$ lies in the span of $z_{(1)},\dots,z_{(k)}$; by linear independence at most $k$ of the $\gamma_t$ do. Sorting the positions $p_t$ of the $z_{i_t}$ increasingly as $p_{[1]}\le\dots\le p_{[r]}$, this gives $p_{[k]}\ge k$, hence the weight of $z_{(p_{[k]})}$ is at most the weight of $z_{(k)}$, and summing over $k$ proves the claim.

Apply the first paragraph to $z^\mu=\operatorname{in}\Delta$: we get $r$ support entries $(l,\sigma(l),\kappa(l))$ of $D$ whose weights add up to $\sum_lw_1(l)+\sum_lw_2(\sigma(l))+\sum_lw_3(\kappa(l))\le\sum_{m,l}w_m(l)$. One of them has weight at most the average. ∎

**Theorem 3.2 (fractional cover bound).** For every tensor $T$, $\underline Q(T)\le\lfloor\tau^*(\Sigma(T))\rfloor$. More precisely, if $\Sigma(T)$ has a fractional cover of total less than $r$, then $\langle r\rangle\not\trianglelefteq T$.

*Proof.* Let $x$ be a fractional cover of $\Sigma=\Sigma(T)$ of total $<r$; we may take it rational. Choose an integer $N\ge1$ with $y_m=Nx_m$ integral, and replace $y_m(i)$ by $\min(y_m(i),N)$; this keeps $y_1(i)+y_2(j)+y_3(k)\ge N$ on $\Sigma$ and does not increase the total $Y=\sum_{m,i}y_m(i)<Nr$.

*Filtrations.* A *filtration* of $\mathbb F^r$ is a chain of subspaces $\mathbb F^r=E^0\supseteq E^1\supseteq\dots\supseteq E^N\supseteq E^{N+1}=0$. Given filtrations $E_1,E_2,E_3$ of the three factors, put
$$K(E_1,E_2,E_3)=\sum_{p+q+s\ge N}E_1^p\otimes E_2^q\otimes E_3^s\subseteq V_r=(\mathbb F^r)^{\otimes3}.$$
Choose for each factor a basis $v^{(m)}_1,\dots,v^{(m)}_r$ adapted to $E_m$ (each $E_m^p$ is spanned by a subset of it), and put $w_m(l)=\max\{p\le N:v^{(m)}_l\in E_m^p\}$. Then $E_m^p=\operatorname{span}\{v^{(m)}_l:w_m(l)\ge p\}$, so $\sum_{p=1}^N\dim E_m^p=\sum_lw_m(l)$, and $K$ is spanned by the products $v^{(1)}_{l_1}\otimes v^{(2)}_{l_2}\otimes v^{(3)}_{l_3}$ with $w_1(l_1)+w_2(l_2)+w_3(l_3)\ge N$. Dually, let $v_{(m)}^{1},\dots,v_{(m)}^{r}$ be the dual bases; then $(E_m^{p+1})^\perp=\operatorname{span}\{v_{(m)}^{l}:w_m(l)\le p\}$, so the products of these annihilators over $p+q+s\le N-1$ span exactly the dual triples of weight at most $N-1$, which span $K^\perp$. Hence $X\in K$ if and only if $X(\varphi,\psi,\chi)=0$ for all $\varphi\in(E_1^{p+1})^\perp$, $\psi\in(E_2^{q+1})^\perp$, $\chi\in(E_3^{s+1})^\perp$ with $p,q,s\ge0$ and $p+q+s\le N-1$.

*A closed set containing the restrictions.* For a tuple $\delta=(\delta_m(p))_{m\le3,\,1\le p\le N}$ of integers, let $\mathrm{Fl}_\delta$ be the set of triples of filtrations with $\dim E_m^p=\delta_m(p)$. It is a closed subvariety of a product of Grassmannians (the inclusions $E^{p+1}\subseteq E^p$ are closed conditions), hence projective. On the standard affine charts of a Grassmannian the annihilator of the tautological subspace has a basis whose coordinates are regular functions; therefore, by the dual characterisation of $K$, the set $\{(X,E)\in V_r\times\mathrm{Fl}_\delta: X\in K(E)\}$ is closed. Its projection $\mathcal C_\delta\subseteq V_r$ is closed, by properness of $\mathrm{Fl}_\delta$. Let $\mathcal C$ be the union of $\mathcal C_\delta$ over the finitely many $\delta$ with $\sum_{m,p}\delta_m(p)\le Y$; it is closed.

Every restriction $X=(A\otimes B\otimes C)T$ of format $r\times r\times r$ lies in $\mathcal C$. Indeed, put $E_1^p=\operatorname{span}\{Ae_i:y_1(i)\ge p\}$ for $1\le p\le N$, and similarly $E_2^p$ (with $B$, $y_2$) and $E_3^p$ (with $C$, $y_3$). Then $\dim E_1^p\le\#\{i:y_1(i)\ge p\}$, so $\sum_{m,p}\dim E_m^p\le Y$. Moreover $X=\sum_{(i,j,k)\in\Sigma}T_{ijk}\,Ae_i\otimes Be_j\otimes Ce_k$ with $Ae_i\in E_1^{y_1(i)}$, $Be_j\in E_2^{y_2(j)}$, $Ce_k\in E_3^{y_3(k)}$ and $y_1(i)+y_2(j)+y_3(k)\ge N$, so $X\in K(E)$. Hence $\mathcal C$ contains the closure of these restrictions.

*The unit tensor is not in $\mathcal C$.* Suppose $\langle r\rangle\in K(E)$ with $\sum_{m,p}\dim E_m^p\le Y$. Take adapted bases and weights $w_m$ as above, and let $D$ be the coordinate tensor of $\langle r\rangle$ in these bases; then $D=(h_1\otimes h_2\otimes h_3)\langle r\rangle$ with $h_m$ the inverse of the matrix of the basis $v^{(m)}$. Since $\langle r\rangle\in K$, every $(l_1,l_2,l_3)\in\Sigma(D)$ has $w_1(l_1)+w_2(l_2)+w_3(l_3)\ge N$. But by Lemma 3.1 some support entry has weight at most $\frac1r\sum_{m,l}w_m(l)\le Y/r<N$. This contradiction shows $\langle r\rangle\notin\mathcal C$, hence $\langle r\rangle\not\trianglelefteq T$.

If $\underline Q(T)=r$, then $\langle r\rangle\trianglelefteq T$, so no fractional cover has total $<r$, i.e. $\tau^*(\Sigma(T))\ge r$. ∎

By Lemma 1.1, the bound may be applied to $T$ written in any bases.

---

## 4. Graph tensors

Let $G=(V,E)$ be a finite simple graph with a proper colouring $c:V\to\{1,2,3\}$. For an edge $e=uv$ let $m(e)$ be the colour not in $\{c(u),c(v)\}$, and introduce a new symbol $\pi_e$, the *private index* of $e$. The index set of the $m$-th factor is $I_m=c^{-1}(m)\sqcup\{\pi_e:m(e)=m\}$, and
$$T_G=\sum_{e=uv\in E}\epsilon_e\in\mathbb F^{I_1}\otimes\mathbb F^{I_2}\otimes\mathbb F^{I_3},$$
where $\epsilon_e$ is the elementary tensor with $e_u$ in factor $c(u)$, $e_v$ in factor $c(v)$ and $e_{\pi_e}$ in factor $m(e)$. This is the graph tensor of *Graph Tensors and the Complexity of Geometric, Partition and Analytic Rank* (Hexagon 2612.04195), where it is asked whether $\underline Q(T_G)=\nu(G)$ for every properly $3$-coloured graph; here $\nu$ is the matching number. We write $\tau^*(G)$ for the fractional vertex cover number: the least $\sum_vx_v$ over $x:V\to\mathbb R_{\ge0}$ with $x_u+x_v\ge1$ for every edge $uv$.

**Lemma 4.1.** Let $G$ be properly $3$-coloured.

1. If $G$ is the disjoint union of $G_1$ and $G_2$, then $T_G\cong T_{G_1}\oplus T_{G_2}$. Isolated vertices contribute only zero padding. For a triangle with any proper colouring, $T_{K_3}\cong W$; for a single edge, $T_{K_2}\cong\langle1\rangle$.
2. $\nu(G)\le Q_F(T_G)$ for every field $F$.
3. $\underline Q(T_G)\le1+\underline Q(T_{G-x})$ for every vertex $x$.
4. $\Sigma(T_G)$ has a fractional cover of total $\tau^*(G)$; hence $\underline Q(T_G)\le\lfloor\tau^*(G)\rfloor$.

*Proof.* (1) The first two claims are immediate from the definition. A proper colouring of a triangle $xyz$ gives its vertices three different colours; say $c(x)=1$, $c(y)=2$, $c(z)=3$. Then $T_{K_3}=e_x\otimes e_y\otimes e_{\pi_{xy}}+e_x\otimes e_{\pi_{xz}}\otimes e_z+e_{\pi_{yz}}\otimes e_y\otimes e_z$, which becomes $W$ under $x,y,z\mapsto f_0$ and $\pi_{yz},\pi_{xz},\pi_{xy}\mapsto f_1$ in the respective factors. An edge gives a single elementary tensor of three basis vectors.

(2) Let $M$ be a matching. For $e\in M$ let $(\alpha_e,\beta_e,\gamma_e)\in I_1\times I_2\times I_3$ be the indices of $\epsilon_e$. In each factor these indices are distinct for distinct $e\in M$, since they are endpoints of disjoint edges or distinct private indices. Restrict by the coordinate projections onto $\{\alpha_e\}_{e\in M}$, $\{\beta_e\}_{e\in M}$, $\{\gamma_e\}_{e\in M}$. An edge $f$ survives only if its private index is among the chosen ones, i.e. $\pi_f=\pi_e$ for some $e\in M$, which forces $f=e$. So the restriction is $\sum_{e\in M}e_{\alpha_e}\otimes e_{\beta_e}\otimes e_{\gamma_e}\cong\langle|M|\rangle$, over every field.

(3) Every edge at $x$ contributes $e_x$ in factor $c(x)$, so $T_G=T'+e_x\otimes M$ in that factor, where $T'$ is $T_{G-x}$ padded by zeros. Apply Lemma 2.1 and Lemma 1.1(2).

(4) Extend an optimal fractional vertex cover of $G$ by $0$ on the private indices; the support entry of the edge $uv$ is covered because $x_u+x_v\ge1$. Then apply Theorem 3.2. ∎

**Corollary 4.2.** For every properly $3$-coloured $G$ and every field $F$,
$$\nu(G)\le Q_F(T_G)\le\underline Q(T_G)\le\lfloor\tau^*(G)\rfloor .$$
Hence $Q_F(T_G)=\underline Q(T_G)=\nu(G)$ whenever $\tau^*(G)<\nu(G)+1$. This holds in particular

- for every bipartite $G$ (by König's theorem $\tau^*\le\tau=\nu$);
- for every odd cycle $C_{2k+1}$ in every proper $3$-colouring ($x\equiv\frac12$ gives $\tau^*\le k+\frac12$, and $\nu=k$), so $\underline Q(T_{C_{2k+1}})=k$;
- for every graph on $n$ vertices with $\nu=\lfloor n/2\rfloor$ ($x\equiv\frac12$ gives $\tau^*\le n/2$).

(The middle inequality uses that a restriction over $F$ is a restriction over $\overline F$ and hence a degeneration.) ∎

The odd-cycle case includes the colourings of $C_7$ and $C_9$ with colour classes of sizes $(3,2,2)$ and $(3,3,3)$, which are listed as unresolved in Hexagon 2612.04195.

---

## 5. Graphs with matching number at most two

**Lemma 5.1.** A graph without isolated vertices and with $\nu(G)=1$ is a star or a triangle.

*Proof.* Any two edges meet. If some vertex lies on all edges, $G$ is a star. Otherwise take an edge $xy$; some edge avoids $x$ and meets $xy$, say $yz$; some edge avoids $y$, so it meets $xy$ in $x$ and $yz$ in $z$, i.e. it is $xz$. Any edge meets all three of $xy,yz,xz$, so it has both endpoints in $\{x,y,z\}$. ∎

**Lemma 5.2.** Let $G$ have no isolated vertices and $\nu(G)=2$. Then $G\cong 2K_3$ or $\tau^*(G)\le\frac52$.

*Proof.* If $G$ has at most $5$ vertices, $x\equiv\frac12$ gives $\tau^*\le\frac52$. So assume at least $6$ vertices. Fix a maximum matching $\{ab,cd\}$, put $X=\{a,b,c,d\}$ and $R=V\setminus X$. We use three facts.

- (F1) $R$ is independent: an edge inside $R$ together with $ab,cd$ would be a matching of size $3$.
- (F2) Every vertex of $R$ has a neighbour in $X$, by (F1) and since there are no isolated vertices.
- (F3) If both $a$ and $b$ have neighbours in $R$, then $N_R(a)=N_R(b)=\{r\}$ for a single vertex $r$: if $a\sim r$ and $b\sim s$ with $r\ne s$, then $ar,bs,cd$ is a matching of size $3$. The same holds for $c,d$.

Call a matching edge *closed* if both its endpoints have neighbours in $R$.

*Case 1: $ab$ and $cd$ are both closed*, with apexes $r$ and $r'$ given by (F3). By (F2), $R\subseteq\{r,r'\}$; as $|V|\ge6$, $r\ne r'$ and $R=\{r,r'\}$. If some edge joined $a'\in\{a,b\}$ to $c'\in\{c,d\}$, then with $a''$, $c''$ the other endpoints, $a''r,\ a'c',\ c''r'$ would be a matching of size $3$. The vertices $a,b$ have no neighbour in $R$ other than $r$, the vertices $c,d$ none other than $r'$, and $R$ is independent. Hence $G$ consists of the two triangles $abr$ and $cdr'$, i.e. $G\cong2K_3$.

*Case 2: exactly one matching edge is closed*, say $ab$ with apex $r$, and (after exchanging $c,d$) $d$ has no neighbour in $R$. As $|V|\ge6$, there is $s\in R\setminus\{r\}$; by (F2) and (F3) its only neighbour in $X$ can be $c$, so $s\sim c$. If $d\sim a$, then $da,br,cs$ is a matching of size $3$; similarly $d\not\sim b$. Hence $N(d)=\{c\}$. Put $x_a=x_b=x_r=\frac12$, $x_c=1$ and $x=0$ elsewhere. The edges inside $\{a,b,r\}$ are covered by two halves, every edge at $c$ is covered, the only edge at $d$ is $dc$, the only neighbour of $a$ or $b$ in $R$ is $r$, and the other vertices of $R$ are adjacent only to $c$. So $x$ is a fractional cover of total $\frac52$.

*Case 3: no matching edge is closed.* Relabel so that $b$ and $d$ have no neighbours in $R$. Then every edge contains $a$ or $c$, except possibly $bd$.

- If $bd\notin E$, then $\{a,c\}$ is a vertex cover and $\tau^*\le2$.
- If $bd\in E$ and both $a$ and $c$ have neighbours in $R$: distinct neighbours $a\sim r$, $c\sim s$ would give the matching $ar,cs,bd$; so $N_R(a)=N_R(c)=\{r\}$, and by (F2) $R=\{r\}$, contradicting $|V|\ge6$.
- If $bd\in E$ and one of $a,c$ has no neighbour in $R$, exchange the names of the two matching edges if necessary so that $c$ has none (this keeps $b,d$ without neighbours in $R$). Then every vertex of $R$ is adjacent only to $a$, and every edge not containing $a$ lies inside $\{b,c,d\}$. Put $x_a=1$, $x_b=x_c=x_d=\frac12$, $x=0$ on $R$: a fractional cover of total $\frac52$. ∎

> **Theorem 5.3.** Let $G$ be a properly $3$-coloured simple graph with $\nu(G)\le2$. Then $Q_F(T_G)=\underline Q(T_G)=\nu(G)$ for every field $F$.

*Proof.* By Lemma 4.1(1) and Lemma 1.1 we may delete isolated vertices. The lower bound is Lemma 4.1(2). For the upper bound:

- If $\nu(G)=0$, then $T_G=0$ and $\underline Q(T_G)=0$.
- If $\nu(G)=1$, by Lemma 5.1 $G$ is a star ($\tau^*\le1$, a cover by the centre) or a triangle ($\tau^*\le\frac32$). Corollary 4.2 gives $\underline Q(T_G)\le1$.
- If $\nu(G)=2$, by Lemma 5.2 either $\tau^*(G)\le\frac52$, and Corollary 4.2 gives $\underline Q(T_G)\le2$; or $G\cong2K_3$, so $T_G\cong W\oplus W$ by Lemma 4.1(1), and Theorem 1 of the companion file gives $\underline Q(T_G)=2$.

Finally $Q_F(T_G)\le\underline Q(T_G)$ as in Corollary 4.2. ∎

For $2K_3$ the fractional cover bound gives only $3$: summing the three edge inequalities of a triangle shows that every fractional cover puts weight at least $\frac32$ on each triangle. So the case $2K_3$ genuinely needs Theorem 1 of the companion file.

---

## 6. Further consequences

**Corollary 6.1 (small graphs).** For every properly $3$-coloured graph $G$ with at most $7$ vertices, $Q_F(T_G)=\underline Q(T_G)=\nu(G)$.

*Proof.* If $\nu(G)\le2$, apply Theorem 5.3. Otherwise $\nu(G)=3$, since a matching of size $4$ needs $8$ vertices. Then $G$ has $n\in\{6,7\}$ vertices, $\nu(G)=\lfloor n/2\rfloor$, and the last case of Corollary 4.2 applies. ∎

**Corollary 6.2 (barriers leaving at most three triangles).** Let $G$ be properly $3$-coloured and $U\subseteq V(G)$ such that $G-U$ is the disjoint union of $k\le3$ triangles, $j$ single edges and isolated vertices, and $|U|+k+j=\nu(G)$. Then $Q_F(T_G)=\underline Q(T_G)=\nu(G)$.

*Proof.* By Lemma 4.1(3) applied $|U|$ times, $\underline Q(T_G)\le|U|+\underline Q(T_{G-U})$. By Lemma 4.1(1), $T_{G-U}$ is, up to isomorphism and zero padding, $W^{\oplus k}\oplus\langle1\rangle^{\oplus j}$. Each summand $\langle1\rangle=e\otimes e\otimes e$ is a slice of rank one, so Lemma 2.1 applied $j$ times gives $\underline Q(T_{G-U})\le j+\underline Q(W^{\oplus k})=j+k$ by Theorem 1 of the companion file. Hence $\underline Q(T_G)\le|U|+k+j=\nu(G)$, and Corollary 4.2 gives the rest. ∎

Note that $\nu(G)\le|U|+\nu(G-U)=|U|+k+j$ always holds; the hypothesis is that equality holds.

**Example 6.3.** Let $G$ consist of two disjoint triangles, a vertex $x$ adjacent to one vertex of each triangle, and a vertex $y$ adjacent only to $x$, with any proper $3$-colouring (such colourings exist: colour $x$ with $1$, $y$ with $2$, and colour each triangle so that the neighbour of $x$ does not get colour $1$). Then $\nu(G)=3$: the edge $xy$ and one edge of each triangle form a matching, and a matching of size $4$ would be perfect on the $8$ vertices, hence would contain $xy$ and perfectly match two triangles, which is impossible. The fractional cover bound gives only $\lfloor\tau^*(G)\rfloor=4$ (each triangle needs weight $\frac32$ and the edge $xy$ needs weight $1$ on disjoint vertex sets, while $\frac12$ on the triangles and $1$ on $x$ is a cover). With $U=\{x\}$, $G-U=2K_3\sqcup K_1$, and Corollary 6.2 gives $\underline Q(T_G)=3$.

**Corollary 6.4 (many copies of $W$).** For $k\ge3$,
$$k\le\underline Q(W^{\oplus k})\le\min\big(2k-3,\ \lfloor3k/2\rfloor\big).$$

*Proof.* The lower bound is the restriction in Section 7 of the companion file. Apply Lemma 4.1(3) to $kK_3$, deleting one vertex from each of $k-3$ triangles: what remains is $3K_3\sqcup(k-3)K_2$, and the proof of Corollary 6.2 gives $\underline Q(W^{\oplus k})\le(k-3)+(k-3)+3=2k-3$. The bound $\lfloor3k/2\rfloor$ is Corollary 4.2 with $x\equiv\frac12$. ∎

For $k=4$ this gives $4\le\underline Q(W^{\oplus4})\le5$; the exact value is open.

---

## 7. Remarks on the literature

- Lemma 2.1 appears, with a proof via curves of restrictions, as the slice removal lemma of Hexagon 2612.04195. The proof above uses only Zariski closures and properness of projective space.
- Theorem 3.2 is a Hilbert–Mumford type statement: Lemma 3.1 says, in a combinatorial form, that the unit tensor is semistable for the action of $SL_r^{\,3}$, and the proof of Theorem 3.2 shows that all restrictions of $T$ of format $r\times r\times r$ are unstable in a uniform way when $\tau^*(\Sigma(T))<r$. Bounds of this kind are closely related to the $G$-stable rank of H. Derksen (*The G-stable rank for tensors*, Algebra & Number Theory 16 (2022), 1071–1097; arXiv:2002.08435). We do not claim Theorem 3.2 or Corollary 4.2 as new; we include self-contained proofs, valid in every characteristic.
- Since $\tau^*(G)$ equals the fractional matching number $\nu^*(G)$ by linear programming duality, Corollary 4.2 can also be written $\underline Q(T_G)\le\lfloor\nu^*(G)\rfloor$.
