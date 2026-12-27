# Exact catalyst ranks for tensor products of arbitrary length

Let $R$ be a principal ideal domain with fraction field $F$, including the case of a field. Three-tensor restriction $X\to_R Y$ means conversion by a linear map at each site. In $\boxtimes$ group corresponding sites. A catalyst is any nonzero finite three-tensor $C$ required to be returned exactly, so $X\boxtimes C\to_R Y\boxtimes C$. Its width is its largest side. Its slice rank parameter here is
$$
 \rho(C)=\min\{\operatorname{rank}_F w:0\ne w\in W\},
$$
where $W$ is the $F$-span of its first-site matrix slices. This is the minimum matrix rank in a space, distinct from tensor slice rank. Write $J_d$ for the one-slice tensor with slice $I_d$.

**Theorem 1.** Given any finite system of noncommutative polynomial equations over $\mathbb Z$ with two lists of central scalar parameters $p,q$, effectively construct two three-tensor pencils $A(p),B(q)$ of the same format. Each parameter appears as one entry and all remaining entries are binary. Simultaneously over every $R$ above, every $d,n\ge1$ and any lists of specializations $p_1,\ldots,p_n$ and $q_1,\ldots,q_n$, the following are equivalent for
$$
 X=\mathop{\boxtimes}_{i=1}^n A(p_i),\qquad
 Y=\mathop{\boxtimes}_{j=1}^n B(q_j).
$$

1. Some catalyst with $\rho(C)=d$ converts $X$ to $Y$.
2. $J_d$ converts $X$ to $Y$ as a catalyst.
3. The bipartite graph with edge $ij$ precisely when the system at $(p_i,q_j)$ has a solution in $\operatorname{Mat}_d(R)$ has a perfect matching.

In particular the minimum width is the least such $d$, with infinity allowed. For identical input pairs every equal positive power has exactly the same spectrum. There is **no cutoff** on either the auxiliary dimensions or the length of the product. The recovering dimension is exactly the minimum nonzero matrix rank in the given auxiliary space. Even if this rank is far below every side length, it suffices by itself.

The starting points are [S. Barez, *Universality of exact tensor catalysis*](https://hexagonmath.org/2612.06915v1) for marked matrix pencils and the first exit argument, and the bounded-width approach in [Diophantine relations as tensor restrictions](Algebra.md). Three devices make the simultaneous statement possible. We arrange that individual tests and their differences have nearly equal costs in matrix rank. The cheapest label can then be recycled with no increase in dimension. An invertible rational matrix in an indeterminate keeps track of different return times to prove matching. We include the full construction.

## 1. Circuits and markers

Give each variable a nonzero index, introducing new variables for intermediate operations and parameters. Let $s$ be one plus the number of variables. For an ordinary equation use the following pair of an $s$-square source matrix and a scalar target, where $E_{ij}$ denotes a matrix unit.
$$
\begin{array}{c|c|c}
 & M_i & N_i\\ \hline
 \text{anchor}& E_{00}&1\\
 \text{tie for each }X&E_{X0}+E_{0X}&0\\
 X=1&E_{X0}&1\\
 X=Y&E_{X0}+E_{0Y}&0\\
 Z=XY&E_{Z0}+E_{XY}&0\\
 Z=X+Y&E_{X0}+E_{Y0}+E_{0Z}&0\\
 Z=X-Y&E_{X0}+E_{0Y}+E_{0Z}&0
\end{array}
$$
Make copies by equality to avoid repeated positions within any sum. The unit and the indicated operations suffice. For a source parameter $a$ with variable $X$ use the single special pair $(E_{0X}+aE_{00},0)$. For a target parameter $b$ with variable $Y$ use $(E_{Y0},b)$. A solution in size $d$ gives a simultaneous sandwich taking $M_i\otimes I_d$ to $N_i I_d$ by the block row with entries $I_d,X,\ldots$ and block column with entries $I_d,-X,\ldots$. Conversely a sandwich normalized to have both initial blocks identity gives a solution, since the ties force the signs.

Repeat each ordinary pair in triples. Add redundant anchor triples so the ordinary count $N$ is a sufficiently large multiple of six with $N\ge 20(t+1)$ where $t$ is the number of special labels. Put the anchor first, the remaining ordinary labels next, and specials last. Set $m=N+t$ and
$$
 K=2^{m-1},\qquad D=2^{N/3+t},\qquad b=2(D+s+1).
$$
Choose $N$ so large that $K>100N^3 b$, possible by the exponents. Write $x=(x_1,\ldots,x_m)$ and form a diagonal marker $L(x)$ from the following entries, keeping multiplicities.

* For every subset of labels that includes part but not all of at least one ordinary triple, take the sum of its variables once. Equivalently the subset must meet some ordinary triple in one or two labels.
* For $1\le i\le N$ take $(N^2+i)b$ copies of $x_i$.
* For each $1\le i\le N$, $1\le j\le t$ take $(3N/2+j)b$ copies of $x_i+x_{N+j}$.

Write $M(x),N(x)$ for the two core pencils of the table and the special pairs, using $N(x)$ for the scalar pencil only. Add one separate coordinate and set
$$
 A(x_0,x)=[x_0]\oplus M(x)\oplus L(x),\qquad
 B(x_0,x)=[x_0]\oplus N(x)\oplus L(x).
$$
The notation suppresses the parameters. Pad the smaller tensor with zeros on both matrix sites. Projection and inclusion let us discard padding in both directions, also in products. Each pencil has a split injection from slice coefficients to matrices over any ring. Read the separate unit and ordinary singletons and subtract an ordinary singleton from a mixed pair. This property persists under products.

## 2. Rank costs

For a tuple of matrix coefficients in $W$ use rank over $F$. Each nonzero marker evaluation costs at least $\rho=\rho(C)$. Count first the subset entries. For any nonzero tuple at least $K-D$ of them are nonzero. Indeed toggling a nonzero coordinate pairs all subsets with at least one nonzero sum in each pair, and just $D$ subsets were omitted. On a basis vector or a difference of two, at most $K$ subset evaluations are nonzero, in any characteristic.

For a singleton input let $r_i$ be the number of nonzero marker entries. The final two marker rules together contribute
$$
 b\left(N^2+i+\sum_{j=1}^t(3N/2+j)\right)
 \quad\text{or}\quad bN(3N/2+j)
$$
according as the label is ordinary $i$ or special $N+j$. These contributions increase with gaps at least $b$, all are at most $1.6N^2 b$, and hence $r_i$ increase with gaps greater than $s$. For a tuple with two or more nonzero coordinates the last two rules contribute at least $2N^2 b$ nonzero positions. Two ordinary coordinates suffice by singletons, and two special ones alone suffice by the mixed pairs. In the remaining case one ordinary and at least one special give at least $(N^2+(N-1)3N/2)b$. Thus such a tuple costs strictly more than $(\max r_i+s)\rho$ including the subset lower bound.

Set $S=4N^2 b$. The full source pencil on a singleton or a difference of two labels, all multiplied by a common rank-$\rho$ matrix, costs at most $(K+S)\rho$ by subadditivity on the last two rules and the core bound $s$. We will use $2(S+D)<K-D$ and $K+S<3K/2-D$.

For product labels the support is the set of factors using a nonzero label. Matrix blocks for different supports are disjoint on both sides by the separate unit. A nonzero tuple on support of size $k>0$ costs at least $(K-D)^k\rho$. To see this, apply a scalar linear functional nonzero on some coefficient. For the scalar marker code the minimum weight is at least $K-D$ and the code is injective. Tensor powers have weight bound $(K-D)^k$ by induction, since in a nonzero array a nonzero column certifies that many nonzero rows by the corresponding column bound, and each such row satisfies its own weight bound. Each detected position in the tensor of the diagonal markers costs rank at least $\rho$ before applying the functional.

## 3. A first exit with no dimension increase

Suppose we have a conversion with $C$. Over $F$ denote product pencils evaluated at arrays of coefficients in $W$ by $A[z],B[z]$. Thus each ordinary product slice is tensored with its matrix coefficient and the results summed. There is an automorphism $G$ of the array space satisfying
$$
 P A[z] Q=B[Gz]
 \tag{1}
$$
for fixed integral matrix-side maps $P,Q$, where integral means over $R$. Indeed the first-site map makes the span of output slices a subspace of the image of the input span, and both spans have the same dimension by split injectivity.

Moreover $G$ preserves in both directions the lattice of arrays valued in $W_R=W\cap\operatorname{Mat}(R)$, using the appropriate rectangular shape. Forward inclusion follows by applying the split inverse on the output. On the lattice of arrays valued in the span over $R$ of the actual slices of $C$, the first-site restriction equations give inclusion for $G^{-1}$. Both lattices are free of full rank over the PID, so the determinant and its inverse belong to $R$. This proves the assertion by the adjugate formula.

Let $Y_0$ consist of arrays supported at the empty support and at singleton supports with label 1 only. For these arrays a fixed integral left and right multiplication takes $B[z]$ to $A[z]$. On the empty block this is identity. On each indicated singleton block both anchor matrices consist of the same $r_1+1$ separate unit entries up to adding zero rows and columns. Use coordinate inclusions there, independently on disjoint blocks. In particular, so long as previous outputs belong to $Y_0$, iterating (1) realizes $G^l$ by a single integral sandwich with no extra copies.

Let $U$ be the span over $F$ of empty-support arrays with matrix rank strictly below $(K-D)\rho$. This is invariant in both directions under $G$. On each generator the rank bound forces empty output by Section 2 and does not increase its rank. Then use finite dimension and injectivity. In particular a vector outside $U$ cannot enter $U$ under any iterate.

Fix one input factor $f$ and a rank-$\rho$ matrix $w\in W$. Let $v_i=e_{f,i}\otimes w$ denote the singleton at that factor and label $i$, for $1\le i\le m$. Take the least $l\ge1$ such that some $G^l v_i$ lies outside $Y_0$. Such an $l$ exists since otherwise the span of all positive iterates of these vectors lies in $Y_0$, is invariant in both directions and would contain $v_2$. For this $l$ we have one integral sandwich valid on the whole span of the $v_i$. Hence the rank bounds for singletons and differences hold at exit.

At least one image has nonempty support. Any such image has just one nonempty singleton support with one nonzero label by Section 2, of index no greater than the input index. Indeed larger supports or two distinct supports violate the $(K+S)\rho$ bound, and the refined $(r_i+s)\rho$ bound excludes multiple labels and higher indices. Its empty component has rank at most $(S+D)\rho$. If another image were purely empty, apply the difference bound with the first one. The empty part of the difference again has rank at most $(S+D)\rho$, so the purely empty image has rank at most $2(S+D)\rho$ by subadditivity. It would lie in $U$, impossible.

All the singleton outputs use the same factor $g$, since otherwise a difference costs at least $2(K-D)\rho$. The first label maps to the first, and some label maps elsewhere by exit. For any two distinct output labels the matrix coefficients must agree. Otherwise in their difference all subsets meeting exactly one of the two, and all containing both, give nonzero evaluations before omissions. This costs at least $(3K/2-D)\rho$. Comparing across distinct labels shows agreement for the entire list. No two labels can now coincide, since their difference would map into $U$. The permutation of labels is the identity by the index bound.

At label 1 the exact anchor rank bound forces the common matrix $w'$ to have rank $\rho$ and leaves no empty component. We have proved
$$
 G^l v_i=e_{g,i}\otimes w'+u_i,\qquad u_i\in U,\qquad u_1=0.
 \tag{2}
$$
In particular, projection to the singleton output block gives a simultaneous integral sandwich
$$
 P'\big((M(x)\oplus L(x))\otimes w\big)Q'
       =(N(x)\oplus L(x))\otimes w'
 \tag{3}
$$
with the parameters of $f,g$. The matrices $w,w'$ may be made integral by scaling them together.

## 4. Integrality without dimension loss

For integral $w$ let $I(w)$ be the ideal of its $\rho$-rowed minors. We claim $I(w)=I(w')$. At the anchor each side of (3) before multiplication consists of $r_1+1$ copies of its matrix up to zeros and permutations. The ideal of largest nonzero minors is the corresponding power of $I$, since each block must supply exactly $\rho$ rows and columns. Cauchy–Binet gives $I(w')^{r_1+1}\subseteq I(w)^{r_1+1}$ and hence $I(w')\subseteq I(w)$ over a PID.

To prove the reverse inclusion take $z=e_{f,1}\otimes w$ and $a=(r_1+1)\rho$. All iterates $G^k z$ stay in $Y_0$. Indeed whenever the previous array lies there, its output pencil can be sent back to the source pencil by the fixed integral sandwich from Section 3, so the next output matrix has rank at most $a$. This excludes every support and label outside $Y_0$ by Section 2. This argument permits intermediate arrays entirely on the empty support. The ideals of $a$-rowed minors of $B[G^k z]$ are nonincreasing by Cauchy–Binet. For $k\ge l$ they therefore lie in $I(w')^{r_1+1}$.

Each such minor is an integral linear functional on the $a$-fold tensor power of the array lattice evaluated on $(G^k z)^{\otimes a}$, by determinant expansion. By Cayley–Hamilton the inverse of the lattice automorphism $G^{\otimes a}$ is an integral polynomial in that automorphism. Its identity operator is thus an integral linear combination of powers with exponents at least $l$, by multiplying the polynomial for its inverse $l$-th power by its $l$-th power. This gives the same inclusion at $k=0$ and proves the claim.

Put $w,w'$ in Smith form, absorb the invertible changes into (3) and discard zero rows and columns, leaving square matrices $V,V'$ of order $\rho$ with nonzero associate determinants. To separate the core from the marker, set the special coordinates to zero and each ordinary triple to $u,v,-u-v$ with independent indeterminates in distinct triples. The two cores vanish and every marker entry is a nonzero polynomial by the partial-triple condition and the form of the remaining markers. Work over the fraction field with these indeterminates adjoined. The marker-to-marker blocks of both sandwich matrices are square and invertible by the marker equation, hence the off-diagonal identities force the source-marker to output-core block on each matrix site to vanish. Returning to unrestricted $x$ leaves
$$
 \sum_{i,j} M(x)_{ij} P_i V Q_j=N(x)V'
$$
for integral square blocks of order $\rho$. The anchor gives $P_0 V Q_0=V'$, so $P_0,Q_0$ are invertible over $R$ by the determinant equality up to units. Normalize with
$$
 X_i=P_0^{-1}P_i,\qquad Z_j=V Q_j Q_0^{-1}V^{-1}.
$$
Then $X_0=Z_0=I_\rho$, and $\sum M(x)_{ij}X_iZ_j=N(x)I_\rho$. The ties force $Z_i=-X_i$ for positive indices. Thus all normalized blocks are integral and the circuit gives a solution of size $\rho$ at the pair $(f,g)$.

## 5. Matching when exit times differ

It remains to show that the output factors available to the input factors permit simultaneous matching. Write the array space as $Y_0\oplus Z$ using the complementary coordinates. Express $G$ in these blocks as
$$
 \begin{pmatrix} A_0&B_0\\ C_0&D_0\end{pmatrix}.
$$
Over $F(t)$, with a fresh indeterminate $t$, the endomorphism of $Z$ given by
$$
 T(t)=D_0+t C_0(I-tA_0)^{-1}B_0
$$
is invertible. It is the Schur complement of $A_0-t^{-1}I$ in $G-t^{-1}\operatorname{proj}_{Y_0}$, whose determinant is a nonzero polynomial in $t^{-1}$ by its constant term.

Fix the label 2. On any $v_2$ from Section 3 the formal power series at zero of $T(t)$ gives exactly
$$
 T(t)v_2=t^{l-1} e_{g,2}\otimes w'.
$$
Indeed it reads the $Z$ component after each application of $G$, retaining only the $Y_0$ component for the next step. Before the first exit that component is the entire iterate. At exit the retained part is $u_2\in U$, which can never produce a further $Z$ component. The identity of series is an identity of rational functions.

Let $V_{\min}$ be the nonzero span of rank-$\rho$ matrices of $W$. For any set $S_0$ of input factors, $T(t)$ takes the sum of their label-2 copies of $V_{\min}$ into the corresponding sum over neighboring factors in the matching graph, after scalar extension to $F(t)$. This follows on generators by Section 4. Injectivity gives $|S_0|\dim V_{\min}\le |\Gamma(S_0)|\dim V_{\min}$. Hall's marriage theorem gives the matching.

Conversely each matched edge supplies the normalized sandwich of Section 1. Extend by identities on the marker and separate unit, using $J_d$ throughout. This is a three-site conversion with identity on slice labels. Reuse the returned $J_d$ in turn on each matched pair, with identities on the untouched factors, and permute the outputs. Since $\rho(J_d)=d$, this proves Theorem 1.

## 6. Exact arithmetic of the ranks

**Theorem 2.** Let $f(p,q,z_1,\ldots,z_h)$ be any integer polynomial, with $h\ge1$. There are pencils of the kind in Theorem 1 for which, over every characteristic-zero PID and for integer parameters, the allowable $d$ on edge $ij$ are exactly the positive finite sums of numbers
$$
 \prod_{\nu=1}^h |z_\nu|,\qquad
 z_\nu\in\mathbb Z\setminus\{0\},\qquad f(p_i,q_j,z)=0.
$$
An empty generating set permits no positive size. Thus the same additive semigroups govern unrestricted catalysts, at every product length, simultaneously over all these domains.

Use the integer-weight construction associated to the marked-pencil method of [Barez](https://hexagonmath.org/2612.06915v1). For each $\nu$ use four matrices satisfying
$$
 [H,E]=2E,\qquad [H,F_-]=-2F_-,\qquad [E,F_-]=H,
 \qquad Z^2=(H+I)^2+4F_-E,
$$
where $Z$ commutes with the triple. Require all matrices belonging to distinct quadruples to commute and impose $f(p,q,Z)=0$. Apply Theorem 1 to these equations.

For necessity pass to an algebraic closure of the fraction field. In any nonzero solution space take a simultaneous eigenspace of the $Z$ matrices, invariant under every triple. Among simultaneous eigenvalues of the commuting $H_\nu$ on it choose a tuple $\lambda$ such that no tuple obtained by raising one coordinate by two occurs. Such a tuple exists by finiteness and characteristic zero, since successive raisings cannot cycle. A common eigenvector $v$ there is killed by all $E_\nu$. For each index, the nonzero $F_-^j v$ have distinct weights until the first zero at $j=k$, and
$$
 E F_-^j v=j(\lambda_\nu-j+1)F_-^{j-1}v.
$$
Thus $\lambda_\nu=k-1$, and the eigenvalue $z_\nu$ of $Z_\nu$ is $\pm k$. Denote this $k$ by $k_\nu$. The vectors $\prod F_{-,\nu}^{j_\nu}v$ for $0\le j_\nu<k_\nu$ are nonzero by applying the corresponding raising operators, and independent by their distinct joint weights. They span an invariant space by the displayed identity and cross commutation. Its dimension is $\prod k_\nu$ and its tuple satisfies $f=0$. Pass to the quotient and induct on dimension.

Conversely use the integral model on $v_0,\ldots,v_{k-1}$ with
$$
 H v_j=(k-1-2j)v_j,\quad F_-v_j=v_{j+1},\quad
 E v_j=j(k-j)v_{j-1},\quad Z=z_\nu I
$$
for $k=|z_\nu|$, taking missing vectors as zero. Substitution gives the relations. Tensor the models on distinct sites of the representation space, and take direct sums for sums of dimensions. This proves Theorem 2.

**Width over rings with nilpotents.** For Theorem 2 with integer parameters the minimum width is unchanged even over any nonzero commutative unital ring $R$ whose additive group is torsion-free. Sufficiency follows from the integral models. Conversely extend scalars to $R\otimes_{\mathbb Z}\mathbb Q$, retaining a nonzero catalyst. Let $I$ be the finitely generated ideal of its entries there. Choose a maximal ideal $\mathfrak m$ containing the annihilator of $I$. The localization of $I$ there is nonzero by finite generation, hence $I/\mathfrak m I$ is nonzero by Nakayama's lemma. Apply a linear functional to this vector space over the residue field that detects at least one entry. The restriction equations are linear in the returned tensor's entries, so this produces a nonzero catalyst of the same format over a characteristic-zero field, with the three site maps reduced modulo $\mathfrak m$. The field bound follows even if every original catalyst entry was nilpotent.

**Exact least common multiples.** With $f=z_1-p$ and no target parameters, a single source pencil and a fixed binary target have minimum borrowing width on any list of positive integers exactly their least common multiple. Indeed a common rank must be a multiple of every entry, and every such multiple works. This can grow as the product of the individual minimum widths even with arbitrary mixing of factors and arbitrary returned tensors.

**No recursive bound even after choosing a power.** By the Davis–Putnam–Robinson–Matiyasevich theorem (see Y. Matiyasevich, *Hilbert's Tenth Problem*, MIT Press, 1993), fix an integer polynomial representing a computably enumerable complete set of natural numbers with integer witnesses, using four squares for natural witnesses. Write each integer witness as a difference of two nonzero signed integers. Use Theorem 2 with the input number as the sole source parameter, and no target parameters. A catalytic restriction at some positive equal power exists precisely on the represented set. For every accepted input and every successful catalyst at any power, at least one witness tuple in the new variables has all absolute values at most $\rho(C)$ by the sum formula. A total computable bound in the input on even the least achievable such rank would decide the set by finite search. This holds even allowing unbounded entries, unbounded power and a choice of characteristic-zero PID. The same integral $J_d$ and integral maps at one copy suffice throughout on each accepted input.

