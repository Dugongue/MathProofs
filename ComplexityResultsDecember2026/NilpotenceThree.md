# Exact ideal counts at radical nilpotence three

**Status:** Informal, for review; proved by an elementary classification of ideals. This is a sufficient tractability theorem for local Gorenstein multiplication tensors. A prior-art search is still needed before claiming originality.

Let $F$ be a finite-dimensional commutative local Gorenstein algebra over $k=\mathbb F_q$, with residue field $k$, dimension $N\ge2$, maximal ideal $\mathfrak m$, and $\mathfrak m^3=0$. Let $I_d(F)$ be the number of ideals of $k$-dimension $d$.

**Theorem.** For $1\le d\le N-1$,
\[
 I_d(F)=\binom{N-2}{d-1}_q,
\]
where the right side is a Gaussian binomial coefficient. Also $I_0(F)=I_N(F)=1$. Thus every ideal count in this class is computable in polynomial time in $N$ and $\log q$ from the dimension alone.

**Proof.** First suppose $\mathfrak m^2\ne0$. Since $\mathfrak m^3=0$, the nonzero ideal $\mathfrak m^2$ lies in the socle $\operatorname{Ann}(\mathfrak m)$. Gorenstein means that socle has dimension one, so $\mathfrak m^2=ks$ for a nonzero $s$. Choose a complement $V$ of $ks$ in $\mathfrak m$. Multiplication on $V$ is a symmetric bilinear map $\beta:V\times V\to ks$. Its radical is zero: if $vV=0$, then also $v\mathfrak m=0$ because $v\mathfrak m^2=0$, hence $v\in\operatorname{Ann}(\mathfrak m)=ks$, contradicting $v\in V$ unless $v=0$.

Every nonzero proper ideal $I$ contains $ks$. Indeed $I\subseteq\mathfrak m$, since any element outside $\mathfrak m$ is a unit. If $I\subseteq ks$, then $I=ks$. Otherwise choose $u=v+as\in I$ with $v\ne0$. By nondegeneracy of $\beta$, some $w\in V$ has $wu\ne0$, and $wu\in ks\cap I$, so $ks\subseteq I$. Conversely, for every subspace $U\subseteq V$, the subspace $ks\oplus U$ is an ideal: $\mathfrak m U\subseteq ks$ and $\mathfrak m s=0$. These constructions are inverse between proper nonzero ideals of dimension $d$ and $(d-1)$-dimensional subspaces of $V$, which has dimension $N-2$. This gives the formula.

If $\mathfrak m^2=0$, then $\mathfrak m$ itself is the socle, so Gorenstein forces $\dim\mathfrak m=1$ and $N=2$. The ideals are $0,\mathfrak m,F$, exactly as the formula states. ∎

**Tensor corollary.** Choose a Frobenius functional $\theta:F\to k$ giving the perfect pairing $\langle u,v\rangle=\theta(uv)$, and set $T(u,v,w)=\theta(uvw)$. A zero rectangle $(U,V)$ with dimensions $(d,N-d)$ satisfies $T(U,V,F)=0$ exactly when $U$ is an ideal and $V=U^\perp$. The unit contraction first gives $V\subseteq U^\perp$, and dimension forces equality. Then $T(U,U^\perp,F)=0$ is equivalent to $FU\subseteq U$. Hence the same Gaussian formula counts all optimal zero rectangles of each dimension. 

**Remaining threshold.** This proof gives tractability for $\mathfrak m^3=0$ and does not classify $\mathfrak m^4=0$ or $\mathfrak m^5=0$. The argument does not establish a hardness transition. The exact transition remains open.
