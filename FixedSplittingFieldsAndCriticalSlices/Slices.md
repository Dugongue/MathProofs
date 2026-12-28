# Comparison of linear systems at the critical rank codimension

Fix $m\ge4$ and put $c=m-1$. A list of $m$ slices is regarded as a linear system on $\mathbf P^c$. We consider independent special-linear changes in the two matrix modes and on the slices for rectangular matrices. For bilinear or quadratic forms use one special-linear change of variables and one on the slices.

**Theorem.** In each row below keep the defects fixed and take the large dimension sufficiently large in terms of $m$. Write $n$ for the largest matrix dimension. There is an invariant open set of sources, of exceptional probability $O_m(n^m/q)$ over $\mathbf F_q$, on which decision and exact rational transporter counting against any target are deterministic polynomial-time in $n,\log q$. Recovery of a transporter is deterministic polynomial-time for polynomially bounded characteristic. The claim includes the volume-normalized complementary formats described in Section 6.

| Slice type | Dimensions | Critical relation |
|---|---|---|
| Rectangular | $(h+r)\times(h+s)$ | $rs=c$, $r,s\ge1$ |
| Symmetric bilinear | side $n$ | $r(r+1)/2=c$ |
| Quadratic, all characteristics | $n$ variables | $r(r+1)/2=c$ |
| Alternating | side $n$, $n-j$ even | $j(j-1)/2=c$ |

Thus every fixed slice count $m\ge4$ occurs, for example on $(h+1)\times(h+m-1)$ matrices. Equal independent matrix dimensions occur for $m=5,10,17,\ldots$. The symmetric and quadratic sequence starts at $4,7,11,16$. These are critical formats. The theorem does not cover arbitrary fixed slice counts on square matrices. The density bound becomes informative for large fields.

## 1. A finite intrinsic scheme

For rectangular matrices use rank at most $h$. For symmetric matrices use corank at least $r$ and for alternating matrices corank at least $j$. Use minors or principal Pfaffians respectively. At exact rank eliminate a nonsingular block, principal in the structured cases. The normal coordinates are the residual rectangular entries, the symmetric entries on and above the diagonal, or the alternating entries strictly above it. Their number is $c$ and the displayed ideals give these coordinates locally by block elimination. A lower rank imposes at least $c+1$ conditions by choosing kernel and image for ordinary matrices, or radical and quotient form for structured matrices. These arguments apply to symmetric bilinear forms even in characteristic two.

Quadratics in odd characteristic reduce to symmetric matrices. For characteristic two write $B(x)$ for the alternating polar matrix of $Q(x)$. If $n-r$ is odd take the alternating corank $j=r+1$ locus of $B$, of codimension $c$. If $h=n-r$ is even impose polar rank at most $h$ by Pfaffians and require
$$
Q(x)(z_J(x))=0 \qquad (|J|=h+1).
$$
Here $z_J$ is supported on $J$ and its coordinates there are the Pfaffians omitting the corresponding index of the restricted polar matrix. At rank $h$ these vectors lie in the radical by the bordered Pfaffian identity. They span it, since adjoining each remaining index to an invertible principal $h$-block gives a basis. At worse rank they all vanish. On the exact rank chart, modulo the residual alternating entries, imposing these equations is equivalent to vanishing of the quadratic on the residual radical. Indeed the chosen basis has invertible coordinate matrix there and the polar restriction is zero, so the quadratics transform by squares of the change-of-basis coefficients. The local normal coordinates are the $\binom r2$ residual alternating entries and $r$ quadratic diagonals, independently variable. Worse polar rank costs at least $\binom{r+2}2>c$. These descriptions show the scheme on the good locus is intrinsic. The full quadratic coefficients will be checked in the final comparison.

## 2. One exceptional-set estimate

At any fixed point of an affine chart the pencil value and the $c$ first derivatives are independent parameters. At exact rank the normal derivative matrix can therefore be arbitrary. Failure of transversality costs $c+1$ conditions including membership. The defining equations and the $c$-row minors of their point Jacobian have joint degrees $O_m(n)$ in the coefficients and the point variables. Their common bad locus has codimension at least $c+1$. In the rectangular, symmetric and alternating cases the derivatives of the defining minors or Pfaffians vanish at worse rank. In the even polar-rank quadratic construction the derivatives of the evaluations at zero vectors vanish there too.

If the parameter dimension is $b$, choose $c+1$ generic linear combinations of these equations over an algebraic closure. At each step avoid the finitely many components of dimension above $b-1$, none contained in the base locus. This cuts an envelope of dimension at most $b-1$ and degree $O_m(n^{c+1})$ by Bézout. Projection and closure do not increase the degree bound. A degree-$D$ variety of dimension $t$ contributes at most $Dq^t$ rational points by coordinate slicing, also for components defined geometrically. Taking all $m$ charts gives the stated error for bad point schemes.

We use absence of actual bad points as the invariant open condition. The point incidence there is proper and étale by the local equations and Jacobian, hence finite étale of constant degree on this irreducible open set. We next bound that degree below without any intersection formula.

## 3. A grid of transverse points from a linear pencil

Work over the algebraic closure with affine coordinates $t_1,\ldots,t_c$. Let $h$ now denote the internal rank, respectively the rectangular target rank, $n-r$ for symmetric forms and the even quadratic construction, or $n-j$ for alternating systems including those coming from a quadratic polar. Put $l=\lfloor h/(2c)\rfloor$.

For each of the $c$ normal coordinates use a separate variable and a rational function
$$
f(t)=b_0+\sum_{\nu=1}^{l}\frac{a_\nu}{t-u_\nu}
$$
with $l$ distinct simple zeros disjoint from its distinct poles. Take the quotient of two split degree-$l$ polynomials with simple disjoint roots and expand in partial fractions. In particular all residues are nonzero. We realize these functions as the **entire** residual Schur complement of a pencil of linear forms. Write $z=t-u_\nu$ for one pole term. All constants homogenize against the chart coordinate.

* For a rectangular entry use one internal block $z$ with couplings $1,-a_\nu$ from the prescribed row and to the prescribed column. Subtraction through its inverse contributes $a_\nu/z$ to that entry.
* For a symmetric diagonal use a scalar block $z$ with coupling $\sqrt{-a_\nu}$ to the selected coordinate. For an off-diagonal pair use a block with zero diagonal and both off-diagonal entries $z$, with couplings $1,-a_\nu$ to opposite positions. This adds only the requested symmetric pair.
* For alternating matrices use the block with off-diagonals $z,-z$ and couplings to opposite internal positions. The inverse is alternating and the sign of one coupling chooses the residue. Where only the polar matters take any quadratic lift of these alternating slices.
* For the characteristic-two quadratic construction with even internal rank use a separate hyperbolic pair $u,v$ at each pole. For a residual cross term use $zuv+uy_i+a_\nu vy_j$. Eliminating the polar pair contributes $a_\nu y_i y_j/z$. For a diagonal use
$$
zuv+a_\nu z u^2+v y_i .
$$
On the polar-orthogonal complement one has $u=y_i/z$ and $v=0$. The contribution is $a_\nu y_i^2/z$. The factor $z$ on the square is important: it gives a simple pole even in characteristic two.

Take disjoint internal blocks and put the constant parts in the residual coefficients. Cross contributions between different internal blocks vanish in the Schur formula. At most $2cl$ internal dimensions are used. Pad with constant invertible blocks, in pairs for alternating and even polar rank. At each choice of a zero for every function, the internal block is nonsingular and the residual equations have diagonal invertible Jacobian. Thus there are at least $l^c$ distinct transverse points.

This special system may also have bad points elsewhere. The displayed points lift separately over the formal power series ring in all perturbations of coefficients, by solving the local equations degree by degree with their invertible Jacobians. They remain distinct over the fraction field, which contains the generic parameter field. Consequently the constant degree on the good open is at least $l^c=\Omega_m(n^c)$. The upper bound $O_m(n^c)$ follows by Bézout.

## 4. Recovering the projectivity

The equations have degree at most $C_m n$ in the point coordinates. On a hyperplane multiply to a common degree using all monomials, then choose $c-1$ generic combinations cutting a finite scheme, possible since the base set is finite. At most $(C_m n)^{c-1}$ points lie there. For sufficiently large $n$ the degree lower bound exceeds twice this number. The configuration thus spans and cannot be covered by two hyperplanes.

Choose $m$ basis points. Join basis indices if some point has both corresponding coordinates nonzero. Disconnection would cover all points by two complementary proper subspaces. Choose $m-1$ further labels witnessing the edges of a spanning tree, allowing repetitions. Call an ordered $(2m-1)$-tuple admissible if its first $m$ points form a basis and its remaining points give a connected graph. A matching of two admissible tuples determines at most one projectivity, since after matching bases its diagonal ratios are fixed along the tree. Check all coordinates after solving the ratios. The admissibility test counts a tuple once even if several trees work.

## 5. Lifting the projectivity and counting

Require linearly independent slices and that the pairs satisfying $XM_i=M_iY$ are exactly common scalars. Here $M_i$ are the matrix slices, using the polar slices in characteristic two for quadratics. These are open conditions, costing $O_m(n^2/q)$ by nonzero minors. Independence is immediate generically. We give witnesses for the second condition.

For $a$ by $b$ rectangles assume $a\le b=a+\Delta$ by transposition. Use
$$
[I\ 0],\quad [D\ 0],\quad [J\ 0],\quad [0\ U],
$$
where $D$ is diagonal with distinct entries, $J$ is all ones and $U$ has $\Delta$ independent columns, possible for large $a$. The first forces $Y$ to have upper blocks $X,0$, the next two make $X$ scalar, and the last forces the remaining blocks to agree with that scalar matrix. Omit the last test when $\Delta=0$. For symmetric matrices use $I,D,J$.

For alternating matrices of odd side use two path matrices on alternate edges of a spanning path. The kernels of their pencil form a rational normal curve spanning the odd coordinate space: the consecutive row recurrence gives successive powers of the parameter ratio up to signs. Thus $Y$ and $X^{\mathsf T}$ are scalar there since each preserves every line of this irreducible spanning curve. A permuted second pair covers the even coordinates and one old odd coordinate. The overlap equates the scalars for each matrix, and the original equations equate the two. For even side use consecutive two-dimensional symplectic blocks $J_2$ on the first diagonal and distinct multiples on the second. Then $Y$ commutes with the first inverse times each later matrix and is block diagonal. In the third matrix take upper blocks $J_2$ along a connected chain, and in the fourth take $J_2 E_{12},J_2 E_{21}$ on two different upper positions. Fill lower blocks by negative transpose. The chain makes all blocks of $Y$ equal and the last matrix makes this common block commute with both matrix units. Extra slices can be zero for these witnesses.

For a good source reject a target failing the invariant tests. Given a normalized projectivity $P$ from the target points to the source points, require its entries to be in the base field. Write $M=M_{\rm source}(Px)$ and $N=M_{\rm target}(x)$. Solve $AM=NY$. An invertible pair, if present, identifies this space with the scalar endomorphisms. Require a one-dimensional space with invertible normalized generator $(A_0,Y_0)$.

For rectangles put $B_0=Y_0^{-\mathsf T}$. All candidate changes have $A=\alpha A_0$, $B=\beta B_0$ and $C^{\mathsf T}=(\alpha\beta)^{-1}P$. The special equations are
$$
\alpha^a=(\det A_0)^{-1},\qquad
\beta^b=(\det B_0)^{-1},\qquad
(\alpha\beta)^m=\det P .
$$
For congruence check $A_0 M A_0^{\mathsf T}=\mu N$ for a nonzero scalar, and for quadratics check the **full** identity $Q_{\rm source}(Px)(A_0^{\mathsf T}v)=\mu Q_{\rm target}(x)(v)$. These are necessary by strict scalarity applied to any equivalence. Then $A=\lambda A_0$ and $C^{\mathsf T}=\mu^{-1}\lambda^{-2}P$ require
$$
\lambda^n=(\det A_0)^{-1},\qquad
\lambda^{2m}=\mu^{-m}\det P .
$$
Conversely every scalar solution works.

Integer Smith reduction of the exponent matrix uses unimodular row and column changes, hence invertible monomial operations on equations and unknowns. The reduced tests are unit equalities and independent equations $z^e=v$ with positive exponents of polynomial size by the fixed matrix dimensions and the minors bound. The operations can use the Euclidean algorithm in these fixed sizes. Each power test requires $v^{(q-1)/\gcd(e,q-1)}=1$ and has $\gcd(e,q-1)$ solutions on success. Thus every accepting projectivity contributes the same known multiplicity.

## 6. Bit complexity and duality

For fixed defects all the equations have polynomial size. The minors and Pfaffians can be interpolated in the fixed number of parameters over an extension with more than their degree many elements, taking the least sufficient degree. If needed the extension can be obtained by exhaustive polynomial trials since its size is then polynomial in $n$. In each ordinary affine chart test bad incidence by ideal membership of one. In the good case take disjoint charts with first nonzero coordinate normalized to one and earlier coordinates zero. Fixed-variable Gröbner and ideal membership degree bounds give polynomial field cost for the finite reduced algebras and their multiplication tables. The numbers of variables in these calculations are bounded in terms of $m$ only.

Tensor $2m-1$ copies of each finite point algebra together. Geometrically this represents all tuple pairs; its rank is polynomial for fixed $m$. Restrict to admissible tuples and the comparison tests above. Every zero test splits a finite étale algebra into the kernel and image of multiplication by the tested element. These are ideals with separate identities, and inversion on the latter is linear algebra. The total rank across branches never increases. Use deterministic pivots, normalize $P$ by its first nonzero entry, and impose $z^q=z$ for its entries. The normalized generator then has rational entries on every surviving geometric point.

Multiply the surviving rank by the scalar multiplicity and divide by the rank of the admissible target tuple algebra. Indeed each accepting projectivity pairs each geometric admissible target tuple with exactly its source image. This gives the exact rational count without finding the individual geometric points. For polynomially bounded characteristic extract rational entries by testing each prime-field trace coordinate against the possible prime-field values, keeping a nonzero branch. Use the same method in the reduced algebra of $\gcd(Z^e-v,Z^q-Z)$ for each required scalar root, using modular powering for the gcd. Undo the monomial changes. This proves the claimed witness bound.

Finally, in slice space $W$ of dimension $s_0$ a volume identifies full-rank lists of length $m$ modulo special-linear slice changes with complementary lists of length $s_0-m$ in $W^\vee$ modulo their special-linear changes, by exterior contraction. The matrix groups preserve volume: on rectangles the determinant is $(\det A)^b(\det B)^a$, and on symmetric and alternating matrices the powers are $n+1$ and $n-1$ respectively, by diagonal and elementary generators. For quadratics use duality with symmetric bilinear matrices via evaluation on $vv^{\mathsf T}$. Alternating forms have the dual exterior representation. With dual actions a first transformation determines the slice change uniquely on either side. The correspondence thus preserves exact counts and recovers witnesses by linear algebra. Both uniform full-rank lists induce uniform nonzero decomposable exterior vectors by equal fiber sizes. The complementary rank failure probability is at most $\sum_{i=0}^{s_0-m-1}q^{i-s_0}$, absorbed by the stated bound.

This proof develops *A quartic exceptional-set bound for four quadratics in characteristic two* and *Four symmetric slices in arbitrary characteristic*. For degree and elimination bounds see J. Heintz, *Definability and fast quantifier elimination in algebraically closed fields*, T. W. Dubé, *The structure of polynomial ideals and Gröbner bases*, and G. Hermann, *Die Frage der endlich vielen Schritte in der Theorie der Polynomideale*. The comparison uses the distinction between a projected solution and its lift count in *Signed transport, minimal cut groups and restricted observations*.
