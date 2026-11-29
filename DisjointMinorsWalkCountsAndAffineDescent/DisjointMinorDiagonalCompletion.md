# Sharp diagonal rank bound from disjoint minors

Let \(F\) be any field and \(A\) an \(N\times N\) matrix over \(F\), with \(N\ge 1\). Define
\[
r(A)=\max_{I\cap J=\varnothing}\operatorname{rank} A_{I,J},\qquad
\mu(A)=\min_{D\ \mathrm{diagonal}}\operatorname{rank}(A+D).
\]
Then
\[
r(A)\le \mu(A)\le \min\{N-1,\,2r(A)\}.
\]
The upper bound is sharp at each \(N\) and each possible \(r(A)\). In particular, this answers [H. A. Helfgott's MathOverflow question 339713](https://mathoverflow.net/questions/339713) affirmatively over every field.

## Matroid matching

Let \(e_i\) be the coordinate basis of \(V=F^N\), and let \(a_i\) be column \(i\) of \(A\). Pair column \(e_i\) with column \(a_i\) in \(B=[I_N\mid A]\). The maximum number of pairs whose union is linearly independent is \(r(A)\). In fact, for any set \(J\) of pair indices, the rank of its \(2|J|\) columns is
\[
|J|+\operatorname{rank} A_{J^c,J},
\]
by projecting away the span of \(\{e_j:j\in J\}\). Thus \(|J|\) pairs are independent precisely when \(A_{J^c,J}\) has full column rank. Conversely, a rank-\(s\) disjoint submatrix contains an invertible \(s\times s\) submatrix. Its \(s\) column indices give independent pairs.

Apply the Lovász linear matroid matching min–max theorem in the formulation of Geelen and Iwata, Theorem 4.4. It decomposes \(B=B_1+B_2\) and partitions the column pairs into blocks indexed by \(j\) so that
\[
r(A)=\operatorname{rank} B_1+
  \sum_j\left\lfloor \tfrac12\operatorname{rank}
      (B_2\text{ restricted to block }j)\right\rfloor .
\]
The introduction specifies that the results and proofs hold over any field. Section 2 defines skew-symmetry with zero diagonal, which covers characteristic two. [James Geelen and Satoru Iwata, *Matroid matching via mixed skew-symmetric matrices*, Combinatorica 25 (2005), 187–215.](https://www.math.uwaterloo.ca/~jfgeelen/Publications/iwata.pdf)

Set \(U=\operatorname{im}B_1\) and \(u=\dim U\), and put bars over vectors projected to \(V/U\). For block \(j\), let \(P_j\) be its pair indices and define
\[
V_j=\operatorname{span}\{\bar e_i,\bar a_i:i\in P_j\},\qquad d_j=\dim V_j.
\]
Each projected column of \(B\) is the projection of the corresponding column of \(B_2\). Consequently,
\[
u+\sum_j\lfloor d_j/2\rfloor\le r(A). \tag{1}
\]

## Choosing the diagonal

The completed column \(i\) has the form \(a_i+t_i e_i\). Its image belongs to \(V_j\) for \(i\in P_j\). If \(d_j\) is odd and the vectors \(\bar e_i\) for \(i\in P_j\) are independent, choose a linear functional \(\lambda_j:V_j\to F\) taking value \(1\) on each \(\bar e_i\). The block is nonempty, so \(\lambda_j\) is nonzero. Choosing \(t_i=-\lambda_j(\bar a_i)\) puts every projected completed column in this block in the \((d_j-1)\)-dimensional kernel of \(\lambda_j\).

The remaining odd-dimensional blocks have a dependence among their projected coordinate vectors. Each provides a nonzero vector in
\[
U\cap\operatorname{span}\{e_i:i\in P_j\}.
\]
These vectors for distinct blocks are independent because their coordinate supports are disjoint. The number \(b\) of such blocks is therefore at most \(u\). For these and the even-dimensional blocks, take \(t_i=0\).

The span of all projected completed columns has dimension at most \(2\sum_j\lfloor d_j/2\rfloor+b\). Lifting to \(V\) adds at most \(u\) dimensions. By (1), the completed rank satisfies
\[
\operatorname{rank}(A+D)
\le u+2\sum_j\lfloor d_j/2\rfloor+b
\le 2r(A).
\]
The bound \(N-1\) follows by choosing the diagonal correction that makes every row sum zero. The lower bound \(r(A)\le\mu(A)\) holds because a disjoint submatrix is unaffected by diagonal changes.

## Sharpness

Given \(1\le r\le\lfloor N/2\rfloor\), set \(L=\min\{N,2r+1\}\). Take the adjacency matrix of the directed \(L\)-cycle, with edges \(i\to i+1\) modulo \(L\), and pad by zero rows and columns to size \(N\). A disjoint submatrix has rank at most \(\lfloor L/2\rfloor=r\) since all its nonzero entries are supported on the \(L\) cycle indices. Rows \(0,2,\ldots,2r-2\) and columns \(1,3,\ldots,2r-1\) give an identity submatrix of size \(r\), so \(r(A)=r\).

For every diagonal completion, rows \(0,1,\ldots,L-2\) and columns \(1,2,\ldots,L-1\) give a lower triangular submatrix with diagonal entries \(1\). Diagonal corrections affect only its subdiagonal. Thus every completed rank is at least \(L-1\). Subtracting the identity on the cycle kills the vector that is \(1\) at each cycle index, so the minimum rank is \(L-1=\min\{N-1,2r\}\). For \(r=0\), the zero matrix attains the bound.

## Balanced cuts

For \(N=2n>0\), any invertible disjoint \(r(A)\times r(A)\) submatrix extends to a cut with \(n\) row indices and the complementary \(n\) column indices. Add \(n-r(A)\) unused indices to its row set and put all remaining indices in the column set. The resulting submatrix has rank \(r(A)\) by its construction and the definition of \(r(A)\). If every diagonal completion has rank at least \(2n-k\), then \(2n-k\le 2r(A)\). In particular \(r(A)\ge n-\lfloor k/2\rfloor\), which implies the requested rank lower bound \(n-k\). For \(n=0\), take the empty cut.

The public discussion includes Hugo Rocha's bound \(3r(A)-1\) for \(r(A)>0\). The stronger rank bound above proves the full balanced-cut statement. The proof is informal and uses the published linear matroid matching min–max theorem. [MathOverflow discussion.](https://mathoverflow.net/questions/339713)
