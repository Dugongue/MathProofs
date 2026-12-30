# Variable targets in quiver isomorphism by arithmetic branching programs

Fix a finite field $k$ of size $q$ and characteristic $p$. Let $M$ be a based representation of a finite quiver, given by a matrix $M_a$ for each arrow $a:i\to j$. The number of vertices and arrows and all dimensions are arbitrary, with explicit input. Fix the source representation. A target $M'$ of the same dimensions will be given only through **variable entries**. An isomorphism is a list of invertible matrices satisfying
$$
 U_j M_a=M'_a U_i .
$$

**Theorem.** There is a deterministic polynomial-time construction from $M$ of polynomial-size arithmetic branching programs over $k$, with the entries of $M'$ as inputs, giving all of the following.

* The indicator of isomorphism.
* The entries of a single isomorphism whenever one exists.
* For any fixed number of measured vertices, the indicator that prescribed simultaneous determinants are attained there.

One may instead measure a fixed number of products of integer powers of vertex determinants. The result includes negative powers. It also gives the full determinant coset through one representative and generators of the direction subgroup. No bound on indecomposable multiplicities or degrees of simple endomorphism fields is needed.

For example, fix $T:X\times Y\to Z$. The entries of a proposed map $P:X\to X'$ may be available only by a polynomial-size branching program. Nevertheless, with target tensor $T'$ given, one can test for $Q,R$ with prescribed determinants and
$$
 T'(P x,Q y)=R T(x,y),
$$
including a check on $\det P$, all within such programs. Use the two-vertex quiver with one arrow $Y\to Z$ for each basis element $x$ of $X$, and target arrow $T'(P x,-)$. The point is the asymmetry. The source endomorphism algebra can be processed before any entry of $P$ is known.

## 1. Linear algebra with variable entries

An arithmetic branching program is a directed acyclic graph with a start and finish, and edge weights that are constants or input entries. Its value is the sum over start-to-finish paths of the products of their weights. Parallel alternatives and concatenation give addition and multiplication. A polynomial list of polynomial-size programs can feed a further polynomial-size program at polynomial cost by copying a program for each use as an edge. We use a bounded number of such substitution layers. Polynomially many factors can be concatenated at one layer. Equality indicators are available since $1-x^{q-1}$ tests zero. Inversion on nonzero inputs is given by $x^{q-2}$. The conjunction and disjunction of polynomially many bits are available by products and complements.

Determinant has a polynomial-size program. For instance, expand
$$
 \det(tI-A)=\det(tI-B)(t-a-u(tI-B)^{-1}v),
 \qquad A=\begin{pmatrix}a&u\\v&B\end{pmatrix}
$$
at infinity. The coefficients on the left are a linear transformation of those of $\det(tI-B)$ with entries formed from $1,-a$ and $-u B^j v$ for $j$ below the matrix size. The expansion uses only the coefficients of nonnegative powers on the left. Matrix powers have layered path programs. Chain the coefficient transformations from the empty trailing matrix to the full matrix, replacing each transition by its own program on the original entries. Take the constant term with the appropriate sign. In variables tagged by fixed auxiliary indeterminates of polynomial degree one can track any coefficient by copying vertices for accumulated degrees and truncating above the desired degrees. This uses polynomial size for a fixed number of tags with only nonnegative powers.

For a rectangular variable matrix $C$ let $D_x,D_y$ be diagonal matrices with entries $x^i$ on rows and $y^j$ on columns, indices starting at one. Use
$$
 \det(I+tD_x C D_y C^{\mathsf T}).
$$
By expansion in principal minors and Cauchy–Binet the coefficient of $t^s$ is
$$
 \sum_{|I|=|J|=s} x^{\sum I} y^{\sum J}\det(C[I,J])^2 .
$$
The largest $s$ with a nonzero coefficient is the rank. At full rank in the sense $s=\operatorname{rank} C$, the minimum-sum row basis and minimum-sum column basis are unique. In fact scanning indices in order and taking rank increases gives indices componentwise at most the ordered indices of any other basis. These two bases together give a nonzero minor by a rank factorization. Thus the monomial with these two minimum sums has exactly one contributor and cannot cancel in any characteristic. The degree bounds are polynomial, and testing all coefficients and taking the largest possible $s$ uses the operations above. No extension field for the variable calculation is required.

Here and below an integer index in a polynomial range is represented by its list of equality bits. Taking a maximum or selecting a first entry uses each predicate multiplied by the product excluding all higher or earlier successes respectively. Ranks of all prefixes now select actual basis columns in order by their rank increments. Compress the output list to positions given by the prefix ranks, using equality bits, and use zero padding or parallel cases for each possible rank. The row and column bases give a square invertible minor. Its inverse is available by cofactors. One obtains particular solutions when consistent by setting nonbasis variables to zero and solving on the row basis, and a nullspace basis by giving each nonbasis variable in turn the value one and the other free variables zero. Consistency can be checked directly. All requested basis choices and solve operations take only a bounded number of substitution layers. Arbitrary values at invalid cases such as inverting a singular matrix are discarded by the rank or verification bits.

## 2. Fixed algebra data

Form the unital $k$-algebra $A=\operatorname{End}(M)$ by solving the self-comparison equations linearly, without invertibility. The zero representation with all dimensions zero is immediate, so assume it has positive total dimension. Write $J$ for the Jacobson radical. Use the standard structure theorem for finite-dimensional algebras and the finite division ring theorem, so that $J$ is nilpotent and
$$
 A/J\simeq \prod_{\nu} M_{s_\nu}(E_\nu)
 \tag{1}
$$
for finite extensions $E_\nu/k$. We need the radical, matrix units of (1) and bases of the fields, with arbitrary linear lifts to $A$. These are ordinary **fixed-source** data. This distinction permits sequential polynomial preprocessing.

We give details of deterministic preprocessing to specify the algorithmic inputs unambiguously. For the background on finite algebra algorithms see L. Rónyai, [Computing the structure of finite algebras](https://doi.org/10.1016/S0747-7171(08)80017-X). Below the ground field is fixed throughout, including when centers of growing degree occur.

### The radical

Use the regular left representation of $A$, whose composition series contains every simple module since each simple module is cyclic. Let $m_\nu>0$ be the multiplicity of the column module for factor $\nu$. Begin with $I=A$. At step $v=0,1,\ldots$ the current ideal $I$ is the inverse image of the factors with $p^v\mid m_\nu$, with zero on the other factors. For $x\in I$, $y\in A$, take the coefficient of $t^{p^v}$ in
$$
 \det(I_{\rm reg}+t L_{xy})
$$
where $L$ denotes left multiplication. This coefficient is
$$
 \left(\sum_{\nu:\ p^v\mid m_\nu}
 \frac{m_\nu}{p^v}\operatorname{Tr}_{E_\nu/k}
 \big(\operatorname{tr}(x_\nu y_\nu)\big)\right)^{p^v}.
$$

Indeed take a composition series, multiply determinants on its factors, and use Frobenius powering. The subscripts denote components modulo $J$ and are used only for the proof. Taking inverse Frobenius gives a bilinear form on $I\times A$ that can be computed on basis pairs. Its left kernel is precisely the next ideal by nondegeneracy of matrix trace and the field trace pairing. Stop when $p^v>\dim_k A$, giving $I=J$.

### Field operations and simple factors

Factoring univariate polynomials of polynomial degree over any field $E$ of polynomial degree over $k$ takes deterministic polynomial time in our setting. To recall the argument, in $E[t]/(f)$ the elements satisfying $z^p=z$ form a computable linear space over the prime field. Each distinct irreducible factor contributes one copy of the prime field, since the equation holds modulo a primary power only for prime-field constants (a nilpotent difference fixed by $p$-powering is zero). If there is more than one factor, find a nonconstant solution and split by gcd with $z-c$ for the $p$ constants $c$. In a single primary power remove repetitions by the derivative and gcd or by taking a $p$th root when the derivative vanishes. This gives the claimed bound since $p$ is fixed.

Compute the center of $A/J$ by linear equations. Its split into fields is obtained in exactly the same way by splitting with nonconstant solutions of $z^p=z$ on any nonsingle factor, using their eigenspaces. This separates the simple algebras in (1).

For clarity consider one such algebra $B\simeq M_s(E)$ over its computed center $E$. The size $s$ follows by dimension. We describe how to obtain matrix units by elementary reductions. For $s>1$ first find a nonzero singular element, that is, a nonunit. Start with the field $E$ inside $B$. Whenever the centralizer of the current field $C$ is larger than $C$, take an element outside $C$ in that centralizer and find its minimal polynomial over $C$. If reducible, a proper nonconstant factor evaluated there gives a nonzero zero divisor. Otherwise enlarge $C$ by the element.

If no singular element has yet been found, the final field $C$ has degree $s$ over $E$. Indeed, on the abstract column module $E^s$, its centralizer consists of all $C$-linear maps. Identify this column module with $C$ for the proof. Solve linearly for nonzero $y\in B$ with
$$
 y x=\sigma(x)y\qquad(x\in C),\qquad \sigma(x)=x^{|E|}.
$$
These maps are precisely nonzero scalar multiples over $C$ of the field automorphism on the column module. Thus $y^s=c$ is a nonzero element of $E$. Take $a\in C$ with norm $c^{-1}$ to $E$. Then $a y-1$ is a nonzero singular element. Indeed $a y$ acts by $z\mapsto d\sigma(z)$ with $\operatorname{Norm}(d)=1$. The elements $z/\sigma(z)$ for $z\ne0$ exhaust that norm kernel by counting, so a nonzero fixed vector exists. Since $s>1$, this map is not the identity.

Here the norm preimage takes deterministic polynomial time. Split the extension by a tower of prime degrees $\ell$ using the fixed fields of Frobenius powers, factoring the integer $s$ by trial division. In a step $C_1/C_0$ of degree $\ell$, norms of scalars in $C_0$ are their $\ell$th powers. If $\ell\nmid |C_0|-1$ these suffice. Otherwise find a nontrivial $\ell$th root of unity in $C_1$ and take successive $\ell$th roots there until obtaining $u$ which is not an $\ell$th power. The number of successful steps is at most $\log_2 |C_1|$ by orders. The norm of $u$ is not an $\ell$th power in $C_0$ since a generator of one multiplicative group maps to a generator of the other. Thus one of the first $\ell$ powers starting at exponent zero of this norm represents the required class modulo $\ell$th powers. Try them all by the field factoring procedure, and correct by a scalar. This proves the norm assertion.

From the nonzero singular element $x$, solve $x y x=x$ linearly, possible by the abstract matrix model. Then $e=xy$ is a nonzero proper idempotent. Repeat on $eBe$, whose matrix size strictly decreases. A primitive idempotent $f$ at the end has rank one in $B$. The left action on $Bf$ over $E$ exhibits the desired matrix algebra isomorphism, so linear algebra supplies all the indicated lifts. The dimensions during this entire calculation are bounded by the explicit algebra dimensions over the fixed field. The formulas use polynomially many field operations and all Frobenius exponents have polynomial bit length.

### The determinant subgroup

In the representation at a vertex $i$ let $m_{i\nu}$ be the multiplicity of the column module of factor $\nu$. To compute it take a lift $a$ of a primitive diagonal matrix unit for $\nu$ and form the idempotent $e=a^{p^v}$ for $p^v$ at least the nilpotence index of $J$ (bounded by $\dim A+1$). Indeed $a^2-a\in J$ and these powers commute. The rank of $e$ on the vertex space is $m_{i\nu}[E_\nu:k]$, by applying its image projection along a composition series.

For any unit of $A$ with components $a_\nu$ the determinant at $i$ is
$$
 \prod_\nu \operatorname{Norm}_{E_\nu/k}(\det a_\nu)^{m_{i\nu}} .
 \tag{2}
$$
This follows by the same series. The reduction of units onto $(A/J)^\times$ is surjective by nilpotence, and the norms and determinants in each component are independently surjective. Hence the vectors of exponents $(m_{i\nu})_i$ generate the determinant subgroup in exponent coordinates modulo $q-1$. These vectors are fixed before receiving the variable target.

## 3. Selecting an isomorphism from the variable Hom space

With the target entries now variable, obtain an ordered basis of $B=\operatorname{Hom}(M,M')$ by Section 1. This is a right $A$-module by precomposition. Obtain a spanning matrix for $BJ$ by all products of basis elements. The quotient $B/BJ$ has a right action of (1).

For each factor $\nu$ let $s=s_\nu$, $E=E_\nu$ and $f_{ij}$ be the matrix units of that factor, zero elsewhere. In the next construction use the fixed arbitrary lifts to $A$ for each displayed operation modulo $J$. In $(B/BJ) f_{11}$ take the ordered list of classes $b f_{11}$ for $b$ from our basis of $B$. Select the first $s$ linearly independent classes over $E$ by prefix ranks. In detail, for each prefix use all products of its $b$ with lifts of $\lambda f_{11}$ for the elements $\lambda$ of a fixed $k$-basis of $E$, adjoining a spanning set of $BJ$. The rank increase above $\dim_k BJ$ is the $E$-rank times $[E:k]$. Thus the selected indices use the same constant number of layers as Section 1. If there are too few independent classes report failure. Denote the selected classes by $v_j$ and take corresponding actual representatives $\widetilde v_j=b\widetilde f_{11}$.

Compute the list of vertex maps
$$
 U=\sum_\nu\sum_{j=1}^{s_\nu}\widetilde v_j\,\widetilde f_{1j}
 \in B,
$$
where the choices inside each summand refer to its own factor. Check directly that every vertex component is invertible, reporting failure otherwise.

If an isomorphism $H$ exists, $B=H A$ freely and $B/BJ=H(A/J)$. In the identification given by $H$, the selected $v_j$ correspond to matrices supported on column one, whose first columns form a basis of $E^s$. Right multiplication by $f_{1j}$ places that column in position $j$. Thus $H^{-1}U$ has an invertible image in each factor. It is a unit in $A$ by nilpotence, proving that $U$ is an isomorphism. If no isomorphism exists the verification cannot pass.

Finally every isomorphism is $U$ times a source unit. Formula (2) therefore gives the whole profile, including correlations between vertices. For a fixed number of tested determinant products take the corresponding image of the generated subgroup in the fixed finite group of values. For instance compute its closure in preprocessing and test the resulting finite disjunction on the determinants of $U$. Exponents on nonzero scalars are first reduced modulo $q-1$.

All variable calculations use only a bounded number of substitutions of the linear algebra and branching program constructions of Section 1. This completes the proof. In particular the variable part contains no recursion through a decomposition of the unknown target. When the input entries themselves are forced by positive pointed comparisons, Section 1 of *Determinant comparison with a hidden classical form* implements the programs by guarded linear equations. That last application needs uniqueness of the supplied scalar entries on each branch where the arithmetic is to be trusted.
