# Integral matrix pencils and one commutative ideal per substitution

## 1. The decision problem

Consider integral pencils $P(x)=x_0P_0+x_1P_1$ as maps between free abelian groups. An isomorphism is a triple of unimodular matrices satisfying
$$
             B P(x)=P'(g x) A .
$$
We allow arbitrary rectangular sizes, repeated elementary divisors and singular summands. Write $E$ for the ring of integral endomorphism pairs $(A,B)$ of the source with fixed variables, **modulo the intersection with the radical of its rational algebra**. Write $C=Z(E)$ for the center. Thus $C$ is an order in a product of number fields.

We use the following condition on $E$.

* $E$ is a projective $C$-module and the multiplication map
$$
 E\otimes_C E^{\rm op}\longrightarrow\operatorname{End}_C(E),
 \qquad a\otimes b\longmapsto (x\mapsto axb)
$$
is an isomorphism.

This is the Azumaya condition. It has a deterministic polynomial-time test here. It includes $E=C$, arbitrary full matrix rings over commutative orders, and products of such rings. No decompositions or local data have to be supplied.

**Theorem 1.** Under this condition, for each fixed $g$ the pencil comparison reduces in deterministic polynomial bit time to at most **one principality decision for an invertible ideal of $C$**. No integer factorization, local generators, unit group, or generator of a principal ideal is requested. If the geometric rank-drop set of the source pencil has at least three points, the moving-variable comparison uses polynomially many nonadaptive decisions in that same order, accepting if any candidate succeeds. The rank-drop set consists of the directions in the projective line where the rank falls below its generic value.

The moving-variable conclusion also applies to two distinct rational rank drops or an imaginary quadratic conjugate pair. In particular, under any of the indicated rank-drop hypotheses the reduction applies whenever **no rational Kronecker indecomposable occurs twice**. This permits arbitrarily many blocks at the same irreducible polynomial, provided their lengths are distinct. The exponents and the field degrees are unrestricted. It also permits both kinds of singular blocks of arbitrary lengths, subject only to the same multiplicity rule. The Azumaya version additionally handles repeated copies, for example any direct sum of identical copies of such a pencil, with no bound on their number.

**Corollary.** The moving-variable problem on this class with at least three rank drops is polynomial-time truth-table equivalent to ideal principality in orders of commutative étale rational algebras. Equivalence already holds on the subclass with no repeated indecomposables. This extends the upper reduction for [squarefree determinants](../TensorProofComplexityRestrictionAndIsomorphism/Cubes.md) to both nonreduced and singular cases. Even if all determinant forms are required to vanish identically, the equivalence still holds.

The background on integral lattice comparison and reduction modulo the radical is developed in [Bley, Hofmann and Johnston](https://arxiv.org/abs/2202.03526). Our aim is decision using only commutative principality. We give details on obtaining the determinant ideal in polynomial time. Simply listing all maximal minors of a variable-size generating family could take exponential time.

## 2. A comparison ring and its four corners

We first keep the variables fixed by incorporating the proposed substitution into the target $Y$. Write $X$ for the source. Form the endomorphism ring $\Lambda$ of $X\oplus Y$ with fixed variables. The four homomorphism lattices are kernels of integer linear systems, composition is matrix multiplication, and all integral bases and structure constants are obtained by standard integer linear algebra. Put
$$
 \Gamma=\Lambda/(\Lambda\cap\operatorname{rad}(\mathbb Q\Lambda))
       =\begin{pmatrix}E&Q\\ P&F\end{pmatrix}
$$
in the two idempotents. Here $P$ denotes the reduced lattice of maps from $X$ to $Y$, and $Q$ the reverse one. We use this notation for the rest of the comparison argument. The radical of a corner over $\mathbb Q$ is the corner of the radical, since the latter ideal is nilpotent and the quotient a corner of a semisimple algebra. Thus $E$ is the same ring defined in §1.

The comparison is positive precisely when some $p\in P$ and $q\in Q$ satisfy
$$
                 qp=1_E,\qquad pq=1_F .                       \tag{1}
$$
Indeed lift to integral homomorphisms. Both composites are identities plus nilpotents, so they have integral inverses by finite geometric series. The lifted map then has both a left and a right inverse, hence is an isomorphism. The converse is immediate.

All radical calculations above are deterministic polynomial time. In characteristic zero the radical is the nullspace of the form $\operatorname{Tr}(L_{ab})$ on the rational algebra, where $L$ denotes left multiplication. The radical lies in that nullspace by nilpotence. Over an algebraic closure use a composition series of the regular module. Every simple type occurs and the trace pairing on the semisimple quotient becomes the direct sum of the ordinary matrix trace pairings with positive integral multiplicities. These are nondegenerate in characteristic zero. The rational radical commutes with this extension because the quotient is separable. The integral quotient is represented by the image lattice under a rational projection with this kernel, with no saturation of the image.

For pencils the rational semisimple quotient is a product of split matrix algebras over number fields. In the Kronecker decomposition each singular type has residue endomorphism field $\mathbb Q$, and each regular type indexed by an irreducible factor $f$ and length $j$ has field $\mathbb Q[T]/f$. Indeed the singular endomorphisms are scalar by comparing the two shifts, and the regular block is cyclic over the polynomial ring with annihilator $f^j$ after moving infinity. The different copies of a type give a full matrix algebra over that field. Compositions through a distinct indecomposable give nonunits on returning to the original indecomposable, since a unit would split off a copy. This gives the quotient homomorphism and a nilpotent kernel by the path argument in [the pencil certificate paper, §4](../TensorDegenerationDistanceAndIsomorphism/Pencils.md). Consequently the multiplicity-one condition implies $E=C$. No effective Kronecker change of basis is required by the algorithm below.

### Obtaining a rational reference map

Use a subscript $\mathbb Q$ for rational span. In $\Gamma_{\mathbb Q}$ the two idempotents in each matrix factor cut out complementary rectangular sizes $n_i,m_i$ over a field $K_i$. Thus $P_{\mathbb Q}$ is the product of all $m_i$ by $n_i$ matrix spaces, with one summand per factor, and the other corners are the corresponding opposite and square spaces. A missing type has one size zero.

There is a deterministic polynomial-time way to find a rational solution of (1) or reject, without displaying these factors. Seek $p$ maximizing the rank of
$$
 E_{\mathbb Q}\longrightarrow P_{\mathbb Q},\qquad a\longmapsto pa.
$$
The rank is $\sum_i [K_i : \mathbb Q]\, n_i\operatorname{rank}_{K_i}p_i$. Start at zero. If any component has less than maximal rectangular rank, in suitable field bases some member $v$ of the given integral basis of $P$ has nonzero entry in the complementary row and column block of that component. This holds since the rational span supplies every matrix. A minor one size larger than the current rank of $p_i$ is then a nonzero polynomial in $t$ for $p_i+t v_i$, by its linear coefficient. In every other positive-rank component retain a currently nonzero minor. The product is nonzero over a common algebraic closure, of degree at most $1+\dim_{\mathbb Q}\Gamma_{\mathbb Q}$. Thus one of the integers from zero through that bound increases the displayed rational rank. Try every basis member and every such integer until no increase is possible. The number of improvements is polynomial, and only polynomially many small multiples of basis members have been added.

If the two objects are rationally isomorphic then all $n_i=m_i$ and the resulting $p_0$ has a two-sided inverse $q_0$. Test the two identities by rational linear equations and reject upon failure. In the successful case $p_0\in P$, although $q_0$ need only be rational. Replace $P$ by $I=q_0P\subset E_{\mathbb Q}$, $Q$ by $J=Qp_0$, and $F$ by $F'=q_0 Fp_0$. Products mean additive spans. Test
$$
                      JI=E,\qquad IJ=F'.                     \tag{2}
$$
Both are necessary by (1). The inclusions in these orders always hold. The lattices $I,J$ have full rank in $E_{\mathbb Q}$, $1\in I$, and $I$ is a right $E$-module. When (2) holds, (1) is equivalent to $I=hE$ for some $h\in E_{\mathbb Q}^\times$. Indeed an inverse pair implies that equality by multiplication.

Conversely suppose $I=hE$. Then $F'=hEJ=hJ$, as $EJ=J$. Since $1\in F'$ we obtain $h^{-1}\in J$ directly. This proves the equivalence. If all spaces are zero the comparison is immediate and one can dispense with rings.

## 3. What the Azumaya condition supplies

The center $C$ is found by commutator equations. To check projectivity of $E$ over $C$, choose a generating list $e_j$, for example an integral basis, and solve for $C$-linear maps $\lambda_j:E\to C$ satisfying $\sum e_j\lambda_j(x)=x$ on the basis. These are integer linear equations, equivalent to a splitting of the free presentation. Once projectivity holds it suffices to test surjectivity of the multiplication map in §1 by lattice equality. Rationally the map is an isomorphism on each matrix factor. The tensor product is projective over $C$ and hence torsion-free over $\mathbb Z$, ruling out any extra kernel.

For each maximal ideal $\mathfrak m$ of $C$ let $D$ denote the completion of $C_{\mathfrak m}$. Then
$$
                        E_D\simeq M_n(D)                     \tag{3}
$$
for an integer $n$ possibly depending on $\mathfrak m$. To see this, reduction modulo the maximal ideal gives a finite-dimensional algebra over a finite field with all endomorphisms spanned by left and right multiplications. It is simple, since any two-sided ideal is thereby invariant under all linear maps. Its center consists of scalars by the same argument. Wedderburn's theorem over finite fields gives a full matrix algebra. Lift the first diagonal idempotent to $e$ in $E_D$ by completeness, for example by iteration of $x\mapsto 3x^2-2x^3$ which squares the idempotence error up to a polynomial factor. The $D$-module $E_D e$ is a free summand of rank $n$. Left multiplication on it gives (3), since the map between free modules of rank $n^2$ is an isomorphism after reduction.

Assume now (2). Write $1=\sum x_i y_i$ with $x_i\in I,y_i\in J$. Then $x\mapsto(y_i x)_i$ splits the right $E$-module presentation of $I$ by the $x_i$. Hence $I$ is projective over $E$ and over $C$. In (3) the module $I_D e_{11}$ is free over $D$ of rank $n$, by its generic rank. Indeed $I$ and $E$ agree after inverting a nonzero integer, and the completion still has characteristic zero and is torsion-free over the underlying $p$-adic integers. By the matrix units the right module $I_D$ is therefore free of rank one over $E_D$. This argument uses no isomorphism between the reduced objects beyond the rational comparison and (2).

For $a\in E_{\mathbb Q}=\prod_i M_{n_i}(K_i)$ let $\nu(a)\in C_{\mathbb Q}$ denote the tuple of determinants. Define
$$
                   \mathfrak d(I)=\sum_{x\in I} C\,\nu(x).
$$
Over each $D$, writing $I_D=h_D E_D$ gives $\mathfrak d(I)_D=\nu(h_D)D$. The determinant is compatible with (3) by scalar extension to the generic fibers. For the equality of the ideals, the inclusion follows immediately, and a lift in $I$ of a local generator modulo $\mathfrak m$ already gives a generator over $D$ by Nakayama. Consequently $\mathfrak d(I)$ is an invertible fractional ideal of $C$. In particular $\nu(E)\subseteq C$.

**Lemma.** Under (2) and (3), $I$ is principal over $E$ if and only if $\mathfrak d(I)$ is principal over $C$.

**Proof.** The forward direction follows by taking determinants locally. If $\mathfrak d(I)=\delta C$, choose $h_*\in E_{\mathbb Q}^\times$ with determinant tuple $\delta$, by using diagonal matrices in the rational factors. At each completion adjust $h_D$ on the right by a unit of $M_n(D)$ so its determinant becomes $\delta$. This is possible since the ratio is a unit of $D$. At each rational prime $p$ group these choices together using the decomposition $C\otimes\mathbb Z_p=\prod_{\mathfrak m\mid p}D$. Thus $h_D h_*^{-1}$ specifies local special-linear elements over the field completions.

Choose a finite set of rational primes containing all denominators of $h_*$ and its inverse in the rational matrix models and all primes at which $I$ or $E$ differs from the product of the standard maximal matrix orders in those models. At this finite set approximate the specified special-linear elements arbitrarily closely by one tuple of global special-linear matrices integral elsewhere. For completeness, write each local element as a product of elementary transvections by field elimination. Concatenate the lists with identity factors elsewhere. In each field approximate their parameters simultaneously by elements integral outside the chosen set, clearing denominators with powers of the selected rational primes and applying CRT in the ring of integers. Size one requires no approximation. Multiplying this tuple on the right by $h_*$ gives a global $h$ generating $I$ at every prime, since generation is an open condition and holds automatically outside the selected set. Equality of lattices follows from equality at all primes. This proof needs no construction of the global generator. $\square$

## 4. Detecting a generator over a finite quotient without factoring

We now compute $\mathfrak d(I)$ using just two determinant tuples. As $E\subseteq I$ take the integer $M=[I:E]$. If $M=1$, return the unit ideal. Otherwise work over $S=C/MC$. It is a finite commutative ring with $\log |S|$ polynomial in input length. We will produce an $x\in I$ whose image generates $I/\mathfrak m I$ over $E/\mathfrak m E$ for every maximal ideal containing $M$. This suffices because outside $M$ we already have the generator 1. Thus
$$
                      \mathfrak d(I)= C+C\,\nu(x).            \tag{4}
$$

Here is a deterministic method, including the details needed at small residue fields. At each maximal ideal of $S$ the two modules in question reduce to the regular right module for a full matrix algebra over the residue field. No splitting over the residue field will actually be computed.

### Simultaneous linear algebra

One may perform Gaussian elimination simultaneously over the residue fields of $S$, branching only by decomposing $S$ into direct factors. For a prospective pivot $a$ split the ring into a factor on which $a$ is a unit and a factor on which it is nilpotent. Indeed the images $a^k S$ stabilize by $k=\lceil\log_2|S|\rceil+1$. At stabilization the kernel and image of multiplication by $a^k$ sum directly to $S$ by the Fitting decomposition, giving the required ideals and their identities by splitting 1. Both kernel and image and all required inverses on the unit component are found by integer linear algebra on the finite additive group. Carry all subsequent representatives in the original ring multiplied by the appropriate idempotent.

On the nilpotent component regard the pivot as zero in every residue field, retaining any convenient representative for arithmetic. On the unit component eliminate. The resulting echelon decisions are valid over every residue field on a branch. This gives ranks and simultaneous lifts of solutions of consistent linear systems over those fields. The output is required to solve the systems only after reduction to fields. No lifting through nilpotents is needed. All nontrivial splitting steps together create at most $\log_2 |S|$ nonzero final factors. Throughout, entries have representatives in the fixed finite additive presentation.

Both $I$ and $E$ have polynomial-size free presentations over $C$. For example take their integral bases for generators and the kernel of the resulting $C$-linear surjection, computed as an integral lattice, for relations. Its integral basis suffices also as a $C$-generating set. Reduction to any residue field preserves the presentation by right exactness. Simultaneous elimination on the relations chooses bases and gives structure constants of the algebra and its module over all residue fields on each branch.

### Rank augmentation in every characteristic

On one branch start with the zero homomorphism $f:E\to I$ of reduced right modules, meaning throughout this paragraph the objects in each residue field. We maintain these maps by their values on 1, elements of the reduced $I$. Solve for a right module map $b:I\to E$ with
$$
                           f b f=f.
$$
This is a linear system for $b$, since $f$ is fixed. It is consistent in all the fields by semisimplicity. The linear algebra just given supplies simultaneous representatives. The operators $bf$ and $fb$ are idempotents. If the rank of $f$ is not yet full, some map $v:E\to I$ taking 1 to an element of the generating list has
$$
                    w=(1-fb)v(1-bf)\ne 0 .
$$
Indeed the two complementary summands are nonzero sums of copies of the unique simple right module for the matrix algebra. A nonzero map between them extends using the projections, and the maps in the generating list span the entire homomorphism space. Choose the first nonvanishing $w$ by simultaneous zero tests, splitting factors when necessary. Replace $f$ by $f+w$. Relative to the two direct sum decompositions this adds a nonzero complementary block. Hence the vector-space rank strictly increases in every surviving field, with no choice of a generic scalar.

There are at most $\operatorname{rank}_{\mathbb Z} I$ improvements on any branch. Upon termination the values of $f(1)$ lift through the presentations and the computed idempotents to one $x\in I$ with the required property. All calculations involve polynomial-size matrices, polynomially many branches and bounded representatives modulo $M$. This proves (4) constructively.

### Determinant evaluation without rational matrix models

Even the determinant tuple in (4) does not require constructing the isomorphisms to rational matrix algebras. Decompose the commutative étale algebra $C_{\mathbb Q}$ by taking a primitive element and factoring its minimal polynomial over $\mathbb Q$. To find the element use $\sum_j t^{j-1} c_j$ on a rational basis. Each pair of embeddings excludes at most $\dim C_{\mathbb Q}-1$ values of $t$, so polynomially many successive integers suffice. Distinctness is tested by the degree of the minimal polynomial. Rational polynomial factorization and the Chinese remainder theorem give the fields and central idempotents.

For each component obtain a basis of $E_{\mathbb Q,i}$ over $K_i$ by ordinary elimination and read $n_i$ as the square root of the dimension. The trace over $K_i$ of left multiplication by $x_i^j$ equals $n_i\operatorname{tr}(x_i^j)$. Thus traces for $1\le j\le n_i$ and Newton identities give the required determinant. These are polynomial-bit operations. For example common denominators of matrix powers grow by at most a linear factor in the exponent in bit length, using the multiplication table, and characteristic coefficients are bounded by minors or the Newton expansions with factorial denominators. Return to rational coordinates of $C$ and clear a common integer denominator of (4). The resulting ideal is the single PIP query of Theorem 1. The auxiliary lattice operations before (4) are a fixed number of stages of kernel, image, product and membership computations on integral or rational matrices, using polynomial-time Hermite and Smith algorithms.

## 5. Moving the two variables

The geometric rank-drop set is effectively obtained even when the determinant is identically zero. Let $r$ be the normal rank. Among more than the smaller side size many distinct affine directions at least one has rank $r$, since any nonzero $r$-minor has at most $r$ zeros. Select a maximal-rank specialization and a nonvanishing $r$-minor there. Factor this minor as a binary form. Test rank at each represented algebraic root using its own number field, including the point at infinity separately. The surviving roots give the full rank-drop set with multiplicities discarded. The zero pencil can be treated directly. Determinants by interpolation and univariate factorization have polynomial bit cost.

An isomorphism must send this set to the target set. When the sets have the same size at least three, fix three distinct source roots and enumerate all ordered triples of distinct target roots. One projective map is determined by the three images. Compute all rational classes that occur. Concretely one can adjoin three distinct source roots successively and enumerate the extensions for the target roots by [polynomial-time factorization over number fields](https://doi.org/10.1137/0214015). At most six adjunctions of degree bounded by the minor degrees are needed on any branch. Factoring over the successive fields ensures compatibility of the roots. Taking one representative per factor suffices by conjugation over the field already chosen, since the desired map is rational. The number and degrees of the extensions and all bit lengths are polynomial by the constant tower height. Normalize one nonzero projective entry to 1 and test rationality in field coordinates.

For each rational class clear denominators and remove content. The only possible unimodular representatives are the two signs of this primitive matrix, and these work exactly when its determinant is a unit.

For two rational points take primitive integer vectors on the lines. A unimodular substitution sends each to a signed primitive target vector. The two signs and the two matchings leave at most eight candidates. For an imaginary conjugate pair take the primitive positive definite binary quadratic form vanishing there. The substitution must carry the target form to the source form exactly, by primitivity and positivity. The point types have to agree in the two pencils.

All substitutions in the definite case can be listed in polynomial time by plane lattice reduction. Equip each copy of $\mathbb Z^2$ with its quadratic metric and choose a Gauss-reduced basis $v,w$ on the source. The first vector must go to one of the shortest target vectors. To list them, in a reduced target basis $u,z$ we have $\|z\|\ge\|u\|$ and $|\langle u,z\rangle|\le\|u\|^2/2$. Thus the length of $a u+b z$ is at least $|b|\sqrt3\,\|u\|/2$ by perpendicular projection. For length at most $\|u\|$ we have $|b|\le1$ and then $|a|\le1$ by projection onto $u$. For each possible image $u'$ of $v$ choose a unimodular completion $u',z'$ by the Euclidean algorithm. The image of $w$ is $\pm z'+c u'$, where its pairing with $u'$ determines $c$ uniquely for each sign. Check integrality and the Gram matrices.

Each surviving matrix gives one fixed-variable comparison by §§2–4. The preliminary tests and all ideal constructions are independent of answers on the other candidates. This proves Theorem 1.

## 6. Converse and the singular case

Let $A$ be an order in a commutative étale rational algebra $K$ of dimension $d$ and let $H$ be a full ideal. One can pad to $d\ge3$ with copies of $\mathbb Z$ and the unit ideals in fresh factors. If $H$ is not invertible, detected by $H(A : H)\ne A$, it cannot be principal. A fixed negative instance is given by a pencil from the construction below on the unit ideal and its scalar double, which have different contents.

For invertible $H$ take an integral primitive element $\theta\in A$ by the same embedding argument as in §4. Compare the two multiplication pencils with first side $\mathbb Z+\mathbb Z\theta$, using $H$ for both large lattices on one and $A$ for both on the other. There are $d$ distinct geometric rank drops, since the norm of $x_0+x_1\theta$ has $d$ distinct roots. Each rational indecomposable occurs once. A generator gives the comparison. Conversely if the first-mode change sends $1,\theta$ to $u,v$, then $u$ is invertible in $K$ by comparison at 1. The map on the second mode intertwines multiplication by $\theta$ and by $v/u$. Since $\theta$ generates $K$, we obtain a field-product automorphism $\phi$ and a multiplier $\lambda\in K^\times$ with $\lambda\phi(H)=A$. Taking multiplier orders gives $\phi(A)=A$ by invertibility, hence $H$ is principal.

Adjoining one zero row and one zero column to each pencil makes both determinants vanish identically. This adds precisely one copy of each of the two distinct length-zero singular types and preserves the rank drops. Isomorphism is unchanged since the common kernel and the saturation of the sum of the images are intrinsic, and passage to the quotient by this kernel and restriction to this saturation recover the original pencils. Conversely any original comparison extends by identity on the added directions. This proves the singular equivalence in the corollary.

One may also obtain nonzero determinants with arbitrarily large repeated exponents on the hardness side. Replace $K$ by $K[t]/t^e$, $A$ and $H$ by $A[t]/t^e$ and $H[t]/t^e$ as lattices of coefficients, and $\theta$ by $\theta+t$. This element generates the rational algebra, since over the algebraic closure the minimal polynomial has each of the $d$ distinct roots to exponent $e$. There is one block of length $e$ per irreducible factor, the same rank-drop set, and comparison again gives an algebra automorphism and multiplier. Reducing modulo the nilradical gives exactly the previous necessary condition over $K$. A generator of $H$ still gives sufficiency. The construction is polynomial for any fixed $e$ and also for $e$ given in unary.

The theorem leaves open reductions of comparable strength when the reduced integral endomorphism order fails the Azumaya condition or when too few rank drops leave a positive-dimensional projective stabilizer.
