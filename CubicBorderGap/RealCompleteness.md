# Real border rank of binary cubics and the existential theory of the reals

**Theorem.** For a finite simple graph with adjacency matrix $A$ and a given integer threshold, deciding whether
$$
 \sum_i x_i^3+3z\, x^\top A x+3z^2w
$$
has real Euclidean symmetric border rank at most the threshold is $\exists\mathbb R$-complete. The same is true for ordinary real Euclidean border rank on this family. The input array is fully symmetric and has only zeros and ones. The completeness assertion is for this restricted family. It implies hardness for unrestricted inputs.

Moreover the following two decision problems for adjacency matrices are each $\exists\mathbb R$-complete.

* Minimize real symmetric rank by changing the diagonal arbitrarily.
* Do the same while permitting deletion of any vertex at unit cost.

Only the decision versions with an input threshold are meant. In particular the first problem has no positivity requirement. Related problems with a positive semidefinite constraint have been studied by [Tunçel, Vavasis and Xu](https://arxiv.org/abs/2209.05678). Our reduction uses real diagonal completions that can be indefinite.

The input to the reduction is [ETR-INV, Abrahamsen, Adamaszek and Miltzow, Theorem 7](https://arxiv.org/pdf/1704.06969#page=12). It consists of equations $x=1$, $x+y=z$ and $xy=1$ with variables in $[1/2,2]$. We use its established completeness. The other inputs are proved in the accompanying notes. The essential step is that a fixed rational matrix of minimum real cost four can transmit an interval of real numbers at that cost. A replication argument then prevents terminal deletions from bypassing a rank constraint.

## 1. An interval from a fixed six-row matrix

For a symmetric $l\times l$ matrix $Q$ put
$$
 b_{\mathbb R}(Q)=\min_{S,D}(l-|S|+\operatorname{rank}(Q_{SS}-D))
$$
with $D$ an arbitrary real diagonal matrix on $S$. The set where $b_{\mathbb R}\le k$ is closed. Indeed this is equivalent to
$$
 \operatorname{rank}(\operatorname{diag}(\alpha)Q+\operatorname{diag}(\beta))\le k,\qquad
 \alpha_i^2+\beta_i^2=1
$$
for some parameters. Rows with $\alpha_i=0$ clear their columns at cost one, and the others can be rescaled. Use compactness of the circles and closedness of rank sublevel sets.

We claim there are a fixed rational six-row symmetric matrix $B$, rational column $h$, rational $c$ and positive integer $L$ with the following properties.

1. $b_{\mathbb R}(B)=4$.
2. For each real $\xi\in[-16,16]$ there exists a real diagonal change $B'$ of $B$ of rank four, with **no deletion**, such that
$$
 B'y=Lh,\qquad (Lh)^\top y=c-\xi.
$$

Start at the six-row matrix $Q(-1)$ from [the square-class construction](CubicFields.md). There $b_{\mathbb R}=4$ and the proof gives a rank-three real completion of the first five rows with nonsingular leading triple, after discarding the sixth. To approximate this off-diagonal data by actual rank-four matrices write $A_5$ for that completed five-row block and $v$ for the fixed column to the sixth index. Use
$$
 \begin{pmatrix} A_5+vv^\top/t&v\\v^\top&t\end{pmatrix}
$$
for large $t$. It has rank four, and the principal block on the leading triple and the sixth index is nonsingular by Schur complementation. Its off-diagonal entries approach the initial ones. By closedness and invariance under diagonal change, all nearby off-diagonal data still have cost at least four. Permute the four chosen indices to the front.

Parameterize rank-four completions in this open neighborhood by a symmetric nonsingular four-row matrix $P$ and two columns $v_1,v_2$ of length four. The trailing block has entries $v_i^\top P^{-1}v_j$. Take an additional column $v_3$ and set $u_i=P^{-1}v_i$.
 We can choose all these data rationally so that the four vectors
$$
 u_1\circ u_2,\quad u_1\circ u_3,\quad u_2\circ u_3,\quad u_3\circ u_3
$$
are independent, where $\circ$ denotes entrywise product. The determinant is a nonzero rational function, as seen by taking $u_3$ all ones and $(u_{1j},u_{2j})$ running over $\{0,1\}^2$. Its nonvanishing locus meets every real open neighborhood in the parameter space, and rational points are dense there.

Let $B$ be the resulting six-row matrix. Let $h$ consist of $v_3$ followed by $v_1^\top P^{-1}v_3,v_2^\top P^{-1}v_3$. Vary only the diagonal of $P$. The Jacobian rows of the four functions $v_i^\top P^{-1}v_j$ for $ij=12,13,23,33$ are the negatives of the four displayed vectors. By the real inverse function theorem, keeping the first three fixed allows the last to vary over an interval about its initial rational value $\lambda_0$. Filling the last two diagonals by the new Schur formula leaves all off-diagonal entries of $B$ fixed and rank four. The column $h$ is in the image, with solution $(P^{-1}v_3,0,0)$ using the varied $P$. Its pairing with $h$ is the fourth function. Take $L$ large enough that $\lambda_0+[-16,16]/L^2$ is in the interval and put $c=L^2\lambda_0$. This proves the claim.

All these are constants independent of the decision instance. If desired they can be fixed by enumeration of rational data and integers using real quantifier elimination to test the two properties. No approximation of an input-dependent witness is needed.

## 2. Partial symmetric rank four with bounded affirmative witnesses

We give a partial symmetric table with only off-diagonal prescriptions such that an ETR-INV solution gives a Gram completion in four dimensions with every entry of absolute value at most 16. Conversely any real symmetric completion of rank at most four gives a solution, even without a sign or size restriction.

Use three disjoint lists of four anchors and prescribe the identity across any two lists. A completion of rank at most four has rank four and gives a bilinear Gram representation in a nondegenerate symmetric real four-space by congruence diagonalization. The first list is a basis, and the second and third are each its dual, hence equal as lists of vectors. Their mutual Gram matrix is the identity, so the representation is Euclidean and all three lists are the standard basis in suitable coordinates. Prescribing a coordinate of an additional row now takes one entry against an anchor.

For each scalar variable $x$, including the supplementary variables below, use a vector $(x,x,x,-1)$. Force the first three coordinates equal by orthogonality to two fixed vectors $e_1-e_2,e_2-e_3$ using separate indices with prescribed coordinates. Introduce three more vectors $e_j+x e_4$, $1\le j\le3$, by prescribing their first three coordinates and requiring orthogonality to the scalar's first vector. Now in any fresh vector with fourth coordinate $-1$ we can set coordinate $j$ to $x$ by orthogonality to $e_j+x e_4$. Constants are set directly.

Use fresh vectors at each test, so no two inconsistent instructions are imposed on the same pair.

* Test $x=1$ by prescribing an occurrence of $x$ equal to 1.
* Test $x+y=z$ by pairing $(x,y,z,-1)$ to zero against $(1,1,-1,0)$.
* Test $xy=1$ by pairing $(x,0,0,-1)$ and $(y,0,0,-1)$ to 2.
* Impose $x-1/2=t^2$ and $2-x=u^2$ with fresh scalar variables. Pair $(t,x,0,-1)$ with $(t,-1,0,-1)$ to $1/2$, and $(u,x,0,-1)$ with $(u,1,0,-1)$ to 3.

Only the original variables receive the last tests. All coordinates in an affirmative solution can thus be taken of absolute value at most two, as required. Each construction step uses a bounded number of rational constants from a fixed list.

## 3. Replacing every missing entry

Put $k=4$. Replicate each table index $k+1$ times, prescribing between copies of distinct original indices exactly the prescribed values when present. Leave pairs of distinct copies of a single index unspecified. We call all replicated indices terminals. For each unspecified unordered pair $p,q$ of distinct terminals put a fresh internal copy of $B$ in the matrix, with both columns to $p,q$ equal to $Lh$ and the entry between $p,q$ set to $c$. There are no other couplings to this copy. All internal copies have zero entries between them. This gives a fully prescribed rational off-diagonal array $Q$. Let $m$ count its internal copies and set the cost threshold to $4m+k$.

For a solution of the real equations, use the repeated Gram representation from Section 2. At each missing pair with desired pairing $\xi$, complete its block by Section 1. Eliminating the completed block subtracts $c-\xi$ from entry $c$, as required. Indeed the coupling columns lie in the image, so subtracting solutions of the two column systems, with matching row operations, splits the internal block off. Set the terminal diagonals so their corrected values are precisely the desired ones. This realizes rank $4m+k$ with no deletions.

Conversely suppose a completion with deletions costs at most $4m+k$. Each private copy costs at least four in deletions plus internal rank. The retained internal matrix $A$ is their direct sum. Consequently at most $k$ terminals were deleted.

For precision, write $H$ for the remaining coupling matrix from the internal indices to terminals, and $C$ for the retained terminal block. Choose a symmetric generalized inverse $G$ blockwise by congruence diagonalization of the internal blocks, inverting the nonsingular part and using zero elsewhere. Subtract $GH$ times the internal columns and perform the transposed operations on rows. The terminal block becomes $C'=C-H^\top G H$ and the coupling becomes $(I-AG)H$. In bases splitting off the nonsingular part of $A$, this remaining coupling is supported on the radical rows. Consequently
$$
 \operatorname{rank} C'\le \operatorname{rank}
 \begin{pmatrix}A&H\\H^\top&C\end{pmatrix}-\operatorname{rank} A\le k.
$$
Crucially **no prescribed pair changes**. The correction is a sum of matrices each supported only on the two endpoints of a missing pair. This holds even when the coupling is outside the image of its internal block or the internal block exceeds its minimum cost. No control of the resulting unspecified entries is required. Select one surviving terminal per original index, possible with $k+1$ copies because at most $k$ terminals were deleted. The resulting principal submatrix of $C'$ is a rank-at-most-four completion of the table. By Section 2 it gives a genuine solution.

## 4. From rational entries to binary cubic coefficients

The table has linear size in the number of symbols and tests, and its missing pairs require at most quadratically many copies of the fixed block. The off-diagonal alphabet is a fixed finite set of rationals. Clear the fixed common denominator and apply the [private triangle construction](CubicGap.md). Each triangle adds three indices and one unit of cost over the reals, including in the presence of deletions, and lifts affirmative completions without deletions. The proof there uses only symmetric elimination and works verbatim over the reals. The weights here are bounded so this takes polynomial size and time. The resulting graph has adjacency matrix $A$ of size $N$. With $g$ added triangles the threshold is $K=4m+k+g$.

On affirmative instances the ordinary real diagonal completion cost is at most $K$. On negative instances even $b_{\mathbb R}(A)>K$. Each matrix problem belongs to $\exists\mathbb R$ by rank factorization, using also the circle description in Section 1 for the second problem. By the [exact cubic formula](CubicExact.md), both real border ranks in the theorem equal $N+2+b_{\mathbb R}(A)$. Use threshold $N+2+K$. This proves hardness and membership on the displayed family.

The reduction uses the topology of the real field in two places. The six-row starting point has lower cost over the complex numbers, and the local interval was obtained by real inversion. The proof therefore makes no analogous completeness assertion about complex border rank.
