# Finding small image lists by multiplication in truncated transporter equations

Work over $k=\mathbb F_3$ with named linear and bilinear diagrams and vector pins. Fix a polynomial list of vectors in source vertices. The list is ordered and can include an entire basis. We give a sufficient test producing a polynomial list of **simultaneous** images, with no supplied target candidates. The test allows relations supported on just a subspace of the truncated polynomial space.

Let $N$ be the diagram and marking length, $d\ge0$ and $D\ge d+3$. Assume ordinary equivalence, testable by ordinary TI. All operations below cost $N^{O(D)}$ apart from polynomially many ordinary TI decisions for fixed $D$.

## The linear test

Use variables for all forward and inverse matrices $X,Y$ between two objects. Include both inverse identities, both directions of the arrow and pin equations, and $z^3-z$ on each entry. In $P_D$ of total degree at most $D$, take the linear span of these equations and repeatedly adjoin all variable multiples of members of the span of degree less than $D$, until stable. Use intersections with the lower-degree space at each step, so cancellations are allowed. Denote the result by $I_D$. All genuine comparisons annihilate it.

Write $F_i$ for the image of $P_i$ in $P_D/I_D$. There is no assertion that the quotient is a ring. However a variable acts unambiguously from $F_i$ to $F_{i+1}$ for $i<D$. Products with remaining degree budget have the same property. For each marked vector $v$ take every component of $Xv$ on the appropriate vertex as a linear function $z$. Collect these functions in a list $\mathcal Z$.

Starting at $W_0=F_d$, iterate
$$
W_{j+1}=\{f\in W_j: zf\in W_j\text{ for all }z\in\mathcal Z\}
$$
until stable. Denote the limit by $W$. These are just linear preimages and intersections. It is enough to use basis computations in the spaces at hand.

**Theorem.** If $W\ne0$, every actual simultaneous image tuple occurs among at most $\dim W$ computable candidates. The test for nonzero $W$ can be performed on the source self-comparison alone. It then succeeds for every feasible target. No normalization of a functional, positivity of moments or exactness of the truncated equations is assumed.

On $W$ the multiplication operators commute and satisfy $M_z^3=M_z$. Indeed repeated multiplication agrees with the formal product in $F_D$, by the three spare degrees and closure under multiplication. The field equations apply also to linear forms by additivity of cubing over $k$. The operators therefore split simultaneously over $k$, and successive kernel intersections for the three possible eigenvalues list their joint eigenvalue tuples. The issue is whether evaluation on $W$ at a true comparison could vanish identically. The next argument excludes this.

## Composition prevents invisible supports

Consider first the source self-comparison, using two independent formal copies of the variables. Substitute products $X=X_1X_2$ and $Y=Y_2Y_1$ at every vertex. This defines a linear map
$$
\Delta:F_i\longrightarrow F_i\otimes F_i\quad (i\le D).
$$
Here the two degree bounds are separate. For a bilinear arrow the composite error is the first error evaluated on the second input maps plus the first output map applied to the second error. The inverse errors telescope in the same way, as do linear errors. Field errors split by additivity and $(ab)^3-ab=(a^3-a)b^3+a(b^3-b)$. Therefore the initial equations vanish after substitution in the two quotients.

For the iterative closure, a relation of degree $j$ already zero after substitution is zero in $F_j\otimes F_j$ by injectivity into $F_D\otimes F_D$. Multiplying by a substituted variable uses one degree on each side and hence preserves vanishing when $j<D$. Linear combinations pose no problem. This proves the assertion including degree drops in the closure. Evaluation of either factor at the identity recovers the original class.

For an arbitrary linear functional $\lambda$ on $F_D$ and $f\in W$ form
$$
(\lambda\otimes1)\Delta f.
$$
The span $V$ of all these elements lies in $F_d$ and is stable under the same marked multiplications. To see this, for a marked $v$ write $z_l=(Xv)_l$. The product substitution gives
$$
(1\otimes z_j)\Delta f
=\sum_l ((Y_1)_{jl}\otimes1)\Delta(z_l f),
$$
where $Y_1$ denotes the inverse matrix in the first factor. This uses $Y_1 X_1=I$, costing at most $d+2$ degrees there. Since $z_l f\in W$, each term after contraction is a translate of a member of $W$ with a modified first functional. That functional only needs to be defined on $F_d$, so it can be extended linearly. Thus $V\subseteq W$ by maximality.

If $f\ne0$ in $W$, choose $\lambda$ nonzero on $f$. Evaluating the displayed translate at the identity gives $\lambda(f)\ne0$. Hence some member of $W$ is nonzero at identity. Pullback by left composition with any actual comparison gives a filtered isomorphism of the respective truncated spaces: telescope with the constant comparison and invert the substitution by its inverse. The marked linear functions are carried to invertible linear recombinations for each vector. Consequently $W$ is identified on the two comparisons and evaluation on it is nonzero at **every** genuine witness. This proof uses the existence of a comparison, never its entries in the algorithm.

Such an evaluation is a joint left eigenvector with eigenvalues the actual images. The simultaneous splitting gives the same tuples on the right and left. This proves the theorem. Arbitrary candidate pins are checked by ordinary TI on the original diagrams.

## Consequences

* For a basis on a designated vertex, a single successful test lists all attainable matrices there, including a unique hidden matrix on rigid inputs. Test candidates by exact pins and take their determinants. This decides reversal too. It is enough even to take a partial list if after feasible marking the remaining quotient has logarithmic dimension and the action on the marked span is determined. Force its quotient determinant by successive exterior multiplication and include frame corrections.
* For bases on **all** vertices the candidates are already actual comparisons. On a joint eigenvector every forward equation vanishes at the eigenvalue tuple by multiplication with that vector. Invertibility also follows: the matrix of forward multiplication operators on $W$ is injective on $W^{\dim X}$ since multiplication by the formal inverse in the larger spaces recovers the original vector. It is square and the joint eigenvalue matrices are invertible. Thus on the nonempty promise this special case needs no oracle after the test. Even without that promise, a nonzero $W$ for all bases yields an actual witness by this argument.
* On a fixed-sign comparison one can try a succession of small source lists after retaining any feasible candidate from the previous step. The marked source for the next test depends only on the source choices. If polynomially many successful stages determine a basis, or leave a logarithmic quotient, this gives a reduction to ordinary decisions. To handle both signs without a promise, use the source stabilizer chain: for each prefix and feasible next image complete one representative by following the same remaining choices. Together with the final kernel these representatives generate the source action by successively correcting the next image. This requires polynomially many continuations, not enumeration of the branching tree. The terminal quotient sign test suffices instead of computing a lift if only its sign is needed.

The test also applies to forced vertices of polynomial-size auxiliary constructions. For example a line of matrices over $k$ can be represented by the square of either of its two nonzero vectors in a forced tensor square, making projective matching a vector test.

## What the criterion requires

As one elementary example, if the equations prove $z_i z_j=0$ for different coordinates of the marked image, the span of $1,z_i,z_i^2$ over all $i$ is stable, giving a list at $d=2$ even with arbitrarily many free variables elsewhere. A free general linear action in another vertex can prevent global stabilization at the same degree.

A small true image set by itself does **not** prove nonvanishing at bounded degree. A useful interpretation is that it suffices to find any nonzero subspace on which the image coordinates can be multiplied repeatedly without leaving low degree. The algorithm finds the largest one. Establishing such a space on all rigid diagrams, or bypassing it when zero, remains open.


## A sign-only test by a linear circuit calculation

One can also look for the sign without listing any matrices. Use an arithmetic branching program with input one and designated determinant product as output. Order its nodes topologically. Each node except the first is a sum of earlier node values times affine linear functions of the matrix entries. Polynomial size suffices. For example for a matrix $M$ split off its first row and column as $a,R,C,B$. Write
$$
\det(I-tM)=\det(I-tB)(1-ta-t^2R(I-tB)^{-1}C).
$$
Compute coefficients up to the side length by using powers of $B$ in the formal series. Each coefficient of the smaller determinant starts a separate row walk multiplying by $R$, then by $B$ successively, and finally by $C$. The smaller coefficients are shared. This gives polynomial size by the recursion and works in characteristic three. Extract the top coefficient with its fixed sign. Concatenate for products. Other branching programs agreeing on genuine comparisons are permitted.

Let $A$ be the source and $B_0$ the target. Use two groups of variables, a formal target automorphism $h$ and a formal comparison $g:A\to B_0$. For a trial sign $c$ solve the following **linear** conditions for $b\in F_d(A,B_0)$ and one label per node in
$$
F_d(B_0,B_0)\otimes F_d(A,B_0).
$$

* The initial label is the product substitution $b(hg)$, that is, the corresponding composition map applied to $b$.
* Every recurrence holds after multiplying in the second factor only, with the equality tested in $F_d(B_0,B_0)\otimes F_{d+1}(A,B_0)$.
* The final label is $c$ times the initial label.

Test whether the solution space projects nontrivially onto $b$. If so, every genuine comparison has sign $c$. Indeed specialize the second factor at any such comparison $g$. The initial label is nonzero as a class on the first factor, since substitution by right multiplication by $g$ is a filtered isomorphism with inverse substitution by $g^{-1}$. Induction now multiplies this nonzero vector by the actual scalar at each node. The last equality proves the sign. The spare formal factor avoids having to assume that the initial class is nonzero when evaluated on any actual point.

This test takes $N^{O(D)}$ linear algebra with a polynomial-size program. For example in frames where the equations force a block triangular action with constant-size diagonal blocks and force their determinants individually to constants by bounded-degree relations, use the product of the diagonal determinants as the program. Start with $b=1$ and reset the representatives to the certified constants after each block. Free off-diagonal entries can give exponentially many attainable maps and defeat the simultaneous basis-list test by cardinality alone. In general a failure for both signs says nothing about reversal. No bounded-degree simulation of a sign program on arbitrary rigid inputs is proved.
