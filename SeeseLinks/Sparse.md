# Approximate inverses at the scale of terminal rank

Work over the binary field. Let $X,Y$ be disjoint sets of $k$ terminals and $I$ an internal set. Assume the mixed matrix
$$
 P=\begin{pmatrix}U&B\\ Q&A\end{pmatrix}
$$
with rows $X,I$ and columns $Y,I$ is nonsingular. Here $A$ is symmetric, with arbitrary diagonal. All four blocks have supplied entries. For example take a [minimal linkage](Critical.md), or any nonsingular mixed minor obtained by expanding the [generic diagonal](Colors.md).

Call a matrix expression admissible if it is a sum of a bounded number of products of bounded length of supplied entry matrices with coordinate restrictions. All factors come from a fixed finite menu with a fixed number of advice assignments. Identity, diagonal masks, transposes and zero are permitted. Intermediate coordinates agree at each interface. Only entries of the factors need be supplied. The products themselves need no logical test.

**Theorem.** Suppose an admissible square matrix $C$ on $I$ satisfies
$$
 \operatorname{rk}(1-AC)\le ck
$$
for a constant $c$. Then a fixed ordinary MSO test with unary advice supplies matchings between restrictions of $X,Y$ of size tending to infinity with $k$. In particular $C=0$ suffices when $|I|=O(k)$. The test can be chosen independently of $c$ for a fixed admissible family.

## Regularization

Put $r=\operatorname{rk}(1-AC)$ and $C_0=C^\top AC$. Then
$$
 AC_0-1=A(C^\top A-1)C+(AC-1)
$$
has rank at most $2r$. Choose a nonsingular principal submatrix of $C_0$ of order its rank, by taking coordinate vectors giving a basis modulo the radical of the symmetric form. Keep that block and put identity on the remaining coordinates, with zero cross blocks. The resulting invertible $D$ is admissible by unary masks. It differs from $C_0$ in at most $2r$ rows and columns in the sense that every changed entry meets one of those indices. Hence the difference has rank at most $4r$. It follows that
$$
 E=A+D^{-1},\qquad \operatorname{rk} E=\operatorname{rk}(AD+1)\le6r .
$$

## A determinant order bound

In the formal series ring put
$$
 S(u)=U+B(D^{-1}+uE)^{-1}Q.
$$
The order of $\det S(u)$ at zero is at most $6ck$. Indeed multiply by the unit $\det(D^{-1}+uE)$ to get the determinant of the bordered matrix with that internal block. This polynomial is nonzero at one by the assumption on $P$. Its degree is at most $\operatorname{rk}E$ by column multilinearity, since any larger selection of perturbation columns is dependent.

For $L=\lceil12c\rceil+1$ the coefficients satisfy
$$
 S_j=[j=0]U+BD(1+AD)^j Q,\qquad
 \sum_{j=0}^L\operatorname{rk} S_j\ge k/2 .
$$
Otherwise their common left kernel has dimension greater than $k/2$. Constant invertible row operations would make that many rows divisible by $u^{L+1}$, violating the order bound. Expanding the displayed expressions gives a bounded total number $M(c)$ of products of length at most $d(c)$ of the original supplied factors and masks. One has rank at least $k/(2M(c))$. Apply the [unnamed sequence theorem](Anonymous.md). No occurrences of $D^{-1}$ have to be supplied. $\square$

**Growing error.** There is even a nondecreasing unbounded function $f(k)$ allowing error at most $kf(k)$ for the same conclusion. For integer $a\ge1$ take strictly increasing thresholds $k_a\ge 2M(a)N(a,d(a))$. Set $f(k)=a$ from $k_a$ up to $k_{a+1}-1$ and zero before $k_1$. The very same matching formula works throughout. In particular one may allow $kf(k)$ internal points with no other assumption. This gives no polynomial improvement in the exponent.

## Bounded-width approximants

Suppose $A$ differs, off the diagonal, from a supplied bounded-rank-width graph by a matrix admitting a completion on the diagonal of rank at most $ck$. Then the preceding theorem applies, provided the internal diagonal of $P$ is freely choosable as in the minimal linkage case. Indeed choose a diagonal on the approximant making its matrix $T$ invertible. The determinant polynomial contains the full squarefree diagonal monomial and is multilinear. Align the diagonal on $A$ to realize the stated error. Take $C=T^{-1}$.

Here are details that justify the entry test for this inverse. Use the ordinary MSO expression tree with leaf origins cited in the [overview](README.md). Fix an output row $i$ and a right-hand-side position $j$. We need to know if a bit vector $x$ satisfies $Tx=e_j$ and $x_i=1$. On bounded labels use the following finite table at a node. For each possible vector of exterior contributions, one bit per label, and each vector of parities of the selected $x$ by label, record feasibility of the equations on those leaves and of the marked bit requirement when present. At a leaf use its diagonal, its two possible marks and the selected bit. Relabelings pull back exterior contributions and sum parities forward.

At a join guess the total vector of child parities added over the binary field. For each child of proposed parity $p$ its contribution from other children is the cross-label table applied to the total plus $p$. Thus for each fixed exterior and total one has a finite set of allowed parities for each child, determined by its table and the fixed operation. Test whether the total lies in the set sum of these allowed sets. This gives a finite commutative monoid calculation over the children, simultaneously for every exterior and total. Bounded-arity operations can instead use the ordered tuple of child tables. This describes the usual disjoint union and cross-label join operations, with any child label changes performed first.

With neither mark present store all default tables by unary advice. Also store at each join the counts of the default child types up to a fixed threshold and modulo a fixed period beyond it. Such bounds exist since powers of each element of a finite monoid are eventually periodic. Increase the threshold by two so that removing up to two known children is possible. For the actual query only the paths to $i,j$ can change. Guess new tables there by monadic sets. At a join remove the at most two affected child types from the stored counts and add the updated ones, checking the finite transition. Affected children are definable by ancestry. All other tables stay at default. This works also when the marks coincide. The root test with zero exterior is exactly the desired entry, since $T$ is invertible. Advice is independent of $i,j$. Correctness is needed on the chosen expression and advice, as for every supplied relation here.

For an arbitrary fixed internal diagonal the same conclusion holds if the discrepancy bound already refers to an invertible supplied approximant of this form. Merely changing that fixed diagonal might destroy nonsingularity of the bordered matrix.
