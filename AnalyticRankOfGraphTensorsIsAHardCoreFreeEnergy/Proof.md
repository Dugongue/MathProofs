# The analytic rank of a graph tensor is a hard-core lattice-gas free energy

## 1. Definitions

Let $G$ be a finite simple graph with $n$ vertices and a proper $3$-colouring $V(G)=V\sqcup H\sqcup D$ (classes may be empty). For $a\in V(G)$ let $N(a)$ be its set of neighbours, and for two classes $X,Y$ let $E(X,Y)$ be the set of edges between them.

**Graph tensor.** Following *Graph Tensors and the Complexity of Geometric, Partition and Analytic Rank* (Hexagon 2612.04195), attach the classes $V,H,D$ to modes $1,2,3$, and give every edge $e$ a *private* coordinate $\pi_e$ in the mode of the colour class containing neither endpoint. So mode $1$ has coordinates $V\sqcup\{\pi_e:e\in E(H,D)\}$, mode $2$ has $H\sqcup\{\pi_e:e\in E(V,D)\}$, and mode $3$ has $D\sqcup\{\pi_e:e\in E(V,H)\}$. Over any field,
$$T_G=\sum_{uv\in E(V,H)}e_u\otimes e_v\otimes e_{\pi_{uv}}+\sum_{uw\in E(V,D)}e_u\otimes e_{\pi_{uw}}\otimes e_w+\sum_{vw\in E(H,D)}e_{\pi_{vw}}\otimes e_v\otimes e_w .$$
Put $P=|E(V,D)|+|E(H,D)|$.

**Bias and analytic rank.** For a tensor $T\in\mathbb F_q^{n_1}\otimes\mathbb F_q^{n_2}\otimes\mathbb F_q^{n_3}$, viewed as a bilinear map $T(x,y,\cdot)$ into $\mathbb F_q^{n_3}$, let
$$Z(T)(\mathbb F_q)=\{(x,y)\in\mathbb F_q^{n_1}\times\mathbb F_q^{n_2}:T(x,y,\cdot)=0\},\qquad \mathrm{bias}_{\mathbb F_q}(T)=q^{-(n_1+n_2)}\#Z(T)(\mathbb F_q),$$
and $\mathrm{AR}_{\mathbb F_q}(T)=-\log_q\mathrm{bias}_{\mathbb F_q}(T)$. Averaging a nontrivial additive character over the third variable shows $\mathrm{bias}_{\mathbb F_q}(T)=\mathbb E_{x,y,z}\,\chi(T(x,y,z))$, so the bias is invariant under permuting the three modes and multiplicative under direct sums (Gowers and Wolf [GW]; Lovett [Lov]).

**Hard-core model.** The independence polynomial $I(G;\lambda)=\sum_{J}\lambda^{|J|}$, the sum over independent sets $J\subseteq V(G)$, is the partition function of the hard-core lattice gas on $G$ at activity $\lambda$. Write $\alpha(G)$ for the independence number and $\tau(G)=n-\alpha(G)$ for the vertex cover number.

**Graph quadric.** For a field $F$ put $Q_G(F)=\{w\in F^{V(G)}:w_aw_b=0\text{ for every edge }ab\}$. This is the zero set of the edge ideal of $G$: the union of the coordinate subspaces spanned by independent sets.

**Lemma 1.1.** $\#Q_G(\mathbb F_q)=I(G;q-1)$.

*Proof.* Group $w$ by its support $J=\{a:w_a\ne0\}$. Then $w\in Q_G$ if and only if $J$ is independent, and each $J$ is the support of exactly $(q-1)^{|J|}$ vectors. ∎

---

## 2. The bias is the hard-core partition function

**Theorem 1.** For every finite field $\mathbb F_q$,
$$\#Z(T_G)(\mathbb F_q)=q^{P-|D|}\,I(G;q-1).$$
Equivalently $\mathrm{bias}_{\mathbb F_q}(T_G)=q^{-n}I(G;q-1)=\Pr_{w\in\mathbb F_q^{V(G)}}[w_aw_b=0\ \forall ab\in E(G)]$ and $\mathrm{AR}_{\mathbb F_q}(T_G)=n-\log_qI(G;q-1)$.

*Proof.* *Kernel equations.* The coefficient of $z_{\pi_{uv}}$ ($uv\in E(V,H)$) in $T_G(x,y,z)$ is $x_uy_v$, and the coefficient of $z_w$ ($w\in D$) is
$$L_w=\sum_{u\in N(w)\cap V}x_u\,y_{\pi_{uw}}+\sum_{v\in N(w)\cap H}x_{\pi_{vw}}\,y_v .$$
So $(x,y)\in Z(T_G)$ if and only if $x_uy_v=0$ for all $uv\in E(V,H)$ and $L_w=0$ for all $w\in D$.

*Splitting the variables.* Call $s=(x_u)_{u\in V}\cup(y_v)_{v\in H}\in\mathbb F_q^{V\sqcup H}$ the vertex variables. The remaining variables are the private ones, and they fall into pairwise disjoint blocks $P_w=\{y_{\pi_{uw}}:u\in N(w)\cap V\}\cup\{x_{\pi_{vw}}:v\in N(w)\cap H\}$, $w\in D$, with $\sum_w|P_w|=P$. Since $D$ is independent, $N(w)\subseteq V\sqcup H$, and $L_w$ is a linear form in the block $P_w$ alone whose coefficient vector is $(s_a)_{a\in N(w)}$.

*Counting.* Fix $s$ with $s_us_v=0$ for all $uv\in E(V,H)$. If $s|_{N(w)}=0$, then $L_w\equiv0$ and the block $P_w$ is free ($q^{|P_w|}$ choices); otherwise $L_w$ is a nonzero linear form ($q^{|P_w|-1}$ choices). This includes $N(w)=\emptyset$, where both sides are $1$. Since $\#\{t\in\mathbb F_q:ts_a=0\ \forall a\in N(w)\}$ equals $q$ if $s|_{N(w)}=0$ and $1$ otherwise, the number of completions of $s$ is
$$q^{P-|D|}\prod_{w\in D}\#\{t_w\in\mathbb F_q:t_ws_a=0\ \forall a\in N(w)\}.$$
Summing over $s$,
$$\#Z(T_G)(\mathbb F_q)=q^{P-|D|}\,\#\{(s,t)\in\mathbb F_q^{V\sqcup H}\times\mathbb F_q^{D}:s_us_v=0\ (uv\in E(V,H)),\ t_ws_a=0\ (w\in D,\ a\in N(w))\}.$$
The edges of $G$ are exactly the edges of $E(V,H)$ and the edges $aw$ with $w\in D$, $a\in N(w)$, so the last set is $Q_G(\mathbb F_q)$ with $w=(s,t)$. Apply Lemma 1.1. Finally $n_1+n_2=|V|+|H|+P$, so $\mathrm{bias}=q^{-(|V|+|H|+P)}q^{P-|D|}I(G;q-1)=q^{-n}I(G;q-1)$. ∎

**Corollary 2.1.**
1. $\mathrm{AR}_{\mathbb F_q}(T_G)$ depends only on $G$, not on the proper $3$-colouring or on the assignment of classes to modes.
2. $\mathrm{AR}_{\mathbb F_q}(T_G)\le\tau(G)$, since $I(G;q-1)\ge\sum_{J\subseteq J_0}(q-1)^{|J|}=q^{\alpha(G)}$ for a maximum independent set $J_0$.
3. $\mathrm{AR}_{\mathbb F_{q^m}}(T_G)=\tau(G)-\log_{q^m}i_\alpha(G)+O(q^{-m})$ as $m\to\infty$, where $i_\alpha(G)$ is the number of maximum independent sets. (Write $Q=q^m$; then $I(G;Q-1)=i_\alpha(G)Q^{\alpha}(1+O(1/Q))$.)
4. For a vertex $v$, with $G-v$ carrying the induced colouring,
$$\mu_G(v):=\mathrm{AR}_{\mathbb F_q}(T_G)-\mathrm{AR}_{\mathbb F_q}(T_{G-v})=1+\log_q\Pr_{w\in Q_G(\mathbb F_q)}[w_v=0]\in[0,1].$$
Indeed $I(G-v;q-1)$ counts the $w\in Q_G(\mathbb F_q)$ with $w_v=0$. For each $c\ne0$, resetting $w_v$ to $0$ maps $\{w\in Q_G:w_v=c\}$ injectively into $\{w\in Q_G:w_v=0\}$, so the probability lies in $[1/q,1]$.
5. $T_{K_3}$ is the W-tensor $e_1e_0e_0+e_0e_1e_0+e_0e_0e_1$ after renaming coordinates, and $\mathrm{bias}_{\mathbb F_q}(W)=(1+3(q-1))/q^3=(3q-2)/q^3$.

**Proposition 2.2 (geometric form).** Let $k$ be any field and regard $Z(T_G)$ and $Q_G$ as varieties over $k$. In the Grothendieck ring of $k$-varieties, $[Z(T_G)]=\mathbb L^{P-|D|}[Q_G]$. In particular, over an algebraically closed field, $\dim Z(T_G)=P-|D|+\alpha(G)$ and the geometric rank of $T_G$ is $\tau(G)$.

*Proof.* For $S\subseteq V\sqcup H$ let $\Sigma_S\subseteq\mathbb A^{V\sqcup H}$ be the locally closed set where $s_a=0$ exactly for $a\in S$, and keep only those $S$ for which $s_us_v=0$ holds on $\Sigma_S$ for all $uv\in E(V,H)$. For each $w\in D$ with $N(w)\not\subseteq S$ fix $a_w\in N(w)\setminus S$. Over $\Sigma_S$ the coefficient $s_{a_w}$ of the private variable $p_{w}$ corresponding to $a_w$ in $L_w$ is invertible, and solving $L_w=0$ for $p_w$ gives an isomorphism between the subset of $Z(T_G)$ lying over $\Sigma_S$ and $\Sigma_S\times\mathbb A^{P-\#\{w:N(w)\not\subseteq S\}}$. Likewise the subset of $Q_G$ whose $(V\sqcup H)$-coordinates lie in $\Sigma_S$ is $\Sigma_S\times\{t\in\mathbb A^D:t_w=0\text{ whenever }N(w)\not\subseteq S\}\cong\Sigma_S\times\mathbb A^{\#\{w:N(w)\subseteq S\}}$. Summing over $S$ gives the identity in the Grothendieck ring, and comparing dimensions stratum by stratum gives $\dim Z(T_G)=P-|D|+\dim Q_G$. Finally $\dim Q_G=\alpha(G)$, and the geometric rank is $(|V|+|H|+P)-\dim Z(T_G)=n-\alpha(G)=\tau(G)$. ∎

The equality of the geometric rank with $\tau(G)$ is one of the results of Hexagon 2612.04195; Corollary 2.1(3) recovers the leading behaviour of the analytic rank over $\mathbb F_{q^m}$ found there. Corollary 2.1(2) is also a consequence of Lovett's inequality between analytic rank and slice rank [Lov] together with the slice rank of $T_G$ computed in the same work.

**Remark 2.3 (subdivisions).** Let $G_0''$ be the double subdivision of a multigraph $G_0$ on vertex set $V_0$ with $m$ edges: each edge $u_ev_e$ becomes a path $u_e-a_e-b_e-v_e$. Colouring $V_0$, the vertices $a_e$ and the vertices $b_e$ with three colours (orienting each edge arbitrarily) is proper. Fix the occupied set $A\subseteq V_0$ and sum over the states of $a_e,b_e$: a path contributes $1$ if both ends are occupied, $1+\lambda$ if exactly one is, and $1+2\lambda$ if neither is. With $\lambda=q-1$ these are $1,q,2q-1$, so
$$I(G_0'';q-1)=\sum_{A\subseteq V_0}(q-1)^{|A|}\prod_{e}M_q(\sigma_A(u_e),\sigma_A(v_e)),\qquad M_q=\begin{pmatrix}1&q\\ q&2q-1\end{pmatrix},$$
where $\sigma_A(u)$ indicates whether $u\in A$ (first row and column: occupied). By Theorem 1 this is, up to the factor $q^{P-|D|}$, the count $\#Z(T_{G_0''})(\mathbb F_q)$. This explains the two-spin system with interaction matrix $M_q$ that appears for subdivided graphs in Hexagon 2612.04195: it is the hard-core model with the subdivision vertices summed out.

---

## 3. Field extension equals twin blow-up

Let $G[k]$ have vertex set $V(G)\times[k]$, with $(u,i)\sim(v,j)$ if and only if $uv\in E(G)$, coloured by the colour of the first coordinate; this colouring is proper.

**Theorem 2.**
1. $I(G[k];x)=I(G;(1+x)^k-1)$ as polynomials.
2. $\mathrm{bias}_{\mathbb F_q}(T_{G[k]})=\mathrm{bias}_{\mathbb F_{q^k}}(T_G)$ and $\mathrm{AR}_{\mathbb F_q}(T_{G[k]})=k\cdot\mathrm{AR}_{\mathbb F_{q^k}}(T_G)$.

*Proof.* (1) A set $J\subseteq V(G)\times[k]$ is independent if and only if its projection $J'\subseteq V(G)$ is independent. For fixed independent $J'$, the sets $J$ with projection $J'$ are obtained by choosing a nonempty subset of $\{u\}\times[k]$ for each $u\in J'$, which contributes $\prod_{u\in J'}((1+x)^k-1)$.
(2) By Theorem 1 and (1), $\mathrm{bias}_{\mathbb F_q}(T_{G[k]})=q^{-kn}I(G[k];q-1)=(q^k)^{-n}I(G;q^k-1)=\mathrm{bias}_{\mathbb F_{q^k}}(T_G)$. Taking $-\log_q$ gives the second identity. ∎

Since $\alpha(G[k])=k\,\alpha(G)$, we get $\tau(G[k])=k\tau(G)$, and Corollary 2.1(3) becomes $\mathrm{AR}_{\mathbb F_q}(T_{G[k]})/k\to\tau(G)$ as $k\to\infty$ at a fixed field: convergence along field extensions turns into convergence along blow-ups.

---

## 4. Approximate counting

An FPTAS (deterministic) or FPRAS (randomised) for a quantity is an algorithm that outputs a number within a factor $1\pm\varepsilon$ of it in time polynomial in the input size and $1/\varepsilon$. Since $\mathrm{AR}=-\log_q\mathrm{bias}$, this is the same as approximating the analytic rank to within an additive $O(\varepsilon)$. The input is a properly $3$-coloured graph $G$, from which $T_G$ is built in linear time. For $\Delta\ge3$ let $\lambda_c(\Delta)=(\Delta-1)^{\Delta-1}/(\Delta-2)^{\Delta}$, the uniqueness threshold of the hard-core model on the $\Delta$-regular tree; thus $\lambda_c(3)=4$, $\lambda_c(4)=27/16$, $\lambda_c(5)=256/243$ and $\lambda_c(\Delta)<1$ for $\Delta\ge6$.

**Cited theorems.**
- [W] D. Weitz, *Counting independent sets up to the tree threshold*, STOC 2006, 140–149, Corollary 2.8: for every $\Delta\ge3$ and $0<\lambda<\lambda_c(\Delta)$ there is a deterministic FPTAS for $I(G;\lambda)$ on graphs of maximum degree at most $\Delta$.
- [SS] A. Sly and N. Sun, *Counting in two-spin models on $d$-regular graphs*, Ann. Probab. 42 (2014), 2383–2416, Theorem 1: for $d\ge3$ and $\lambda>\lambda_c(d)$, unless NP $=$ RP there is no FPRAS for the hard-core partition function at activity $\lambda$ on $d$-regular graphs. The same statement was proved independently by A. Galanis, D. Štefankovič and E. Vigoda, *Inapproximability of the partition function for the antiferromagnetic Ising and hard-core models*, Combin. Probab. Comput. 25 (2016), 500–559.
- [B] Brooks' theorem: a connected graph of maximum degree $3$ other than $K_4$ is $3$-colourable, and such a colouring can be found in polynomial time (L. Lovász, *Three short proofs in graph theory*, J. Combin. Theory Ser. B 19 (1975), 269–271).

**Theorem 3.**
1. *(Algorithm.)* If $q$ is a prime power and $\Delta\ge3$ with $q-1<\lambda_c(\Delta)$, there is a deterministic FPTAS for $\mathrm{bias}_{\mathbb F_q}(T_G)$ on properly $3$-coloured graphs of maximum degree at most $\Delta$. This covers $q=2$ with $\Delta\le5$, and $q\in\{3,4\}$ with $\Delta=3$. For maximum degree at most $2$ the bias is computable exactly in polynomial time for every $q$.
2. *(Hardness for every field.)* Let $(k,\Delta_q)=(3,9)$ if $q=2$, $(2,6)$ if $q\in\{3,4,5\}$, and $(1,3)$ if $q\ge7$. Unless NP $=$ RP, there is no FPRAS for $\mathrm{bias}_{\mathbb F_q}(T_G)$ on properly $3$-coloured graphs of maximum degree at most $\Delta_q$.

*Proof.* (1) By Theorem 1, $\mathrm{bias}_{\mathbb F_q}(T_G)=q^{-n}I(G;q-1)$, so [W] with $\lambda=q-1$ applies; note $1<256/243$ and $3<4$. If the maximum degree is at most $2$, $G$ is a disjoint union of paths and cycles, $I$ is multiplicative over components, and with the transfer matrix $M=\begin{pmatrix}1&\lambda\\ 1&0\end{pmatrix}$ one has $I(C_\ell;\lambda)=\operatorname{tr}M^\ell$ for a cycle of length $\ell\ge3$ and $I(P_\ell;\lambda)=(1,\lambda)\,M^{\ell-1}(1,1)^{\mathsf T}$ for a path with $\ell$ vertices, both computable in polynomial time.

(2) Put $\lambda'=q^k-1$; this is $7$ for $q=2$, $8,15,24$ for $q=3,4,5$, and $q-1\ge6$ for $q\ge7$, so always $\lambda'>4=\lambda_c(3)$. Suppose an FPRAS $\mathcal A$ existed. Given a $3$-regular graph $G$, remove its $c$ components isomorphic to $K_4$ (each has $I(K_4;\lambda')=1+4\lambda'$) and call the rest $G'$. Colour $G'$ properly with three colours in polynomial time [B], form $G'[k]$ (properly $3$-coloured, maximum degree $3k=\Delta_q$, size $O(k^2|G|)$), and output $(1+4\lambda')^c\,q^{k|V(G')|}\,\mathcal A(T_{G'[k]})$. By Theorems 1 and 2, $q^{k|V(G')|}\mathrm{bias}_{\mathbb F_q}(T_{G'[k]})=I(G'[k];q-1)=I(G';\lambda')$, and $I$ is multiplicative over components, so the output approximates $I(G;\lambda')$ within $1\pm\varepsilon$ with the success probability of $\mathcal A$. This is an FPRAS for the hard-core partition function at activity $\lambda'>\lambda_c(3)$ on $3$-regular graphs, which contradicts [SS, Theorem 1] unless NP $=$ RP. ∎

Hence, for every fixed finite field, approximating the analytic rank of graph tensors of bounded degree is hard, while for $q\le4$ and small degree it is easy: the size of the field plays the role of the activity of the hard-core gas. The remaining cases are $q=2$ with $\Delta\in\{6,7,8\}$, $q\in\{3,4\}$ with $\Delta\in\{4,5\}$, and $q=5$ with $\Delta\in\{3,4,5\}$; for $q=5$, $\Delta=3$ the activity $4$ equals $\lambda_c(3)$, where neither [W] nor [SS] applies.

**Exact counting over $\mathbb F_2$.** By Theorem 1, $2^n\,\mathrm{bias}_{\mathbb F_2}(T_G)$ is the number of independent sets of $G$. Counting independent sets in bipartite graphs is #P-complete (J. S. Provan and M. O. Ball, *The complexity of counting cuts and of computing the probability that a graph is connected*, SIAM J. Comput. 12 (1983), 777–788), and bipartite graphs are properly $3$-coloured, so computing $\mathrm{bias}_{\mathbb F_2}(T_G)$ exactly is #P-hard.

**The subdivided two-spin system.** By Remark 2.3 the bias of $T_{G_0''}$ is the partition function of the two-spin system on $G_0$ with vertex weight $\lambda=q-1$ for occupied vertices and edge matrix $M_q$. After dividing $M_q$ by $q$, the tree recursion for $d$ children is
$$f_d(x)=(q-1)\Big(\frac{x+q}{qx+2q-1}\Big)^{d},$$
a decreasing function of $x\ge0$ with a unique positive fixed point $\hat x_d$. A direct differentiation gives
$$|f_d'(\hat x_d)|=\frac{d\,(q-1)^2\,\hat x_d}{(\hat x_d+q)(q\hat x_d+2q-1)} .$$
The condition $|f_d'(\hat x_d)|\le1$ is the standard uniqueness criterion for antiferromagnetic two-spin systems on the infinite $(d+1)$-regular tree (L. Li, P. Lu and Y. Yin, *Correlation decay up to uniqueness in spin systems*, SODA 2013; arXiv:1111.7064). Hexagon 2612.04195 asks whether this system is in the non-uniqueness regime for all sufficiently large degree.

**Proposition 4.1.**
1. For every prime power $q$, $|f_d'(\hat x_d)|\to0$ as $d\to\infty$. So the uniqueness criterion holds at all sufficiently large $d$.
2. For every real $q\ge67$, $|f_3'(\hat x_3)|>1$.

*Proof.* (1) For $x\ge0$, $(x+q)/(qx+2q-1)\le c:=q/(2q-1)<1$, since this is equivalent to $(2q-1)x\le q^2x$. Hence $\hat x_d=f_d(\hat x_d)\le(q-1)c^d$, and since $(\hat x_d+q)(q\hat x_d+2q-1)\ge q(2q-1)$,
$$|f_d'(\hat x_d)|\le\frac{d(q-1)^3c^d}{q(2q-1)}\to0 .$$

(2) For $d=3$, $|f_3'(\hat x_3)|>1$ is equivalent to $Q(\hat x_3)<0$, where
$$Q(t)=(t+q)(qt+2q-1)-3(q-1)^2t=qt^2-(2q^2-8q+4)t+2q^2-q,$$
a convex quadratic. Let $\psi(t)=t(qt+2q-1)^3-(q-1)(t+q)^3=(qt+2q-1)^3\,(t-f_3(t))$. As $t-f_3(t)$ is strictly increasing, $\hat x_3\in(a,b)$ whenever $\psi(a)<0<\psi(b)$.
- $\psi(q)=q(q^2+2q-1)^3-8(q-1)q^3>q^7-8q^4>0$.
- $\psi(3/2)<0$ is equivalent to $3(7q-2)^3<2(q-1)(2q+3)^3$. For $q\ge67$ the left side is below $3\cdot343\,q^3=1029\,q^3$ and the right side exceeds $16(q-1)q^3\ge1056\,q^3$.
- $Q(3/2)=-q^2+\tfrac{53}{4}q-6<0$ for $q\ge14$, and $Q(q)=-q^3+10q^2-5q<0$ for $q\ge10$.

So $\hat x_3\in(3/2,q)$, and by convexity $Q<0$ on $[3/2,q]$; hence $Q(\hat x_3)<0$. ∎

So for every $q$ the subdivided system satisfies the uniqueness criterion at all large degrees, while for large $q$ it violates it at $d=3$ (the $4$-regular tree). Theorem 3(2) shows that, independently of this, graph tensors as a whole are not in a correlation-decay regime for any fixed field.

---

## 5. The Bethe lattice: the marginal analytic rank feels the hard-core transition

Let $b\ge1$ and let $\mathbb T_L$ be the complete $b$-ary tree of depth $L$ with root $\rho$ (the root and every internal vertex have $b$ children; $\mathbb T_0$ is one vertex). Trees are bipartite, so they carry proper $3$-colourings, and by Corollary 2.1(1) the choice is irrelevant. Let $\lambda=q-1$, and define the marginal analytic rank of the root
$$\mu_L(q)=\mathrm{AR}_{\mathbb F_q}(T_{\mathbb T_L})-\mathrm{AR}_{\mathbb F_q}(T_{\mathbb T_L-\rho})\in[0,1].$$
Put $\lambda_c(1)=\infty$ and $\lambda_c(b)=b^b/(b-1)^{b+1}$ for $b\ge2$; this is $\lambda_c(\Delta)$ of Section 4 with $\Delta=b+1$.

**Lemma 5.1.** $\mu_L(q)=1-\log_q(1+x_L)$, where $x_0=\lambda$ and $x_{L+1}=f(x_L)$ with $f(x)=\lambda/(1+x)^b$.

*Proof.* By Corollary 2.1(4), $\mu_L=1-\log_q\big(I(\mathbb T_L)/I(\mathbb T_L-\rho)\big)$, all at activity $\lambda$. Splitting on whether $\rho$ is occupied, $I(\mathbb T_L)=I(\mathbb T_L-\rho)+\lambda I(\mathbb T_L-N[\rho])$. Here $\mathbb T_L-\rho$ consists of $b$ copies of $\mathbb T_{L-1}$, and $\mathbb T_L-N[\rho]$ of $b$ copies of $\mathbb T_{L-1}$ minus its root. So $I(\mathbb T_L)/I(\mathbb T_L-\rho)=1+x_L$ with $x_L=\lambda\big(I(\mathbb T_{L-1}-\rho)/I(\mathbb T_{L-1})\big)^b=\lambda/(1+x_{L-1})^b$, and $x_0=\lambda$ since $I(\mathbb T_0)=1+\lambda$. ∎

**Theorem 4.**
1. If $q-1\le\lambda_c(b)$, then $\mu_L(q)\to1-\log_q(1+x^*)$, where $x^*$ is the unique positive root of $x(1+x)^b=q-1$.
2. If $q-1>\lambda_c(b)$ (so $b\ge2$), then $\mu_{2L}(q)\to1-\log_q(1+x_+)$ and $\mu_{2L+1}(q)\to1-\log_q(1+x_-)$, where $x_-<x^*<x_+$ are given by $x_\mp=e^{\mp b\theta}\sinh\theta/\sinh((b-1)\theta)$ and $\theta>0$ is the unique solution of
$$q-1=\Lambda_b(\theta):=\frac{\sinh\theta\,\sinh^b(b\theta)}{\sinh^{b+1}((b-1)\theta)} .$$
The two limits differ, so $\mu_L(q)$ oscillates with period $2$.
3. For $b=2$, $\lambda_c=4$: $\mu_L$ converges if and only if $q\le5$. At $q=5$ one has $x^*=1$ and the limit is $1-\log_52$. For $q\ge7$, $x_\pm=\tfrac12\big((q-3)\pm\sqrt{(q-1)(q-5)}\big)$, so $x_+x_-=1$. For $q=2$, $1+x^*$ is the real root $\psi$ of $\psi^3=\psi^2+1$. For $b=1$ (paths) the limit always exists and $1+x^*=\tfrac12(1+\sqrt{4q-3})$.
4. $(b,q)=(2,5)$ is the only pair with $b\ge2$, $q$ a prime power and $q-1=\lambda_c(b)$. Over $\mathbb F_2$, $\mu_L$ converges if and only if $b\le4$; over $\mathbb F_3$, $\mathbb F_4$ and $\mathbb F_5$ if and only if $b\le2$; over $\mathbb F_q$ with $q\ge7$ only for $b=1$.

*Proof.* *Monotone subsequences.* $f$ is strictly decreasing on $[0,\infty)$ with $f(0)=\lambda$, so $g=f\circ f$ is strictly increasing. Since $x\mapsto x-f(x)$ increases strictly from $-\lambda$ to $\infty$, $f$ has a unique fixed point $x^*$, and $x^*<\lambda$ because $\lambda-f(\lambda)>0$. As $f$ is decreasing, $x_{2L}>x^*>x_{2L+1}$ for all $L$. From $x_2=f(x_1)<f(0)=x_0$ and monotonicity of $g$, $(x_{2L})$ is decreasing; from $x_3=f(x_2)>f(x_0)=x_1$, $(x_{2L+1})$ is increasing. Hence $x_{2L}\to A\ge x^*$ and $x_{2L+1}\to B\le x^*$, with $B=f(A)$ and $A=f(B)$ by continuity.

*Two-cycles of $f$.* Let $x<y$ with $f(x)=y$, $f(y)=x$, i.e. $y(1+x)^b=x(1+y)^b=\lambda$. Then $y/x=((1+y)/(1+x))^b$. For $b=1$ this forces $x=y$, so there are no two-cycles. For $b\ge2$ write $(1+y)/(1+x)=e^{2\theta}$ with $\theta>0$, so $y=e^{2b\theta}x$. Solving $1+e^{2b\theta}x=e^{2\theta}(1+x)$ gives
$$x=\frac{e^{2\theta}-1}{e^{2b\theta}-e^{2\theta}}=e^{-b\theta}\frac{\sinh\theta}{\sinh((b-1)\theta)},\qquad y=e^{b\theta}\frac{\sinh\theta}{\sinh((b-1)\theta)} .$$
Conversely, for every $\theta>0$ these $x<y$ satisfy, by the identities $\sinh((b-1)\theta)+e^{\mp b\theta}\sinh\theta=e^{\mp\theta}\sinh(b\theta)$ (expand the exponentials),
$$1+x=e^{-\theta}\frac{\sinh b\theta}{\sinh(b-1)\theta},\qquad1+y=e^{\theta}\frac{\sinh b\theta}{\sinh(b-1)\theta},$$
hence $y(1+x)^b=x(1+y)^b=\Lambda_b(\theta)$. So two-cycles at activity $\lambda$ correspond bijectively to solutions $\theta>0$ of $\Lambda_b(\theta)=\lambda$.

*$\Lambda_b$ is an increasing bijection $(0,\infty)\to(\lambda_c(b),\infty)$ for $b\ge2$.* As $\theta\to0$, $\Lambda_b(\theta)\to b^b/(b-1)^{b+1}$; as $\theta\to\infty$, $\Lambda_b(\theta)\sim e^{2\theta}$. With $\phi(u)=u\coth u$,
$$\frac{d}{d\theta}\ln\Lambda_b=\theta^{-1}\big[\phi(\theta)+b\,\phi(b\theta)-(b+1)\,\phi((b-1)\theta)\big].$$
On $(0,\infty)$, $\phi'(u)=(\sinh u\cosh u-u)/\sinh^2u>0$ and $\phi''(u)=2(u\coth u-1)/\sinh^2u>0$. By convexity, $\frac1{b+1}\phi(\theta)+\frac b{b+1}\phi(b\theta)\ge\phi\big(\frac{1+b^2}{b+1}\theta\big)$, and $\frac{1+b^2}{b+1}>b-1$, so by monotonicity this exceeds $\phi((b-1)\theta)$. Hence $\Lambda_b'>0$.

*Conclusion.* If $\lambda\le\lambda_c(b)$ there is no two-cycle, so $A=B$, and then $A=f(A)=x^*$; this proves (1). If $\lambda>\lambda_c(b)$ there is exactly one two-cycle $x_-<x_+$, and it straddles $x^*$. The fixed points of $g$ are $x_-,x^*,x_+$. Since $x_+=f(x_-)<f(0)=x_0$ and $g$ is increasing, $x_{2L}=g^L(x_0)>g^L(x_+)=x_+$ for all $L$, so $A\ge x_+$; as $A$ is a fixed point of $g$, $A=x_+$ and $B=f(x_+)=x_-$. This proves (2).

*(3).* For $b=2$, $\Lambda_2(\theta)=\sinh^2(2\theta)/\sinh^2\theta=4\cosh^2\theta$, so $\lambda_c(2)=4$, $x_\mp=e^{\mp2\theta}$, and $x_++x_-=2\cosh2\theta=\Lambda_2(\theta)-2=q-3$. At $q=5$, $x(1+x)^2=4$ has the root $x=1$. For $q=2$, $x(1+x)^2=1$ becomes $\psi^3-\psi^2-1=0$ with $\psi=1+x$. For $b=1$, $x(1+x)=q-1$.

*(4).* Since $\gcd(b,b-1)=1$, $\lambda_c(b)$ is an integer only if $(b-1)^{b+1}=1$, i.e. $b=2$, giving $q=5$. Moreover $\lambda_c(b)=\frac{1}{b-1}\big(1+\frac1{b-1}\big)^{b-1}\frac{b}{b-1}<\frac{e\,b}{(b-1)^2}$, which is less than $1$ for $b\ge5$ and less than $2$ for $b\ge4$; also $\lambda_c(3)=27/16$ and $\lambda_c(4)=256/243$. Comparing with $\lambda=1$ ($q=2$), $\lambda\in\{2,3,4\}$ ($q=3,4,5$) and $\lambda\ge6>\lambda_c(2)$ ($q\ge7$) gives the list. ∎

So over $\mathbb F_q$ the root's marginal analytic rank on deep binary trees converges for $q\le5$ and oscillates with period $2$ for $q\ge7$, and $\mathbb F_5$ is exactly critical. This oscillation along tree depth at a fixed field is of a different nature from the oscillation of analytic rank along field extensions: for graph tensors the latter never occurs, by Corollary 2.1(3).

---

## References

- [GW] W. T. Gowers and J. Wolf, *Linear forms and higher-degree uniformity for functions on $\mathbb F_p^n$*, Geom. Funct. Anal. 21 (2011), 36–69.
- [Lov] S. Lovett, *The analytic rank of tensors and its applications*, Discrete Analysis 2019:7.
- [W] D. Weitz, *Counting independent sets up to the tree threshold*, Proc. 38th ACM STOC (2006), 140–149.
- [SS] A. Sly and N. Sun, *Counting in two-spin models on $d$-regular graphs*, Ann. Probab. 42 (2014), 2383–2416; arXiv:1203.2602.
- A. Galanis, D. Štefankovič and E. Vigoda, *Inapproximability of the partition function for the antiferromagnetic Ising and hard-core models*, Combin. Probab. Comput. 25 (2016), 500–559; arXiv:1203.2226.
- L. Li, P. Lu and Y. Yin, *Correlation decay up to uniqueness in spin systems*, Proc. SODA 2013; arXiv:1111.7064.
- L. Lovász, *Three short proofs in graph theory*, J. Combin. Theory Ser. B 19 (1975), 269–271.
- J. S. Provan and M. O. Ball, *The complexity of counting cuts and of computing the probability that a graph is connected*, SIAM J. Comput. 12 (1983), 777–788.
- *Graph Tensors and the Complexity of Geometric, Partition and Analytic Rank*, Hexagon 2612.04195.
