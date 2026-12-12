# Small fixed targets for tensor restriction over fields and over the integers

For a three-tensor $S$ write $S\ge_R T$ if arbitrary linear maps over $R$ on its three factors take $S$ to the specified tensor $T$. This is exact restriction. Put
$$
 W=e_1e_1e_2+e_1e_2e_1+e_2e_1e_1,\quad
 U_2=e_1e_1e_1+e_2e_2e_2,\quad
 I_r=e_1\otimes\sum_{j=1}^r e_j\otimes e_j
$$
with juxtaposition denoting tensor product.

* Over **every field** a tensor with all three flattening ranks at least two and at least one of them greater than two restricts to both $W$ and $U_2$. This includes characteristic two and the field with two elements. We also give criteria for all other targets supported in $2\times2\times2$.
* Over $\mathbb Z$, restriction to $I_2$ is decidable. For $I_3$ we reduce the entire problem to a single remaining case, an irreducible cubic determinant on a lattice of $3\times3$ matrices. In particular every case with either matrix support greater than three is decidable. A quadratic equation with a primitivity constraint is handled by arithmetic purity on a spin group.
* Over $\mathbb Z$, restriction to $I_r$ is computably enumerable complete for every sufficiently large fixed $r$, already on square matrix spaces with a single parameter and with solutions over every completion. The first hard size is not determined.
* For every sufficiently large fixed $r$, even deciding between integral subranks $r-1$ and $r$ is computably enumerable complete when a single entry varies. Every instance has subrank $r$ over every field and modulo every integer greater than one. See §7.
* The same integral hardness holds for fixed pencils $\operatorname{diag}(z I_c,w I_d)$ with $\max(c,d)$ sufficiently large and both blocks nonempty, even with a supplied restriction to the identity. See §8.

## 1. Reducing to a hyperplane of matrices

Over a field remove unused directions by passing to the three minimal supports. This preserves restriction because a map out of a subspace extends linearly. We call the resulting format concise.

**Rectangle lemma.** Suppose a bilinear map $\beta:X\times Y\to Z$ has no left or right kernel, both input dimensions are at least two and its values span a space of dimension at least three. Then two-dimensional subspaces of each input suffice to produce at least three independent values.

**Proof.** Write $A_x(y)=\beta(x,y)$. Some $A=A_x$ has rank at least two. Otherwise a linear space of rank-at-most-one maps has a common image line or a common covector line, contradicting the hypotheses. Indeed the sum of two nonzero simple matrices with independent factors on both sides has rank two. Two sharing just one line force every other nonzero member to share that line too.

If $A$ has rank two, choose $B=A_{x'}$ with image not contained in $\operatorname{im}A$. Choose $y$ with $Ay\ne0$ and $By\notin\operatorname{im} A$ by avoiding two proper subspaces. Complete $Ay$ to a basis of the image with $Ay'$. These three displayed values work.

If $A$ has rank at least three, choose $B$ independent of $A$. Some pair $Ay,By$ is independent. Otherwise $B$ vanishes on $\ker A$ by adding each kernel vector to lifts of two independent images. The induced operator on $\operatorname{im} A$ preserves every line and is scalar, a contradiction. Choose $y'$ with $Ay'$ outside the span of the pair. $\square$

Apply this to contractions into a large third support, permuting legs if convenient. The two restricted inputs produce a space of $2\times2$ slices of dimension three or four. All hyperplanes are equivalent to one of
$$
 \{M \mid M_{22}=0\},\qquad \{M \mid \operatorname{tr}M=0\}
$$
according to the rank of their normal under the entrywise pairing. In the first take $E_{11}$ and $E_{12}+E_{21}$ for $W$, or $E_{12},E_{21}$ for $U_2$. In the second take $E_{12}$ and $\operatorname{diag}(1,-1)$ for $W$ (swap columns and rescale), or $E_{12},E_{21}$ for $U_2$. Both targets are invariant under permutation of the three factors. The full four-dimensional space allows every slice choice.

If any support is smaller than two, neither target is possible. In concise format $2\times2\times2$ the maps must be invertible. The binary determinant of the pencil is nonzero as a polynomial, by the rank-one space argument above. The tensor gives $U_2$ exactly for two distinct rational projective zeros, since the two singular slices are then simple with independent factors. It gives $W$ exactly for a repeated rational projective zero. Put the corresponding rank-one matrix at $E_{11}$. The other matrix must have bottom-right entry zero and both off-diagonal entries nonzero. Subtraction and scaling give the stated form. This distinguishes a repeated **rational** zero from a purely inseparable irreducible quadratic. Restriction to $W$ is unchanged by extending a perfect ground field or a field of characteristic different from two.

## 2. Nonsplit cubes and degenerate cube targets

Take a concise cube target with irreducible binary determinant. Call its slice plane nonsplit. Every nonzero matrix of this plane and also of its orthogonal complement for the entrywise pairing is invertible. Indeed a rank-one normal $uv^t$ would force the two images of $v$ under the basis of the plane to be dependent, giving a singular combination. This also shows that every nonzero contraction on **any** leg is invertible. A rank-three slice space contains an equivalent copy of this plane precisely when its normal is invertible, by transitivity of two-sided equivalence on invertible normals.

Suppose the source supports have dimensions at least two with some dimension greater than two. Put a large leg third, carrying the target along. For any two pairs of input covectors form the four contractions into the third space. Denote by $P$ the matrix with these four columns. The accessible $2\times2$ slice space is its row space. The rectangle lemma gives maximum rank at least three.

**Infinite-field criterion.** A nonsplit target is possible exactly when some $P$ has rank four or some rank-three $P$ has invertible normal. For necessity suppose the maximum rank is three and all rank-three rectangles have singular normal. At any rank-two rectangle, perturb the four covectors along a line towards a rank-three example. A vector of signed three-row minors gives a polynomial kernel vector along the line, using three rows independent at its other endpoint. All fourth-order minors vanish identically. The determinant of this normal, reshaped as a $2\times2$ matrix, vanishes identically by the infinite field assumption. Divide out the lowest power of the line parameter at zero and specialize. This gives a nonzero singular normal at the rank-two rectangle, impossible for a nonsplit target. Sufficiency follows from the preceding paragraph. Testing these conditions takes polynomially many field operations by expanding the bounded-degree minors and the determinant of each proposed normal in the covector entries. These same tests solve restriction to the full $2\times2\times4$ tensor and to the $2\times2\times3$ tensor with invertible normal.

In concise equal cube formats one needs ordinary equivalence. For two nonsplit pencils normalize an invertible slice to identity, obtaining $\langle I,A\rangle$. This is a quadratic field acting on its one-dimensional regular module. Two such planes are equivalent exactly when the quadratic fields are isomorphic. Indeed after a two-sided change, renormalizing an arbitrary invertible member to identity gives a conjugate of the original field, and any field isomorphism identifies the two regular modules. Over $\mathbb Q$ this is one square-class test. Over each fixed finite field all cube-target problems can alternatively be decided by finitely many bounded-size subarrays. Given maps to two coordinates on each leg, first fix the last two maps. Their outputs on the first-leg slices span a space of dimension at most four. Use up to four original slices spanning it to replace the first map. Repeat on the other legs, preserving the previously restricted supports. This proves the subarray assertion independently of the infinite-field argument.

Finally a nonzero deficient cube reduces to $I_1$ or a permutation of $I_2$. Over fields the test is existence of a contraction of rank at least the indicated size. This is a minor test. Over an infinite field expand the minors, and over fixed finite fields use the preceding subarray argument. The zero target is automatic. In particular this gives a polynomial bit algorithm for every rational cube target, also when its entries are part of the input.

## 3. Integer identity matrices and primitive polynomial values

Write the slices of the input as $S_j$ and form $M(x)=\sum x_jS_j$. By Smith normal form,
$$
 S\ge_{\mathbb Z} I_r
 \quad\Longleftrightarrow\quad
 \text{the list of all order-$r$ minors of }M(x)
 \text{ has gcd }1\text{ at some integral }x.
$$
Necessity follows from Cauchy–Binet, and sufficiency from the first $r$ invariant factors. Identically zero lists fail. Compute the polynomial gcd $g$ in $\mathbb Z[x]$ including content, and divide the list by $g$ to get $f_i$. A nonunit constant content fails. Otherwise $g$ is homogeneous and primitive up to sign, and we need $g(x)=\pm1$ together with $\gcd_i f_i(x)=1$.

**Primitive values lemma.** For a finite list of integral polynomials with gcd one over $\mathbb Q[x]$, a simultaneous primitive value exists iff for every prime the list has a nonzero evaluation vector modulo that prime. Only finitely many primes need testing, effectively.

**Proof.** Constants and zero-variable cases are immediate. Choose a nonconstant member and an integer direction $v$ where its top form is a nonzero integer $c$. Test all primes dividing $c$ and all primes at most the maximum degree. Choose an initial point $a$ meeting these finitely many conditions, by CRT. We may choose it in its residue class so that the restrictions to $a+tv$ have no common root over $\overline{\mathbb Q}$. Indeed the common zero set has codimension at least two by the gcd condition and unique factorization (a common geometric factor would descend by taking its conjugates). Adding the line spanned by $v$ leaves closure of dimension less than the ambient dimension. The residue class is Zariski dense. Alternatively search the class testing univariate gcds. A univariate Bézout identity on that line gives a nonzero constant integer in the generated ideal after clearing denominators. Only its prime divisors can be bad. At previously tested primes use $t=0$, and at each other divisor the chosen member has nonzero leading coefficient and degree less than the prime. Choose a nonroot. CRT finishes. $\square$

This decides the case of constant $g$ for **every** $r$. It also decides linear $g$. Indeed take $g$ as a unimodular coordinate and set it equal to 1 (a simultaneous sign change of $x$ handles $-1$). The remaining forms have gcd one over the rationals after setting this coordinate to one, since any nonconstant common factor would homogenize to a common factor. If $\deg g=r$, only a single homogeneous unit equation remains, as the residual list consists of coprime integers. For $r=2$ this last case is decidable by the classical algorithm for a [single quadratic equation in integers](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/how-to-solve-a-quadratic-equation-in-integers/8A32C96D9C99FD9389B240556129893C).

## 4. A quadratic equation with a primitive linear image

**Lemma.** Given an integral homogeneous quadratic $Q$ and an integral matrix $L$ of rational rank at least two, the following question is decidable:
$$
 Q(x)=1,\qquad \gcd(Lx)=1,\qquad x\in\mathbb Z^n.
$$
The same holds with right side $-1$ by negating $Q$.

**Proof.** Split off the integral radical by a unimodular change. Its lattice is saturated, so write $x=(z,y)$ with $Q=Q_0(z)$ nondegenerate of rank $d$ and $Lx=Az+By$. Use integer row operations on $L$ and column operations on $y$ to put $B$ in Smith form of rank $t$. Write $Cz$ for the rows below the $t$ varying entries. The first $t$ entries vary independently in progressions $a_i z+b_i\mathbb Z$ with $b_i>0$.

For fixed $z$ a primitive completion is decidable by the primitive values lemma if $t\ge2$ or if $t=1$ and $Cz\ne0$. Indeed the polynomial gcd in the free variables is constant in those cases. Only primes dividing $\prod b_i$ need checking since otherwise one varying entry can be made a unit modulo the prime. If $t=1,Cz=0$ check directly for a value $\pm1$ in the progression. With $t=0$ just test $Az$.

When $Q_0$ is definite, including rank one, enumerate the bounded set of $z$. Rank zero fails. For $t\ge2$ the finite tests give a finite union of residue classes on $z$. On each, substitution reduces the problem to one integral quadratic equation, decidable by the algorithm cited in §3.

For indefinite binary $Q_0$ split over $\mathbb Q$, clearing denominators writes the condition as a product of two independent integral linear forms equal to a fixed nonzero integer. Enumerate divisors. For nonsplit indefinite binary $Q_0$:

* When $t=0$ choose a nonzero two-row determinant of $A$. At every prime outside its divisors the image is automatically nonzero modulo the prime because $Q_0(z)=1$. Test the finitely many remaining congruences together with that equation.
* When $t=1$, $C\ne0$ by the rank hypothesis on $L$. A residue class passing the finite tests with one solution has infinitely many. Indeed rational diagonalization gives a scalar multiple of $u^2-Dv^2$ for a positive nonsquare integer $D$. Multiplication by powers of a nontrivial Pell unit, after taking a power congruent to identity modulo the desired modulus times common denominators of both basis changes, preserves the original lattice and the residue class. The level $Q_0=1$ meets $\ker C$ in at most two points. Thus the finite tests suffice.

It remains to handle indefinite $Q_0$ of rank $d\ge3$. We use [Cao and Huang, Theorems 1.6(i) and 1.7](https://arxiv.org/pdf/1906.06967#page=4). The spin group $G=\operatorname{Spin}(Q_0)$ has strong approximation off infinity after removal of any closed subset of codimension at least two. For $d>3$ use 1.6(i). For $d=3$ the group is itself three-dimensional, simply connected, absolutely almost simple and noncompact over $\mathbb R$, so take the subgroup in 1.7 to be the group itself. We apply this statement to the **group**, avoiding a strong approximation assertion about an affine quadric surface.

For $t=1$, first decide if a solution $z$ of $Q_0=1$ passes the finite congruence tests. If so one can arrange $Cz\ne0$ while preserving those tests. Here $C$ has positive rank. The map $g\mapsto gz$ from $G$ to $Q_0=1$ is geometrically surjective and smooth, by transitivity over the algebraic closure and the smooth stabilizer. Thus $Cgz=0$ cuts out a proper subset. At an auxiliary good prime choose a local integral group element avoiding it. A neighborhood of the identity is Zariski dense by smooth local coordinates. At the finitely many bad primes and primes in the tests require $g$ sufficiently close to identity to preserve integrality and the prescribed residues. At the remaining primes use the integral group. Ordinary strong approximation gives a rational $g$ with these properties. The fixed-$z$ argument then applies to $gz$.

For $t=0$ choose a finite set $S$ containing primes up to 5, primes dividing the determinant of the polar matrix, and primes dividing a chosen nonzero rank-two minor of $A$. Use the usual spin model over the remaining primes, where the quadratic module is unimodular and 2 is invertible. Decide, by residue classes and one quadratic equation per class, whether some integral $z$ satisfies $Q_0(z)=1$ and $Az\ne0\bmod p$ for all $p\in S$. A negative answer certainly rejects. Fix one such $z$ if it exists.

Remove from $G$ the locus $Agz=0$. Its codimension is at least two, since the nonzero level of a homogeneous quadratic on the linear kernel of $A$ has dimension at most $d-\operatorname{rank}A-1$ or is empty, and the orbit map is smooth. At the primes of $S$ take small neighborhoods of identity preserving the checks. For each $p\notin S$ we need an integral spin element with $Agz\ne0\bmod p$. Identity works unless $Az=0\bmod p$. In the latter case take $v$ perpendicular to $z$ with $Av\ne0$ and $b=Q_0(v)\ne0$ modulo $p$. The perpendicular space is nondegenerate, the kernel condition is proper, and a linear and a quadratic zero locus cannot cover it for $p>5$ by the polynomial root bound.

In the finite field choose $\lambda\ne0$ with $1+b\lambda^2$ a nonzero square. Indeed take $\lambda=2u/(1-bu^2)$ with $u\ne0$ and $1\pm bu^2\ne0$. Lift $v$ to an integral $p$-adic perpendicular vector by orthogonal projection and lift $\lambda$ arbitrarily. Then $w=z+\lambda v$ has unit square norm by Hensel lifting. The product of the two reflections in $z$ and then $w$ lifts to an integral spin element, represented in the Clifford algebra by $wz/\sqrt{Q_0(w)}$. It sends $z$ to $-z+2w/Q_0(w)$, whose $A$-image is nonzero modulo $p$.

Thus the indicated open subset of the spin group has suitable local points, integral in the **open model** at every prime outside $S$. Strong approximation for this open subset gives a rational element of the specified adelic open set. Its image of $z$ is integral with primitive $A$-image. This completes the proof. $\square$

## 5. The exact remaining determinant problem for $I_3$

For $r=3$ the cases $\deg g\le1$ are covered by §3. When $\deg g=2$, the $f_i$ are linear forms of joint rank at least two, since they have polynomial gcd one. Apply §4 to $Q=\pm g$ and the matrix of the forms.

When $\deg g=3$, the residual forms are constants of gcd one. If $g$ is reducible over $\mathbb Q$, Gauss's lemma gives a primitive linear factor and an integral quadratic cofactor. Set each to a signed unit. The linear equation gives an integral parametrization by an affine lattice, leaving one quadratic equation.

**Proposition.** The remaining problem is equivalent to deciding whether the determinant on a given integral lattice in $\operatorname{Mat}_3(\mathbb Z)$ represents $1$, under the promise that this determinant polynomial is primitive and irreducible over $\mathbb Q$. A basis of at most nine matrices suffices.

**Proof.** In the remaining case $\bigwedge^3M(x)=g(x)D$ for a fixed nonzero integral matrix $D$. Throughout the nonempty rational open set $g(x)\ne0$ the rank of $M(x)$ is constant, say $d$, since the exterior map has rank $\binom d3$. The kernel is fixed as well. A vector belongs to it exactly when wedging it with any two other vectors gives an element of the exterior kernel. The same argument on the transpose fixes the image.

If $d>3$, identify the common quotient and image via one such map. Every other such map then induces an automorphism whose third exterior power is scalar. It fixes every three-space by the Plücker embedding, hence every line by intersections, and is scalar. By density the whole family lies on a line of matrices. Its nonzero minors are constant multiples of the cube of a single linear form, contradicting irreducibility.

Thus $d=3$. All slices lie in the common three-dimensional row and column supports by density. Intersecting each support with the standard integral lattice gives a saturated sublattice. Choose unimodular coordinates for which both are the first three coordinates. Unimodular operations preserve the ideal of order-three minors. The only potentially nonzero minor now is the determinant of the leading block, necessarily $\pm g$. Take a lattice basis of the integer span of these blocks. The coefficient map onto that basis lattice splits over the integers, so passing to the basis just discards unused variables after a unimodular substitution. Negating a matrix changes the sign of its determinant. Conversely a basis of any promised lattice gives an input with exactly that determinant test by §3. $\square$

This also gives decidability whenever either of the last two rational supports has dimension greater than three. The proposition leaves the general cubic representation problem open.

## 6. Fixed large matrix targets over the integers

**Theorem.** There is an absolute $r_0$ such that for each fixed $r\ge r_0$ restriction to $I_r$ over the integers is computably enumerable complete. This holds along an affine line of integral inputs with both matrix dimensions $r$, a fixed number of slices, and only one varying slice. Every input on the line admits the restriction over $\mathbb R$ and over every $\mathbb Z_p$.

**Proof.** By the Davis–Putnam–Robinson–Matiyasevich theorem choose a fixed integer polynomial $P(n,z)$ for which existence of an integral tuple $z$ giving zero is computably enumerable complete on nonnegative parameters $n$. Nonnegative unknowns can be replaced by sums of four squares. Put
$$
 J(w)=(w^2-13)(w^2-17)(w^2-221),\qquad
 F=1+(P(n,z)J(w))^2.
$$
There is no integral zero of $J$. At an odd prime away from $13,17$ one of the three constants is a square unit by the square-class group of the residue field and Hensel lifting. At $13$ use $17\equiv4$, at $17$ use $13\equiv8^2$, and at $2$ use $17\equiv1\bmod 8$. Real roots exist too.

Use a finite acyclic directed graph with source $s$ and sink $t$ whose sum of products of edge labels over the paths from $s$ to $t$ is $F$. Give each monomial its own path, one edge for its coefficient and one per variable occurrence, inserting unit edges as needed. In topological order its weighted adjacency matrix $N$ is strictly upper triangular. Since $(I-N)^{-1}=I+N+N^2+\cdots$ is a finite sum, the Schur complement gives
$$
 \det\begin{pmatrix}I-N&e_t\\ -e_s^t&0\end{pmatrix}=F.
$$
Specialize $n$ to the input parameter and homogenize the matrix entries with a variable $h$, multiplying each constant entry, including each occurrence of the parameter, by $h$. Adjoin a separate diagonal block $[h]$. This defines a linear matrix in $(h,z,w)$, with only the $h$-slice depending on $n$, affinely. Call its size $r_0$. Further copies of $[h]$ allow any larger size.

A unit determinant forces $h=\pm1$. Simultaneously negating the variables if necessary gives $h=1$ with determinant still a unit. Since $F\ge1$ on integer arguments, this is equivalent to $P(n,z)=0$. Conversely any such zero gives determinant one with $h=1$. By §3 this proves hardness. At every indicated local ring use $h=1$ and a root of $J$ to obtain determinant one, and apply the inverse matrix on one factor. Enumeration of integer maps proves membership. $\square$

The construction uses only the integral Diophantine theorem. It gives no value for the smallest hard matrix size.

## 7. Undecidable integral subrank with one varying entry

Write $U_r=\sum_{i=1}^r e_i\otimes e_i\otimes e_i$ and define integral subrank as the maximum $j$ such that $S\ge_{\mathbb Z}U_j$.

**Theorem.** For every sufficiently large fixed $r$, the following problem is computably enumerable complete. An integral tensor of format $r\times r\times m$, with $m$ fixed, has subrank either $r-1$ or $r$. Decide whether it has subrank $r$. This holds on a fixed affine line on which **one entry** varies. The slices are a basis of a saturated matrix lattice. Every input on the line has subrank $r$ over every field, every $\mathbb Z_p$ and every $\mathbb Z/N$ with $N>1$.

**Step 1. The integral frame condition.** Suppose a tensor with first two sides $r$ has last-mode slices spanning the lattice $\mathcal L$. Then
$$
 S\ge_{\mathbb Z} U_r
 \quad\Longleftrightarrow\quad
 x_i y_i^t\in\mathcal L\quad(1\le i\le r)
$$
for two integral bases $(x_i)$ and $(y_i)$ of $\mathbb Z^r$. The forward direction follows because both square maps must have every standard basis vector in their images, by the entries of the desired slices $E_{ii}$. They are unimodular. Pull back those slices to obtain the two bases. Conversely use linear combinations of slices to produce the products and apply the two inverse basis maps. The converse works over any commutative ring.

**Step 2. One forced pair.** Start from any finite system of integral bilinear equations in two lists $u,v$, allowing constant and linear terms. Choose $a,b$ at least their respective lengths and allow unused variables. Put $r=a+1+b$. Partition rows and columns into groups of sizes $a,1,b$ and use the lattice of all integral matrices
$$
 \begin{pmatrix}
   A & U & M\\
   0 & h & V^t\\
   0 & 0 & B
 \end{pmatrix}.
$$
Here $A,B$ are unrestricted square blocks. Impose exactly the linear equations obtained from the system by replacing $1,u_i,v_j,u_i v_j$ by $h,U_i,V_j,M_{ij}$ respectively.

Consider any two bases as in Step 1. Write a paired vector as $x=(x_L,x_0,x_R)$ and $y=(y_L,y_0,y_R)$. At least $a$ indices have $y_L\ne0$ because the $y$'s span. For each of these, the zero blocks imply $x_0=x_R=0$. At least $b$ indices have $x_R\ne0$ and for these $y_L=y_0=0$. The two sets are disjoint. A nonzero middle coordinate in either basis can occur only on the single remaining index. Thus it exists and **both** middle coordinates there are units, by unimodularity. The zero blocks also give $x_R=y_L=0$ there. Dividing the linear equations by $x_0 y_0$ yields the original system with the integral solution $u=x_L/x_0$, $v=y_R/y_0$.

Conversely from a solution use the pair
$$
 x=(u,1,0),\qquad y=(0,1,v),
$$
and the $a+b$ ordinary matching coordinate pairs on the outer blocks. These are two unimodular bases. The outer pairs alone always give $U_{r-1}$ on deleting the middle coordinate. This proves an exact reduction with a gap of one. The middle coordinate is forced by the two different spanning requirements. Primitivity of a single vector alone would allow arbitrary denominators.

**Step 3. A basis with one varying entry.** Use a fixed universal integral polynomial as in §6 and the single equation
$$
 P(n,z)J(w)(2w-1)=0.
$$
It has precisely the required existential answer over $\mathbb Z$. It is always soluble with $z=0$ over every field of characteristic different from two, by $w=1/2$. In characteristic two use $w=1$. Over $\mathbb Z_2$ use a square root of 17 and over other $\mathbb Z_p$ use $1/2$. Reduction and CRT give every asserted finite residue ring.

For clarity, encode the polynomial by a fixed sequence of addition, subtraction, constant and multiplication instructions. Use a fresh variable for each gate, two copies of every variable and equations $u_i=v_i$. The parameter is one input $u_e=n$. Write additions and constants on the first list and products as $u_i v_j$. Require zero at the final product. We can arrange that the last instruction is a multiplication and its output variable is omitted, imposing $u_i v_j=0$ directly. Before **every** multiplication give its two operands fresh copies by linear equations. Thus the entry $M_{ij}$ for that multiplication occurs at no other multiplication.

In the lattice of Step 2 solve these linear equations by taking $h$ free, copying $U$ to the corresponding $V$ entries and setting $U_e=nh$. Process additions, copies and constants by substitution. At every nonfinal multiplication the gate output $U_k$ is a new free coordinate and set $M_{ij}=U_k$. Set the final product entry to zero. All untouched entries are free. This is an integral parametrization by a subset of the entries themselves, imposing no divisibility conditions. It commutes with base change to every commutative ring. The parameter $n$ appears only in the column of this parametrization corresponding to the free coordinate $h$, and there linearly. Indeed the multiplication entries are independent of actual multiplication until tested on a paired product.

That column is a fixed matrix plus $n$ times a fixed integral matrix. Its coefficient of $n$ may have several entries. To obtain literally **one** varying entry, use the following refinement. Instead of $U_e=nh$ introduce an additional right variable $v_*$ required to equal 1. Impose $M_{e,*}=nh$, leaving $U_e$ free. Reserve that product entry exclusively for this requirement. On a paired product with middle coordinates one the new equations give $u_e=n$ as required. The equation $V_*=h$ and all remaining equations have fixed coefficients, and $M_{e,*}$ occurs nowhere else. Now the single varying entry is in the slice for $h$ and equals $n$.

Taking the free-coordinate images as slices gives a basis of a saturated lattice because coordinate projection is a left inverse. The number of slices is fixed and at most $r^2$. Increasing either outside block by unused variables supplies every larger $r$. The stated local conclusions follow using the explicit bases of Step 2 and the base-change property. No field or local ring here admits larger subrank by reduction to a field and flattening. Over the integers membership is witnessed by three finite matrices. $\square$

**Consequences.** The unordered alternative $r-1,r$ holds on inputs with an explicit restriction to $U_{r-1}$ and a supplied rational restriction to $U_r$. The latter can use only denominators that are powers of two, by evaluating the fixed instructions on $z=0,w=1/2$. There is no computable bound in input length on the size of the smallest integral maps on positive instances. Such a bound would turn enumeration into a decision procedure.

The same strengthened local promises hold for §6 if $J$ is replaced there by $J(w)(2w-1)$. For both results the arithmetic hardness is unconditional and uses no Diophantine definition over $\mathbb Q$.

## 8. A fixed two-slice target with one exceptional diagonal entry

There is an even smaller number of target slices for which the same construction works. Let $D_r$ have slices $I$ and $E_{00}$ in size $r$, where 0 indexes the middle coordinate. Its pencil is equivalent by a unimodular slice change to $\operatorname{diag}(zI_{r-1},w)$.

**Theorem.** For every sufficiently large fixed $r$, restriction to $D_r$ over the integers is computably enumerable complete, with all the fixed-format, one-entry and local promises of §7. Moreover a restriction to the **identity slice alone** can be supplied on every input. The same hardness holds over the rationals using the Diophantine definition of the integers in the [Bhargava–Burungale preprint](https://arxiv.org/abs/2611.16130v2), with different inputs still soluble over every completion of $\mathbb Q$.

**Proof.** Take $a,b\ge2$ and the construction of §7, but restrict the two outer diagonal blocks $A,B$ to independent scalar matrices. This still gives a free-coordinate parametrization, using one diagonal coordinate per block. A solution of the bilinear system gives the middle product
$$
 R=(u,1,0)^t(0,1,v)
$$
in block notation. The matrix $P=R+\operatorname{diag}(I_a,0,I_b)$ also belongs to the lattice. With $X,Y$ having the two indicated vectors as their middle columns and the other standard columns unchanged, we have $P=XY^t$ and $R=XE_{00}Y^t$. These bases give the restriction over any ring.

For necessity work over $\mathbb Z$ or over a field. In a restriction the first two maps are invertible since the target contains $I$. Taking their inverses gives $P=XY^t$ and $R=XE_{00}Y^t$ in the specified lattice. Both are block upper triangular, $P$ is invertible and $R$ has rank one. The two outer diagonal blocks of $R$ must vanish, since nonzero scalar matrices there have rank at least two. Denote middle entries by subscripts 0. Taking the trace gives
$$
 1=\operatorname{tr}(P^{-1}R)=R_0/P_0 .
$$
Thus $R_0$ is a unit. Dividing $R$ by this unit, its middle column and row determine the entire rank-one matrix. The imposed linear equations now give a solution of the bilinear system.

For the integral inputs use Step 3 of §7 verbatim. Even without a solution, choose $h=1$ and set the two outer blocks to identity, setting the other free coordinates to zero. The resulting triangular matrix is unimodular, providing the promised one-slice restriction. For the rational inputs use a fixed polynomial with rational witnesses for the specified complete set, multiplying by $J(w)$ alone to ensure local witnesses without introducing rational roots. The two-list encoding including the reserved parameter entry is identical. This proves the theorem. $\square$

**A variant with two large eigenspaces.** For any fixed $d\ge2$, append an independent block of size $d-1$ to the preceding lattice and allow on it only scalar multiples of identity. Target the two complementary projectors of ranks $r-1$ and $d$. Their sum still forces invertibility. After normalizing by the sum, the rank-$d$ projector has diagonal blocks each scalar idempotents, hence zero or identity. If $a,b>d$, the only way to attain rank $d$ is to use the entire appended block and the middle position. Indeed for an upper triangular block idempotent its rank is the sum of the ranks on the successive quotients, by the direct sum of image and kernel on each invariant subspace. The original block therefore has rank one with a unit middle entry, giving the same proof. Conversely use the appended identity on the second projector. More generally this argument works whenever the only subset of block sizes $a,1,b,d-1$ summing to $d$ is the indicated pair. Thus the exceptional eigenspace can have any prescribed fixed positive dimension while the other is sufficiently large.

**Uniform conclusion, including balanced multiplicities.** In fact for every pair $c,d\ge1$ with $\max(c,d)$ sufficiently large, the fixed pencil $\operatorname{diag}(zI_c,w I_d)$ gives a complete problem in each of the two settings just proved. Interchange the labels so that $c\ge d$. The case $d=1$ is the theorem. Otherwise choose $a+b=c$ with both sufficiently large for the encoding, each at least two, and neither equal to $d$ or $d-1$. This excludes at most four choices of $a$. Among $a,1,b,d-1$, any subset summing to $d$ and containing the appended block must also contain the middle block and nothing else. Without the appended block only the two outer blocks together can work, and then $c=d$. In this last case interchange the two projectors to recover the desired middle rank one on the original block. The extra block does not change the varying entry or the existence of the supplied identity restriction.
