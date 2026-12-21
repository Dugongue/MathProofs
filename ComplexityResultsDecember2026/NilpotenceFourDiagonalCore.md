# Polynomial ideal counts for diagonal cubic cores at nilpotence four

**Status:** Informal, for review. This is an elementary sufficient tractability theorem for an unbounded middle layer; no novelty claim is made.

Let $F$ be a finite commutative local Gorenstein $\mathbb F_q$-algebra with $\mathfrak m^4=0$ and socle $S=\mathfrak m^3$. Set $V=\mathfrak m/\mathfrak m^2$, $W=\mathfrak m^2/S$, $v=\dim V$, and $w=\dim W$. The Frobenius pairing makes the multiplication map $B:V\times V\to W$ factor through an active $w$-dimensional quotient $E=V/K$; $\dim K=v-w$. Assume we are given bases $e_1,\ldots,e_w$ of $E$ and $f_1,\ldots,f_w$ of $W$ such that
\[
B(e_i,e_j)=0\quad(i\ne j),\qquad B(e_i,e_i)=f_i.
\]
The basis condition is directly verifiable from a multiplication table and supplied bases.

**Theorem.** All dimension-wise ideal counts $I_d(F)$, and the corresponding optimal zero-rectangle counts for the Frobenius multiplication tensor, are computable deterministically in time polynomial in $v,w$, and $\log q$, even when $w$ grows with the input. Explicitly, for $1\le d<\dim F$,
\[
I_d(F)=\sum_{z=0}^{\min(w,d-1)}\sum_{t=0}^{z}
N_{z,t}\,q^{(d-1-z)(w-z)}{v-w+t\brack d-1-z}_q,
\]
where out-of-range Gaussian coefficients are zero and
\[
N_{z,t}={w\choose t}\sum_{j=0}^{w-t}(-1)^j{w-t\choose j}
{w-t-j\brack z-t-j}_q.
\]
Also $I_0=I_{\dim F}=1$.

**Proof.** Every nonzero proper ideal contains $S$. Quotienting by $S$ and classifying submodules of $R=\mathfrak m/S$ by their projected subspace in $V$, intersection $Z\le W$, and graph map gives the exact formula
\[
I_d(F)=\sum_{Z\le W}q^{(d-1-\dim Z)(w-\dim Z)}
{\dim K_Z\brack d-1-\dim Z}_q,
\qquad K_Z=\{u\in V:B(V,u)\subseteq Z\}.
\]
The diagonal hypothesis makes $B(e_i,u)=u_i f_i$ on $E$. Thus $u_i$ can be nonzero only when the coordinate line $kf_i$ lies in $Z$. Consequently
$\dim K_Z=v-w+t(Z)$, where $t(Z)=\#\{i:kf_i\subseteq Z\}$.

For fixed $z,t$, count $z$-dimensional subspaces $Z\le W$ containing exactly $t$ of the $w$ coordinate axes. Choose the contained axes in ${w\choose t}$ ways. For each choice, inclusion–exclusion over the remaining axes gives
$N_{z,t}={w\choose t}\sum_{j=0}^{w-t}(-1)^j{w-t\choose j}{w-t-j\brack z-t-j}_q$,
since the number of $z$-subspaces containing a prescribed set of $t+j$ independent axes is ${w-t-j\brack z-t-j}_q$. Grouping the exact ideal sum by $(z,t)$ yields the displayed formula. Its $O(w^3)$ summands use Gaussian coefficients and integer arithmetic on outputs with polynomially many bits, so evaluation is polynomial. The Frobenius orthogonal-complement correspondence transfers the same count to optimal zero rectangles. ∎

**Nontrivial unbounded family.** For every $w\ge1$, take the algebra with basis $1,x_1,\ldots,x_w,y_1,\ldots,y_w,s$ and multiplication $x_i^2=y_i$, $x_i y_i=s$, with all products between distinct indices zero and all other positive-degree products zero. It is local Gorenstein with socle $ks$, $\mathfrak m^4=0$, and $\dim W=w$. The stated diagonal basis is visible. Thus the theorem handles genuinely unbounded middle-layer dimension, unlike a fixed-$w$ enumeration.

**Scope.** The result is conditional on a supplied diagonal-core basis; it does not assert polynomial recognition of diagonalizability. The general nilpotence-four problem still needs an algorithm or counting-hardness reduction for non-diagonal symmetric cubic cores.
