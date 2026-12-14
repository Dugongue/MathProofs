# A strict subquadratic bound on first homology information in flag complexes

Write $T_k(K)$ for the torsion subgroup of $H_k(K;\mathbb Z)$ and $2T_k(K)$ for its image under multiplication by two.

**Theorem 1.** For every fixed $k\ge1$, uniformly over flag complexes $K$ on $n$ vertices,

$$
\log |2T_k(K)|=o(n^{k+1}).
$$

In particular this bounds the odd part of the torsion and, up to a factor of two in order, the maximum order of a single torsion element. The statement leaves open the contribution of elementary factors of order two to total torsion.

**Corollary 2.** Let $f_k(n)$ count the isomorphism types of integral homology groups in degree $k$ of $n$-vertex flag complexes. Let $e_k(n)$ be the largest order of one torsion element in that degree. For some absolute constant $C$ and all sufficiently large $n$,

$$
n^2\exp(-C\sqrt{\log n})\le \log f_1(n)=o(n^2),\qquad
n^2\exp(-C\sqrt{\log n})\le \log e_1(n)=o(n^2).
$$

In contrast, $\log f_k(n)=\Theta(n^2)$ in **every fixed degree $k\ge2$**. Thus the logarithm of the number of possible groups first reaches quadratic scale in degree two.

The argument uses the [triangle removal lemma](https://arxiv.org/abs/1006.1300) in links. The key is a bound on integral determinants which allows a vanishing fraction of exceptional rows even if that fraction tends to zero arbitrarily slowly.

## 1. A matrix estimate

Let $M$ be an integral matrix with at most $N$ rows and with each column of Euclidean norm at most $D$, where $D\ge1$ is fixed. Suppose that after removing $r=o(N)$ rows each column has at most two entries, each $1$ or $-1$, apart from zeros. Write $M=\binom AB$, with $A$ the exceptional rows and $B$ the rest. We claim that for $T=\operatorname{tors}\operatorname{coker} M$,

$$
\log |2T|=o(N).
$$

First, the torsion of $\operatorname{coker} B$ is killed by two. Regard the rows as generators. Two-entry columns identify generators up to sign, and one-entry columns kill generators. In every connected component of these identifications a spanning tree leaves a single generator with possible relations only of the form $x=0$ or $2x=0$. The same argument applies to every submatrix of $B$.

Projection to the lower rows gives an exact sequence

$$
0\longrightarrow \mathbb Z^r/A(\ker_{\mathbb Z} B)
\longrightarrow \operatorname{coker} M
\longrightarrow \operatorname{coker} B\longrightarrow 0.
$$

Hence $2T$ embeds in the torsion of the left-hand group. To bound its order, choose a nonsingular minor $B_{I,J}$ of size $s=\operatorname{rank} B$ of largest absolute determinant. Use the empty minor of determinant one for $s=0$. Set $P=B_{I,J}$ and let $J'$ denote the remaining columns. The matrix $2P^{-1}$ is integral by the preceding argument on submatrices. Thus the columns of

$$
F=2(A_{J'}-A_J P^{-1}B_{I,J'})
$$

belong to $A(\ker_{\mathbb Z} B)$ and span it rationally. Indeed the rows indexed by $I$ span the entire row space of $B$, and the expressions inside parentheses use the fundamental dependencies of the columns relative to $J$.

Write $t=\operatorname{rank} F\le r$. The desired torsion order is at most the torsion order of $\mathbb Z^r/\operatorname{im} F$, because the two lattices of relations have the same saturation. By Smith normal form this order is bounded by any nonzero minor of size $t$ of $F$. Choose one using rows $U$ and columns $V\subseteq J'$. Its absolute determinant is

$$
\frac{2^t}{|\det P|}
\left|\det\begin{pmatrix}
P & B_{I,V}\\
A_{U,J} & A_{U,V}
\end{pmatrix}\right|.
$$

Expanding along the last $t$ rows, every complementary minor has absolute determinant at most $|\det P|$ by maximality. Each minor on the last $t$ rows is bounded by $D^t$ by Hadamard's inequality. This gives

$$
|2T|\le (2D)^t\binom{s+t}{t}\le (2D)^t\binom Nt.
$$

The logarithm is $o(N)$ since $t\le r=o(N)$. This proves the claim.

## 2. Reducing the boundary matrix

Orient the simplices and present $\operatorname{coker}\partial_{k+1}$ with a generator for each $k$-simplex and a relation for each $(k+1)$-simplex. Its torsion is $T_k(K)$ because the quotient by $H_k(K;\mathbb Z)$ is a subgroup of a free abelian group.

Call a $k$-simplex heavy if at least $\sqrt n$ vertices extend it to a $(k+1)$-simplex. Choose a set $S$ of $O_k(\sqrt n\log n)$ vertices meeting the extension set of every heavy simplex. Such a set exists by independent uniform sampling with replacement and a union bound over at most $n^{k+1}$ simplices.

For every heavy simplex avoiding $S$, choose one extension by a vertex of $S$ and solve its boundary relation for this generator. All other generators in that relation meet $S$. Thus the chosen relations are distinct and these substitutions never depend on one another. After eliminating them, the remaining columns have norm at most $(k+2)(k+1)$ by the triangle inequality. Mark as exceptional all remaining generators meeting $S$. There are $o(n^{k+1})$ of these. Every other generator is light, and its entries in a remaining column are unchanged from the corresponding original boundary.

For each simplex $\tau$ with $k-1$ vertices, including $\tau=\varnothing$ when $k=1$, consider the graph of its link. Retain only the edges $uv$ for which $\tau\cup\{u,v\}$ is a light generator avoiding $S$. Each edge belongs to fewer than $\sqrt n$ triangles of this graph. Indeed every triangle $uvw$ in the link graph spans a face there because $K$ is flag, so $w$ extends the specified light simplex. Thus the graph has $o(n^3)$ triangles uniformly in $\tau$. By triangle removal we can delete $o(n^2)$ edges to make it triangle-free, uniformly by padding to $n$ vertices with isolates. Mark as exceptional all generators corresponding to these deleted edges. Summed over all $\tau$ this marks only $o(n^{k+1})$ further generators.

No remaining column can involve three nonexceptional generators. Otherwise its original $(k+1)$-simplex has three distinct $k$-facets of this kind. Their intersection is a simplex $\tau$ on $k-1$ vertices, and the three pairs outside $\tau$ form a surviving triangle in its link graph. This contradicts the deletions. Applying Section 1 with $N=n^{k+1}$ proves Theorem 1.

## 3. Counting and lower bounds

For $k=1$, Theorem 1 bounds the exponent of the torsion by $2|2T_1|=\exp(o(n^2))$. The isomorphism type of $H_1$ is determined by its free rank, the group $2T_1$, and the number of elementary divisors of order exactly two in $T_1$. In fact doubling keeps the odd part and reduces each higher power of two by one exponent. The two integer parameters are at most $\binom n2$. The number of abelian groups of order at most $M$ is polynomial in $M$. For example, for order $\prod p^{a_p}$ the product of the partition numbers of the $a_p$ is at most $\prod 2^{a_p}\le M$. Taking $M$ to be the maximum of $|2T_1|$ proves the upper bound on $f_1(n)$.

The lower bounds in degree one follow from [compression of arbitrary presentation complexes](UniversalFlagCompression.md), which realizes every cyclic order in the indicated range, with a change in $C$. In degree two the [three-dimensional flag construction](FlagThreefold.md) gives $2^{\Omega(n^2)}$ distinct groups. Joining with a two-point discrete set suspends a flag complex and adds only two vertices, so the same lower bound holds in any fixed higher degree. The number of labeled graphs gives the matching upper bound. This proves Corollary 2.
