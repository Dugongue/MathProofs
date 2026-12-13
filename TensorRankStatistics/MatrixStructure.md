# Recovering a hidden matrix structure with tensor isomorphism queries

Let $T$ be a trilinear form over $k=\mathbb F_q$, with first mode $X$. Let $G_T$ denote the first-mode projection of its automorphism group. Suppose there is an unknown identification
$$
             X=\operatorname{Hom}(k^b,k^m),\qquad m>3b,
$$
in which
$$
 \{u\mapsto A u:A\in\mathrm{SL}_m(k)\}
      \ \le\ G_T\ \le\
 \{u\mapsto A u B:A\in\mathrm{GL}_m(k),\ B\in\mathrm{GL}_b(k)\}.
 \tag{1}
$$
The other two modes may transform arbitrarily in lifts of the left special linear group. Only existence of such lifts is assumed.

**Theorem.** Ordinary three-tensor isomorphism decision suffices to recover every attainable determinant triple of transporters between $T$ and any second form $S$ of the same format, with one witness per triple. The reduction is deterministic and correct on all inputs. On inputs satisfying (1) in any mode the work outside the oracle and the query count are
$$
                   q^{O(b^2)}\operatorname{poly}(L),
$$
with polynomial query lengths in the input bit length $L$. The factorization, the mode and $b$ need not be given.

For fixed fields the overhead is polynomial for $b=O(\sqrt{\log L})$. Already for $b=2$, a projection equal to the left special linear group contains no transvections on $X$, since each difference from the identity has rank divisible by $b$.

We use the vector and quotient marks, spanning lists, unnormalized search and fixed-matrix lifting of [Finding a large special linear block without being given its coordinates](../TensorQuotientSearch/HiddenBlock.md). A transporter is written $T=S\circ (g_X,g_Y,g_Z)$ in the given bases. Test ordinary equivalence first. For each candidate width $b=1,2,\ldots$ try every mode of dimension $n=mb$ with integral $m>3b$. After the possible widths are exhausted, the unnormalized search handles all remaining inputs. Zero-dimensional modes are immediate. We first describe coordinate recovery under (1), then give tests ensuring correctness for every trial.

## Finding independent columns without seeing the matrices

A frame will mean a tuple $x_1,\ldots,x_j$ in $X$ whose concatenated matrix has all $jb$ columns independent. Set
$$
 M=\sum_i\operatorname{im}(x_i),\qquad r=m-jb,
 \qquad W_M=\{u\mid\operatorname{im}(u)\subseteq M\}.
$$
Write $H$ for the subgroup of $G_T$ fixing the tuple pointwise. We can test if $H$ sends $z$ to $z'$ by one marked comparison. When $r>b$, all vectors $z$ extending the frame form one orbit. Indeed the subgroup of left special linear transformations fixing $M$ pointwise is transitive on the extensions, by mapping the new columns and adjusting the determinant with an unused dimension. Also, any $u\mapsto A u B$ fixing the frame has $A M=M$, so a nonextension cannot map to an extension.

We use a fixed list $\mathcal L$ of size $q^{O(b^2)}\operatorname{poly}(n)$ such that the fraction of list entries in any affine subspace is within $q^{-3b^2}/8$ of its density. This is the trace construction in the linked paper, taking an extension field of smallest size exceeding $8n q^{3b^2}$. The character estimate holds also for translates. In particular the list meets every nonempty affine subspace of codimension at most $3b^2$.

Strictly more than half the list extends every frame with $r>b$. Indeed, for each one-dimensional subspace $k a\le k^b$ the obstruction $za\in M$ has codimension $r$. A union bound gives failure fraction at most
$$
           \frac{q^b-1}{q-1}\big(q^{-r}+q^{-3b^2}/8\big)<1/2 .
$$
For $q=2$ use $(2^b-1)2^{-b-1}=1/2-2^{-b-1}$ in the first term. Consequently a given vector extends the frame precisely if $H$ can send it to more than half the entries of $\mathcal L$. This yields both a test and a deterministic way to extend frames.

## Recovering the maps into a column span

Suppose $b<r\le3b$. Test a vector $u$ as follows. For every ordered pair $z,z'$ from the list extending the frame, ask whether an element of $H$ can send $z$ to $z'$ **while fixing $u$**. All answers are affirmative exactly when $u\in W_M$.

One direction uses the left special linear subgroup fixing $M$ pointwise. Conversely, write bars for matrices reduced modulo $M$, and suppose $s=\operatorname{rank}(\bar u)>0$. Choose a $b$-space of $k^m/M$ containing $\operatorname{im}(\bar u)$, and another $b$-space missing some vector of that image. This is possible since $s\le b<r$. Prescribing $\bar z$ and $\bar z'$ to be injections onto these two spaces takes $rb\le3b^2$ affine constraints each, so such list entries occur. A map fulfilling the query would preserve the dimension of the intersection of the two column spans of $\bar u,\bar z$ when passing to $\bar u,\bar z'$. The dimensions differ.

Apply this test to all $u\in\mathcal L$ and span the successful entries. These span $W_M$, because the quotient of $X$ by $W_M$ has dimension $rb\le3b^2$ and every hyperplane in $W_M$ has strictly fewer list entries than $W_M$, by the error bound.

For any rank-$b$ vector $x$ we can now recover
$$
               W_x=\{u\mid\operatorname{im}(u)\subseteq \operatorname{im}(x)\}.
$$
Start a frame with $x$ and extend until $b<r\le2b$. Remove each member other than $x$ in turn, restoring it before the next removal. Recover $W_M$ for each remaining frame, which has residual dimension $r+b\le3b$. Their intersection is $W_x$ by directness of the column spans. There are at least two members in the extended frame since $m>3b$.

## Reconstructing both factors

Choose a rank-$b$ vector $x$ by the extension test for the empty frame. The list entries $y$ extending $(x)$ span $X$. For example their failure fraction is at most
$$
      \frac{q^b-1}{q-1}\big(q^{-(m-b)}+q^{-3b^2}/8\big)<1/3
$$
by $m>3b$, whereas a hyperplane has fraction at most $1/q+q^{-3b^2}/8$. Choose a spanning sublist of size $n$.

For each such $y$, compute $W_x,W_y$ and $W_{x+u}$ for $u\in W_y$. There are $q^{b^2}$ choices of $u$ and $x+u$ always has rank $b$. Inside $W_x\oplus W_y$ the space $W_{x+u}$ is the graph of a linear map $P_u:W_x\to W_y$. In the hidden coordinates, for $u=y C$ this means
$$
                   P_u(x D)=y C D,\qquad D\in\mathrm{Mat}_b(k).
$$
In particular $P_y$ is invertible.

Use a single such $y$ to recover the algebra $\mathcal A$ of operators $P_y^{-1}P_u$ on $W_x$. This is the full algebra of left multiplications by $b$-by-$b$ matrices. Evaluation at $x$ is a linear bijection from $\mathcal A$ to $W_x$. To obtain explicit matrix coordinates, enumerate $\mathcal A$ to find an idempotent $e$ of operator rank $b$. It corresponds to a rank-one matrix since left multiplication by $C$ has rank $b\operatorname{rank}(C)$. Left multiplication on $\mathcal A e$ represents $\mathcal A$ as all $b$-by-$b$ matrices in any basis of this ideal. Indeed for a rank-one matrix $e=v f$, the ideal consists of the matrices $w f$ and its action is the natural one. Thus the recovered matrices are conjugated from the hidden ones by a single change of basis in $k^b$.

Use evaluation at $x$ to transfer these matrix coordinates to $W_x$. Define the right matrix-unit operations in those coordinates, and transfer them to every $W_y$ by $P_y$. All operations agree with the true right matrix units in one common basis of the hidden domain, by the displayed graph formula. Since the $W_y$ span $X$, the resulting linear constraints determine each operation on $X$ uniquely. Finally take a basis of the image of right multiplication by the first diagonal unit, and transfer it to each column by right multiplication by $E_{1j}$ for $1\le j\le b$. This gives the entire matrix identification up to changes of row and column bases.

## Verifying arbitrary trials

Run coordinate recovery independently at both ends. Discard a trial on missing choices, inconsistent linear data, unexpected dimensions or failure to produce bases. Impose the stated dimensions and loop bounds throughout. When (1) holds for $T$, it also holds for $S$ by transporting the identification via any isomorphism. The recovered identifications at both ends then differ from these compatible ones only by row and column bases.

First verify the lower inclusion of (1) at both ends by testing every elementary generator as a prescribed first matrix of a self-comparison. Next verify that **every** transporter in the recovered coordinates sends rank-one matrices to rank-one matrices. Under the certified left special linear actions, the orbits of matrices are classified by row space. In fact equal row spaces imply equal kernels as maps on $k^b$, and the induced isomorphism of column spans extends to a determinant-one map since $m>b$. Representatives can be obtained by placing every $b$-by-$b$ matrix in the top $b$ rows and padding by zeros. For every rank-one source representative and every target representative of rank above one, test if some transporter sends the former to the latter. Any positive answer rejects the trial. An invertible map cannot send a nonzero vector to zero. These tests are complete by independent precomposition and postcomposition with lifts of the two special linear groups.

For clarity, any invertible linear map preserving rank one in this direction is $u\mapsto A u B$. A linear space of rank-at-most-one matrices must have a common image line or a common row line, since the sum of two such matrices with both lines different has rank two. In more detail, two different image lines force the same row line, and any third nonzero member must share it with one of those two. Since $m>b$, each $m$-space of matrices supported on one fixed row line therefore maps to another of this type. On the individual column spaces $v e_j^{\mathsf T}$ the map has the form $A_j v f_j$ with invertible $A_j$ and nonzero row functionals $f_j$. Surjectivity forces the $f_j$ to be independent. Applying the rank-one property to $v(e_i^{\mathsf T}+e_j^{\mathsf T})$ shows $A_i v,A_j v$ are proportional for every nonzero $v$. Hence $A_j$ is a scalar multiple of $A_i$, by considering a basis and pairwise sums. Absorb the scalars into the $f_j$ to obtain the stated form.

## Determinant recovery

For each $B\in\mathrm{GL}_b(k)$ and $a\in k^\times$, prescribe the entire first matrix in the recovered coordinates by
$$
                 u\mapsto\operatorname{diag}(a,1,\ldots,1)u B .
$$
Every transporter can be brought to one such prescription by postcomposing with a lift of a left special linear transformation on the target. The lift may be taken with determinant one on every mode, since $\mathrm{SL}_m(k)$ is perfect for $m\ge3$ and products of commutators can be lifted factor by factor. Thus these prescriptions retain all original determinant triples.

Use the linked fixed-matrix lifting algorithm for each feasible prescription, and compose with the kernel fixing the first mode to recover all triples and witnesses for that prescription. Take the union, computing the actual determinants in the input bases. The tests prove completeness even for success at a width below the promised one. The lists, all repetitions and the matrix enumerations have size $q^{O(b^2)}\operatorname{poly}(L)$ and use only polynomial-length individual queries. This proves the theorem. $\square$
