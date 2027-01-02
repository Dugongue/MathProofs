# A fixed integral matrix pencil with universal minimum-rank schemes

There is one affine linear matrix pencil
$$
 M(X)=M_0\otimes I_n+\sum_{\nu=1}^r M_\nu\otimes X_\nu
$$
with fixed square integer coefficient matrices and a constant $c$ with the following properties. The variables are arbitrary $n$ by $n$ matrices, with **no equations imposed on the entries** before taking the rank locus.

1. Its rank is at least $cn+1$ over every field in every positive size.
2. Given any affine scheme $S$ of finite presentation over $\mathbb Z$, one can choose $n$ so that the whole scheme cut out by the minors of size $cn+2$ is equivariantly isomorphic over $\mathbb Z$ to
$$
 \operatorname{PGL}_n\times S . \tag{1}
$$
Simultaneous conjugation corresponds to left translation in the first factor. The only input to this fixed pencil is the integer $n$. One can use infinitely many sizes per presentation, with binary length linear in the length of an elementary equation list for the first size.
3. The same formula holds after every change of base, including nonreduced bases. The quotient by the projective linear group is the given scheme. If there are no points over a field, the lower bound there is strict.

We prove a representation statement first. This extends [Grid, §§1–4](../FixedGraphSpectra/Grid.md) and [the field construction](../FieldProfilesAndQuantumLists/Universal.md) in three respects. We remove the restriction on characteristic, retain infinitesimal structure and eliminate the freedom in all auxiliary operations. The subsequent [smooth cubic](Polar.md) and [Adams module](Adams.md) constructions use the same pencil.

## 1. A line generating an integral grid

Fix $d\ge2$. Everything below is a finite list of integral noncommutative polynomial relations. Include two-sided inverse generators for invertibles. Let $V_i,U_{i,2},U_{i,3}$ be invertible, $B_i$ idempotent, and set
$$
 U_{i,h} V_i U_{i,h}^{-1}=V_i^h,\qquad
 [U_{i,h},B_i]=0,\qquad U_{i,h}B_i=B_i,\qquad h=2,3 .
$$
For the next relations on one axis suppress $i$. Use the two integral matrices
$$
 C_2=(-1),\qquad C_3=\begin{pmatrix}0&-1\\1&-1\end{pmatrix}.
$$
For each $h=2,3$ use an invertible block matrix $W_h$ of block size $h-1$, whose entries are generator matrices. In these equations ordinary letters act diagonally on the blocks and $C_h$ acts on the block index. Require
$$
 W_hB=BW_h=B,\qquad
 W_h V=(B+(1-B)C_h) V W_h . \tag{2}
$$
All letters on distinct axes commute entrywise. For each distinct pair impose an idempotent $D_{ij}=D_{ji}$ with
$$
 [D_{ij},V_iV_j]=0,\qquad
 D_{ij}B_i=B_iD_{ij}=D_{ij}B_j=B_jD_{ij}=B_iB_j
$$
and require commutation with $V_l$ for $l\notin\{i,j\}$. Write $P=\prod B_i$.

**Lemma.** Over any field, $P$ is nonzero in positive size. In size $n=t^d$ with $t\equiv1\bmod 6$, over any commutative ring, solutions with $P$ of locally constant rank one are canonically the standard grid on copies of the line $\operatorname{im}P$. This means the map
$$
 \bigoplus_{\alpha\in\{0,\ldots,t-1\}^d}\operatorname{im}P\longrightarrow R^n,\qquad
 (v_\alpha)\longmapsto\sum_\alpha V^\alpha v_\alpha
 \tag{3}
$$
is an isomorphism intertwining every specified generator with its standard action.

**Field proof.** On any nonzero one-axis space the spectrum of $V$ over an algebraic closure is permuted by each of the two power maps. Use $h=2$ outside characteristic two and $h=3$ in characteristic two. The eigenvalues of $C_h$ are nontrivial $h$th roots of unity. Thus $V$ and $C_h\otimes V$ have disjoint spectra, since raising to the $h$th power is injective on the spectrum of $V$. The diagonal repetition of $V$ cannot be similar to the latter. By (2) this excludes $B=0$. Restricting to images of earlier $B_j$ proves the nonvanishing claim.

Moreover $\sum_{a\ge0} V^a\operatorname{im}B$ is the whole one-axis space. It is invariant under $V^{\pm1}$ by finite dimension. Its block repetition is preserved by $W_h$ by induction in (2), hence also by the inverse. On the quotient (2) would give the same impossible similarity if the quotient were nonzero, since the new spectrum is contained in the old one. Iterating on the images of the earlier $B_j$ shows that the joint translates of $\operatorname{im}P$ span.

For $P$ of rank one take a generator $v$ and put $B_i V_i^a v=c_i(a)v$, possible by the other zero tests. For each axis some positive $a$ has $c_i(a)\ne0$ by invertibility and finite dimension. We have
$$
 D_{ij}V_i^a v=c_i(a)v=c_j(-a)(V_i V_j)^a v . \tag{4}
$$
Indeed apply the relation on $B_j$ first, or commute the simultaneous translation through $D_{ij}$ and apply the relation on $B_i$. A nonzero coefficient forces the simultaneous translate into the root line. Applying $1-B_i$ and cancelling $V_j^a$ forces $V_i^a v$ into that line as well, and likewise for $j$. Conversely a projective return of $V_i$ has nonzero coefficient. All axes therefore have the same projective return subgroup $s\mathbb Z$. Conjugating by $U_{i,h}$ shows $s\mid a$ iff $s\mid ha$. In particular $s$ is prime to six. The scalar by which $V_i^s$ acts on the line equals its own square by $U_{i,2}$, hence is one.

The translates with exponents in $[0,s-1]^d$ are independent. Apply the inverse translation for each point followed by $P$. The coefficient obtained is the product of the $c_i$ on the coordinate differences, so this extracts just that point. By spanning, $n=s^d$, proving $s=t$ in the lemma.

**Ring proof.** Work locally with a generator $v$ of the root line. The columns in (3) are a basis modulo the maximal ideal by the field proof, hence a basis. Formula (4) still holds. For $a=t$ both coefficients are units, so the same cancellation proves $V_i^t v=\lambda v$ for a unit $\lambda$. Doubling again gives $\lambda=1$. For $0<a<t$ the two basis positions in (4) are distinct. Thus $c_i(a)=0$ **in the ring**, without reduction. This also covers the case $t=1$ by the return argument alone.

It follows that $V_i$ is cyclic translation by one, $B_i$ is the zero-coordinate test and $U_{i,h}$ is multiplication of that coordinate by $h$ modulo $t$. Simultaneous translation to coordinate zero gives the equality test for $D_{ij}$. Recursion (2) from the root gives block $C_h^{\alpha_i}$ at point $\alpha$ on axis $i$. Conversely all these matrices work since $C_h^h=I$ and $h\mid t-1$, so the wrap requires no extra factor. This proves (3) locally and hence globally.

## 2. Deterministic tables and arbitrary schemes

A presentation can use variables and equations $a=0$, $a=1$, $a+b=c$ and $ab=c$, with equality also allowed. Introduce intermediate values for each operation, using addition to impose negatives. These auxiliary coordinates are uniquely determined, preserving the scheme. Fix a binary encoding with explicit variable list and optional padding. For code $x$ use
$$
 t=6\,\operatorname{value}_2(1x)+1 .
$$
A fixed machine on unary $t$ recovers the code, checks syntax and decides each incidence predicate on indices below $t$ in polynomial time in $t$. The predicates say which indices are used and which tuples occur in each equation type. Choose the number $d$ of axes once, after specifying these fixed procedures.

Here are precise implementation details, in particular why the auxiliary tables have no moduli.

* Reserve axis $d$. Require every table to commute with $V_d,B_d,D_{id}$ for $i<d$. The first two generate the matrix units in the last coordinate by shifting the zero test on both sides. A commuting matrix is constant on that factor. The remaining tests on all its slices now force zero entries between any two distinct points of the other coordinates. This works on a grid of line bundles since the endomorphisms of a line are canonically scalars. Commuting also with each unused shift forces independence of the unused arguments.
* Boolean tables are idempotent. Use multiplication, complement and $a+b-ab$ for AND, NOT and OR. Reads on permuted or repeated arguments use distinct master axes and a read table on the argument axes. Equate the two on the product of the appropriate equality tests. Each argument assignment extends to such a match, uniquely determining the read everywhere.
* Evaluate first-order formulas on ordered indices by Boolean gates and prefix OR. To accumulate a table $Z$ along axis $i$, impose $Y=Z$ at zero and $Y=Z\lor(V_iYV_i^{-1})$ elsewhere, multiplying the equations by the respective indicators. The prefix of equality gives weak order. Read the last entry using $V_i^{-1}B_iV_i$, requiring independence of $i$, for existential quantification. All such auxiliary values are unique by induction.
* For each incidence predicate use a deterministic tableau, as in [Grid §4](../FixedGraphSpectra/Grid.md). Times and cells are lexicographic tuples long enough for its polynomial bound. First and last tuples and consecutive pairs are first-order tests by inspecting the incremented coordinate and resetting the suffix. Give the tableau the queried indices as extra arguments. Initialize the first $t$ cells with unary input, marking each argument on its own track. Use a fixed one-sided tape machine, recording the head state in a cell letter and making halting absorbing. Impose the initial bits and the unique next letter at each cell from the preceding three neighbours with endpoint conventions, through the final time. These equations are Boolean gate identities on all tuples. All initial bits are prescribed, so even over rings with many idempotents every subsequent bit is the prescribed zero or one. Read the output from the final row and require the syntax test to pass.
* Give the variable list a single unrestricted scalar table on one axis, required to vanish outside the used indices. On every equation tuple multiply the stated polynomial of the reads by the corresponding incidence predicate and set it to zero. There are no other free tables.

All finite control and table equations together with §1 are a **fixed** integral polynomial list $f_1,\ldots,f_b$ in noncommuting matrix variables. For the indicated $n$ its rank-one-root representations on a free module are exactly (1). Indeed from a solution we recover the parameters of $S$ and the frame (3) up to common scalar. Conversely use the standard grid and the uniquely specified tables and conjugate locally by that frame. These constructions glue since changes of generator of the line multiply the frame by a scalar. This is the group scheme $\operatorname{PGL}_n$ viewed as the sheaf quotient, without assuming a global matrix representative over every ring. Simultaneous conjugation acts by left translation. Equivalently on an arbitrary vector bundle the solutions are exactly a line bundle, a point of $S$, and an identification of the ambient bundle with the sum of the indexed copies of that line.

## 3. Exact rank and exact ideals

Take a block diagonal polynomial matrix
$$
 H=\operatorname{diag}(P,f_1,f_1,\ldots,f_b,f_b).
$$
Over a field, rank zero would force the relations and a zero root, impossible. Rank at most one forces every $f_i=0$ and $\operatorname{rank}P=1$. On the **scheme** of two-row minors the entries of $P$ generate the unit ideal, as is seen at all residue fields. A minor with one entry in $P$ and the other in any residual block forces their product to vanish. Therefore all residuals vanish on this scheme, and $P$ is an idempotent of rank one. Conversely such solutions satisfy all the minors. This proves equality of functors, including nilpotents.

For completeness linearize over $\mathbb Z$ by adjoining identity pivots. For each word of length at least two make a separate directed chain with one internal vertex per gap between letters. Put its letters on the successive edges from the designated row to the designated column, with coefficient and sign on the first edge. Use the matrix
$$
 \begin{pmatrix}A&B\\ C&I-N\end{pmatrix}
$$
where $A$ holds constant and linear terms, $B,C$ the initial and final edges and $N$ the strictly upper triangular internal edges. Choose the initial sign so that $A-B(I-N)^{-1}C=H$. The finite geometric series gives the identity over noncommuting variables. Elementary invertible operations yield $\operatorname{diag}(H,I_{cn})$ where $c$ counts internal vertices. Thus the minors in the statement generate exactly the ideal of the two-row minors of $H$, by expansion against the identity block and adjoining all its pivot rows and columns. This proves the theorem.

In particular singularities, embedded components, local Artin lifts and obstructions of any such $S$ occur modulo a single smooth group factor. At a rational point with a chosen frame the completed local ring over a field is the input completed local ring with $n^2-1$ power series variables. The geometric conclusion is about this affine family of matrix substitutions, with the origin coefficient fixed, and does not identify it with an unrestricted tensor rank locus.
