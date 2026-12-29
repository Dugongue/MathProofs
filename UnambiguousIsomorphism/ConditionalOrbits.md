# Unambiguous tensor comparison from conditional orbits

Let $F=\mathbb F_q$ be fixed. An input consists of two explicit bilinear maps
$T,T':X\times Y\to Z$ in ordered bases. Ordinary tensor isomorphism asks whether there are invertible $a,b,c$ with

$$T'(ax,by)=cT(x,y).$$

The three spaces can have different dimensions. Dense encodings here include their dimensions in unary. Inverting and dualizing the output action identifies the problem with ordinary three-tensor isomorphism. We give a sufficient condition on the first input only. It defines a **total language in UP** and also gives unambiguous comparison on the corresponding promise. The condition is not proved for all tensors.

## The criterion

Write $K$ for the image of the automorphism group of $T$ on $X$. For the basis $e_1,\ldots,e_n$ of $X$, put

$$W_i=\langle e_1,\ldots,e_{i-1}\rangle_F,\qquad K_i=K_{(W_i)},\qquad O_i=K_i e_i.$$

Parentheses indicate a pointwise stabilizer. Thus $K_1=K$ and $K_{n+1}=1$. Let $s_i$ count the distinct cosets of $W_i$ met by $O_i$. Fix a polynomial $P$ and a deterministic polynomial-time rule giving binary integers $U_i(T)\ge |O_i|$. Examples of such rules are given below. Put $N$ equal to the source length.

**Theorem.** The following language belongs to UP.

$$
\{(T,T'): T\cong T',\quad
 s_i\le P(N),\quad U_i(T)<2|O_i|\text{ for every }i\}.
$$

The source condition alone belongs to UP. Neither $|O_i|$ nor $|K|$ need be polynomial. The kernel on the other two spaces is unrestricted. There is no constraint on the product of the ratios $U_i/|O_i|$.

### Testing a map of one mode

For a specified $a$, test its invertibility and ask whether $T'(ae_j,-)b=cT(e_j,-)$ for all $j$. This is simultaneous left-right equivalence. Give $Y\oplus Z$ the two summand projections and the endomorphisms carrying $Y$ to $Z$ by each slice, zero on $Z$. Use the analogous tuple for the target with the indicated changes of slices. An isomorphism intertwining all these endomorphisms has precisely the required two diagonal blocks. The deterministic polynomial-time module isomorphism theorem of [Brooksbank and Luks](https://ix.cs.uoregon.edu/~luks/ModIso.pdf) applies to these generator matrices over the fixed field. Thus membership in $K$, or in the projected transporter from $T$ to $T'$, can be checked without guessing the other two maps.

### Compressing each orbit

Fix an order of the elements of the prime field $\mathbb F_p$ beginning with zero and a basis of $F$ over it. Order vectors lexicographically by their successive prime-field coordinates, and matrices by their columns in order. The least element of an affine prime-field subspace can be found in polynomial time by successively imposing the least feasible coordinate, using linear equations.

Define

$$D_i=\{d\in W_i:e_i+d\in O_i\}.$$

Elements of $K_i$ fixing $e_i+W_i$ act on this coset by translations, hence $D_i$ is an additive subgroup, or equivalently an $\mathbb F_p$-subspace. If $g\in K_i$ sends $e_i$ to $y$, then

$$O_i\cap(y+W_i)=y+D_i.$$

Indeed $g$ fixes $W_i$ pointwise, so it carries the entire first fiber to this fiber, and its inverse gives the reverse inclusion.

For each level record the following information.

1. The reduced row echelon basis of $D_i$ over $\mathbb F_p$, omitting zero rows.
2. The sorted list of least points $y$ of the $s_i$ fibers $y+D_i$, with one lift $g_y\in K_i$ satisfying $g_y e_i=y$ for each.
3. For every row $d$ of the basis, one lift $t_d\in K_i$ satisfying $t_d e_i=e_i+d$.

Require every listed lift to be the least projected matrix in its coset $g_y K_{i+1}$ or $t_d K_{i+1}$. In particular it is the least matrix of $K_i$ having the specified image of $e_i$. All encodings have fixed field conventions, canonical lengths and no extra data.

Using these records one can lift **any** point $y+d'$ of the orbit. Express $d'$ in the recorded basis and right multiply $g_y$ by the corresponding product of powers of the $t_d$, in basis order. Their action at $e_i$ adds the requested displacement, regardless of whether the matrices commute.

### Checking completeness without guessing missing images

Proceed from level $n$ down to $1$. At the start of level $i$ assume that the lower records have already been verified, and their lifts together generate $K_{i+1}$. For $i=n$ the assertion holds for the empty list.

Check the format above, $D_i\subseteq W_i$, distinct cosets modulo $W_i$, at most $P(N)$ listed fibers, and the required least points. Use the one-mode test and the pins to check every proposed lift. For this paragraph let $D$ stand for the proposed subspace and put

$$S=\bigcup_y (y+D),\qquad H=\langle K_{i+1},\ g_y,\ t_d\rangle\le K_i.$$

Require $e_i\in S$. Check that each generator sends $S$ into itself. Each fixes $W_i$ pointwise, so it suffices to test the listed points. For finite $S$ these inclusions are equalities. Conversely the lift formula reaches every member of $S$. Thus $H e_i=S$ exactly. The stabilizer of $e_i$ in $H$ equals $K_{i+1}$. Orbit-stabilizer now gives

$$[K_i:H]=\frac{|O_i|}{|S|}\le\frac{U_i}{s p^{\dim_{\mathbb F_p}D}},$$

where $s$ is the submitted number of fibers. Require $U_i<2s p^{\dim_{\mathbb F_p}D}$. The index is a positive integer, so the lifts generate $K_i$ and $S=O_i$. The proposed $D$ is therefore the true translation space, recovered from the fiber of $e_i$. This proves completeness of each level independently of the slack at earlier levels.

### Keeping only one witness

Given any invertible $h$ on $X$, the least element of $hK_j$ is available from the records at levels $j$ through $n$. The earlier columns are fixed. For column $j$ take the least vector among the affine sets $hy+hD_j$. Pull it back by $h^{-1}$ and use the lift formula to obtain $r\in K_j$ realizing that choice. The remaining possibilities are exactly $hrK_{j+1}$. Iterate until the stabilizer is trivial. This procedure proves lexicographic minimality by induction. It also checks the required normalization of each lift at level $i$ using only already verified levels $i+1,\ldots,n$.

It follows that all records are uniquely determined and that the true records pass precisely on sources satisfying the criterion. Finally guess one projected transporter $a$, test it by module isomorphism, and check that it is the least element of $aK$. The projected transporters, when nonempty, form one such coset. Thus there is exactly one accepting witness for a member of the displayed language and none otherwise. All record lengths, cardinality bit lengths and operations are polynomial. Omitting the transporter gives the source assertion.

## Explicit bounds available from the source

The universal bound $q^n-q^{i-1}$ follows from invertibility. Here are two refinements that can be combined by taking minima.

**Idealizer.** Regard $Y$ as indexing the slice space $M=\{T(-,y):y\in Y\}\subseteq\operatorname{Hom}(X,Z)$ and compute

$$L=\{b\in\operatorname{End}(X):Mb\subseteq M\},\qquad C=\operatorname{span}_F\{uv-vu:u,v\in L\}.$$

These spaces are available by linear equations and products of basis elements. For $a\in K$ one has $Ma=cM$ for some $c$, so $a$ normalizes $L$ and $C$. The descending sequence $X,CX,C^2X,\ldots$ stabilizes after at most $n$ strict decreases. If $B$ is its smallest member containing $e_i$, then

$$U_i=|B|-|B\cap W_i|$$

is a valid bound. More generally intersect any polynomial list of computable $K_i$-invariant subspaces containing $e_i$.

**Low-degree equations.** Write polynomial equations for the three maps, their two-sided inverses, preservation of $T$, and the pins on $W_i$. Fix a constant degree bound at least two. Within that degree close the linear span of the equations under multiplication of its lower-degree part by each variable, taking linear combinations after every enlargement. This uses polynomially many monomials and additions to a basis. Every polynomial obtained vanishes on the actual triples. Extract affine linear equations on the column $ae_i$ by intersection of linear spaces. If $A$ is their common affine solution space, $|A|-|A\cap W_i|$ bounds the orbit by linear algebra. For background on low-degree orbit comparisons see [Derksen](https://arxiv.org/abs/1012.2081).

One can retain nonlinear equations too. For example, if the projection of $A$ to $X/W_i$ has polynomial size under a fixed cutoff, run the same test separately after pinning that projection to each possible nonzero value. Sum the sizes of the resulting affine upper bounds in these disjoint fibers, treating a contradiction as size zero. If the cutoff fails, retain the previous bound. No assumption on completeness of polynomial calculus is used.

## A family with exponential individual orbits

Take $X=Z=F^n$, let $Y$ be the upper triangular matrices, and use $T(x,A)=Ax$. Here $L=Y$ because $I\in Y$, and $C$ is exactly the strictly upper triangular matrices by commuting diagonal units with off-diagonal units. The powers $C^jX$ give the entire standard flag. Thus $K$ preserves this flag. Every invertible upper triangular $a$ occurs, with $b(A)=Aa^{-1}$ and $c=I$. Hence

$$O_i=\{\lambda e_i+w : \lambda\in F^\times,\ w\in W_i\},\qquad |O_i|=(q-1)q^{i-1},\qquad s_i=q-1.$$

The idealizer bound is exact, even at the last level. One may append an arbitrary summand of $Y$ on which the tensor vanishes. This leaves $M$ and the projected group unchanged and allows an arbitrarily large additional kernel.

This example illustrates the compression. It does not show that unambiguous nondeterminism is necessary. The missing general step is to bound the number of fibers and certify sufficiently tight conditional orbit bounds for arbitrary sources, or supply a different certificate there.
