# Polynomial ideal counting for bounded-block cubic cores

**Status:** Informal, for review. This proves a structural sufficient tractability theorem with an unbounded nilpotence-four middle layer. It does not classify arbitrary cubic cores or claim novelty.

Fix a finite field $k=\mathbb F_q$ and a block-size bound $c$. Let $F$ be a finite commutative local Gorenstein $k$-algebra with maximal ideal $\mathfrak m$, $\mathfrak m^4=0$, and socle $S=\mathfrak m^3$. Put $V=\mathfrak m/\mathfrak m^2$ and $W=\mathfrak m^2/S$, with dimensions $v,w$. Associativity and the Frobenius pairing make the multiplication map $B:V\times V\to W$ factor through an active quotient $E=V/K$ of dimension $w$, where $\dim K=v-w$.

Assume a decomposition of this active map is supplied and verified:
\[
E=\bigoplus_{i=1}^m E_i,\qquad W=\bigoplus_{i=1}^m W_i,
\quad B(E_i,E_j)=0\ (i\ne j),\quad B(E_i,E_i)\subseteq W_i,
\quad \dim E_i,\dim W_i\le c.
\]
The number $m$ and total middle-layer dimension $w$ may grow with the input.

**Theorem.** For fixed $q$ and $c$, all dimension-wise ideal counts $I_d(F)$, and corresponding optimal zero-rectangle counts of the Frobenius multiplication tensor, are computable deterministically in polynomial time in the multiplication-table size. More precisely, there is an algorithm polynomial in $v,w$ with a factor $q^{O(c^2)}$ for local subspace enumeration; hence the result remains parameterized in $(q,c)$ when they vary. Moreover, when $c\le2$, the local transforms can be computed symbolically and the entire algorithm is deterministic polynomial time even when $q$ varies (with time polynomial in $\log q$).

**Proof.** As in the general nilpotence-four formula, every nonzero proper ideal contains $S$, and quotienting by $S$ gives, for $1\le d<\dim F$,
\[
I_d(F)=\sum_{Z\le W} q^{u(w-\dim Z)}{\dim K_Z\brack u}_q,
\qquad u=d-1-\dim Z,\quad
K_Z=\{x\in V:B(V,x)\subseteq Z\},
\]
where terms with $u<0$ or $u>\dim K_Z$ are omitted. Because the blocks are output-disjoint, the active part of $K_Z$ is a direct sum of local kernels
\[
K_i(L)=\{x\in E_i:B(E_i,x)\subseteq L\},\qquad L=Z\cap W_i.
\]
Indeed $B(E_i,x_i)\subseteq W_i$, so $B(E_i,x_i)\subseteq Z$ iff it lies in $Z\cap W_i$. Thus $\dim K_Z=v-w+\sum_i k_i(Z\cap W_i)$, with $k_i(L)=\dim K_i(L)$.

We compute the distribution of the sum of these local kernel dimensions without enumerating global subspaces of $W$. Introduce a formal variable $X$ and, for each local subspace $A\le W_i$, define its Möbius transform
\[
h_i(A;X)=\sum_{L\le A}\mu(L,A)X^{k_i(L)},\qquad
\mu(L,A)=(-1)^t q^{t(t-1)/2},\quad t=\dim A-\dim L.
\]
Möbius inversion on the subspace lattice gives
$X^{k_i(Z\cap W_i)}=\sum_{A\le Z\cap W_i}h_i(A;X)$.
Set $H_i(s,X)=\sum_{A\le W_i}h_i(A;X)s^{\dim A}$ and multiply $H(s,X)=\prod_iH_i(s,X)$. For every $z$,
\[
P_z(X):=\sum_{\substack{Z\le W\\\dim Z=z}}X^{\sum_i k_i(Z\cap W_i)}
=\sum_{a=0}^{z}{w-a\brack z-a}_q\,[s^a]H(s,X).
\]
To see this, expand all local Möbius sums. A tuple $(A_i)$ with $A_i\le W_i$ contributes to every $z$-subspace $Z$ containing the direct sum $A_1\oplus\cdots\oplus A_m$, of total dimension $a=\sum_i\dim A_i$. There are exactly ${w-a\brack z-a}_q$ such $Z$, independent of the orientation of the individual $A_i$. This proves the polynomial identity.

Write $P_z(X)=\sum_k n_{z,k}X^k$. Grouping the ideal sum by $z$ and $k$ now gives the explicit evaluable expression
\[
I_d(F)=\sum_{z=0}^{\min(w,d-1)}q^{(d-1-z)(w-z)}
\sum_k n_{z,k}{v-w+k\brack d-1-z}_q.
\]
Each local lattice has at most $q^{O(c^2)}$ subspaces, so compute its $h_i$ by direct enumeration. Polynomial multiplication and the Gaussian coefficients use polynomially many arithmetic operations in $v,w$; integer bit lengths are polynomial because the final counts are bounded by the number of subspaces of $F$ and intermediate Möbius sums grow by at most a fixed exponential per block. The Frobenius orthogonal-complement correspondence transfers ideal counts to optimal zero rectangles. ∎

**Variable-field strengthening for blocks of size at most two.** Suppose $\dim W_i\le2$ and $\dim E_i\le2$ for every block. A one-dimensional $W_i$ has only the subspaces $0,W_i$, so $H_i$ is immediate. For a two-dimensional $W_i$, put $e_i=\dim E_i$, $k_0=k_i(0)$, and $S_i(X)=\sum_{L\le W_i,\ \dim L=1}X^{k_i(L)}$. The local Möbius formula simplifies to
\[
H_i(s,X)=X^{k_0}+s\big(S_i(X)-(q+1)X^{k_0}\big)
+s^2\big(X^{e_i}-S_i(X)+qX^{k_0}\big).
\]
To compute $S_i$ without listing the $q+1$ lines, identify a line $L$ with the kernel of a nonzero $\lambda\in W_i^*$. Then $k_i(L)=e_i-\operatorname{rank}(\lambda\circ B_i)$, where $\lambda\circ B_i$ is an at-most-$2\times2$ symmetric matrix with entries linear in the two projective coordinates of $\lambda$. Its rank-zero locus is cut by linear entries, and its rank-at-most-one locus by their quadratic determinant. Count rational roots of each nonzero degree-at-most-two homogeneous binary polynomial using $\gcd(f(x,1),x^q-x)$, computing $x^q\bmod f(x,1)$ by repeated squaring, and check the point at infinity; an identically zero polynomial vanishes at all $q+1$ points. The simultaneous linear rank-zero conditions are handled by ordinary linear algebra. The rank-exact line counts determine $S_i(X)$ in deterministic polynomial $\log q$ time. The global polynomial convolution and Gaussian coefficients remain polynomial in $v,w,\log q$. This proves the variable-field claim for $c\le2$.
**Check.** For two one-dimensional diagonal blocks, $H_1=H_2=1+(X-1)s$, so the identity gives $P_1(X)=q-1+2X$ and $P_2(X)=X^2$. These are exactly the $q-1$ noncoordinate lines, two coordinate lines, and the full two-dimensional output space. At $q=2$, direct enumeration of all subspaces of the six-dimensional example gives ideal counts $[1,1,3,5,3,1,1]$, matching the formula.
**Examples and scope.** One-dimensional blocks recover the diagonal-core family, including algebras with arbitrarily large $w$. Blocks of size two or three can contain arbitrary symmetric cubic interactions *within each block*, while the number of blocks grows. The supplied block decomposition is checkable by table arithmetic; polynomial-time discovery of such a decomposition is not asserted. General cores with a component of unbounded dimension still require a count for rank strata of symmetric cubic contractions or a valid counting-hardness reduction.
