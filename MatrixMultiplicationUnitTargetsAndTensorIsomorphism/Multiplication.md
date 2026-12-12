# Restriction to fixed matrix multiplication tensors

## 1. Results

Write $S\ge_R T$ if three linear maps over $R$ send $S$ to $T$. Let $T_{d,n,e}$ have the $de$ matrix slices
$$
 I_n\otimes E_{ij},\qquad 1\le i\le d,\quad 1\le j\le e .
$$
Up to the ordering of factors this is the tensor for multiplying a $d\times n$ matrix by an $n\times e$ matrix.

**Theorem 1.** There is an absolute $N$ such that for every fixed $n\ge N$ and all fixed $d,e\ge2$, restriction to $T_{d,n,e}$ over the integers is computably enumerable complete. The following promises hold simultaneously.

* The input has format $nd\times ne\times m$ for a fixed $m$. Only **one entry** varies. Its slices form a basis of a direct summand.
* An integral restriction to $T_{d,n-1,e}$ is supplied. Thus the largest achievable inner dimension is either $n-1$ or $n$.
* Restriction to $T_{d,n,e}$ is possible over $\mathbb Z[1/2]$, every $\mathbb Z_p$, every field and modulo every integer greater than one.

This covers ordinary square matrix multiplication of every sufficiently large size and a family with only **four target slices**. The rational analogue holds with solubility over every completion and a fixed quadratic extension, using the [Bhargava–Burungale Diophantine definition of the integers](https://arxiv.org/abs/2611.16130v2). The integral theorem uses only the classical integral Diophantine theorem.

**Theorem 2.** The same conclusions hold for the three slices $I_n\otimes D$ with $D=E_{11},E_{12}+E_{21},E_{22}$ of size two. We give a general sufficient condition on the repeated matrix space.

The construction extends the argument for [integral subrank, §7](../TensorProofComplexityRestrictionAndIsomorphism/SmallTargets.md). Here we must recover a single prescribed matrix integrally from a space of repeated blocks. We then read off products using a rank-one test supported away from the coordinates recording those products.

## 2. Projection to a repeated block

Let $\mathcal D$ be a space of linear maps $K^e\to K^d$ over a field. Put $\mathcal D W=\sum_{D\in\mathcal D}DW$. Suppose
$$
 \mathcal D K^e=K^d,\qquad
 e\dim(\mathcal D W)>d\dim W\quad(0\ne W\subsetneq K^e).
 \tag{1}
$$
Write $D^{(n)}=I_n\otimes D$.

**Lemma.** Suppose $X,Y$ are invertible of sizes $nd,ne$ and all $X D^{(n)}Y$ are upper triangular in $n$ block rows and columns of block size $d\times e$. Each diagonal block, as a function of $D$, is $A D B$ for fixed invertible $A,B$. If that block belongs to $\mathcal D$ for every $D$, the induced map on $\mathcal D$ is a rank-preserving automorphism.

**Proof.** Call a pair $(W,Z)$ of input and output subspaces compatible if $D^{(n)}W\subseteq Z$ for every $D$. Intersect both spaces with the first $j$ copies and project to copy $j$. Denote the results by $W_j,Z_j$. Since $\mathcal D W_j\subseteq Z_j$, (1) gives
$$
 e\dim Z-d\dim W=\sum_j(e\dim Z_j-d\dim W_j)\ge0,
$$
with equality only when every projected pair is zero or the full pair. The equality of the two expressions follows by adding dimension increments.

For $0\le i\le n$ pull back the first $i$ block spaces in the transformed coordinates. Explicitly use $W^i=Y(K^{ie}\oplus0)$ and $Z^i=X^{-1}(K^{id}\oplus0)$. Upper triangularity gives compatibility. Their dimensions give equality, so precisely $i$ projected pairs are full. Their sets of full positions are nested. Between steps $i-1$ and $i$ exactly one position $j$ becomes full.

Intersect step $i$ with the first $j$ original copies. The two intersections map onto their respective quotients by step $i-1$, since their dimension increments over the preceding intersections are exactly $e,d$. Projection to coordinate $j$ is surjective and kills the preceding intersections. By dimensions those intersections are its kernels. Hence on the two step quotients coordinate $j$ gives isomorphisms intertwining every induced map with $D$. The induced maps in transformed coordinates are precisely the $i$-th diagonal blocks. $\square$

**Integral version.** Suppose $\mathcal D$ is a direct summand of integral matrices satisfying (1) over $\mathbb Q$ and every prime field. If $X,Y$ are unimodular and the block lands in $\mathcal D$, its map is a lattice automorphism. Indeed its determinant is nonzero modulo every prime by the lemma, hence a unit. Use the rational version for rank preservation.

Full rectangular matrix spaces satisfy (1) over every field, as does the symmetric $2\times2$ space. In the latter case symmetric matrices send any fixed nonzero vector onto the whole plane by varying a diagonal and an off-diagonal entry, even in characteristic two.

## 3. Encoding a bilinear system

Assume $E_{22}\in\mathcal D$ and $d,e\ge2$. The target has slices $D^{(n)}$ for a basis of $\mathcal D$. Both large flattenings span the entire coordinate modules. Over fields this follows from (1), and over the integers from the assertion modulo every prime and Smith normal form. With the large sides of the input the same sizes as those of the target, the corresponding two maps must be invertible. Equivalently the input slice span must contain
$$
          X D^{(n)}Y\quad\text{for all }D\in\mathcal D
 \tag{2}
$$
for some invertible $X,Y$ over the ring. The third map selects the required slice combinations.

Consider equations in two variable lists $u_i,v_j$, each equation a linear combination of $1,u_i,v_j,u_i v_j$. Pad the lists by unused entries to lengths $a,b$ with $n=a+1+b$. Label the copies by $a$ left positions, a central position $0$, and $b$ right positions. Define an input slice space by the following conditions.

* All diagonal blocks equal the same $H\in\mathcal D$.
* In block $(i,0)$ for a left position put $U_i$, supported on **row 1**. In block $(0,j)$ for a right position put $V_j$, supported on **column 1**.
* In block $(i,j)$ from left to right put $m_{ij}E_{11}$. Set all other off-diagonal blocks to zero.

Impose the given equations linearly by the replacement
$$
  1\mapsto H_{22},\qquad u_i\mapsto (U_i)_{12},\qquad
  v_j\mapsto (V_j)_{21},\qquad u_i v_j\mapsto m_{ij}.
 \tag{3}
$$

**Necessity.** Suppose (2) holds. By §2 take the common diagonal block to be exactly $H=E_{22}$ with corresponding $D$ of rank one. The entire matrix has rank $n$ over the field, using $\mathbb Q$ in the integral case.

Each of the $n-1$ outer copies supplies an isolated pivot at its internal position $(2,2)$. Every other entry of that row and column is zero by the support conditions. Delete those pivot rows and columns. The remaining matrix has rank one and central entry $H_{22}=1$. Thus
$$
                  m_{ij}=(U_i)_{12}(V_j)_{21}
$$
by the minors using that entry. This supplies an actual solution in (3) without dividing by an unknown.

**Sufficiency.** Given a solution, start with the diagonal copies of $H$ for every $H\in\mathcal D$. On the left add $u_i E_{12}$ times the central block row to block row $i$, with $E_{12}$ of size $d$. On the right add the central block column times $v_j E_{21}$ to block column $j$, with $E_{21}$ of size $e$. These simultaneous shears are invertible and independent of $H$. The three types of blocks become
$$
 U_i=u_i E_{12}H,\qquad V_j=v_j H E_{21},\qquad
 m_{ij}E_{11}=u_i v_j H_{22}E_{11}.
$$
All constraints hold since their values are the original equations multiplied by $H_{22}$. This gives (2). The construction works over any commutative ring whenever the chosen slices span the specified matrices after base change.

## 4. Fixed sizes, one varying entry and the promised smaller tensor

Choose an integer polynomial $P(t,z)$ for which the parameters $t\ge0$ admitting integral solutions form a computably enumerable complete set, by the Davis–Putnam–Robinson–Matiyasevich theorem and four squares. Use the single equation
$$
 P(t,z)J(w)(2w-1)=0,\qquad
 J(w)=(w^2-13)(w^2-17)(w^2-221).
$$
The added factors have no integral roots. Use $w=1/2$ whenever two is invertible, $w=1$ over fields of characteristic two and a square root of 17 in $\mathbb Z_2$ since $17\equiv1\bmod8$. Reduction and the Chinese remainder theorem cover all finite residue rings. In these choices take $z=0$.

For the rational version choose $P$ by requiring rational witnesses for the original integer polynomial and for integrality of its unknowns via the cited preprint, combining equations by sums of squares. Clear denominators. Multiply by $J$ alone. It has a root over $\mathbb Q(\sqrt{13})$ and every completion. At odd primes away from 13 and 17 at least one of the three constants is a square unit by the two residue square classes. At 13 use $17\equiv4$, at 17 use $13\equiv8^2$, and lift. The real and dyadic cases are immediate.

Use a fixed list of addition, subtraction, constant and multiplication instructions with two copies of each variable and equations $u_i=v_i$. Use left variables for linear equations. For every product give both operands fresh copies by linear instructions, then use the corresponding $u_i v_j$ for that product alone. Leave the final multiplication without an output variable and require its product to be zero. Instead of imposing $u_s=t$ for the parameter variable, use a reserved right variable $v_*=1$ and $u_s v_*=t$. This product is used nowhere else.

After (3) there is a free parametrization of the slice lattice. Split off $H_{22}$ using $E_{22}$ and choose the remaining diagonal coordinates from a basis of its kernel in $\mathcal D$. Take the parameter coordinate $(U_s)_{12}$ and other inputs free. Solve for copies, constants and linear instructions in order. At each nonfinal multiplication use a fresh free coordinate for its output, setting the corresponding $m_{ij}$ equal to this coordinate. Set the final product entry to zero. Set $m_{s,*}=tH_{22}$, and all untouched coordinates are free. This describes a direct summand because the free coordinates can be recovered by integral linear projection. It commutes with arbitrary base change. Use the images of the parameter basis as the actual slices. The only varying entry is $m_{s,*}$ on the $H_{22}$ slice. Varying $t$ never changes the other columns, since the parameter variable itself is free before the rank test.

**The gap of one.** Evaluate the instructions over the ground ring at the given parameter with the other inputs zero, ignoring the final requirement that a product vanish. Use these values for the shears of §3. For every $H$ change just the offending product entry of the sheared matrix to zero. These corrected matrices belong to the input slice span, as the last two operands were assigned a dedicated product entry. Delete the entire right copy corresponding to the final right operand, on both large sides. This deletes the correction. The surviving matrices are exactly the shears on $n-1$ copies of $H$ since the central copy remains. Undoing these shears gives the promised restriction. This argument also works for an equation that is impossible everywhere.

The numbers of instructions and variables are fixed independently of $d,e$. Unused positions allow every larger $n$. Membership follows by enumeration of finite maps and the upper bound on the achievable repetition count by the two flattenings. This proves both theorems. $\square$

## 5. A degeneration supplied in every case

The hard exact comparisons admit another uniform promise. There is a supplied polynomial degeneration to the **full** target of degree at most two in each of the two large maps with a constant third map. This holds over the integers before passing to any field.

Indeed the projection to $H$ in the free parametrization is split. Choose arbitrary lifts of the target basis with the prescribed common diagonal blocks. Give the left, central and right groups respective weights $2,1,0$. Multiply a block row of weight $i$ by $s^i$ and a block column of weight $j$ by $s^{2-j}$. Every diagonal block receives $s^2$ and every potentially nonzero off-diagonal block receives at least $s^3$. Thus the leading tensor coefficient is the target. Over the rationals the problem of replacing this explicit degeneration by an exact restriction remains complete under the arithmetic input of §4.

## 6. Other repeated matrix spaces

For every fixed $d\ge2$ one may take all symmetric $d\times d$ matrices. In fact any vector with a nonzero coordinate can be sent to an arbitrary vector by a symmetric matrix supported on the corresponding row and column. First solve for the off-diagonal entries, then the diagonal entry. This proves (1) uniformly over all fields.

Even a proper subspace works whenever (1) holds and $E_{22}$ belongs to it. For instance take square matrices supported on a connected undirected graph with all loops, allowing the two directions independently. For a subspace $W$ let $J$ be its set of active coordinates. Then $\mathcal D W$ contains every axis in the closed neighborhood of $J$, by applying individual matrix units. If $J$ is a nonempty proper set there are strictly more such axes than $|J|$, and if $J$ is full the image is full. This verifies (1). A tree with all loops thus gives just $3d-2$ target slices. In these examples the same universal lower threshold on $n$ works for all graph sizes.

**Three slices at every block size.** Take $d=e\ge2$ and use $I_d$, the cyclic shift $P$, and $E_{22}$. Their span is a direct summand by taking the coordinates $(1,1)$, one entry on the shift and the difference of the two leading diagonal entries. Since identity is present, equality in the weak dimension inequality of (1) forces a subspace invariant under $P$ and $E_{22}$. But $P^i E_{22}P^j$ run over all matrix units. Thus (1) holds. In particular the large repeated blocks need only three target slices, independent of their size.

## 7. Trading the number of copies for block size

In the square examples a stronger uniform statement holds. It suffices that $n\ge3$, $d\ge2$ and $(n-1)(d-1)$ be sufficiently large. More generally choose positive $a,b$ with $a+1+b=n$. We can use **$a(d-1)$ left variables and $b(e-1)$ right variables** in the rectangular case.

Distinguish internal row and column 2 as before. In block $U_i$ allow every row except row 2. In $V_j$ allow every column except column 2. Allow the corner block $M_{ij}$ to have entries anywhere outside row 2 and column 2. For $s\ne2,t\ne2$ use
$$
 u_{i,s}\mapsto (U_i)_{s2},\qquad
 v_{j,t}\mapsto (V_j)_{2t},\qquad
 u_{i,s}v_{j,t}\mapsto (M_{ij})_{st}.
$$
The same isolated pivots survive. After deleting them all displayed corner entries are forced products. Conversely use left shears $\sum_{s\ne2}u_{i,s}E_{s2}$ and right shears $\sum_{t\ne2}v_{j,t}E_{2t}$, giving exactly those products times $H_{22}$. The reserved parameter entry, deletion of the one right copy containing the failed final product, and the degeneration of §5 work verbatim. In the square case choose $a,b$ as evenly as possible.

In particular one can hold the number of copies fixed at **three** in the family with target slices $I_n\otimes I_d,I_n\otimes P,I_n\otimes E_{22}$ while varying the block size. For each sufficiently large fixed block size the one-entry completeness assertion holds.

## 8. The integral case with an outside dimension one

**Theorem 3.** Over $\mathbb Z$ restriction to fixed matrix multiplication of dimensions $(a,b,c)$ is computably enumerable complete whenever $\max(a,b,c)$ is sufficiently large, **without any lower bound other than one on the other two dimensions**. One can require the smaller inner-dimension comparison, one varying entry and all the local promises of Theorem 1 after putting a largest dimension in the middle.

Permuting the three dimensions just permutes tensor factors and changes index conventions. Indeed the three factors of a standard term are indexed by $(i,j),(j,k),(k,i)$, with free basis transpositions. Thus it remains to handle $T_{1,n,e}$ with $n$ sufficiently large, including $e=1$.

**The stacking argument.** Given a lattice $\mathcal M$ of $n\times n$ matrices, form the lattice of $n\times ne$ matrices
$$
       [\,M\mid c_2 I_n\mid \cdots\mid c_e I_n\,],
       \qquad M\in\mathcal M,\quad c_i\in\mathbb Z.
$$
Use generators as slices. The target selects the $e$ separate identity blocks. Restriction is equivalent to stacking $e$ members of this lattice vertically to get a unimodular square matrix. Indeed the square maps on the two large modes must be invertible, and an invertible stack is carried to the standard stack by its inverse on the right.

In such a stack the $e\times(e-1)$ coefficient array on the last blocks has full column rank modulo every prime, since otherwise the corresponding stack columns are dependent modulo that prime. Its columns therefore extend to an integral basis by Smith form. Use a unimodular change of the $e$ block rows to send them to the last $e-1$ standard vectors. The determinant is now up to sign the determinant of the first block in the top row, still in $\mathcal M$. Conversely any unimodular member of $\mathcal M$ supplies the first row with zero scalar blocks, and the other rows may be the separate identity blocks. For $e=1$ the equivalence is immediate.

**One-entry determinantal input.** We include a construction to keep track of all promises. Use the same polynomial equation $F=P(t,z)J(w)(2w-1)=0$ as in §4. First replace $t$ inside $F$ by a new unknown $x$. Build an acyclic graph whose sum of products of edge labels over paths from source $s$ to sink $v$ is $1+F(x,z,w)^2$. Give each monomial its own path, with separate variable edges and a coefficient edge. If $N$ is its strictly upper triangular weighted adjacency matrix then
$$
  \det\begin{pmatrix}I-N&e_v\\ -e_s^t&0\end{pmatrix}
     =e_s^t(I-N)^{-1}e_v=1+F(x,z,w)^2.
$$
Homogenize the linear entries with $h$ and append two scalar diagonal blocks
$$
                    [h],\qquad [h+3(x-th)] .
$$
At $h=1$ the second entry $1+3(x-t)$ is a signed unit exactly for $x=t$, because $-1$ is not congruent to $1$ modulo three. The parameter occurs in only one coefficient. Pad by copies of $[h]$ to size $n$.

For a unit determinant $h=\pm1$ and we may negate the entire variable tuple to obtain $h=1$. All diagonal block determinants must be units, forcing $x=t$ and $F=0$. Conversely such a solution gives determinant one. Over the indicated local rings take $x=t,h=1$ and the solutions of §4. The only varying entry is in the coefficient matrix for $h$. The coefficient matrices span a direct summand since $h$ has its own position, and every other variable can be read off its separate graph edge, using intermediate vertices and no parallel edges. One can include a cancelling pair of paths to record any unused variable. Therefore the stacking construction can also use basis slices of a direct summand.

To obtain the smaller comparison take $h=1,x=t$ and all other variables zero. Deleting the last row and column of the graph block leaves a unit triangular matrix there, and all other blocks are unimodular. Choose the same deleted row and corresponding column in every identity block of the stack. The resulting smaller stack is unimodular, as required. This proves Theorem 3. $\square$

Over $\mathbb Q$ this last family of targets with an outside dimension one admits a direct polynomial test for fixed dimensions, even for arbitrary input sizes. Apply variable maps to the sides targeted to dimensions $n,e$. The resulting $ne$ vectors on the remaining side must be independent to admit the final map. Some order-$ne$ minor must therefore be a nonzero polynomial, testable by expansion at fixed degree. Conversely over an infinite field any such minor is nonzero at some specialization. Thus Theorem 3 includes cases where the rational restriction question is elementary.
