# Quotienting a finite subgroup by tensor powers of a faithful module

All spaces are based over $k=\mathbb F_3$. A diagram has named spaces, linear and bilinear maps, tensor pins of bounded arity and named subspaces. A comparison is a tuple of invertible maps preserving the data. Subspaces can be given by inclusion, duals by evaluation and tensor products by their spanning bilinear maps. The extra actions are unique. We work with finite groups of rational maps.

## 1. A quotient without a prescribed group isomorphism

Let $P_x,P_y$ be given subgroups of the respective self-comparison groups of two diagrams of the same format. For an object $x$ let $V_x$ be the direct sum of its vertices, their duals and a fixed line. Use the prescribed actions of $P_x$ on these spaces. Set
$$
        U_x=\bigoplus_{j=0}^r V_x^{\otimes j},\qquad r\ge 1 .
$$
Assume that $U_x$ contains the regular $k[P_x]$-module as a direct summand and likewise on the other side. No choice of such summands is part of the input. Call this the regular summand hypothesis.

**Theorem 1.** For fixed $r$ there is a deterministic polynomial construction of a new diagram on each side with comparison set naturally in bijection with
$$
  \{g:x\longrightarrow y\text{ a comparison},\quad
                   gP_xg^{-1}=P_y\}\big/P_x.
$$
The quotient uses composition on the right. The bijections respect composition. In particular the new self group is $N_{\operatorname{Aut}(x)}(P_x)/P_x$. There is no assumption of commutativity, centrality, semisimplicity or order prime to the characteristic. The reduction never chooses an isomorphism between the two groups.

For $3$-groups every requested product of vertex determinant signs can also be transmitted, up to known frame corrections. Every fiber of the passage to the new comparisons has exactly $|P_x|$ elements. The diagram construction uses only the matrices of generators. The argument over the algebraic closure in the proof introduces no search step.

This extends the [central order-three construction](../FlagQuotientsAndOrthogonalTensorComparison/eighteen-arithmetic.md). The centralizer algebra now has to recover the regular module without marking it or marking a single group element. Also the algebra used to correct a lift need no longer be commutative or local.

**Theorem 2.** For a finite $3$-group with a subnormal series of length $s$ with cyclic factors, one may take $r=10^s$. In particular $r$ is independent of the orders of those factors. For a single cyclic group one may take $r=3$. The series is needed only to certify the bound. More generally for $3$-groups the regular summand hypothesis on a given $U_x$ can be tested in polynomial time for fixed $r$.

Here a subnormal series requires each term to be normal in the next. This includes all abelian $3$-groups of bounded generator rank and nonabelian groups with boundedly many cyclic stages. Section 6 removes a global order bound for products with local actions.

## 2. Encoding the invariant maps

Write $A=k[P_x]$, $U=U_x$, and put
$$
 W=\bigoplus_{i=0}^3 U^{\otimes i},\quad
 B=\operatorname{End}_A(W),\quad
 B_{ji}=\operatorname{Hom}_A(U^{\otimes i},U^{\otimes j}).
$$
The action on tensor words is diagonal. Each named summand in $W$ gives a projection in $B$. The output includes the unital algebra $B$, the projections onto the four powers, their corners $B_{ji}$ by inclusion, the flip of $U^{\otimes2}$ as a pin, and the bilinear maps
$$
 B_{ji}\times B_{ba}\longrightarrow B_{j+b,i+a},
 \qquad (f,h)\longmapsto f\otimes h
$$
whenever both indices stay in range. In this formula $B_{ba}$ denotes maps from power $a$ to power $b$. A submodule $L\subset W$ can be marked by including the subspace
$$
          B(L)=\{f\in B: \operatorname{im}(f)\subset L\}.
$$
The sum of the images of these maps is exactly $L$. Indeed $W$ contains a regular summand, and a module map from it can send its generator to any specified vector of $L$. This argument remains valid over an extension field.

Use these markings for the summands of $U$, their original vertex decompositions and the graphs of the original arrows. The graph of a bilinear map means the graph on the tensor product of the inputs, viewed in the sum of the corresponding subspaces of $U^{\otimes2}$ and $U$. Pin the unit lines, require the dual evaluations and include the graphs of successive products $V^{\otimes(j-1)}\otimes V\to V^{\otimes j}$ inside the same two powers of $U$. A vector pin is a graph from a fixed line. For a linear graph between possibly coincident vertices use the input tensored with the fixed line in $U^{\otimes2}$ and the output in $U$. Thus overlapping arguments cause no ambiguity. General fixed-arity data can first be expanded into a diagram of linear and bilinear arrows, retaining all original vertices. The same regular module stays a summand after this enlargement.

Finally for each original vertex $X$ mark the subspace of $X\oplus X^{\otimes3}$ described by
$$
       (v,t),\qquad \overline t=\sum_i v_i e_i^3
                                  \quad\text{in }\operatorname{Sym}^3 X .
$$
Here the bar is the symmetric quotient in the given basis. This is a submodule because the original group elements are ternary. After tensor compatibility is recovered, preservation of this subspace between the two inputs will force every original matrix $g$ to satisfy $g^{[3]}=g$ entrywise. All output data are ordinary named subspaces or tensors of bounded arity, computed by linear equations and products of polynomial size. In particular the output contains no vertex $W$ on which an independent lift must be chosen.

Every true comparison normalizing the specified groups between the two sides induces these maps by conjugation on $B$. The action of $P_x$ disappears under conjugation. We prove the converse.

## 3. Recovering an underlying linear map

Use primes for the target. Suppose an output comparison induces $\phi:B\to B'$. The markings force every other map of the output once $\phi$ is given. Work over the algebraic closure for the lift. Endomorphism spaces commute with field extension by their linear definitions. We may assume $|P_x|=|P_y|$ by including the order as a format parameter, for example by a space of that dimension with its basis pinned. The order is polynomially bounded by $\dim U$ here and is obtained by closing a list under the generators. A differing order can also simply be rejected for the normalizer problem.

Let $e\in B_{11}$ project onto a regular summand $A$ of $U$. Put $Y=\phi(e)U'$. We show that $Y$ is a regular $A'$-module. For any idempotent $f\in B_{11}$ with image $X$, there is an isomorphism of modules
$$
               A\otimes X\simeq A^{\oplus\dim X}.
$$
Indeed in the group basis the map $p\otimes v\mapsto p\otimes p^{-1}v$ removes the action on the second factor. This decomposition is expressed in the marked corners by inclusion and retraction maps between $e$ and $e\otimes f$, with the usual orthogonality and sum-of-projections identities. Hence $\phi$ transports it to
$$
              Y\otimes X'\simeq Y^{\oplus\dim X},
              \qquad X'=\phi(f)U'.
$$
Since $Y\ne0$ this proves $\dim X'=\dim X$. Taking $f=e$ gives $\dim Y=|P_x|$. Now choose $f$ by pulling back a projection onto a target regular summand. We have
$$
           Y^{\oplus |P_y|}\simeq Y\otimes A'
                   \simeq (A')^{\oplus |P_x|}.
$$
By uniqueness of indecomposable multiplicities for finite-dimensional modules, $Y\simeq A'$. This use of Krull–Schmidt only cancels a common positive repetition factor.

As a left $B$-module $W\simeq Be$ by evaluation on the regular generator. Likewise $W'\simeq B'\phi(e)$ by the preceding argument. Thus $\phi$ is conjugation by a linear isomorphism $g:W\to W'$. It preserves the four named summands with components $g_i$ and we normalize $g_0=1$ by a common scalar. Since $B(L)$ recovers $L$ by images, $g$ takes each marked submodule to its counterpart.

We will use the elementary double centralizer identity
$$
      \operatorname{End}_{\operatorname{End}_A(M)}(M)=A
$$
in its given action whenever $M$ has a regular summand. A commuting map preserves that summand and there commutes with all right multiplications, hence acts by a left multiplier. Commutation with maps out of that summand gives the same multiplier everywhere on $M$. This applies to $W$ and each positive power of $U$ in use, since $U$ contains a trivial summand as well as a regular one.

## 4. Correcting the lift and proving exactness

Use $\Delta(p)=p\otimes p$ and $\epsilon(p)=1$ on the group basis of $A$. Compatibility on tensor products of endomorphisms implies
$$
      c=(g_1\otimes g_1)^{-1}g_2\in(A\otimes A)^\times .
$$
In fact this ratio commutes with both endomorphism algebras separately, so the double centralizer identity in each factor gives the assertion by expanding in independent matrices of the other factor. The same reasoning applies to the ratios for $(2,1)$ and $(1,2)$ using $g_3$. Both are the very same element $c$ in the respective representations. For example tensor a split inclusion $i:U\to U^{\otimes2}$ with the identity. Compatibility says the ratio for $(2,1)$ restricted via $i\otimes1$ is $c$, and the representation on the smaller pair is faithful. A split inclusion exists by the trivial summand of $U$. Tensoring the inclusion of a trivial line with the identity similarly gives the normalization of $c$ by either counit, using $g_0=1$. The flip pin gives symmetry.

Computing $g_3$ in both ways gives, in the indicated order,
$$
       (c\otimes1)(\Delta\otimes1)c
          =(1\otimes c)(1\otimes\Delta)c .
$$
The representation on the three separate factors is faithful. It follows that $b\mapsto c\Delta(b)$ is a coassociative cocommutative coalgebra structure with counit $\epsilon$ on the vector space $A$. Its dual algebra is finite, commutative, nonzero and unital, so has a character over the algebraic closure by taking a maximal ideal. Dually there is $a\in A$ with
$$
       \epsilon(a)=1,\qquad c\Delta(a)=a\otimes a.
$$
This $a$ is a unit even when $A$ is nonlocal. If left multiplication by $a$ on the regular module has rank $d$, the two sides acting on $A\otimes A$ have ranks $|P_x|d$ and $d^2$, respectively. Indeed the diagonal regular tensor square is a sum of $|P_x|$ regular modules and $c$ is a unit. Since $d>0$, the rank is full.

Replace $g$ by $g a$ using the diagonal action of $A$ on $W$. This leaves $\phi$ unchanged. Every marked submodule is preserved under this correction. Now $g_2=g_1^{\otimes2}$ and $g_3=g_1^{\otimes3}$ for the corrected components, by the displayed equations. The marked graphs therefore give the original comparison with the forced tensor powers on all summands. In particular the graph from the degree-zero line of $W$ to each named unit vector fixes that vector. The symmetric quotient markings force the resulting original comparison to be rational, so all the forced maps are rational as well.

Conjugation by $g_1$ takes $A$ onto $A'$ by the double centralizer identity. The same assertion on $U^{\otimes2}$ and $g_2=g_1^{\otimes2}$ shows that this conjugation respects the coproduct. More explicitly the action of $g$ on $W$ conjugates the full commutant of $B$ to that of $B'$, hence gives one algebra map on $A$ acting simultaneously on all powers. Restricting to the second power identifies the two coproducts by faithfulness. The group elements are exactly the nonzero solutions of $\Delta(b)=b\otimes b$ by comparison of coefficients in the group basis. Thus the reconstructed comparison takes $P_x$ to $P_y$ by conjugation.

Finally two normalized tensor lifts of the same $\phi$ differ by a unit in the commutant of $B$, hence by a unit $b$ of $A$ represented on all powers. Tensor compatibility forces $\Delta(b)=b\otimes b$ again. Therefore the lifts differ by precisely the indicated group action. All the constructions on genuine maps respect composition. This proves the comparison assertion of Theorem 1.

### Lifting a given comparison by linear algebra

For $3$-groups, given an actual output comparison, one can recover **all** its lifts deterministically in polynomial time under the regular summand hypothesis. This is a search-to-search assertion. First use the group sum test in Section 5 to find a regular generator in $U$ and the splitting giving $e$ over $k$. The same argument finds a regular generator of $Y$ since the group sum is nonzero there after extension, hence already over $k$. Evaluation on these generators constructs $g$ over $k$, and the coefficients of $c$ follow by linear equations.

In fact the coalgebra just used has a basis of rational group-like elements. A geometric solution $a$ gives a rational corrected lift $g a$ by the symmetric quotient markings. Since $g$ was rational and the group algebra action faithful, $a$ itself is rational. Every $a p$ for $p\in P_x$ also satisfies $c\Delta(a p)=a p\otimes a p$ and has counit one. They form a basis by invertibility of $a$. In the dual algebra this gives the split product of $|P_x|$ copies of $k$. Split the transpose multiplication operators for a basis of that algebra successively into the eigenspaces for $0,1,-1$, always refining the joint eigenspaces already obtained. The final lines are precisely those of the group-like basis, since dual algebra elements separate the coordinates. Normalize each by the counit and correct $g$ with the resulting elements. This finds all lifts from the supplied output map, without choosing compatible generators on the two sides.

### Determinants and flags for a three-group

For any measured vertex $X$ filter by the powers of the augmentation ideal $\mathfrak m$ of $k[P_x]$ acting on $X$. Equivalently replace a current invariant space $F$ successively by the span of $(p-1)F$ for the supplied generators. Telescoping products gives the same space as using all elements. The filtration reaches zero. Indeed a nonzero module of a finite $3$-group has a nonzero invariant vector by counting orbits over the prime field, and the same holds on its dual. Thus the new subspace is proper at every nonzero step. The action on each grade is trivial. These flags match under every normalizing comparison.

One can instead use any named flags with trivial action on all grades. Include the flag spaces, the grade quotients and the inclusion and projection maps as forced auxiliary vertices before applying the construction. The group acts trivially on each grade $D$, so $D$ is visible in $B_{10}=\operatorname{Hom}_A(k,U)$ by evaluation at one. Mark these subspaces and use their direct sums for determinant tests. The induced actions are the genuine grade maps by the normalized lift. If $S_x,S_y$ are the adapted basis matrices on the original vertex, its determinant is
$$
        (\det S_y/\det S_x)\prod_D\det(g_D).
$$
The correction is fixed and computable, and a target frame adjustment can reverse a requested sign if needed. Since the kernel acts with positive determinant, the full joint sign image on the normalizing comparisons is retained.

## 5. Regular summands from cyclic stages

For a finite $3$-group $P$ and a ternary module $M$, there is a regular summand exactly when
$$
              \sum_{p\in P}p
$$
acts nontrivially on $M$. Necessity follows from the regular module. For sufficiency choose $v$ on which the sum is nonzero. The map $k[P]\to M$ sending $1$ to $v$ is injective. Any nonzero kernel as a left ideal has an invariant vector by orbit counting, and the invariant line of the regular module is spanned by the group sum. The injection splits. Indeed extend the coefficient of $1$ on this copy of the regular module to a functional $f$ on $M$. Then $w\mapsto\sum_{p\in P} f(p^{-1}w)p$ is an equivariant retraction. For the polynomial test enumerate the generated matrices only up to $\dim M+1$ distinct elements. Exceeding $\dim M$ rules out a regular summand immediately. Otherwise the displayed sum is available.

Equivalently it suffices that the function $\mathbf1_{\{1\}}$ on $P$ is a linear combination of matrix coefficients of $M$. Its sum is nonzero, and the converse follows from a regular summand. Products of coefficient functions are coefficients of tensor products, with linear spans understood. A coefficient of a submodule extends to a coefficient of the ambient representation by extending its test functional.

Let $P=\langle h\rangle$ have order $3^e$ with $e\ge1$ and act faithfully on $V$. Write $m=3^{e-1}$, $N=h-1$. Then $N^m\ne0$. The group sum acts on $V^{\otimes3}$ by $(h^{\otimes3}-1)^{3m-1}$ since $(T-1)^{3m-1}=\sum_{j=0}^{3m-1}T^j$ in characteristic three. In the three commuting copies $N_1,N_2,N_3$ the part of total degree $3m-1$ is
$$
             (N_1+N_2+N_3)^{3m-1}.
$$
The coefficient of $N_1^m N_2^m N_3^{m-1}$ is $2$ by factoring off $(N_1^m+N_2^m+N_3^m)^2$. All remaining terms of the expansion of the original operator have higher total degree. The powers of a nilpotent through its last nonzero power are linearly independent, and their external tensor products are independent. Hence the sum acts nontrivially, proving the cyclic assertion.

Here is the step for extensions. Suppose $H\triangleleft P$ and $M=\bigoplus_{j=0}^d V^{\otimes j}$ contains a regular summand on restriction to $H$. Assume $V$ self-dual by the initial addition of duals. Set
$$
        E=\operatorname{End}_{k[H]}(M)\ \oplus\
                   \operatorname{Hom}_{k[H]}(M,M^{\otimes2}).
$$
Conjugation on these blocks (using the tensor action on the output of the second) defines a **faithful** representation of $P/H$. Indeed a group element acting trivially on the first acts on $M$ by a unit of $k[H]$ by the double centralizer. The images of all maps in the second block span $M^{\otimes2}$ since $M$ contains a regular summand. Triviality on that block forces the tensor-square action to be the diagonal action of the same algebra element. Faithfulness of the algebra action on $M$ then forces this unit to be group-like, hence an element of $H$. Faithfulness of the original $P$-action on $M$ finishes the assertion. Here $d\ge1$.

If $P/H$ is cyclic, the cyclic assertion on $E$ supplies its identity indicator among coefficients of $E^{\otimes3}$, pulled back to the function $\mathbf1_H$ on $P$. For the trivial quotient the same constant function suffices. Since $E$ is a submodule of $(M\oplus M^{\otimes2})\otimes M^*$, these are linear combinations of coefficients of powers of $V$ through degree $9d$. Multiplicities of repeated words in the expansion have no effect on the linear span of coefficient functions. Multiply by a coefficient of $M$ restricting to the identity indicator on $H$. We obtain the identity indicator on $P$ through degree $10d$. Starting at $d=1$ with the trivial group and iterating proves Theorem 2.

### The exact image on arbitrary-length flags

For named flags let $P_x$ be the kernel on their grades in the full self group of the flagged object. This is the intersection with the group of all changes of splitting, computable by the level and sifting procedure of [the affine flag quotient](../ExteriorSquaresAndTensorOrientation/circuits.md). Every flagged comparison necessarily conjugates these two kernels. Thus Theorems 1 and 2 give an exact grade-image diagram whenever the regular summand test succeeds, in particular for cyclic kernels of unbounded order. This conclusion does not require an affine orbit description, a short flag or an identification of the two kernels by marked generators.

For example take a regular cyclic permutation module of order $3^e$ with coordinatewise algebra multiplication, and name the generating cycle as a linear operator. The algebra automorphisms permute primitive coordinate idempotents and the centralizer of the cycle consists of its powers. On the full flag of augmentation powers the kernel is this whole cyclic group. Its regular summand is present at degree one. The two-sided ideal index in the affine method can be unbounded here. In a Jordan basis $h-1$ has ones on the first superdiagonal. For $J$ the full strict triangular algebra we have $(h-1)J=J(h-1)=J^2$, so both generated ideals contain $J^2$. The intersection subgroup has order at least $3^{\dim J^2}$ while the kernel has order $3^e$. This compares sufficient criteria only. The example itself has elementary comparisons.

## 6. Products of unbounded total order

The dimension bound $|P|\le\dim U$ is real. There is a way to apply the theorem separately to small groups that occur together in much larger actions.

**Theorem 3.** Suppose the designated subgroup on each input is a product $\prod_i P_i$ of $3$-groups with matched factor indices. Each vertex $X$ has a matched set of at most $b$ indices outside which the factors act trivially. For every index there is a named vertex $R_i$ on which $P_i$ acts faithfully and the other factors act trivially. A direct sum of a named list with those properties will also do. Suppose $b$ and the lengths of cyclic subnormal series of the individual factors are bounded constants. Then the quotient of all comparisons conjugating each $P_i$ onto its matched factor by the entire product is an ordinary diagram of polynomial size, with all determinant signs retained. Neither the number of factors nor the lengths of the vertex flags are bounded.

Use a block of vertices for each relation, taking all the participating vertices and the vertices $R_i$ for the union of their index sets. Use also a block for each single vertex with its corresponding $R_i$, and a singleton block for each $R_i$. Treat $R_i$ as having just index $i$, and ignore trivial factors. A block involving indices $S$ carries the product $P_S$ over those indices. Its action on the vertices in that block is faithful. A comparison of a block normalizing the product automatically carries each factor to the specified one. Indeed $P_i$ is recovered as the kernel of the action of $P_S$ on all the $R_j$ with $j\ne i$ in that block.

Apply Theorems 1 and 2 to every block. Only the relation block needs to impose its particular relation. Products over boundedly many indices have bounded cyclic series length by concatenation, so use the same fixed exponent $r$ throughout. For determining signs, first add the augmentation subquotients and their forced maps as separate vertices and relations, keeping the original index sets as upper bounds. Trivial-action grades are visible in the singleton-vertex construction as above.

For each containment of a vertex block in a relation block involving it, and each containment of a singleton $R_i$ block in either, require the induced comparisons of the smaller algebras to agree. This is an ordinary linear arrow. Indeed the smaller direct sum $V$ and all the corresponding powers and sums making $W$ embed in the larger construction with their coordinate complements. The additional group factors act trivially on the smaller spaces. Consequently extension by zero sends the smaller $B$ into the larger $B$. It is this linear inclusion that is marked. The lifts preserve all the vertex summands and the induced complements, so this arrow imposes exactly equality of the restricted algebra comparisons. No condition that an arbitrary endomorphism of the larger space preserve the smaller one is imposed.

To verify the gluing, choose any lift for each singleton $R_i$ comparison. In every other block, agreement on these singletons means its lift can be adjusted by one group element in each of its indicated factors to agree on every $R_i$. The adjustment is simultaneous since the factors are independent there. After these choices, agreement of the algebra comparisons on a vertex block forces agreement of the actual map on its vertex. Indeed two lifts there differ by the local product, and the action on the indicated $R_i$ is faithful. Thus all the lifted vertex maps agree across the relation blocks. They give a genuine global comparison. Conjugation on each $P_i$ is consistent since it is already determined on $R_i$. Altering the chosen singleton lifts changes the global comparison by precisely the full product. Conversely every global comparison induces the required algebra comparisons. This proves Theorem 3.

For example one may take arbitrarily many cyclic permutation modules as above, with separate named generating cycles and additional vertices carrying actions of boundedly many factors each. The product order can exceed every polynomial in the total input length, while the individual cycle lengths can also grow. Additional equations must be invariant under the designated product as required in the theorem. No global regular summand in a bounded tensor power can then be presumed.

## 7. Applications to the fixed-sign and unrestricted problems

For fixed-sign comparison the promise concerns the determinant on a measured vertex of every source automorphism. It permits keeping any nonempty subfamily of comparisons after ordinary feasibility is established, provided that subfamily can actually be specified. Unrestricted joint signs require a stronger reason that no values are lost.

* With the flag kernel, the quotient represents the entire graded image. If the self groups of the flagged diagrams act trivially on the grades, the quotient is rigid. Thus one ordinary feasibility guard and one rigid diagram sign query suffice under the stated regular summand hypothesis. The same holds in Theorem 3 when the product is the full self group and the factors are matched. In that case every comparison matches them by the kernel description using the named $R_i$. For promises given only on positive inputs the ordinary guard precedes the construction. A determinant correction can be handled by complementing a rigid sign answer on a known feasible pair.
* More generally, suppose Sylow $3$-subgroups of the two ordinary self groups are supplied or obtainable and meet the regular summand hypothesis. The quotient retains **every joint sign** of the original comparison. To see this, conjugate a transported source Sylow subgroup onto the target choice inside the target self group. For any prescribed transporter, the correcting conjugator can be chosen with all signs positive. In fact all $3$-subgroups lie in the kernel of the joint binary sign map, and the two Sylow subgroups remain Sylow there. This is [Sylow alignment](../ExteriorSquaresAndTensorOrientation/matrix.md) applied before taking the quotient. The new self group has order prime to three, since the subgroup divides out of its normalizer. This reduces the sign problem on this family to diagrams with no nonidentity unipotent self maps. A self-normalizing Sylow subgroup yields a rigid diagram. The same alignment reasoning works in the product construction if the resulting alignment is guaranteed to preserve the factor indices.
* In particular if the entire self groups are $3$-groups and a regular summand hypothesis is known at fixed degree, one needs no matching of their multiplication tables. Given their generators the result is a rigid comparison with exact signs. A generator list for an arbitrary unknown self group is not produced by this argument.

For clarity, the Sylow argument uses the kernel of the **target** sign map. The comparison need not be known to implement the construction. A mismatched group order in this application certifies ordinary infeasibility. The ordinary feasibility queries here use [typed table packing](../DisconnectedStabilizersAndTensorComparison/matrix.md), whereas the rigid queries keep the diagram to avoid new scalar choices.

These results do not give an unrestricted reduction to ordinary tensor isomorphism. In particular taking a trivial subgroup in a rigid instance leaves the original unknown comparison and its determinant to be recovered.
