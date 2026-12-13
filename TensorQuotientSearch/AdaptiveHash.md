# Recovering column spaces despite large sets of low-rank labels

Let $M$ be a linear matrix pencil on $V=k^N$ over $k=\mathbf F_q$. Fix a rank bound $t\ge1$ and put
$$
 S=\{z\in V: \operatorname{rank}M(z)\le t\},\quad
 \mathcal H=\{\operatorname{im}M(z):z\in S\},\quad
 L_H=\{z\in V: \operatorname{im}M(z)\subseteq H\}.
$$
In particular $0\in\mathcal H$, and every $L_H$ for $H\in\mathcal H$ is a linear subspace contained in $S$. The spaces $L_H$ may overlap. Assume a known bound $|\mathcal H|\le K$, with $K\ge1$. For a subspace $P\le V$ write
$$
 C(P)=|S\cap P|,\qquad
 b(P)=\max_{H\in\mathcal H}|P\cap L_H|.
$$
Then $b(P)\le C(P)\le Kb(P)$.

**Theorem.** Suppose all labels in $S\cap P$ can be listed in time polynomial in $F,b(P)$ for each given $P$, where $F$ includes the input length. Put $\ell=\max_{H\in\mathcal H}\dim L_H$. One can recover $\ell$ and every $H\in\mathcal H$ with $\dim L_H=\ell$ in deterministic time polynomial in
$$
 F,\ K,\ N+1,\ q^t,\ \sum_{j=0}^{\min(t,N)}\binom Nj .
$$
If $\ell>\dim\ker M$, at least one recovered space is nonzero. If equality holds then $S=\ker M$. The algorithm uses no description of $\mathcal H$.

**Proof.** The case $N=0$ is immediate. We first give the sampling tool. A multiset of vectors in $V$ with additive character bias at most $\varepsilon$ estimates the density of every subspace to additive error at most $\varepsilon$, by averaging its annihilator characters.

Take a finite extension $E/k$ of smallest degree with $|E|>N/\varepsilon$, and use all pairs $u,v\in E$ to form
$$
 \left(\operatorname{Tr}_{E/k}(v u^j)\right)_{0\le j<N}.
$$
A nontrivial additive character averages to zero over $v$ unless $u$ is a root of a fixed nonzero polynomial of degree below $N$, by the nondegenerate trace pairing. This gives the stated bias. Enumeration and field construction by trial division take time polynomial in $q,N,1/\varepsilon$.

## Growing a subspace

Choose $\varepsilon=(12qKN)^{-1}$ and $B=10qK(N+1)$. Start with $P=0$ and repeatedly try all sample vectors $v\notin P$, listing $S\cap(P+kv)$ in each trial. Take the extension with the smallest count. Stop before a count would exceed $B$, or on reaching $V$. All trials have $b(P+kv)\le q b(P)\le q B$, so even rejected trials are affordable. When $P$ is proper, at least a third of the samples lie outside $P$.

We claim this process reaches dimension $N-\ell$. Suppose $j=\dim P<N-\ell$. For a fixed $H\in\mathcal H$ a new point of $L_H$ requires $v\in P+L_H$. There are at most $q|P\cap L_H|$ new points there in a trial. Averaging their count over the samples outside $P$ therefore gives at most
$$
 3q|P\cap L_H|
 \left(q^{j+\dim L_H-\dim(P\cap L_H)-N}+\varepsilon\right)
 \ \le\ 3q(1+\varepsilon C(P)).
$$
Summing over all $H$ overcounts new points, which suffices. The minimum extension count is at most
$$
 (1+1/(4N))\,C(P)+3qK .
$$
Starting from count one, the recurrence through at most $N$ steps is bounded by $e^{1/4}(1+3qKN)<B$. This proves the claim without needing $\ell$ in advance.

## Finding every maximum

Use the final $P$. If $\dim L_H=\ell$ then
$$
 \operatorname{codim}(P+L_H)
 \le\dim(P\cap L_H)\le\log_q B.
$$
Construct an extension $E'$ of smallest degree with $|E'|>NB$. For each $u\in E'$ let $R_u$ be the subspace of trace vectors from the displayed sampling formula with $v$ varying over $E'$. For each maximum $H$, some $u$ satisfies $P+R_u+L_H=V$. Indeed fewer than $B$ nonzero $k$-linear functionals annihilate $P+L_H$, and each also kills $R_u$ for fewer than $N$ values of $u$, by the same polynomial argument. Moreover $q^{\dim R_u}\le |E'|\le qNB$.

For every $u$ and every subset $J$ of at most $t$ coordinate positions, list the low-rank labels in
$$
 P+R_u+\langle e_j:j\in J\rangle .
$$
Here $e_j$ are the standard basis vectors of $V$. The bound on $b$ for such a trial is $B |E'|q^t$. Record each column space encountered and compute $\dim L_H$ by linear equations. Retain those of largest dimension.

To prove completeness take any maximum $H$ and the corresponding $u$. Write $P'=P+R_u$. Since $P'+L_H=V$, choose $a_j\in L_H$ with $e_j-a_j\in P'$ for each $j$. The $a_j$ together with a basis of $L_H\cap P'$ span $L_H$. A minor of order $\dim H\le t$ is nonzero somewhere on $L_H$ because $H$ is realized. As a function of the coefficients on this spanning list, that minor has a nonzero reduced monomial of total degree at most $t$. Indeed reduction by $x^q=x$ does not increase total degree. Setting coefficients outside the support of this monomial to zero leaves a nonzero function. Hence the minor is nonzero on some combination using at most $t$ generators.
Its label lies in one of the listed subspaces and has column space $H$. For $H=0$ the zero label suffices. This proves the claim and the complexity bound. $\square$

## Pencils with independent right factors

Suppose in hidden $k$-bases of the rows and columns the pencil has the form
$$
 M(z)=\sum_{i=1}^m x_i(z) u_i e_i^{\mathsf T}+N_0(c(z)).
$$
The $u_i$ are arbitrary, the $x_i$ are linear forms and $c:V\to k^a$ and $N_0$ are linear maps. Write $p$ for the number of rows and $l$ for the number of columns, so $m\le l$. The use of coordinate rows $e_i^{\mathsf T}$ just requires independence of the right factors. Neither these bases nor the displayed decomposition need be known.

For fixed $c(z)$ the $i$th column has at most $q$ possibilities. A rank-at-most-$t$ column space has a basis of at most $t$ columns. Thus
$$
 K=q^a\sum_{j=0}^{\min(t,l)}\binom lj q^j
$$
suffices, even with arbitrary dependencies among the $u_i$. We show that the restricted listing hypothesis holds with $F$ polynomial in
$$
 N+1,\ p+l,\ q^a,\ q^t,\quad
 \sum_{j=0}^{\min(t,p+l+N)}\binom{p+l+N}j.
$$
In particular for fixed $q,t$ and logarithmic $a$ the theorem gives a polynomial-time algorithm. This includes cases with exponentially many low-rank labels, such as $M(z)=z_1u e_1^{\mathsf T}+\cdots+z_m u e_m^{\mathsf T}$ with $u\ne0$.

We use the graded algebra of [Finding low-rank slices without a supplied basis](../TensorSliceImages/LowRankSlices.md) on any given subspace $P$, with variable count $\dim P$ and both matrix dimensions used in counting the minors. Its listing proof works for rectangular matrices without change. We will bound its homogeneous dimensions in terms of $b(P)$.

First set $w=0$, where $w$ denotes the homogenizing variable. Every homogeneous dimension before this operation is bounded by the total dimension afterward. This follows by iteration from $\dim A_d\le\dim A_{d-1}+\dim(A/w)_d$ for a graded algebra $A$. The field equations now set $q$th powers to zero.

In this new algebra first restrict to $P_0=P\cap\ker c$. Take coordinates on $P_0$ consisting of the entries $x_i$ subject to all linear relations among them, with free variables appended for the kernel of $x=(x_i)$ on $P_0$. This redundant presentation gives the same graded algebra since the coordinate changes are linear over $k$ and the relations $u^q=0$ respect such substitutions. For every independent $(t+1)$-subset of the $u_i$, the product of the corresponding $x_i$ vanishes by a minor, choosing rows on which the determinant is nonzero.

Filter by the ideals generated by squarefree products of the $x_i$ on independent subsets of size $j$, for $j=0,\ldots,t+1$. They descend from the whole algebra to zero. Modulo the next ideal each generator $x_B$ at level $j$ is annihilated by every $x_i$ with $u_i\notin H_B=\langle u_b:b\in B\rangle$. Its multiples are therefore spanned, in total, by at most $|P_0\cap L_{H_B}|$ terms. Indeed the coordinate ring acting on the generator factors through the linear restriction $x_i=0$ for those outside indices. After this restriction, a basis of the remaining linear coordinates on $P_0\cap L_{H_B}$ has exponents below $q$ by the truncated field equations. Here $L_{H_B}$ uses the same containment definition even for spaces that need not occur as exact column spaces.

Since $\dim H_B\le t$, this bound is at most $C(P)$. Summing over the generators bounds the total dimension after imposing $w=0$ on $P_0$ by
$$
 C(P)\sum_{j=0}^{\min(t,m)}\binom mj.
$$

Finally pass back to $P$, still with $w=0$. At most $a$ linear coordinates must be set to zero to cut out $P_0$. Each costs at most a factor $q$ in total dimension. For a coordinate $u$ use the filtration by $(u^i)$ for $0\le i\le q$. It ends at zero and every successive quotient is a homomorphic image of the algebra modulo $u$. Setting a coordinate to zero restricts the pencil and its minors. The bound on the original Hilbert function is therefore
$$
 q^a C(P)\sum_{j=0}^{\min(t,m)}\binom mj
 \ \le\ q^a K b(P)\sum_{j=0}^{\min(t,m)}\binom mj.
$$
This proves the listing hypothesis with the stated parameters.

## Replacing the dimension of the error by a restricted algebra bound

Suppose fixed row and column operations, allowing rectangular projections, give a compression of $M(z)$ depending only on $c(z)$. Write this compressed pencil as $R(c(z))$ and replace the coefficient space by $c(V)$. Suppose the algebra on that space with all $(t+1)$-minors of $R$ and all coordinate $q$th powers set to zero has total dimension at most $J$. Both occurrences of $q^a$ in the preceding application can then be replaced by $J$.

Indeed the number of coefficient values with $\operatorname{rank}R\le t$ is at most $J$, by the same homogenization bound and the identification of the high graded pieces with functions on the rational solutions. Each low-rank input label gives one such value. This proves the improved count of column spaces.

For the algebra on $P$ at $w=0$, the subalgebra generated by the entries of $c(z)$ has dimension at most $J$. The compressed minors vanish by Cauchy–Binet and $q$th powers of all linear forms vanish. Homogeneous lifts of a basis of the quotient obtained by setting these entries to zero generate the whole algebra as a module over the subalgebra. To see this, subtract the appropriate linear combination of lifts at the given degree. The remainder is a sum of coefficient entries times elements of strictly smaller degree, so induction suffices. This proves the improved Hilbert bound.

For instance, the coefficient vector can have unrestricted length $a$ when a compression gives $\operatorname{diag}(c_1,\ldots,c_a)$. The squarefree products of $t+1$ coordinates then vanish, so $J$ may be taken to be $\sum_{j=0}^{\min(t,a)}\binom aj(q-1)^j$. With fixed $q,t$ this is polynomial in $a$.
