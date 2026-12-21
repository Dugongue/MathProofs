# Exact representation behind the nilpotence-four counting frontier

**Status:** Informal, for review; proved reduction to a constrained invariant-subspace count; the computational complexity of that count remains open here.

Let $F$ be a finite local Gorenstein $\mathbb F_q$-algebra, with maximal ideal $\mathfrak m$, socle $S$, and $\mathfrak m^4=0$. Choose $\theta$ nonzero on $S$ and put $R=\mathfrak m/S$.

**Proposition.** For each $1\le d<\dim F$, the number of $d$-dimensional ideals of $F$ equals the number of $(d-1)$-dimensional subspaces of $R$ invariant under all multiplication operators $M_a$ for $a\in\mathfrak m$. The vector space $R$ has a nondegenerate symmetric bilinear form for which every $M_a$ is self-adjoint, and $M_aM_b=0$ for all $a,b\in\mathfrak m$.

**Proof.** Every nonzero proper ideal contains the one-dimensional socle $S$, as in the two-plane ideal theorem. Quotienting by $S$ therefore bijects these ideals with $F$-submodules of $R$, which are precisely subspaces invariant under multiplication by $\mathfrak m$. The Frobenius pairing $\langle x,y\rangle=\theta(xy)$ on $F$ is perfect. Since $\mathfrak m^\perp=S$ and $S^\perp=\mathfrak m$, its restriction to $\mathfrak m$ has radical exactly $S$ and descends to a perfect symmetric pairing on $R$. Associativity gives $\langle M_a x,y\rangle=\langle x,M_a y\rangle$. Finally, $M_aM_b(x+S)=abx+S=0$, since $abx\in\mathfrak m^3\subseteq S$. ∎

**Exact counting formula.** Choose vector-space complements $V$ of $\mathfrak m^2$ in $\mathfrak m$ and $W$ of $S$ in $\mathfrak m^2$. Write $v=\dim V$, $w=\dim W$, and let $B:V\times V\to W$ be multiplication modulo $S$. Then for $1\le d<\dim F$ the ideal count is
\[
I_d(F)=\sum_{\substack{U\le V,\ Z\le W\\\dim U+\dim Z=d-1\\B(V,U)\subseteq Z}}
q^{(\dim U)(w-\dim Z)}.
\]
Indeed every subspace $D\le R=V\oplus W$ has a projection $U\le V$, an intersection $Z=D\cap W$, and is the graph modulo $Z$ of a linear map $U\to W/Z$. There are $q^{(\dim U)(w-\dim Z)}$ such maps. The action of $\mathfrak m$ kills $W$ and sends $u\in U$ into $B(V,u)$, so $D$ is invariant exactly when $B(V,U)\subseteq Z$. This identity holds without assuming that the algebra is graded.

For each $Z\le W$ define the linear kernel $K_Z=\{u\in V:B(V,u)\subseteq Z\}$. Grouping the $U$ terms gives the smaller exact sum
\[
I_d(F)=\sum_{Z\le W}q^{(d-1-\dim Z)(w-\dim Z)}
\binom{\dim K_Z}{d-1-\dim Z}_q.
\]
For fixed $q$ and fixed $w$ this is polynomial-time in $v$, since the number of subspaces of $W$ is then constant. The general frontier is the weighted distribution of $\dim K_Z$ as $Z$ ranges over all subspaces of an unbounded middle layer.

The formula also gives a deterministic parameterized algorithm using at most $q^{O(w^2)}\operatorname{poly}(\dim F,\log q)$ bit operations: enumerate each subspace $Z$ in reduced row echelon form, solve for $K_Z$, and evaluate its Gaussian coefficient. The output itself has polynomial bit length in $\dim F$ and $\log q$. Thus any hardness at nilpotence four must use unbounded middle-layer dimension $w$; a fixed $w$ cannot encode hardness when $q$ is fixed.

**Cubic core.** The Frobenius pairing gives a perfect pairing of $W=\mathfrak m^2/S$ with a quotient of $V=\mathfrak m/\mathfrak m^2$. Let $K\le V$ be its kernel, of dimension $v-w$. Then $B(K,V)=0$. Indeed, for $u\in K$, the product $u\mathfrak m^2$ lies in $S$ and has zero Frobenius pairing, so it vanishes. Associativity gives $\theta((uv)t)=\theta(u(vt))=0$ for all $v,t\in V$; nondegeneracy of the $W$-by-$V/K$ pairing forces $B(u,v)=0$. Thus $B$ factors through the $w$-dimensional quotient $V/K$, and every $K_Z$ contains $K$. Equivalently, the active middle-layer data are a symmetric trilinear form on a $w$-dimensional core. This explains why the one-layer case has rank-one $B$ and why fixed $w$ can be handled independently of a large ambient $v$.

**Exact missing step.** The nilpotence-three theorem is easy because $\mathfrak m R=0$, so every subspace is invariant. At index four, the action is a family of pairwise-zero-product self-adjoint operators. To prove #P-hardness one needs a counting reduction into the particular regular-module representations arising from local Gorenstein algebras; hardness for arbitrary invariant-subspace systems would not suffice. To prove tractability one needs a polynomial-time count for this constrained family. Neither is proved here.
