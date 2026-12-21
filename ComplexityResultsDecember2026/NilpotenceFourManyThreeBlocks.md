# Variable-field polynomial ideal counts for unbounded sums of cubic blocks

**Status:** Informal, for review. This extends the bounded-block nilpotence-four algorithm to variable finite fields when every active block has dimension at most three. The only deep external ingredient is smooth plane-cubic point counting; no novelty claim is made.

Let $F$ be a finite commutative local Gorenstein $\mathbb F_q$-algebra with $\mathfrak m^4=0$ and socle $S=\mathfrak m^3$. Put $V=\mathfrak m/\mathfrak m^2$ and $W=\mathfrak m^2/S$, of dimensions $v,w$. The multiplication map $B:V\times V\to W$ factors through its active $w$-dimensional quotient $E=V/K$, where $\dim K=v-w$. Assume a supplied, table-verifiable direct-sum decomposition
\[
E=\bigoplus_{i=1}^m E_i,\qquad W=\bigoplus_{i=1}^m W_i,
\quad B(E_i,E_j)=0\ (i\ne j),\quad B(E_i,E_i)\subseteq W_i,
\quad\dim E_i,\dim W_i\le3.
\]
There is no bound on $m$ or $w$.

**Theorem.** Under this structural promise, every dimension-wise ideal count of $F$ is computable by a Las Vegas algorithm polynomial in the multiplication-table bit length and $\log q$. The same holds for corresponding optimal zero-rectangle counts of the Frobenius multiplication tensor. For block dimensions at most two, the algorithm is deterministic polynomial time.

**Global aggregation proof.** Every nonzero proper ideal contains $S$, and the standard graph-of-a-map count gives
\[
I_d(F)=\sum_{Z\le W}q^{(d-1-z)(w-z)}{\dim K_Z\brack d-1-z}_q,
\quad z=\dim Z,\quad
K_Z=\{u\in V:B(V,u)\subseteq Z\},
\]
with negative lower Gaussian indices omitted. Output-disjoint blocks imply
$\dim K_Z=v-w+\sum_i k_i(Z\cap W_i)$, where
$k_i(L)=\dim\{u\in E_i:B(E_i,u)\subseteq L\}$.
For each block and local dimension $\ell$, set
$S_{i,\ell}(X)=\sum_{L\le W_i,\,\dim L=\ell}X^{k_i(L)}$.
These few polynomials suffice to aggregate all global subspaces. Define
\[
H_i(s,X)=\sum_{a=0}^{\dim W_i}s^a
\sum_{\ell=0}^{a}(-1)^{a-\ell}q^{\binom{a-\ell}{2}}
{\dim W_i-\ell\brack a-\ell}_q S_{i,\ell}(X),
\quad H(s,X)=\prod_iH_i(s,X).
\]
This is Möbius inversion on each local subspace lattice, summed over all local subspaces of a given dimension. Expanding the product and counting global $z$-subspaces containing the resulting direct sum of local subspaces gives
\[
P_z(X):=\sum_{\substack{Z\le W\\\dim Z=z}}X^{\sum_i k_i(Z\cap W_i)}
=\sum_{a=0}^z{w-a\brack z-a}_q[s^a]H(s,X).
\]
If $P_z(X)=\sum_t n_{z,t}X^t$, then
\[
I_d(F)=\sum_{z=0}^{\min(w,d-1)}q^{(d-1-z)(w-z)}
\sum_t n_{z,t}{v-w+t\brack d-1-z}_q.
\]
These polynomial convolutions and Gaussian coefficients have polynomial degree, coefficient bit length, and arithmetic cost in $v,w,\log q$.

**Computing the local polynomials.** For a block with output dimension at most one, list its zero and full subspaces. In output dimension two, its lines form $\mathbb P^1(\mathbb F_q)$. The local kernel dimension is the corank of an at-most-$2\times2$ symmetric matrix pencil linear in projective coordinates. Its rank-zero locus is linear and rank-at-most-one locus is a binary quadratic, so root counts use degree-at-most-two gcds; compute $x^q\bmod f$ by repeated squaring, without expanding $x^q-x$.

In output dimension three, lines and planes are each parameterized by $\mathbb P^2(\mathbb F_q)$. For a plane $L=\ker\lambda$, the kernel is the radical of the at-most-$3\times3$ symmetric matrix of $\lambda\circ B_i$, linear in $[\lambda]$. For a line $L=kz$, the condition $B_i(E_i,u)\subseteq kz$ is $z\wedge B_i(e_j,u)=0$ for each basis vector $e_j$; these give an at-most-$9\times3$ matrix linear in $[z]$. The rank-at-most-$h$ loci are therefore common zero sets in $\mathbb P^2$ of a constant number of homogeneous minors of degree at most three. Their point counts determine every $S_{i,\ell}(X)$.

For completeness, a constant-degree system of plane equations is counted as follows. Take their homogeneous gcd $g$, which has degree at most three. The residual common zero set is finite: factor one residual equation and, for each irreducible factor, intersect with another residual equation not divisible by it; Bézout bounds each intersection by nine points. Constant-degree resultant elimination and Las Vegas finite-field root factoring list these points. Factor the curve $g=0$ into degree-at-most-three components. Lines and conics have elementary rational-point counts; a singular geometrically irreducible cubic is rational by projection from its unique singular point, with $q$, $q+1$, or $q+2$ points according to its tangent cone; geometrically reducible components and their intersections have bounded-degree point sets. A smooth cubic has a rational point over $\mathbb F_q$ (found by random-line intersection in expected polynomial time) and its point count follows from [Schoof's polynomial-time elliptic-curve algorithm](https://www.numdam.org/item/JTNB_1995__7_1_219_0/). Thus the local rank strata can all be counted in Las Vegas polynomial $\log q$ time. This completes the global algorithm. ∎

**Scope.** The result permits arbitrarily many nontrivial three-dimensional cubic blocks, and a growing total middle layer. It requires the supplied direct-sum decomposition; finding one is a separate problem. An active block of unbounded dimension produces higher-dimensional rank loci for which this curve-count method supplies neither a polynomial algorithm nor a hardness reduction.
