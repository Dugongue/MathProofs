# Prefix discrepancy detects finite dimension

For a nonzero real normed space $X$ and a real matrix $A$ with $d$ rows and $n$ ordered columns, put

$$
D_X(A)=\inf_{u_j\in X,\ \|u_j\|=1}
\max_{i,\ 0\le k\le n}\left\|\sum_{j=1}^k A_{ij}u_j\right\|.
$$

The vectors may be chosen after seeing the whole matrix. In dimension one they are signs. In Euclidean dimension two they allow arbitrary complex phases.

**Theorem 1 (finite rank).** For every positive integer $r$ there is $c_r>0$ such that for every sufficiently large $N$ there is a square $N$ by $N$ matrix with nonnegative rational entries and Euclidean unit columns for which

$$
D_{\mathbb R^r}(A)\ \ge\ C_r(\log\log N)^{c_r},\qquad C_r>0.
$$

The bound holds even with $\|u_j\|_2\ge1$ and an arbitrary vector added to each row trajectory, counting the empty prefix. On an unbounded sequence of sizes all columns can be required to occur in identical pairs. A permutation then permits scalar prefix discrepancy at most one and final sum zero.

**Theorem 2 (dimension).** Taking the supremum over finite real matrices with column norms at most one gives

$$
\sup_A D_X(A)=
\begin{cases}
1 & \dim X=\infty,\\
+\infty & 1\le\dim X<\infty.
\end{cases}
$$

The same formula holds if the test matrices are restricted to square nonnegative rational matrices with Euclidean unit columns occurring in pairs. An infinite-dimensional infimum need not be attained by the argument.

**Theorem 3 (computable streams).** For every fixed positive rank, bounded offline prefix vector discrepancy of primitive recursive streams is $\Sigma^0_2$-complete. Allowing any one finite rank for the whole stream gives the same completeness result. The lower bounds already hold for locally finite nonnegative rational unit columns admitting a computable reordering into identical pairs and a unit-vector colouring in Hilbert space with prefix bound one. Precise conventions appear below.

The starting point is Shiva Kintali's [nested mean and difference construction](https://shivakintali.github.io/papers/StrongKomlos.pdf), Lemma 2.2, which gives the scalar obstruction with a stronger scalar exponent. Its scalar gain uses $\max(|h+z|,|h-z|)=|h|+|z|$. Orthogonal vectors destroy that identity. We instead select a whole set of rows at one prefix, retain their total squared length and recover too many nearly orthogonal directions from them.

## A simultaneous selection lemma

Write $P_r(M,a)$ if, for every assignment of vectors of Euclidean norm at least one in $\mathbb R^r$ to the columns of $M$ and every assignment of starting vectors to its rows, some row at some prefix has norm at least $a$. A repeated column may receive a different vector each time.

Fix $r\ge1$, $a>0$, and

$$
\eta=\frac{1}{16r\,2^r}.
$$

Partition the unit sphere into $B$ cells of diameter at most $\eta$. For instance, subdivide each side of the enclosing cube into $\lceil 2r/\eta\rceil$ parts and use a fixed convention on boundaries. We may take $B=\lceil 2r/\eta\rceil^r$, including empty cells.

Given $P_r(M,a)$ with $d$ rows, construct $T_j(M)$ for $0\le j\le r$. They have column norms at most one if $M$ does. The following property refers to row values divided by $a$.

For every colouring and starting vectors there is a prefix and an ordered list $S$ of $2^j$ distinct rows at that prefix with values $p_i$ such that

1. $\sum_{i\in S}\|p_i\|^2\ge 2^j$.
2. There are $j+1$ vectors of norm at least one, each obtained from the list by a scalar linear combination with coefficient vector of Euclidean norm at most one. If $\max_{i\in S}\|p_i\|^2\le 1+\delta$, where $\delta\ge0$, any two of their unit directions have absolute inner product at most
$$
2^j(\delta+2\eta).
$$

Take $T_0(M)=M$. One large row suffices. For the induction let $D$ be the row count of $T_{j-1}(M)$ and set $L=1+B(D-1)$. Make $L$ groups, each of $d$ pairs of physical rows. In each pair write the actual row values as

$$
(p^+,p^-)=((h+z)/\sqrt2,(h-z)/\sqrt2)
$$

before division by $a$. Thus arbitrary offsets simply specify initial $h,z$. We use two kinds of column.

* An original column of $M$ in group $\ell$ acts on its $d$ means $h$ only.
* A column of $T_{j-1}(M)$ acts on the differences $z$ of $D$ chosen pairs, in distinct groups, only.

Both operations preserve the column norm, by orthogonality of the two-by-two change of basis. For the second kind, form a word $Q$ by concatenating a whole copy of $T_{j-1}(M)$ for every choice of $D$ distinct groups in increasing order and one pair per chosen group. The rows of the copy follow that order.

Set $W_{L+1}=Q$. For $\ell=L,\ldots,1$, write the original columns of $M$ in order in group $\ell$, inserting $W_{\ell+1}$ into every gap including both ends. The resulting $W_1$ is $T_j(M)$. Its order is fixed in advance.

In $W_1$ the means of group one visit a translated $M$ trajectory at the starts of the inserted words. Select an insertion where some mean has norm at least $a$. That mean stays fixed throughout the insertion. Repeat inside the selected insertion for group two and so on. At the resulting copy of $Q$ there is one such fixed mean in every group. At least $D$ of their directions lie in one cell. Use the corresponding copy in $Q$. Its initial differences may include all changes by earlier copies, which the arbitrary offsets in the inductive assertion allow.

Apply that assertion to this copy and take the indicated prefix. From now on all values are divided by $a$. For the $m=2^{j-1}$ selected differences $z_i$ we have $\sum_i\|z_i\|^2\ge m$. Their means $h_i$ have norms at least one and directions in one cell. Select both physical rows of all these pairs. Their total squared norm is at least $2m$. The old $j$ vectors are recovered by taking differences, and we adjoin $h_1$ by taking a mean. These coefficient vectors still have norm at most one.

Suppose all selected physical squared norms are at most $1+\delta$. Each $\|z_i\|^2$ is at most $1+2\delta$, by the pair energy identity. The old mutual bound is at most $2^{j-1}(2\delta+2\eta)$. For the new correlations, both signs in the pair give

$$
|\langle h_i,z_i\rangle|
\le 1+\delta-\tfrac12(\|h_i\|^2+\|z_i\|^2).
$$

Summation gives at most $m\delta$ on the right. With $v=h_1/\|h_1\|$, the common cell and Cauchy–Schwarz imply

$$
\sum_i|\langle v,z_i\rangle|
\le m\delta+\eta\sum_i\|z_i\|
\le m(\delta+\eta\sqrt{1+2\delta})
\le 2m(\delta+2\eta).
$$

Here $\sqrt{1+2\delta}\le1+\delta$ and $\eta\le1$. Each old vector uses coefficients individually bounded by one on the $z_i$ and has norm at least one. This proves the claimed bound for each normalized correlation and completes the induction.

At $j=r$ take $\delta=\eta$. If all selected physical squared norms were at most $1+\eta$, the $r+1$ unit directions in $\mathbb R^r$ would have a Gram matrix with off-diagonal absolute row sums at most $3/16$. Such a matrix is nonsingular, by taking a largest absolute coordinate of a putative null vector. Consequently

$$
P_r(M,a)\quad\Longrightarrow\quad
P_r(T_r(M),a\sqrt{1+\eta}).
$$

The detector in this proof needs the total energy of its selected rows. A single large row would give no control of the sum of the cross terms.

## Iteration and square rational matrices

Start at $M_0=[1]$ with $a=1/2$, by the triangle inequality on the two endpoints. Put $M_{t+1}=T_r(M_t)$. The guaranteed norm is $(1+\eta)^{t/2}/2$.

Each column of $M_t$ has exactly $s=2^b$ nonzeros of absolute value $1/\sqrt{s}$, with $0\le b\le rt$ depending on the column. Indeed each change of basis doubles the support, and in one iteration an individual column undergoes at most $r$ changes of basis. Replace its magnitude by $2^{-\lceil b/2\rceil}$, multiplying it by a factor in $[1/\sqrt2,1]$. This costs at most $\sqrt2$ in the guarantee, since the factors times $\sqrt2$ can be absorbed into the allowed colours after scaling the entire path including offsets. When $b$ is odd, add $s$ private entries of the new magnitude on fresh rows of that column to restore norm one. Split each row into its nonnegative and negative parts, using absolute values for the latter. The old trajectory is the difference of the two new trajectories with starting vector given by the difference of their offsets. This costs a further factor two.

Append an identical copy of all columns after the original word. Add pairs of identical coordinate columns as needed, and zero rows, making an even square of order the smallest even integer at least the row count and twice the original column count. The lower bound persists in the initial word. All entries are nonnegative dyadic rationals. After pairing equal columns, opposite scalar signs give the asserted reordering. To reach any larger square size one may append zero rows and coordinate columns, keeping the pairing when the increase is even.

Here are size details to verify the exponent. Within one iteration on a $d$ by $n$ matrix let $d_j,n_j$ denote the size of $T_j(M)$. With $D=d_{j-1}$ and $L$ as above,

$$
d_j=2dL\le(2Bd)^j d,\qquad
n_j+1=(n+1)^L\left(1+\binom{L}{D}d^D n_{j-1}\right).
$$

The length identity counts the $n+1$ insertions at every level. Thus if $d(t),n(t)$ are the sizes of $M_t$, then

$$
\log(2d(t))=O_r((r+1)^t),\qquad
\log(2n(t+1))\le K_r d(t)^r\log(2d(t)n(t)).
$$

For the second bound take logarithms in the identity and sum over $1\le j\le r$, using $L\le BD$ and $\binom LD\le 2^L$. Taking one more logarithm and summing over iterations gives $\log\log(4d(t)n(t))=O_r((r+1)^t)$. The added private rows number at most $2^{rt}n(t)$, so the resulting square sizes $N_t$ satisfy the same upper estimate for $\log\log(4N_t)$. Taking the last $t$ with $N_t\le N$ and applying this estimate to $t+1$ proves Theorem 1 with

$$
c_r=\frac{\log(1+\eta)}{2\log(r+1)}.
$$

## The dimension dichotomy

For finite-dimensional $X$ take a real linear isomorphism $U:X\to\mathbb R^r$ scaled to satisfy $\|x\|\le\|Ux\|_2\le K\|x\|$. Theorem 1 applies to the transformed colours, losing at most the fixed factor $K$. More generally, if a nonempty allowed colour set in any normed space omits zero from its weak closure, finitely many continuous linear functionals together define a bounded map to a Euclidean space whose norm on every allowed colour is at least one, after rescaling. The same obstruction applies. In particular no fixed norm-compact subset of a unit sphere suffices.

For the reverse direction we use two classical or published inputs. By [Chewi, Gerber, Rigollet and Turner, Theorem 10](https://arxiv.org/pdf/2109.08280), for every $\epsilon>0$ a finite ordered matrix as in Theorem 2 has a Euclidean vector colouring with all prefix norms at most $1+\epsilon$. The positive probability assertion suffices. Its colours span dimension at most $n$ and can be moved isometrically into $\mathbb R^n$. Compactness as $\epsilon$ decreases to zero gives a colouring with bound one there.

If $X$ is infinite-dimensional, [Dvoretzky's theorem](https://doi.org/10.1073/pnas.45.2.223) gives for each $\epsilon>0$ a linear map $V\colon \mathbb R^n\to X$ with

$$
\|x\|_2\le\|Vx\|\le(1+\epsilon)\|x\|_2.
$$

It suffices to apply the finite-dimensional form inside arbitrarily large finite-dimensional subspaces. Move the Euclidean colours by $V$ and normalize each to norm one. The normalization changes each by at most $\epsilon$, so all prefix norms are at most $1+(n+1)\epsilon$ since each scalar entry has modulus at most one. Taking the infimum gives at most one. Two identical coordinate columns in a two-row matrix force one at the first step. This proves Theorem 2, also for complex spaces viewed over the reals.

## Infinite streams and the arithmetical hierarchy

Use codes for primitive recursive functions sending each nonnegative integer to a finite list specifying a finitely supported rational column on countably many rows. Invalid lists or columns of norm other than one are interpreted as a fixed coordinate column, making the representation total. In rank $r$ the question is whether there exists an infinite sequence of Euclidean unit colours in $\mathbb R^r$ with a common finite bound for every row at every prefix. No effectivity is required of the colours.

For a given positive integer bound $b$ and prefix length $n$, existence of colours satisfying that bound through $n$ is decidable by the decision theorem for real closed fields. There are finitely many relevant rows and all constraints are polynomial with rational coefficients. By compactness of the product of unit spheres, feasibility at every length for one $b$ is equivalent to existence of a single infinite colouring. Thus the question has form $\exists b\,\forall n$ with a decidable predicate. An extra existential choice of rank leaves it in the same class.

For hardness take any $\Sigma^0_2$ predicate $\exists k\,\forall m\,R(e,k,m)$ with $R$ primitive recursive. At stage $s$ compute the least $k\le s$ passing all tests $m\le s$, using $s+1$ if none passes. These numbers are nondecreasing and bounded exactly on positive instances. Call a strict increase an event.

On the $q$-th event, starting with $q=1$, output a paired square from the preceding proof for rank $q$ with guarantee exceeding $q$. At a stage with no event output two identical coordinate columns. Use fresh rows for each stage. All finite constructions are primitive recursive uniformly in $q$. For example $t= \lceil 32 q^2/\eta\rceil$ iterations suffice by $(1+\eta)^t\ge1+t\eta$ and the guarantee $(1+\eta)^{t/2}/(4\sqrt2)$. Words are built by finite loops and primitive recursion on iterations, levels and group numbers, with no search for suitable colours or sphere partitions. The column at index $n$ requires at most the first $n+1$ stages.

With finitely many events even scalar signs give some finite bound, since only finitely many exceptional finite blocks occur. With infinitely many events any fixed rank $r$ is defeated on every event $q\ge r$, by embedding the colours isometrically into rank $q$. This is a computable many-one reduction for both questions. Each row occurs finitely often. The pair permutation is computable block by block, and in the original order each finite block has the exact Euclidean bound one proved above. Embedding those finite colour spaces into a common separable Hilbert space gives the final assertion of Theorem 3.
