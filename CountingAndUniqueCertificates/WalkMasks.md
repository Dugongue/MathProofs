# Recovering hard counts from a graph intertwiner polynomial

Let $A,C$ be adjacency matrices of graphs on $N$ vertices without isolated vertices or vertices of degree two. For each binary $N$ by $N$ matrix $X$ form a Laurent monomial whose exponent blocks are the row sums minus one, the column sums minus one, and the entries of $AX-XC$. Let $P$ sum these over $X$. It is a product of binary choices times a fixed shift, of absolute degree bounded by $D=2N+N^2(2+2N)$. The constant coefficient counts isomorphisms.

**Theorem.** Each of the support, logarithmic and finite translation measurements of [the transfer theorem](Measurements.md) for this family has unique evaluation exactly when $\mathrm{PP}=\mathrm{UP}$. The proofs use full-support mass and quadratic moments, respectively. The upper bound follows from that theorem.

## Full support modulo a prime

For a graph $A$ of prime order $p$ and maximum degree less than $p-1$, take $C=K_p$. Rotate the columns of $X$. Full support is invariant, so modulo $p$ its mass counts just fixed matrices, those with identical columns $1_S$. Row exponents are all nonzero, column exponents are nonzero unless $|S|=1$, and the final block has entries
$$
|N_A(i)\cap S|-(p-1)[i\in S].
$$
These are all nonzero exactly when $S$ dominates. No singleton dominates. Thus full-support mass gives the number of dominating sets modulo $p$.

Given any graph $J$ remove isolated vertices with the known factor two each for independent sets. Handle the empty graph separately. Make the remaining vertices a clique. For each original edge attach $r$ disjoint pairs each joined internally and to both endpoints. All degrees are at least three. With $S$ chosen among original vertices, each pair has four choices if its edge is covered, three otherwise. For empty $S$ every original vertex is dominated since it had an edge. Divide the dominating count by $4^{r|E(J)|}$ and interpolate at zero in $(3/4)^r$ for $r=1,\ldots,|E(J)|+1$ to recover the number of vertex covers.

For each such graph of order $n$ pad to primes $p>\max(17,n+6)$ by disjoint edges, using one five-vertex star first for odd padding. The dominating counts multiply by three per edge and seventeen per star, units modulo $p$. No degree two or isolated vertex is introduced. Chinese remaindering past $2^n$ needs only polynomially many polynomial-size primes by the prime number theorem.

## Quadratic moments

Start with a full-row-rank binary matrix $B_0$ having row sums one or three and every column used. Rank here is over the reals. Repeat every row three times to obtain $B_1$. Let $A$ be the bipartite adjacency with this rectangular block and take $C=K_N$ minus edge $12$, with $N\ge6$. These graphs meet the degree promise.

The only common eigenvalue is zero. Indeed $C$ has kernel spanned by $v=e_1-e_2$, remaining eigenvalues $-1$ and the roots of
$$
\lambda^2-(N-3)\lambda-2(N-2)=0
$$
by splitting off the two constant blocks. The discriminant $(N+1)^2-8$ lies strictly between consecutive squares, and the large root exceeds $N-2$, above the norm of $A$ which is at most $N/2$ by the rectangular Frobenius bound. Hence neither conjugate occurs in the integral characteristic polynomial of $A$. The eigenvalue $-1$ for $A$ would give eigenvalue one for $3B_0^\top B_0$, impossible by reducing the determinant of its difference from identity modulo three. Thus every intertwiner is $uv^\top$ with $Au=0$ by diagonalizing $C$.

Write $P^*(z)=P(z^{-1})$. In $\operatorname{CT}(P^2)$ the sum of the two matrices would intertwine and have row sums two, impossible. Likewise $\operatorname{CT}P=0$. For $\operatorname{CT}(PP^*)$ their difference must be $uv^\top$ with $u$ ternary in $\ker A$ and $\sum u_i=0$. It has $2^{N^2-2|\operatorname{supp}u|}$ realizations by independent choices where the difference vanishes.

This collision count is recoverable from the second normalized trace moment of the shifted symmetric operator in [Measurements](Measurements.md). Subtract $4B^2$ and double, where $B$ is the coefficient mass bound. No wrapping occurs at degree two. It is also recoverable from the logarithmic average there. After collapse the mean of $h$ vanishes and its squared mean in the sense $\langle h^2\rangle$ is twice the collision count. Indeed the collapsed degree is at most $W$ and two encoded exponents sum to zero only for opposite vectors by uniqueness of the balanced representation. The log average is minus the collision count times $t^2$ with tail bounded by $(2Bt)^3/(1-2Bt)$. Choose $t=1/(128B^3)$ and approximation error $t^2/8$, divide and round.

## Encoding independent sets in the kernel

Use a variable $d$ and equation $d=0$. Every other signal $a$ has two columns $a,\bar a$ and equation $a+\bar a+d=0$. Introduce free signals $w,x_i$ for vertices $i$ of a graph $J$, and new signals given by
$$
x_i+z_i+\bar w=0,\qquad x_i+x_j+y_e=0\quad(e=ij).
$$
Give each $y_e$ a total of $r$ copies and $w$ a total of $s$ copies including the original. Define each extra copy $a'$ by $a'+\bar a+d=0$ and pair it as above. These equations give $B_0$. Each successive row introduces a new variable, so rank is full. All column and row conditions hold.

On the repeated-row side of $\ker A$, full rank forces each triplicate to sum to zero. Its ternary options are zero and six permutations of $1,0,-1$. The variable side sums to zero by pairing. Divide the collision count by $2^{N^2}$ and by $(1+6/16)$ per original equation. Each nonzero paired signal now carries weight $1/16$. The result is affine in $16^{-s}$. Taking its slope at $s=1,2$ selects $w\ne0$. Then $x_i\in\{0,w\}$ and $z_i=w-x_i$. Two selected endpoints are impossible by the ternary bound on $y_e$. The slope is
$$
2\cdot16^{-|V(J)|}\sum_{I\ \mathrm{independent}} (16^{-r})^{|\{e:e\cap I\ne\varnothing\}|}.
$$
Interpolate to argument one from $r=1,\ldots,|E(J)|+1$. This recovers the number of independent sets and completes the proof.
