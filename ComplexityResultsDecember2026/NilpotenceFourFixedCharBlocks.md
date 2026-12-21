# Fixed-characteristic polynomial ideal counting for bounded cubic blocks

**Status:** Informal, for review. This is a direct application of Lauder–Wan finite-field point counting to the bounded-block nilpotence-four formula; no novelty claim is made.

Fix a prime $p$ and a positive block bound $c$. Let $q=p^a$ vary, with $\mathbb F_q$ supplied by an irreducible-polynomial representation. Let $F$ be a finite commutative local Gorenstein $\mathbb F_q$-algebra with $\mathfrak m^4=0$ and socle $S=\mathfrak m^3$. Put $V=\mathfrak m/\mathfrak m^2$, $W=\mathfrak m^2/S$, $v=\dim V$, $w=\dim W$. Assume a supplied, multiplication-table-verifiable decomposition of the active symmetric cubic map
\[
E=V/K=\bigoplus_{i=1}^m E_i,
\quad W=\bigoplus_{i=1}^m W_i,
\quad B(E_i,E_j)=0\ (i\ne j),
\quad B(E_i,E_i)\subseteq W_i,
\quad\dim E_i,\dim W_i\le c.
\]
The number $m$ of blocks and the total middle-layer dimension $w$ are unrestricted.

**Theorem.** For fixed $p,c$, all dimension-wise ideal counts $I_d(F)$, and corresponding optimal zero-rectangle counts of its Frobenius multiplication tensor, are computable deterministically in time polynomial in the input multiplication-table bit length and $\log q$. The assertion allows $q=p^a$ and $w$ to grow.

**Proof.** The Frobenius pairing and associativity give $\dim K=v-w$ and $B(K,V)=0$. The standard submodule classification of $\mathfrak m/S$ yields
\[
I_d(F)=\sum_{Z\le W}q^{(d-1-z)(w-z)}
{\dim K_Z\brack d-1-z}_q,
\qquad z=\dim Z,
\quad K_Z=\{u\in V:B(V,u)\subseteq Z\},
\]
with out-of-range terms omitted. Output-disjoint blocks imply
$\dim K_Z=v-w+\sum_i k_i(Z\cap W_i)$,
where $k_i(L)=\dim\{u\in E_i:B(E_i,u)\subseteq L\}$.

For each block, local dimension $\ell$, and formal variable $X$, define
$S_{i,\ell}(X)=\sum_{L\le W_i,\,\dim L=\ell}X^{k_i(L)}$.
The local subspace-lattice Möbius transform, aggregated by dimension, is
\[
H_i(s,X)=\sum_{b=0}^{\dim W_i}s^b
\sum_{\ell=0}^{b}(-1)^{b-\ell}q^{\binom{b-\ell}{2}}
{\dim W_i-\ell\brack b-\ell}_q S_{i,\ell}(X).
\]
With $H=\prod_iH_i$, the distribution of total local kernel dimension among global $z$-subspaces is
\[
P_z(X)=\sum_{a'=0}^{z}{w-a'\brack z-a'}_q[s^{a'}]H(s,X).
\]
This identity follows by expanding the local Möbius sums: after choosing local subspaces $A_i\le W_i$ with direct-sum dimension $a'$, there are ${w-a'\brack z-a'}_q$ global $z$-subspaces containing $\bigoplus_i A_i$. If $P_z(X)=\sum_t N_{z,t}X^t$, substitute $\dim K_Z=v-w+t$ in the ideal formula and sum over $z,t$. All polynomial convolutions and Gaussian coefficients have polynomial cost in $v,w,\log q$.

It remains to compute each $S_{i,\ell}$. Because $\dim W_i\le c$, its $\ell$-subspaces lie in a fixed-dimensional Grassmannian. Cover that Grassmannian by its finitely many standard row-reduced affine charts. On each chart, the entries of the matrix testing $B(E_i,u)\subseteq L$ are polynomials of degree bounded solely by $c$ in a bounded number of variables. The condition $k_i(L)=t$ is a Boolean combination of vanishing/nonvanishing of a bounded collection of bounded-degree minors. By inclusion–exclusion, the number of $\mathbb F_q$ points in each rank stratum reduces to finitely many point counts of affine varieties with fixed numbers of variables, equations, and degrees. [Lauder and Wan, Theorem 1 and Corollary 2](https://arxiv.org/pdf/math/0612147#page=2) provide a deterministic algorithm polynomial in $\log q$ for each such count when the characteristic $p$ and these geometric parameters are fixed, without a nonsingularity assumption. Therefore all local polynomials $S_{i,\ell}$ are computable in deterministic polynomial $\log q$ time. There are $m\le w$ blocks, so the global aggregation remains polynomial. ∎

**Scope.** This theorem depends on the supplied block decomposition and fixed $p,c$. For unbounded block dimension, the number of geometric variables and minor degrees grow, so the cited Lauder–Wan bound does not give polynomial input-time complexity. For variable large characteristic and $c\le3$, separate plane-curve arguments give a Las Vegas polynomial algorithm; for $c\le2$, elementary polynomial root counting gives a deterministic one.
