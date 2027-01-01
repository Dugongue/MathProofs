# Compressing determinant constraints by spaces of polynomial functions

Work over an explicit finite field $k$ of arbitrary characteristic. Write a tensor as $A:V\to\operatorname{Hom}(X,Y)$ with comparisons
$$
 hA(v)=B(fv)g .
$$
In these coordinates the three-slot determinant product for the trilinear form is $\det f\det g/\det h$.

**Theorem 1.** Fix two constants $w,b$. Suppose a single subspace $W\subseteq V$ of dimension at most $w$ must be carried to its counterpart on the target. Assume the algebra
$$
 R_W(A)=\{(u,v)\in\operatorname{End}(X)\times\operatorname{End}(Y):
                 vA_i=A_i u\text{ for all slices on }W\}
$$
has dimension at most $b$. Then one can force the determinants of $g,h$ as multipliers of based lines in an ordinary comparison of named spaces and maps. When $A$ is injective one can force the determinant of $f$ as well. All the original comparisons extend. The construction is deterministic polynomial time in the dense input length including the bit length of the field.

Consequently arbitrary simultaneous monomial equations on the three determinants, with binary exponents, reduce to **one ordinary three-tensor comparison over the same field**. This consequence holds even for noninjective $A$. The motion on $W$ may be the full general linear group. No flag, invertible slice, rank condition on a blow-up, or factorization oracle is needed. The other dimensions, including $\dim V$, may grow independently.

If $W$ is intrinsically recoverable, this is a theorem on unmarked tensors. A recognition procedure and a family of examples with all contractions singular are given below. In particular the determinant product on prime-sided cubes is covered under the stated subspace condition. The condition is substantive. The proof does not establish the unrestricted reduction in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10).

**Theorem 2.** For one mode $X$ it suffices instead to have a matched subspace $D\subseteq\operatorname{End}(X)$ of dimension at most $w$ whose common centralizer has dimension at most $b$. Every comparison must carry $D$ by conjugation onto the corresponding target subspace. Then one can force the determinant on $X$ with no condition on its other incident maps. In particular a bounded-dimensional intrinsic subspace generating the full matrix algebra suffices. One may apply this test independently to several modes.

## 1. Polynomial functions that a comparison must carry

Consider any underlying comparison problem on named spaces with polynomial-size linear and multilinear constraints. Fix an object $A$. For $C=A,B$, use the set of comparisons from $A$ to $C$, including comparisons over every commutative $k$-algebra. Retain the matrix $x$ of the comparison on one chosen mode of dimension $n$. Let $F_d(C)$ be the space of homogeneous degree-$d$ polynomials in the entries of $x$, modulo the polynomials vanishing on these comparisons over **all** such algebras. The use of all algebras allows ordinary ideal membership, even for nonreduced equations.

Assume for now that $F_1,\ldots,F_n$ can be computed with their multiplication maps by degree one, their maps from the initial linear coordinate spaces and the class of $\det x$. The following construction forces the determinant on that mode. Include $F_d(A)$ on the source and $F_d(B)$ on the target. All these spaces use the same fixed source $A$ in their definition. A comparison with matrix $g$ induces
$$
 F_d(A)\longrightarrow F_d(B),\qquad P(x)\longmapsto P(g^{-1}x).
$$
Indeed left composition and its inverse give mutual bijections of the two comparison sets over every commutative $k$-algebra. Force this map in degree one by marking the quotient from the linear forms on $\operatorname{Hom}(X_A,X_C)$. The domain $X_A$ here is an extra based space fixed by its marked basis, while $X_C$ carries the actual comparison. Use evaluation and tensor product maps to impose the indicated dual action. Then mark the multiplication maps $F_{d-1}\times F_1\to F_d$. Products span, so these determine every higher map.

The determinant class on the source is nonzero by the identity comparison. Its image must be the target determinant class times $(\det g)^{-1}$. Mark the inclusion of a based line taking its basis element to the determinant class on each side. This forces the reciprocal multiplier. A bilinear product into a fixed unit line gives the desired multiplier. If a dimension or nonvanishing check fails one can return an impossible system. No comparison was lost by these checks.

We next give a deterministic way to realize these spaces without listing the degree-$d$ monomials in $n^2$ entries.

## 2. Computing the function spaces from short presentations

A presentation consists of polynomial equations in a bounded number of variables and a matrix of polynomials in those variables producing $x$. The number of equations, their degrees and the degrees of the matrix entries may be polynomial in the input length. We allow polynomially many presentations, with the following two properties.

1. Each solution over any commutative $k$-algebra gives the indicated matrix of a comparison.
2. Every comparison over a commutative $k$-algebra $S$ occurs locally among the presentations. More precisely one may first pass to a finite field extension of the coefficients by tensoring with $S$, then localize at each maximal ideal. In each localization at least one presentation must represent the given matrix.

For a presentation with coordinates $t$ and equations generating $I\subseteq k[t]$, substitute its matrix into a coordinate polynomial and take its residue class modulo $I$. Take the list of these classes over all presentations. The kernel is exactly the relations in Section 1. Necessity follows by using the universal point in $k[t]/I$. For sufficiency, a zero list gives vanishing at every represented point. Vanishing in all indicated localizations implies vanishing before localization, by taking a maximal ideal containing the annihilator of any nonzero element. Extension of the coefficient field was injective on the original vector space.

All polynomial spaces used through degree $n$ after substitution have polynomial dimension, by the fixed number of parameters per presentation. To compare polynomials modulo $I$ use [Hermann's ideal membership bound as stated by Aschenbrenner](https://www.mat.univie.ac.at/~maschenbrenner/pdf/ideal2.pdf#page=1). For boundedly many variables, polynomial bounds on the degrees of the generators and tested polynomial give a polynomial bound on the degrees of sufficient coefficients in an ideal expression. Thus linear algebra with monomial multiples suffices. One can test every linear dependence of a list of residue classes simultaneously by including the unknown coefficients of the dependence.

Begin with the substituted coordinate functions in the direct sum of the rings. At each degree keep a basis of the span, with its polynomial representatives. Multiplying the preceding basis by the degree-one basis and finding dependencies gives the new basis and multiplication map. Representatives can always be chosen as a sublist of the products, so the degree bound grows only linearly with the step. The determinant is calculated directly on each polynomial matrix by polynomial arithmetic, then expressed in the resulting basis. For example fraction-free elimination uses minors of polynomially bounded degree. This proves the required complexity bound, with no test of rational solubility of a presentation.

## 3. A parameter matrix and a bounded kernel

Let $U$ have a bounded number of unknown entries, and let $L(U)$ be a polynomial matrix with $N$ columns and $H$ rows. We seek a column $z\in\ker L(U)$ and may impose additional polynomial equations on $U,z$ and unit conditions using inverse variables. We need only a bounded number of inverse variables. Suppose at every desired solution over any commutative algebra the kernel is a direct summand of rank $b_0\le b$, and $L(U)$ is locally equivalent by invertible row and column operations to the fixed rank-$r$ matrix with $r=N-b_0$ diagonal ones and other entries zero.

Use two extra variables $s,t$ and matrices
$$
 P_{ij}=s^{ij}\ (1\le i\le r,\ 1\le j\le H),
 \qquad Q_{ij}=t^{ij}\ (1\le i\le N,\ 1\le j\le r).
$$
Put $M=P L Q$, $\Delta=\det M$, and
$$
 D=\Delta I_N-Q\operatorname{adj}(M)P L .
$$
For $r=0$ take $\Delta=1$ and $D=I_N$. For every set $J$ of $b_0$ column indices use a presentation
$$
 z=\sum_{j\in J} c_j D e_j .
$$
Impose $\Delta$ invertible, $Lz=0$, and all the other required equations after substitution. This takes boundedly many variables and polynomially many presentations. The determinants and entries involved have polynomial degree.

To prove coverage, first work over a field at a matrix $L$ of rank $r$. Write $L=AB$ with $A$ of full column rank $r$ and $B$ of full row rank $r$. Then $\det(PA)$ is a nonzero polynomial in $s$. Indeed by constant column operations place a basis of the column space in echelon form with distinct last nonzero row numbers $j_1<\cdots<j_r$. The leading term of the determinant comes uniquely from using those last entries paired in increasing order with the exponents $1,\ldots,r$, by strict rearrangement. The transposed argument gives the same conclusion for $\det(BQ)$ in $t$.

If necessary extend the base field so its size exceeds both individual degrees. If the original field is too small then an extension of polynomial cardinality suffices, found by listing monic polynomials of the required degree and testing irreducibility by Frobenius powers and gcds. Over each residue field after this extension, some $s,t$ from the extended base make $\Delta$ nonzero. In the corresponding local ring $\Delta$ is a unit. Because $L$ has the stated split rank and $PLQ$ is invertible, $P$ restricts to an isomorphism from $\operatorname{im}L$ to the free rank-$r$ module. Indeed it has a right inverse and both modules are free of rank $r$ locally. Consequently $D/\Delta$ is a projection onto $\ker L$. Some $b_0$ columns of $D$ form a basis there, by first choosing independent columns modulo the maximal ideal and then lifting the invertible basis matrix. These columns express the desired $z$. This verifies both presentation properties.

## 4. Application to tensor comparisons

Write $A_i$ for slices in an adapted basis starting with a basis of $W$. Use corresponding notation $B_i$ on the right. First suppose $A$ is injective, and use the same test on $B$. Let $U$ denote the matrix of the restriction to $W$. The unknown $z$ is the list of entries of $g,h$. Take the linear system
$$
 h A_i=\left(\sum_{j\le\dim W} U_{ji} B_j\right)g
 \qquad (i\le\dim W).
$$
At any solution with invertible $g,h$ this linear system on new unknowns $(G,H)$ is, by writing $(G,H)=(g u,h v)$ and multiplying the equations on the left by $h^{-1}$, precisely the constant system defining $R_W(A)$. This holds over arbitrary commutative algebras. Constant row reduction over $k$ gives exactly the split-rank assertion of Section 3.

Impose invertibility of $g,h,U$ by inverting the product of their determinants. For all remaining slices compute the only possible $f$ by applying a fixed left inverse to the target slice inclusion to each $hA_i g^{-1}$. This is polynomial in the parameters using the inverse variable and the adjugate. Check the full tensor equations, agreement on $W$ and invertibility of $f$. These are polynomially many polynomial equations of polynomial degree in the bounded set of parameters. In the first two sections take the underlying problem to be this marked tensor comparison. We now have the required presentations separately for self-comparisons and for comparisons to the target. Thus the three determinants can be forced simultaneously.

If the label inclusion has a kernel $K$, quotient by it, replacing $W$ by its image. Compare kernel dimensions and the dimensions of $W\cap K$ first. The ordered algebra is unchanged because the restricted slice span is unchanged. Every comparison after quotienting lifts by choosing bases of the kernels adapted to these intersections and sections carrying the marked quotient spaces into the original marked spaces. In particular the two matrix maps are unchanged. When $K\ne0$ the determinant on $K$ can be chosen arbitrarily, so a free additional line multiplier suffices to account for the full label determinant.

For Theorem 2 use the underlying problem of conjugating the named subspace $D$ to $D'$. Write the equations
$$
 gM_i=\left(\sum_j U_{ji} M'_j\right)g
$$
in the two chosen bases of the subspaces, with $g,U$ invertible. At an actual comparison the kernel of the linear equations for fixed $U$ is left translation by $g$ of the common centralizer. The same proof applies. In a larger problem one simply imposes this auxiliary comparison on the same $g$.

Finally products of line multipliers and binary powers are forced by bilinear multiplication, with inversion by a product fixed to one. Constants are imposed by marked vectors. Use [the named-system construction with all weights zero](../DeterminantCharacterReductions/Markers-v2.md) for a single ordinary three-tensor decision. This proves both theorems.

## 5. A family with no supplied subspace

The subspace in Theorem 1 can occur even on concise odd cubes with **scalar pair adjoints and all contractions singular**. We give examples in every odd side $n=2r+1$, $r\ge14$, over every finite field, including prime sides coprime to $|k|-1$. The source may be given in completely arbitrary bases and the target may be arbitrary.

Let
$$
 X=X_0\oplus X_1,\qquad Y=Y_0\oplus Y_1,\qquad
 \dim X_0=\dim Y_1=r+1,\quad \dim X_1=\dim Y_0=r.
$$
Let $A_0,A_1:X_0\to Y_0$ respectively delete the last and first coordinates, and $B_0,B_1:X_1\to Y_1$ be the corresponding transposes. Take $A_2,B_2$ to have just a one at $(1,1)$ in the respective rectangular formats. View each as a block map zero elsewhere. Set
$$
 W=\langle A_0,A_1,B_0,B_1,A_2+B_2\rangle.
$$
Let $I$ be the set of even indices strictly between $1$ and $r$. Choose **any** $(n-5)$-dimensional matrix space $S:X_1\to Y_0$ supported on $I\times I$, again as a block. This is possible since $|I|^2\ge 2r-4$. Use $V=W\oplus S$ with the inclusion into $\operatorname{Hom}(X,Y)$ as the tensor.

Every matrix is singular since it sends $X_0$ into $Y_0$. A contraction in either other mode has rank at most $5+|I|<n$, by separating $W$ from $S$. The inclusions and deletions have no common input kernel on their respective blocks and their images jointly span those output blocks. The pencil is injective, so the tensor is concise.

### Recovering the subspace

Call a space $U\subseteq X$ shrunk if the joint image $V U$ has dimension less than $\dim U$. Over every extension the unique shrunk space is $X_0$. To see this, for the projection $U_1$ onto $X_1$, the two shifted inclusions of $U_1$ have joint dimension strictly greater than $\dim U_1$ if $U_1\ne0$. Otherwise the two copies would coincide, impossible by the first occupied row. For $U_0=U\cap X_0$ the two deletions give joint dimension at least $\dim U_0-1$, with a strict loss only for $U_0=X_0$. Indeed a loss forces both end vectors into $U_0$ and equality of the images. Starting with the first end vector and matching its first deletion by a second deletion then forces the next basis vector, and induction gives all of them. These two image bounds add since the corresponding arrows use different output blocks. This proves uniqueness.

Recover $X_0$ by [Ivanyos, Qiao and Subrahmanyam, Theorem 1.5](https://arxiv.org/pdf/1512.03531) on constructive noncommutative rank. Work if necessary in an extension meeting the polynomial field-size bound, constructed as in Section 3. Uniqueness guarantees descent by taking reduced row echelon coordinates. Recover $S$ as the space of slices vanishing on $X_0$ **and** with image in $Y_0=VX_0$. These conditions leave precisely $S$, by independence of the three rectangular matrices on each diagonal.

Use all triples of endomorphisms $p,q,D$ satisfying
$$
 qM-Mp=D(M)\quad(M\in V),\qquad D\in\operatorname{End}(V).
$$
This space is intrinsic by transport and computed by linear equations. For every such triple $p,q$ are block diagonal. In fact the lower-left blocks vanish by using $A_0$ and $B_0$ separately. The upper-right blocks satisfy
$$
 A_0p_{01},A_1p_{01},q_{01}B_0,q_{01}B_1\in S.
$$
The two deletions force $p_{01}=0$ since $I$ omits both endpoints and has no consecutive pair. The two restrictions to columns likewise force $q_{01}=0$.

Thus every $D$ preserves $W$ and $S$. The projection onto $S$ along $W$ occurs among these $D$, by using the projections $p,q$ onto the two index-zero blocks. Consequently $W$ is the unique complement to $S$ invariant under every $D$. To compute it solve for a projection onto $S$ restricting to the identity there and commuting with every $D$. These are linear equations, and the kernel of the solution is the desired complement.

A target failing any required step may be rejected, since every isomorphic target has the same intrinsic data. In particular no uniqueness decision for shrunk spaces of an arbitrary target is needed. This is a source-family promise.

### Ordered algebra and pair adjoints

For ordered endomorphisms fixing the labels in the sense $qM=Mp$ on $W$, comparison of the two deletions and the two inclusions gives independent scalars on the two diagonal pairs. For example $A_0p_{00}=q_{00}A_0$ says that the first $r$ rows of $p_{00}$ equal $[q_{00}\ 0]$, and $A_1p_{00}=q_{00}A_1$ says its last $r$ rows equal $[0\ q_{00}]$. Overlap forces constant diagonals and vanishing off the diagonal. Transpose for the other pair. Off-diagonal blocks vanish as above. All these choices work, so $\dim R_W=2$. For the whole pencil a nonzero member of $S$ forces equality of the two scalars.

For the other two pair adjoints one must check the right and left idealizers of the entire slice space. Indeed an operator movable from the label mode to an input or output role gives exactly a right or left multiplication preserving the span, using transposition on the dual role. Conversely injectivity determines the label operator from such multiplication.

If $Vp\subseteq V$ then the previous block argument with $q=0$ makes $p$ block diagonal. Each $A_i p_{00}$ for $i=0,1$ belongs to the span of $A_0,A_1$ because the other diagonal block is zero. Comparing the overlapping rows of $p_{00}$ forces $p_{00}$ scalar. Explicitly the first $r$ rows have entries $(a,b)$ at positions $(j,j+1)$ of row $j$, and the last $r$ rows have entries $(c,d)$ at the same positions in their own row numbering. Equality on the overlap gives $b=c=0$ and $a=d$. Also $B_0 p_{11}$ belongs to the span of the two inclusions, so its zero last row makes $p_{11}$ scalar. Applying the condition to $A_2+B_2$ equates these scalars. Transposition and interchange of the two diagonal blocks prove the left idealizer assertion in the same way. This proves the scalar pair adjoint claim.

The restricted system for this family therefore uses $w=5$ and $b=2$. The moving five-dimensional subspace is recovered from a singular pencil, and the comparison is allowed to move it without matching any chosen basis of its slices.

## 6. Growing subspaces and Veronese coordinates

The bound on $\dim W$ in Theorem 1 can be removed under either of the following alternatives, retaining the bound on $\dim R_W(A)$. For clarity take the injective case.

* The comparison on $W$ must carry by conjugation a bounded-dimensional subspace of $\operatorname{End}(W)$ with bounded-dimensional common centralizer.
* In given coordinates on each $W$, the comparison preserves the degree-two relations of the degree-$d$ Veronese embedding on $a$ variables, with $a\ge2$ bounded and $d\ge1$ arbitrary. Here $\dim W=\binom{d+a-1}{a-1}$. Use coordinates indexed by degree-$d$ monomials, so the points of the cone are represented by the lists $(x^\nu)_{|\nu|=d}$. We require preservation of the **space of formal quadrics** vanishing on that parametrization. It is computed by multiplying monomials.

In the first case, the proof of Theorem 2 already supplies polynomially many presentations with boundedly many variables for the matrix $U$ on $W$. Substitute them into the equations for $g,h$ and repeat the construction of Section 3. Products of the two polynomial list lengths remain polynomial, and the numbers of variables add. The local coverage argument applies twice. If needed choose the auxiliary field large enough at once for both steps and make both choices in the same local ring.

For the second case every allowed $k$-matrix is a scalar times the action induced on the Veronese coordinates by an invertible $a$-by-$a$ matrix. Here are details addressing the characteristic. The quadrics include
$$
 z_\mu z_\nu-z_{\mu'}z_{\nu'}\qquad(\mu+\nu=\mu'+\nu').
$$
Any two products of equally many coordinates with equal total multi-index agree modulo these quadrics. Indeed write the factors as rows of $d$ letters and reorder the joint multiset by exchanges between two rows at a time. Thus $z_\nu^d=\prod_i z_{d e_i}^{\nu_i}$ on the zero set. At a nonzero point some $z_{d e_j}$ is nonzero. Normalize it to one. The same exchange rule with $d-1$ extra copies of $z_{d e_j}$ gives $z_\nu=\prod_i z_{(d-1)e_j+e_i}^{\nu_i}$. This proves the projective zero set is precisely the embedded projective space, with regular inverse on the displayed charts.

The induced projective automorphism is linear over $k$. Indeed the Picard group of projective space is generated by the hyperplane class, whose positive generator is preserved by an automorphism, and the global sections of that class are the linear forms. Remove the induced map in monomial coordinates. The remaining projective transformation fixes the Veronese variety pointwise over the algebraic closure. That irreducible variety spans the space by linear independence of the distinct monomials. Since the eigenvectors of a matrix lie in the finite union of its eigenspaces, one eigenspace must contain this variety, so the matrix is scalar.

Accordingly introduce the small invertible map and a free scalar as additional comparisons. The action on monomial coordinates is the dual of the corresponding action on homogeneous polynomials, with inverse changes of variables as required by the dual convention. It is forced by the successive symmetric multiplication maps on the dual variables and ordinary duality. Their dimensions are polynomial since $a$ is fixed. Its entries before or after inversion are polynomial in boundedly many matrix entries and a determinant inverse, of polynomial degree. Use this presentation for $U$ in Section 3. Here Sections 1 and 2 are applied to the **enlarged** system over all commutative algebras. The preceding projective argument only needs to guarantee that every original comparison over $k$ lifts. This avoids any smoothness assumption on a stabilizer scheme.

For example the second case allows three variables and degree $p-1$ in characteristic $p$ with $p$ growing. The monomial convention and multiplication maps work also at degrees at least $p$, without identifying ordinary symmetric powers with divided powers. Both alternatives require the stated structures to be matched or intrinsically available. They do not recover a Veronese presentation from an arbitrary tensor.
