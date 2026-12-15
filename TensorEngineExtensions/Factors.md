# Recovering tensor transporters from orbits of factorizations

Fix a finite field $k=\mathbb F_q$. Write a tensor as a pencil $A:V\to\operatorname{Hom}_k(X,Y)$. Comparisons with a target pencil $B$ have the form
$$
 B(fv)=h A(v)g^{-1}
$$
with $f,g,h$ invertible. Assume first that the pencils are injective. No restriction is placed on the two other contraction kernels.

**Theorem.** There is a deterministic ordinary tensor isomorphism (TI) oracle algorithm recovering a comparison when one exists, generators of the source image on $V$, and every feasible determinant triple with a witnessing comparison. Its running time is polynomial in the input length $N$ and the maximum number of orbits of the auxiliary spaces in Sections 2–4. The auxiliary groups are computed from the tensors by ordinary TI. No generators, group covers, invariant flags, orbit representatives or lists of low-rank slices are required as input.

In particular the algorithm is polynomial when these orbit counts are polynomial. It can be run with any polynomial cap and report when that bound fails. The first stage can produce a basis of low-rank slices without listing all such slices. A second stage handles the orbit counts after fixing corresponding slices. The counts at the two stages can differ substantially.

In the basic version the space at a step concerning rank $r$ is the space of pairs
$$
 P:k^r\longrightarrow Y,\qquad Q:X\longrightarrow k^r.
$$
Use the target copies of $X,Y$ for a cross comparison. The group is a subgroup of the **target self-comparison group** fixing the already assigned slices. It acts on the factors of the matrix $PQ$. It is cut out by choosing arbitrary complete flags on the two target matrix modes and requiring unitriangular action in these flags. The original comparison need not respect any of the chosen flags. The group may be enlarged by changes of basis on the intermediate $k^r$ as described below. The orbit count charges representatives of pairs, without a charge proportional to the number of their actual values. There is a useful restricted version when parts of the two factors are already known.

This is a sufficient result towards [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/abs/2306.03135). There is no general polynomial bound on the orbit counts. The proof is informal.

## 1. Two elementary oracle procedures

We use polynomially many ordered vector spaces and linear or bilinear maps, including inclusions, projections, evaluations and vector pins. They reduce to ordinary TI by the following packing. Create indices for spaces and map occurrences. On the coordinate algebra of the indices use coordinatewise multiplication, pin the first vector and include the forward shift, thereby fixing all indices. Use the action of this algebra by projections on the direct sum of all the spaces. For each arity and each argument or output position take a sum of copies indexed by map occurrences. Link each such sum to the space sum by the linear map adding the tautologically identified copies. This forces the action on each occurrence copy. Bundle the maps of each arity into one map with zero mixed terms, using a vector for arity zero. This gives constantly many tensors of order at most three and polynomial dimension. Apply [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135). In particular a common fixed line can be pinned, dual actions forced by evaluation, and tensor product actions forced by the product map into the tensor product. A subspace and its quotient can be exposed by inclusion and projection.

Choose ordered bases for $Y$ and $X^*$. On each of them take the lower unitriangular group. Requiring these actions in the target self-comparison is a sequence of flag restrictions with identity on the one-dimensional successive quotients. Keep all previously prescribed target labels fixed individually. Denote by $U$ the **image** on $Y,X^*$ of this restricted self-comparison group. Its elements act on $\operatorname{Hom}(X,Y)=Y\otimes X^*$ by $M\mapsto hMg^{-1}$. Injectivity of the target pencil makes their label action uniquely determined and computable by linear algebra.

**Generating the image.** All generators of $U$ needed for the algorithm can be found in polynomial time by the oracle. On each mode prescribe columns from last to first. For a column with leading entry one, prescribe its later entries in order by prescribing the image vector modulo the remaining coordinate tail. The tail is invariant, so a quotient pin realizes this restriction. Try each of the $q$ values by TI, keeping all previous choices. Each successful prefix can be completed greedily. Along the identity prefix, collect one completed pair of matrices per successful choice at each position. These pairs generate $U$. Indeed each choice prescribes a vector image in a quotient on which the current stabilizer acts, and the next stabilizer fixes that image at the identity. The completed pairs are coset representatives. At the end the kernel in the image is trivial. In particular this procedure does not require knowing any generators of the unrestricted group.

**Listing orbits.** Let $W$ be any auxiliary space with an action exposed by the above system and with a known invariant flag with one-dimensional quotients. Read coordinates in an adapted basis in which tail spaces are invariant. At each length $j$ the prefixes are vectors in a quotient $W_j$ of dimension $j$. Orbit equivalence of two prefixes can be decided by an ordinary TI test on the restricted self-comparison using one pin in $W_j$. Start with the empty prefix. Above each retained prefix try the $q$ extensions and retain one per orbit by these tests. Distinct parent orbits cannot give equivalent children by equivariance of projection. Every child orbit above the parent orbit has a representative above the chosen parent since the parent can be moved there. This proves exactness inductively. It is an instance of generation by isomorphism classes, as in [McKay's survey and method](https://users.cecs.anu.edu.au/~bdm/papers/orderly.pdf), with an explicit quotient action here.

The number of orbits at each prefix length is at most the number on $W$, by surjectivity. Thus for $a$ orbits on $W$ there are at most $q^2 a\dim W$ tests up to a constant. This remains true for an invariant subset $S\subseteq W$ if one can test whether a prefix extends to $S$. Retain only extendible prefixes and replace $a$ by the number of orbits on $S$. In this version one counts orbits on the images of $S$ in the successive quotients. Without exact extension tests it suffices to use invariant necessary conditions at each level, charging the sum of the numbers of surviving prefix orbits. In all versions no orbit need be expanded.

## 2. Finding a low-rank basis by linear spans

For each tested rank $r$ take the indicated space $W$ of factor pairs on the source. Use the source group $U$ from Section 1 with no fixed labels. Use its natural action
$$
 (P,Q)\longmapsto (hP,Qg^{-1}).
$$
One may include an independent intermediate action $a$ by lower unitriangular matrices on $k^r$, replacing the pair by $(hPa^{-1},aQg^{-1})$. Both give the same transformation of the product. The two action spaces are tensor products with the natural or dual intermediate space. Reverse the dual basis when necessary. Lexicographically ordered tensor bases then give lower unitriangular actions, so the orbit procedure applies. A bilinear map into each tensor product exposes these actions.

For representatives of all orbits in $W$ retain products $PQ$ of rank $r$ that lie in $A(V)$. These two properties are invariant. Every rank-$r$ matrix has such a factorization by taking a basis of its image, so the orbits of the retained products under $U$ cover the rank-$r$ part of $A(V)$. There can be repetitions.

To recover the **span** of this entire part, take an independent sublist of the retained products. Apply the computed generators of $U$ to the current list and add any independent images, repeating until stable. Each added matrix is an actual rank-$r$ matrix in the pencil, and the resulting span is invariant under the generators and their inverses by invertibility. Hence it is precisely the desired span. This uses at most $\dim V$ additions, even for exponentially many distinct matrices.

Increase $r$ from one, retaining an independent list across ranks, until the pencil is spanned. The preimages provide an ordered label basis $v_1,\ldots,v_n$. For each $r$ reached, the span of the chosen slices of rank at most $r$ is the full span of the slices of rank at most $r$. The last rank is the least possible maximum rank of any slice basis. One can stop this stage early and use any basis completion, charging its ranks in the next stage. A prescribed basis or one found by any faster method also suffices. No classification of all individual ranks is needed.

## 3. Completing a feasible prefix

Test ordinary TI first. Suppose a prefix $f(v_i)=w_i$ for $i<j$ has a feasible completion. Form the target self-comparison group with the $w_i$ fixed. Compute $U$ using any two target flags. At this stage take $r=\operatorname{rank} A(v_j)$ and list representative products from Section 2 on the target, testing membership in $B(V')$ where $V'$ is the target label space. Try the resulting label preimages as $w_j$ by ordinary TI together with all the earlier pins.

At least one trial succeeds. Indeed the image of the next slice under an actual comparison has a rank factorization among the tested orbits. A target group element taking the factorization to the retained representative fixes the previous labels and lifts by definition to an actual self-comparison. Postcomposing gives the claim. Moreover the successful list meets **every $U$-orbit of feasible next labels**, which is stronger than finding just one success. The chosen flags are restrictions on the auxiliary group alone. Requiring them of the cross comparison could lose the entire answer.

For efficiency put restrictions on the two factor spaces. If the column space of the next source slice is contained in a sum of the column spaces of some earlier slices, require the columns of $P$ to belong to the corresponding sum on the target. Do the same for rows of $Q$ in $X^*$. Intersect all chosen restrictions separately on the two sides. Any polynomial list of such tests works, for example individual earlier slices and initial segments. The reason is that the column and row spaces transport under $h$ and $g^{-\mathsf T}$, and a rank factorization uses exactly the column and row spaces of the matrix. Every restricted target subspace is invariant under $U$. Intersecting an invariant complete flag with such a subspace gives an invariant complete flag after deleting repetitions. The rank-factor action, including the optional intermediate action, still has the required flag. Thus in the restricted version one charges just the orbits on these smaller spaces. The construction also works for containments in any spaces built by iterated sums and intersections of the previous supports.

Complete the labels one by one. This gives a full feasible $f$. More generally, any feasible prefix arising in a self-comparison can be completed by the same procedure. The target flags may change from one call to the next.

## 4. Recovering the source group without a tree of lifted branches

Let $G_j$ be the source image on $V$ fixing $v_i$ for $i<j$. At the identity prefix of length $j-1$ take the auxiliary subgroup with these same pins. Write $U_j\le G_j$ for its induced label action. Include its projected generators computed in Section 1. For **every** successful representative $w_j$ in Section 3 complete the prefix once, retaining its full label map $s$. For these extra completions a single success at each later position is enough.

Then $U_j$, all the retained $s$ at this step and $G_{j+1}$ generate $G_j$. Given $x\in G_j$, some $u\in U_j$ and retained $s$ satisfy $uxv_j=sv_j$. Thus $s^{-1}ux\in G_{j+1}$. By descent from $G_{n+1}=1$ the collected matrices generate the whole projected group. Including the auxiliary subgroup matters since its lifts may have nontrivial determinants on the unobserved mode.

If $a$ bounds the orbit counts throughout these computations, each of $n$ identity stages requires at most $a$ additional completions of at most $n$ steps each. No additional completion calls for the generation of a new stabilizer chain. All other work and query lengths are polynomial in $N,a$. The cap can also be enforced during the orbit listings, by stopping on the first prefix length with too many representatives. With full spaces or exact extension tests this certifies excess for that particular choice of auxiliary data.

## 5. All three determinants and witnesses

For each retained source generator, for the identity and for the cross label map solve the linear equations
$$
 M_f=\{(g,h): hA(v_i)=B(fv_i)g\ \text{for all }i\}.
$$
Use $B=A$ in the source cases. Let $R$ be the algebra from the identity source case, with componentwise multiplication. Feasibility gives $M_f=P_0R$ for some unknown invertible pair $P_0$. With $J=\operatorname{rad}R$, write
$$
 R/J=\prod_l M_{d_l}(E_l).
$$
Use [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495) for deterministic polynomial-time radical and quotient computation in fixed characteristic. In the regular right module $M_f/M_fJ$ take an $E_l$-basis $u_1,\ldots,u_{d_l}$ of the first diagonal unit image for each factor. The element $\sum_i u_i e_{1i}$ generates that component by the matrix unit relations. Sum over components and lift to $P\in M_f$. Then $M_f=PR+M_fJ$ gives $M_f=PR$ by nilpotence. Hence $P$ is invertible, since $P=P_0r$ with $rR=R$.

For each factor let $b_l,c_l$ be its multiplicities on $X,Y$ respectively. Compute them by taking the dimensions over $E_l$ of the first diagonal unit image on the radical layers and summing. On a simple column module the determinant of a unit is the norm of the field determinant by elementary matrices and diagonals. Determinants multiply over the layers. Thus the joint kernel image is generated by
$$
 (1,z^{b_l},z^{c_l}),\qquad z\in k^\times,
$$
over the factors. To realize these generators choose a field element of norm $z$, place it as the first entry of an otherwise identity diagonal in the relevant factor and lift with identity on all other factors. Units lift through $J$.

Here is one deterministic construction of the norm preimages. For an extension $E/k$ of degree $d$, put $m=q^d-1$. For each prime $\ell\mid q-1$, its full power $s$ dividing $m$ is $O_q(d)$. Indeed for odd $\ell$ the valuation is $v_\ell(q-1)+v_\ell(d)$ by the binomial expansion on raising a unit congruent to one modulo $\ell$ to successive $\ell$th powers and taking the remaining prime-to-$\ell$ power. For $\ell=2$ and odd $d$ the valuation is $v_2(q-1)$, and for even $d$ start from $q^2\equiv1\pmod 8$ to obtain $v_2(q^2-1)+v_2(d)-1$. Find the roots of $T^s-1$ in $E$ by deterministic factoring in fixed characteristic. Equivalently decompose the finite $k$-algebra $E[T]/(T^s-1)$ by the same decomposition theorem and read off the roots by restricting each component map to $E$ and inverting that restriction. The norm power $m/(q-1)$ maps these roots onto the $\ell$-primary subgroup of $k^\times$ by cyclicity. Multiply suitable choices for the required primary components.

Combine the kernel triples and one actual lift for each projected source generator. Their determinant triples generate the full source determinant group because lifts differ by kernel elements. Translate by the cross comparison. Keeping words in the generators while traversing this constant-size determinant group supplies actual witnesses for all triples, including the special-linear test.

If a label kernel is present, first compare its dimension and factor it out. Any comparison descends and any quotient comparison lifts by splitting both kernels and using an arbitrary isomorphism between them. Include the basis changes and the freely chosen kernel determinant when reconstructing the triples. For full label generators include the independent kernel general linear group and all additions from the quotient to the kernel, generated by elementary operations. Zero-dimensional modes reduce directly to zero tensors with independent invertible actions.

## 6. Restricting the orbit computation by equations

Two refinements can be used together. They also apply to a different linear space of parameters with an exposed triangular action and a polynomial-time equivariant map to matrices. Only coverage of the required matrices and invariance of the restrictions are needed. A polynomial list of separate invariant subsets may be processed independently, charging the sum of the counts. Overlap does not matter.

* If a source support is **not** contained in a sum or intersection from Section 3, impose the corresponding noncontainment on the target. For example for a rank-one slice whose column is outside the span of earlier columns, try only columns outside the corresponding target span. A linear space with one subspace removed admits exact prefix extension by solving the prefix equations and checking that the resulting affine space is nonempty and not contained in the removed space. Independent such conditions on the column and row factors are handled separately in a concatenated basis.
* In general the test $PQ\in B(V')$ consists of quadratic equations. Exact rank can be expressed by auxiliary one-sided inverses of $P,Q$. Add any further invariant conditions on the image. For a finite-domain presentation of these equations and auxiliary choices, place each constraint at the earliest variable in an elimination order. At each step test the assignments of the next variable and all its remaining neighbors, making these neighbors a clique. Send to the earliest remaining neighbor the table recording whether some value of the eliminated variable succeeds. This is exact by existential elimination since each incoming table represents a disjoint set of already eliminated variables. The total number of assignments tested is the sum over the elimination steps of the products of domain sizes in these bags. The bound works for every prefix test by taking parameters in flag coordinates and adding unary pins. One may therefore charge **only orbits of the constrained factors** if this additional work per prefix is affordable.

For the latter refinement one can derive extra conditions from the pinned comparison itself. Add variables for the entries of $f,g,h$ and their inverses, both inverse identities, previous pins, the comparison equations and $B(fv_j)=PQ$. Take the linear span up to any fixed degree $d\ge2$, repeatedly adjoining variable multiples of the intersection of the span with degrees below $d$. Intersect the final span with polynomials in the factor variables alone. These necessary equations cost polynomial time and leave all genuine factor choices. Their common zero set is invariant under the group used for the orbit calculation. Indeed a target automorphism fixing the previous labels acts by left composition on the forward comparison matrices, by right composition with the inverse on their inverse matrices, and linearly on the factors. It preserves the span of the defining equations and so also its degree closure and the intersection. The independent intermediate change of basis leaves $PQ$ unchanged. This gives a computable intermediate restriction when exact elimination of the comparison variables is too expensive. True existence at a final retained label is always checked by ordinary TI.

## 7. Unordered hidden matrix positions

The following family illustrates why counting orbits of factor pairs can be effective. It permits arbitrary incidence patterns, and the classes that determine the flag and the candidate sets can be recovered from the pencil. Suppose in some unknown bases the slice space has the form
$$
 M=\langle y_i\otimes z_j:(i,j)\in E\rangle\subseteq Y\otimes X^*
$$
where $(y_i)$ and $(z_j)$ are bases and $E$ is any subset of the grid. The following procedure recognizes this condition and gives a polynomial bound for the restricted algorithm. It does not use a graph matching algorithm. The application illustrates the orbit argument, independently of other ways to solve this structured family.

### 7.1 Recovering bases

Compute the two algebras
$$
 L=\{a\in\operatorname{End}(Y):(a\otimes1)M\subseteq M\},
 \qquad R=\{b\in\operatorname{End}(X^*):(1\otimes b)M\subseteq M\}
$$
by linear equations. Write $S_i=\{j:(i,j)\in E\}$. The matrix unit taking $y_j$ to $y_i$ belongs to $L$ exactly when $S_j\subseteq S_i$, and these units span $L$ by testing each generating tensor. Group together equal supports, calling their spans $Y_C$. Order classes so that strict supersets come later. Then $L$ is a block triangular algebra with full diagonal matrix algebras and arbitrary blocks from each class to every strict superset. Its radical consists of those strictly increasing blocks by nilpotence and semisimplicity of the quotient. The same description holds for $R$ with the two sides interchanged.

Compute these quotients by the decomposition algorithm of Section 5. Lift their primitive central idempotents to complete orthogonal systems of idempotents. Here are explicit details. Work successively in the corner complementary to the already lifted idempotents, sandwiching a preimage by the complementary idempotent. If $a^2-a$ is in the radical, then $a^{p^t}$ is idempotent for $p=\operatorname{char}k$ and $p^t$ at least the nilpotency index, by taking this power of $a^2-a$. It lifts the same quotient idempotent. Use the remaining complement as the last idempotent. Its image and those of the other idempotents give the class spaces. Any two such lifts $e_i,f_i$ with corresponding residues are conjugate by the unit $\sum_i f_i e_i$, which is one modulo the radical and intertwines them. Thus the spaces recovered are simultaneously the images of the original classes under a unit of $L$, and likewise under a unit of $R$. Such units on either side preserve $M$. Arbitrary basis changes within the original classes preserve it as well, since a pair of classes is either completely joined or completely unjoined.

Choose bases inside the recovered spaces. Test directly that the coordinate products lying in $M$ span it. This verifies the promise, and the preceding argument proves success whenever it holds. Use these products as the source slice basis. A feasible target has the same property. The partial order of supports is read from the recovered grid.

### 7.2 Restricting each new line

Write $Y_{>C}$ for the sum of the class spaces corresponding to strict supersets of the support of $C$. Any comparison transports $L$ by conjugation, permuting the central idempotents modulo the radical. The lifting argument just given shows that every nonzero vector in class $C$ must map into
$$
 (Y'_{D}\oplus Y'_{>D})\setminus Y'_{>D}
$$
for its matched target class $D$. The projections to $Y'_D$ of images of independent vectors of $C$ remain independent. Indeed a single unit congruent to one modulo the radical brings all transported class spaces to the chosen ones. These assertions hold also on the row side.

Earlier rank-one pins give both factor lines uniquely, regardless of the scalar chosen in a factorization. In each target class the previously seen distinct column lines have independent leading projections by feasibility. Repeated source lines must be matched to their previously seen target lines. For a fresh column line try each target class $D$, requiring a vector in $Y'_D\oplus Y'_{>D}$ with projection outside the span of these earlier projections in $Y'_D$. The same rule applies to rows. These conditions allow exact prefix extension by Section 6. They cover every genuine next label even though no class permutation has yet been computed.

### 7.3 Bounding the orbit counts

Choose the target basis in each class by first completing the independent earlier projections to a basis. Replace the earlier projections by their actual representatives, including their strict-superset components. The resulting global change is a unit of $L$ by its allowed block positions and invertible diagonal. In these adapted coordinates the algebra still has the same block pattern. In particular the previously seen lines are coordinate lines. Do this separately on both sides, arranging the class order as before, and form the unitriangular subgroups in these bases. This is a polynomial construction from the current pins.

The target subgroup $U$ contains, independently on either side, every lower unitriangular matrix in the corresponding multiplier algebra fixing the previously seen vectors. Indeed these matrices preserve $M$ and the previous products, and injectivity provides the label action. Each class cell in Section 7.2 is invariant under $U$. For this last assertion, the group of all self-comparisons normalizes the corresponding multiplier algebra and therefore permutes its classes modulo the radical. A lower unitriangular matrix cannot send a class to a different one in this permutation. On every basis vector its coefficient at that vector is one, so the assigned class must precede or equal the original class in the order by the cell condition. A permutation with this property is the identity. The span excluded in the leading class is preserved since previous lines are fixed.

For a fresh vector, select its first nonzero **fresh** coordinate in the leading class, ordering the fresh coordinates before the previously seen ones inside that class. This coordinate exists by construction. Allowed lower elementary additions from it can clear all later coordinates of the class and all strict-superset components. These additions fix every previously seen vector. Thus in each chosen class there are at most $(q-1)\dim Y'_D$ orbits for this factor. A repeated line needs at most $q-1$ values. The row bound is identical, and the two sets of operations act independently, so the product bound is polynomial. This proves the claimed guarantee at every prefix, including every completion needed for generators.

Even in the full square grid of side $s$, the first rank-one label has $(q^s-1)^2/(q-1)$ possible images and their linear span has dimension $s^2$. Orbit enumeration on the two factor spaces handles this in polynomial time. In the triangular grid a line in the class with smallest support can have arbitrary components in every strict-superset class, again yielding exponentially many choices.

The use of an orbit computation after tensor restrictions has a recent parallel in [Sun's class-two group algorithm](https://arxiv.org/abs/2611.05920). The bounds here concern pencils over a fixed field in dense coefficient representation. They depend on the orbits at the actual pinned comparisons and give no bound on general finite-group isomorphism.
