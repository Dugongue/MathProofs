# Reconstruction at a degree controlled by coloring

Let $A,B$ be finite simple graphs. Write $i$ for the total number of independent sets, including the empty set, and $\boxtimes$ for the strong graph product.

**Theorem.** Fix any girth threshold $g\ge3$. Suppose

$$
i(A\boxtimes X)=i(B\boxtimes X)
$$

on all connected simple $d$-regular graphs $X$ of girth at least $g$. Then $A\cong B$ for every odd $d\ge 2k+1$, where one may take

$$
k=\max\{1,\chi(A),\chi(B)\}.
$$

In particular degree five suffices for all bipartite channels, regardless of order. For unrestricted graphs of order at most $n$, one may take $k=\max(1,\lfloor n/2\rfloor)$. The proof gives a finer parameter below. These are sufficient bounds.

## Splitting high degrees

For either graph $A$ let $Q_A$ have all independent sets as vertices. Write $M$ for its symmetric zero-one matrix, with entry one exactly for disjoint anticomplete sets. The empty set is universal and is the only looped vertex. The code count in the theorem is $\operatorname{hom}(X,Q_A)$ by reading the fibers over $X$. By [regular completion, subdivision and cancellation](regular-counts.md), Sections 1 through 3, the hypothesis gives equal ordinary homomorphism counts for all multigraphs of maximum degree at most $d$, with loops counting twice. Those three steps require only odd $d\ge3$.

Call two states twins if they have identical rows of $M$. Assume for now that products of $k$ columns of $M$, multiplied entrywise and allowing repetition, span all functions constant on twin classes, for both targets.

The matrix $K$ with entries $K_{xy}=((M^2)_{xy})^k$ is the Gram matrix of the rows of $M$ raised to their $k$-fold tensor powers. Its column space is exactly the span just described. Take a common real polynomial $P$ zero at zero and one at all nonzero eigenvalues of both $K$ matrices, by interpolation on their union. Then

$$
P(K)_{xy}=\begin{cases}
1/|C|&x,y\in C\text{ for a twin class }C,\\
0&\text{otherwise}.
\end{cases}
$$

Indeed this is the orthogonal projection onto class-constant functions.

The matrix $K$ is realized between two endpoints by $k$ internally disjoint paths of length two, summing over the internal images. Positive powers are realized by concatenation, with intermediate junctions of degree $2k$. Hence $P(K)$ is a common linear combination of two-terminal tests of endpoint degree $k$.

For any graph $F$ replace each nonisolated vertex by a sequence of copies, one per incident half-edge. Join successive copies in the sequence by the interaction $P(K)$ and retain the original edges at their assigned copies. Keep isolated vertices. Upon expansion every term has maximum degree at most $2k+1$, so its count agrees for the two targets. For a sequence of length $s$, all copies land in a common class $C$. The original edge entries are constant on classes, and summing the choices in this sequence supplies the factor $|C|^s |C|^{1-s}=|C|$. This is exactly the factor for the original vertex. Thus arbitrary homomorphism counts agree. By the clique substitution and singleton coefficient argument in [Section 4](regular-counts.md), this recovers $A\cong B$.

## Which products are needed?

For each state $S$ let $R_S=V(A)\setminus N_A[S]$, the vertices compatible with $S$. The singleton columns $x_v$ are their membership indicators. The column indexed by an independent set $I$ is $\prod_{v\in I} x_v$. In particular distinct rows are distinguished by singleton columns. Squarefree monomials span all class-constant functions by expanding products of indicators and their complements.

Call $W\subseteq V(A)$ shattered if every subset occurs as $R_S\cap W$. Monomials on shattered sets suffice. Indeed, if a pattern $U\subseteq W$ is missing, then

$$
\prod_{v\in U}x_v\prod_{v\in W\setminus U}(1-x_v)=0.
$$

The coefficient of the full monomial on $W$ is a unit, so induction reduces to shattered sets. For each such $W$ a proper coloring of $A[W]$ writes its monomial as the product of one column per color. We may pad by the constant column of the empty set. Thus one may take $k$ equal to the largest chromatic number on a shattered set in either graph, increased to one if necessary.

Finally, for every nonisolated vertex $v$ of $A[W]$, realize the pattern $W\setminus\{v\}$. Some $u\in S$ has $N_A[u]\cap W=\{v\}$. It cannot lie in $W$, since then $u=v$ and its neighbor in $W$ would be excluded as well. These outside witnesses are distinct for distinct $v$. If $t$ vertices of $A[W]$ are nonisolated then $2t\le |W|+t\le n$, and $\chi(A[W])\le\max(1,t)$. This proves both announced bounds. $\square$

The same splitting proof gives degree three whenever the distinct rows of each target matrix are linearly independent. The polynomial used in the proof can depend on the two candidate targets, since it is used to infer equality of counts from a common family of tests.
