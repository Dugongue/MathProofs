# Sparse Polynomial Calculus for matrices with linearly many nonzero entries

[Galesi, Grochow, Pitassi and She, Open Question 7.3](https://arxiv.org/pdf/2305.19320#page=32) asks about matrix conjugacy and congruence in ordinary Polynomial Calculus (PC). We use their literal systems

$$
XA-BX=0 \quad\text{or}\quad XAX^T-B=0,
\qquad XY=YX=I.
$$

Here $A,B$ have side $n$ and the entries of $X,Y$ are independent variables. Size counts nonzero monomial occurrences on all used lines, including input lines, with binary scalar linear combination and multiplication by one variable. There are no field equations. A negative instance means a pair inequivalent over the algebraic closure.

**Theorem.** In characteristic zero, for either problem, if the two displayed matrices together have $s$ nonzero entries, every negative instance has a degree-at-most-three refutation of size

$$
O\big(n^3(n+s)\log(2n)\big).
$$

For either problem the worst-case size with $s\le 2n$ is between $\Omega(n^4)$ and $O(n^4\log(2n))$. The lower bounds allow proofs of arbitrary degree. In particular the worst-case exponent for linear input support is **four** for both problems. No row or column support bound is required. This also gives the worst-case exponent for conjugacy in displayed Jordan coordinates, even allowing arbitrary block lengths.

The conjugacy lower bound holds over **every field**, already for square-zero matrices with ranks differing by one, with the same characteristic and minimal polynomials on both sides. It gives a quartic lower bound also for the worst case over unrestricted inputs. We give a general version for fixed families of representations of a quiver, allowing arbitrary fixed dimensions within a summand. The method is to put a whole basis of each intertwiner space on different pairs of repeated copies. This avoids requiring a single intertwiner simultaneously to control several matrix-valued constraints.

These results leave a gap between quartic and quintic worst-case exponents for unrestricted input support in characteristic zero. They do not determine the sparse size for general modular multiplicity gaps.

## 1. A bilinear certificate for diagrams

A quiver is a finite directed graph allowing loops and multiple arrows. A representation $A$ assigns a vector space at each vertex and a linear map $A_e$ to each arrow $e:u\to v$. For representations $A,B$ of the same dimensions at each vertex, the forward equations are $H_e=X_v A_e-B_e X_u=0$, and the reverse equations are $G_e=Y_v B_e-A_e Y_u=0$. The inverse laws are $X_v Y_v=Y_v X_v=I$ at every vertex. Call the spaces cut out by the respective homogeneous linear equations the forward and reverse Hom spaces. Their elements are morphisms. In this section the forward and reverse variables are independent.

Suppose the diagrams are not isomorphic over the algebraic closure, in characteristic zero. We show that **one is a scalar linear combination** of the inverse equations and the products of an entry of $H$ by one reverse variable or an entry of $G$ by one forward variable.

Work first over the algebraic closure. Split each diagram into a direct sum of indecomposables by successive direct decompositions. Some indecomposable type $D$ occurs with different multiplicities $a,b$, since otherwise the two diagrams would be isomorphic. On an indecomposable the nonunits of its endomorphism algebra form an ideal with scalar quotient. Indeed the kernels and images of a sufficiently large power split the diagram, so each endomorphism is invertible or nilpotent. Products with a nonunit are nonunits by finite dimensionality. If two nonunits summed to a unit, left multiplication by its inverse would express one as a sum of two nonunits, impossible since one minus a nilpotent is a unit. Subtracting an eigenvalue of an endomorphism on the total vector space gives a nonunit, proving the scalar quotient assertion.

For any morphism between the two diagrams or their endomorphisms, retain its block on the copies of $D$ and reduce each entry to that scalar quotient using fixed identifications. This respects composition. A composite through an indecomposable of another type cannot be a unit on $D$, since then $D$ would split off in the other type. It therefore contributes zero to the scalar quotient. Write $\phi_A,\phi_B$ for the traces of the retained endomorphism matrices. For forward and reverse morphisms one has

$$
\phi_A(YX)=\phi_B(XY),\qquad
\phi_A(I)-\phi_B(I)=a-b\ne0.
$$

The first equality uses rectangular trace cyclicity. Extend the two linear functionals to all tuples of square matrices. The bilinear difference vanishes on the product of the two Hom spaces. It is therefore a linear combination of the indicated products with $H,G$. Indeed in bases adapted to the two Hom spaces the coefficients on their product are zero, and each remaining term uses a linear functional annihilating one of the spaces. The corresponding equation entries span that annihilator. Subtract the same trace combination of the inverse equations to obtain a nonzero constant. Normalize and descend to the original field by linear algebra, since consistency of this fixed linear span problem is unchanged by scalar extension.

This proof also applies in arbitrary characteristic if $a-b$ is nonzero in the field. When $D$ occurs on just one side, a single diagonal entry in place of the trace on that side works regardless of its multiplicity.

## 2. Sparse accounting in the original variables

Fix a quiver with each vertex dimension at most $n$, and let $s$ count nonzeros in all its input arrow matrices on both sides. Put $L=n+s$. In each of $H,G$ the sum of the supports of all entries is $O(ns)$, because each constant matrix entry contributes at most $n$ monomials. The inverse inputs have total support $O(n^3)$. For a list of polynomials with total support $t$, adding their scalar multiples by balanced binary combinations costs $O(t\log(2k))$ occurrences for $k$ summands. At any level the sum of supports cannot exceed that of the leaves.

When only $H$ and the inverse inputs are given, derive $-G_e$ from

$$
Y_v H_e Y_u+(I-Y_vX_v)A_e Y_u+Y_v B_e(X_uY_u-I).
$$

In the first term each entry of $H_e$ is used in at most $n^2$ double-variable multiples. In the second, for each nonzero entry of $A_e$ there are at most $n^2$ single-variable multiples of inverse entries of size at most $n+1$. The third has the same estimate using $B_e$. Thus all expanded terms and the intermediate multiplications together cost $O(n^3 L)$ before balanced summation. The sum per entry uses polynomially many terms, so this derivation costs $O(n^3 L\log(2n))$. The final lines are the sparse linear entries of $G$.

Each entry of $H$ or $G$ in §1 is now multiplied by at most $O(n^2)$ different variables. The total cost, including the final balanced sum, is again $O(n^3 L\log(2n))$. The degree never exceeds three. This proves the upper bound for conjugacy by taking one loop. It proves the same upper bound for any fixed quiver under the hypotheses of §1.

### Congruence

Use the two parallel arrows $(A,A^T)$ and $(B,B^T)$. Over an algebraically closed field of characteristic zero, isomorphism of these diagrams implies congruence. To see this, suppose

$$
B=P A Q^T,\qquad B^T=P A^T Q^T
$$

for invertible $P,Q$. Transposing the second equality and setting $D=P^{-1}Q$ gives $A D^T=D A$. There is a polynomial square root $R=f(D)$ with $R^2=D$. For each nonzero eigenvalue choose a square root and use the truncated series for $\sqrt{\lambda+t}$ through the required Jordan order, combining the polynomials by the Chinese remainder theorem. Then $RA=AR^T$ and

$$
(PR) A(PR)^T=P D A P^T=B.
$$

Thus a negative congruence instance satisfies the diagram hypothesis.

In §1 use $X$ at the target of the two arrows and $Y^T$ at their source. Use $Y$ and $X^T$ for their inverses. This identification takes each variable to just a variable, so sparse size does not increase in the bilinear certificate. Let $K=XAX^T-B$. For the needed forward entries use

$$
XA-BY^T=K Y^T-XA(YX-I)^T
$$

and the identical formula with $K^T,A^T,B^T$. The reverse entries are negatives of transposes of these forward entries, interchanging the two arrows. The total support of $K$ is at most $n^2(s+1)$. Each of its entries is multiplied by at most $n$ variables. For each nonzero of $A$ the second product uses at most $n^2$ single-variable multiples of inverse entries. Thus the preparation has size $O(n^3 L\log(2n))$, just as above. This completes the two upper bounds.

## 3. A local obstruction to refutations

We give a support argument that does not assume anything about proof degree. Decompose each diagram into displayed summand copies, in fixed bases. Call the individual copies **sites** on the source and target sides respectively. Every variable has one source and one target site as endpoints, in either direction, even if the copy has dimension greater than one or is present at several quiver vertices. A monomial touches the sites of its factors. For congruence in this section the input forms are block diagonal and their blocks are the sites.

Group the sites on each side into classes of identical copies, each class with at least two members. Suppose an assignment, possibly in a field extension, gives the same forward and reverse block values on all pairs of sites in each ordered pair of classes, and satisfies the following requirements.

* For the diagram problem every forward block is a morphism between the corresponding copies.
* For the congruence problem all diagonal site blocks of the Gram equation hold.
* In both problems the diagonal site blocks of the two inverse laws hold.

There is **no requirement** on the off-diagonal site blocks of the inverse laws, or of the Gram equation in the congruence case.

**Lemma.** Under these hypotheses some monomial of every refutation touches at least four sites.

Suppose all monomials touch at most three. Grade each variable by parity one at both endpoints, adding modulo two on products. This is a formal decomposition by monomial support, including in characteristic two. A parity component has either no odd site, one odd site on each side, or two odd sites on just one side. In the first two cases impose the linear condition that the component evaluates to zero at the given assignment. For two odd target sites, each monomial uses exactly one source site. Sort the terms by that source site and evaluate each part. Require the resulting vector to be constant within each source class. Use the reverse condition for two odd source sites.

The forward morphism axioms have the parity of a single edge and evaluate to zero. Diagonal site equations have parity zero and also evaluate to zero. Each off-diagonal site equation has two odd sites on one side, with terms summed over intermediate sites of the other side. Their values are constant within classes, by the chosen assignment and identical displayed coefficients. Thus all inputs satisfy the conditions. Linear combinations preserve them.

In a multiplication by a variable the old components go to distinct new components and no two monomials can coalesce. Between components requiring zero evaluation the condition is preserved immediately. When a zero-evaluation component acquires two odd target sites, the multiplying variable must use the old odd source site. Every monomial of the product has only that one source site, so the evaluation vector is supported there and its single possible value is zero. Conversely, from a component with two odd targets a legal multiplication within the three-site bound must touch one of those targets and use a source site common to every monomial. The old evaluation vector is supported on that one site. Constancy on classes of size at least two forces it to be zero. The product then has zero total evaluation. The source and target arguments are interchangeable. This proves the invariant, contradicted by the constant one.

## 4. Class assignments for arbitrary fixed summands

Let $T_1,\ldots,T_t$ be any fixed list of nonzero based representations of a fixed quiver, over a field $K$. Each may have arbitrary fixed dimensions. Write $A,B$ as displayed direct sums of copies of the $T_i$ with counts $\alpha_i,\beta_i$ respectively. Assume the two dimension vectors agree and $g_i=\beta_i-\alpha_i$ are fixed integers. Let $n$ be the maximum vertex dimension and assume all counts are at least $c n$ for some $c>0$. At a vertex $v$ consider every tuple of matrices $C_{i,v}$ on the spaces of the types there with

$$
 C_{j,v} M_v=M_v C_{i,v}
\quad\text{for every }M\in\operatorname{Hom}(T_i,T_j).
$$

The condition for our lower bound is

$$
\sum_i g_i\operatorname{tr}C_{i,v}=0
\quad\text{for every such tuple at every }v.
\tag{1}
$$

**Diagram theorem.** Under (1), every refutation from forward morphism equations and both inverse laws has size $\Omega(n^4)$. In characteristic zero this gives the sharp exponent four whenever the diagrams are geometrically inequivalent, by §2. In all characteristics the condition holds exactly when there is no degree-two refutation.

For the last assertion, linear combinations of forward equations and inverse laws and products of a forward equation by one variable suffice to describe the degree-two span up to the first new consequence of degree at most one. Any such new line must come from a quadratic cancellation. By bidegrees in $X,Y$ the part linear in $X$ already lies in the forward span, and no linear $Y$ term can occur. So a new consequence requires a nonzero constant. A combination of the inverse laws has quadratic part

$$
\sum_v\operatorname{tr}(P_v X_v Y_v)-\operatorname{tr}(Q_v Y_v X_v).
$$

This part is removable by forward-equation multiples exactly when $P_v X_v=X_v Q_v$ at each vertex for all forward morphisms $X$. Necessity follows by evaluation and independence of $Y$, and sufficiency by expanding the annihilator of the forward space. Testing morphisms supported on a single source and target copy of the same type and equal to identity there forces $P_v,Q_v$ to be block diagonal with identical matrices on all copies of a type. Testing the other morphisms gives precisely the conditions on $C_{i,v}$. The constant contribution is, up to sign, the sum in (1) over vertices. Since the vertex choices are independent, this proves the assertion.

### A bounded residual pair

For each type choose large but constant residual counts $\alpha'_i,\beta'_i$ with the same gaps $g_i$. Divide each of the two sets of copies into sufficiently many classes, all of sizes at least two and nonzero in $K$. This is possible with any prescribed lower bounds on the numbers of classes. In positive characteristic $p$ the coprime sizes $p+1,2p+1$ suffice to express all sufficiently large totals, and in characteristic zero use two and three.

Use indices $a,b$ for individual source and target classes, with sizes $c_a,r_b$. We now fix a morphism $M_{ba}$ per pair of classes.

1. For each type mark one source and one target class. Put identity maps from the marked source to every target class of that type, and from every source class of that type to the marked target.
2. For each ordered pair of types place a basis of its Hom space on separate pairs of unmarked classes, one basis element per pair. This is possible by the choice of class numbers. Put zero on unused pairs.

This placement works simultaneously at all vertices. Fix one vertex $v$ and suppress it in the following formulas. Seek arbitrary reverse blocks $N_{ab}$ making the diagonal site inverses hold. With $Z_{ab}=r_b c_a N_{ab}$ we need exactly

$$
\sum_a M_{ba} Z_{ab}=r_b I_b,\qquad
\sum_b Z_{ab} M_{ba}=c_a I_a .
\tag{2}
$$

Here the identity sizes are the dimensions at $v$ of the corresponding types. Zero-dimensional components cause no equations. By the nondegenerate matrix trace pairing, with a minus sign on the second system, the annihilator of the left-hand map consists of matrices

$$
P_b M_{ba}=M_{ba} Q_a\qquad\text{for all }b,a .
$$

The identity placements force these matrices to equal a common $C_{i,v}$ on all classes of each type, on both sides. The basis placements force precisely the Hom conditions in (1). Thus each annihilating functional evaluates on the right side to $\sum_i g_i\operatorname{tr}C_{i,v}=0$, using the preserved gaps. Linear algebra gives a solution to (2). Dividing by the nonzero class sizes gives $N$ as desired. Different vertices need no compatibility for the reverse matrices because the inputs include only forward morphism equations.

This gives the assignment of §3 on a fixed residual pair. In particular the argument handles a multi-dimensional Hom space without choosing one matrix to stand for that entire space.

## 5. From four sites to quartic sparse size

For each type retain uniform subsets of the prescribed residual sizes independently on the two sides. Match the complements uniformly by a bijection within the type, possible since the gaps are unchanged. On matched pairs set both variable blocks to the identity, at each quiver vertex. Retain every variable between two live sites and set all other entries to zero. Each original axiom becomes zero or a literal residual axiom, since morphism equations separate by copy pair and the pinned copies are matched identically. The same statement holds for congruence of matching displayed block types. Each proof line specializes linearly and each multiplication becomes multiplication by a variable, identity or zero. Hence some original monomial occurrence must survive touching at least four live sites for every choice of the restriction.

For a fixed monomial collapse all factors on a given pair of sites to one edge of a bipartite support graph, regardless of direction, coordinates or powers. A pinned edge is isolated among surviving edges. Therefore any connected component with at least two edges must be wholly live for survival.

* If a component contains four sites, any four prescribed sites in it must be live, with probability $O(n^{-4})$ by sampling boundedly many from each type of size at least $cn$.
* If all components have size at most three and there are at most three components, sum the same estimate over four-element subsets of at most nine sites.
* Otherwise choose one edge in each of four distinct components. For each to survive it must be live or pinned. Specify which are live. Each chosen live source site costs a factor $O(1/n)$ jointly by sampling without replacement. Conditional on the live sets, each required pin likewise costs $O(1/n)$ jointly by uniform bijections, or the required pinning is impossible. Sum over the sixteen choices.

This bound is uniform even for monomials of arbitrarily high degree. The union bound over all occurrences proves the diagram theorem.

## 6. Consequences for one matrix

For conjugacy consider a fixed list of Jordan types $J_\ell(\lambda)$ occurring on both sides with at least $cn$ copies each. The gaps are fixed. Assume the algebraic multiplicity of each eigenvalue is unchanged as a field element. This is precisely condition (1). To check sufficiency, commutation with the endomorphisms of a single type forces $C_i$ to commute with the shift on its Jordan chain, hence to be triangular with a single repeated diagonal scalar. Indeed a commuting operator is determined by its value on a cyclic vector and is a polynomial in the shift. For two chains of the same eigenvalue, the morphism sending a cyclic vector of the first to the last nonzero shift of a cyclic vector of the second and killing all its positive shifts equates the two diagonal scalars. Thus (1) follows by summing the lengths times the count gaps at each eigenvalue. Necessity follows by taking the scalar one on just the chains of that eigenvalue, since there are no nonzero morphisms across distinct eigenvalues.

Take specifically $h=\lfloor n/3\rfloor$. Use $h$ copies of $J_2(0)$ and $n-2h$ copies of $J_1(0)$ in $A$, and $h+1$ copies of $J_2(0)$ and $n-2h-2$ copies of $J_1(0)$ in $B$. For large $n$ the hypotheses all hold. Condition (1) follows from equality of the total dimensions. The rank difference is one and the gap of the size-two type is a unit in every field. Sections 1 and 2 therefore give degree three and size $O(n^4\log(2n))$ over every field, while §§3–5 give size $\Omega(n^4)$ without any degree restriction. Degree two is excluded by (1).

## 7. Congruence example

For completeness we supply the lower bound for congruence directly. Over characteristic zero use

$$
A=I_h\oplus 0_{n-h},\qquad B=I_{h+1}\oplus 0_{n-h-1},
\qquad h=\lfloor n/2\rfloor .
$$

The individual sites are single coordinates of type active or inactive. Retain three active and four inactive sites on the source, and four active and three inactive sites on the target. Each type on each side forms one class. In row order active then inactive on the target and column order active then inactive on the source choose the class-constant forward array

$$
M=\begin{pmatrix}1/\sqrt3&1\\0&1\end{pmatrix}
$$

over the algebraic closure. The diagonal entries of the Gram product are then one on active target sites and zero on inactive ones. With class sizes $c=(3,4)$ and $r=(4,3)$ prescribe

$$
\big(r_b c_a M_{ba} N_{ab}\big)_{b,a}
=\begin{pmatrix}3&1\\0&3\end{pmatrix}.
$$

Set the reverse value to zero opposite the zero forward entry and divide on each other pair. The row sums are $r_b$ and column sums $c_a$, giving exactly the diagonal inverse conditions. Thus §3 applies, and §5 gives the unrestricted quartic lower bound. These two projections have different ranks, so the upper bound of §2 applies. This completes the stated worst-case exponent for both encodings.
