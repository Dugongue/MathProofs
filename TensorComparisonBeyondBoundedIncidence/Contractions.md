# Detecting connected reflections without tangent curves

## 1. A sufficient test on a line decomposition

The geometric procedure for finite-field tensor comparison can dispense with the curve test of [Descent, Section 8](../TensorStabilizersByFlagsAndWeights/Descent.md). This includes nonsmooth stabilizer schemes in arbitrary characteristic. The idea is to work over a different finite field for each weight difference. One never has to split the whole torus at once.

Use the same explicit dense tensor systems over $k=\mathbb F_q$ and homogeneous stabilizers, allowing repeated and dual slots and prescribed products of determinant powers for comparison. Use $\mathcal H$ for the stabilizer scheme, $H$ for its geometric reduction, $C=H^\circ$ and $U=R_u(C)$. The named dimensions are positive. Put $n$ equal to their maximum.

**Theorem 1.** Suppose that in every named space we have a direct sum of geometric lines permuted by $q$-Frobenius. Compute $T$ as the connected reduced subgroup of the independent line scalings preserving the tensors and homogeneous determinant equations, by saturating their exponent rows. Require just that the weights of $T$ be distinct within each named space.

Then $T$ is a rational maximal torus of $C$. We can compute the root directions, the dimension of $U$, and the corrected Frobenius coefficients needed for the comparison and exact counts of [Descent, Section 7](../TensorStabilizersByFlagsAndWeights/Descent.md). The calculations have polynomial bit cost, with no assumption of smoothness, no bound on the lengths of strings of weights along a root direction, and no bound on support incidence. For given lines in compatible fields the group calculation is deterministic. The same unambiguous field conventions as in Descent suffice throughout.

In particular every result in [Compression](Compression.md), [Support](Support.md), [Weights](Weights.md) and the geometric parts of [Graph](Graph.md) that invokes the splitting and curve tests can instead use these line data and the distinctness check, retaining its other hypotheses. For results stated as total algorithms on unmarked inputs, obtain the lines by a fixed procedure, for example [Descent, Section 2](../TensorStabilizersByFlagsAndWeights/Descent.md) stopping at line blocks. Use the indicated default on failure of that procedure or of the checks. Alternatively the lines can be auxiliary input. No correspondence between the two sets of lines is given or required.

There is a genuine distinction between recovering the lines and using them. We do not assert that the splitting algorithm finds such lines on every nonsmooth input admitting them. The smooth guarantee for that step in the earlier proof is unchanged.

For maximality, $T$ is Frobenius stable by construction and every torus containing it centralizes it. Hence such a torus preserves every single line and lies in $T$. The connected centralizer $Z_C(T)$ equals $T$ for the same reason. Choose Frobenius-compatible frames by normalizing the first nonzero coordinate on each line to one. Use one small field per orbit. The proof will work in the original rational frames whenever it is useful to avoid adjoining many different lines.

## 2. A rational triangular group for a single direction

Let $F$ denote Frobenius. Use the integral character lattice of $T$ computed by Smith form. Take any nonzero difference $\beta$ of weights on two lines in one named space. Its orbit length $f$ under the finite Galois action is at most $n^2$ by the action on ordered pairs. Use $K=k_f$ of size $Q=q^f$. Let $\lambda$ be the primitive character on the ray of $\beta$, $S=\ker\lambda$, and $L=Z_C(S)$. Both $\lambda$ and $S$ are defined over $K$.

Group the lines within each space by restriction to $S$. These are affine lists in the character lattice parallel to $\lambda$, in their order along this direction. Frobenius to the power $f$ permutes the ordered lists by order-preserving bijections. A list in an orbit of $j$ lists returns after $j$ steps and all its lines then return individually. In particular all its columns and dual rows are in $k_{fj}$ with $fj\le n^3$. Dual rows on a line can be obtained as in Descent Section 2, using the condition of vanishing on all other lines in separate pairwise composita. Ordering and arithmetic on the character lattice have polynomial bit bounds.

Let $\mathcal N_+$ be the ambient group of strictly upper block changes along these lists, meaning upper unitriangular on each list, with no mixing of different lists. Use $\mathcal N_-$ for the opposite group. They are defined over $K$. For each orbit of lists take independently an arbitrary unitriangular matrix over $k_{fj}$ on its first list and its $F^f$-translates on the others. These are exactly the $K$-rational ambient choices. Elementary shears at a prime-field basis, extended to all lists in the orbit, give polynomially many generators. Compute their matrices in original coordinates by summing the orbit of each elementary matrix. The sums are over $K$.

Put $P_\pm=H\cap\mathcal N_\pm$ on geometric points, taking the reduced structures. These are precisely the two contraction groups of $L$ for the indicated directions. Indeed an element of either intersection centralizes $S$, and conjugating by a cocharacter of $T$ with appropriate sign of pairing with $\lambda$ takes it to the identity in the limit. The resulting curve is in $H$ and gives membership in $C$. Conversely contraction inside $L$ imposes exactly the displayed upper or lower conditions. The cocharacter itself need only be geometric. This argument is independent of the scheme structure of the equations.

We recall the facts used from [Components, Section 4](../TensorStabilizersByFlagsAndWeights/Components.md). For a torus acting on a smooth connected group the centralizer is smooth and connected. For a cocharacter the contraction subgroup is smooth and connected with tangent the strictly contracting weights. This follows by taking homogeneous formal parameters at the identity, and connectedness follows from the contracting curves. Apply this to the **reduced** groups. Put $V=Z_U(S)$. The map
$$
                    L\longrightarrow Z_{C/U}(S)
$$
is onto with kernel $V$, by exactness of torus weight spaces on the tangent surjection and connectedness of the target. Here $S$ is identified with its image since $T$ maps isomorphically onto a maximal torus in $C/U$. The target is reductive of semisimple rank zero or one. The kernel is smooth connected unipotent, by torus centralization in $U\rtimes S$. The contractions map onto the respective target contractions, again by tangent weights. Their kernels $V_\pm=V\cap P_\pm$ are contractions of $V$ and are smooth connected. Thus these surjections hold on $K$-points by [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf). For the structural background see also [Milne, *Algebraic Groups*](https://www.jmilne.org/math/Books/iAG2022.pdf).

It is not necessary that $T$ split over $K$. In semisimple rank one the two opposite geometric root groups are individually stable under $F^f$, since this action preserves the oriented ray of $\beta$. They are the two target contractions. Each has $Q$ rational points since it is smooth connected unipotent of dimension one over the finite field. In rank zero both target contractions are trivial.

## 3. Rational generators in polynomial bit cost

For each sign compute generators and order of $P_\pm(K)$ as the stabilizer of the tensor data inside $\mathcal N_\pm(K)$. The original equations hold on $K$-points exactly when the reduced equations hold, since fields have no nonzero nilpotents. Homogeneous determinant products are automatic inside these groups. We give some detail because enumerating even one additive field image can cost exponential time here.

In any of the representations used below the given finite $p$-group, $p=\operatorname{char}k$, has a simultaneous unitriangular basis over $K$. A nonzero module has nonzero fixed vectors by counting orbits modulo $p$, and one can solve for these and continue on quotients. This applies to the block sum of the named representations and to the single direct sum of all tensor representations. The latter dimension is bounded by the dense input length. Keep a faithful matrix representation for group operations.

Use the unitriangular table of [Components, Section 3](../TensorStabilizersByFlagsAndWeights/Components.md). Order entries by increasing superdiagonal and split each field entry by a prime-field basis. Sift a matrix by stripping powers of stored representatives with first nonzero coordinate one, adding a normalized pivot at any missing position. Close the table under pairwise commutators and $p$-th powers by the same sifting. Every pivot is a group word. At stability the later rows are normalized by each preceding row, whose $p$-th power is a word in later rows. This follows inductively from the central coordinate filtration. Thus the table gives a unique normal form by ordered powers, group membership, compression and order $p$ to the number of pivots. Exponentiation uses repeated squaring. There are polynomially many coordinates and insertions, independent of the numerical value of $p$.

Fix the tensor vector one coordinate at a time, starting at the last coordinate in upper triangular column convention. On the current subgroup the next displacement is an additive homomorphism because all preceding coordinates in this order are fixed. Compute its kernel from generator images by linear algebra over $\mathbb F_p$. More explicitly, take the normal closure within the current subgroup of generator commutators, generator $p$-th powers, and products of generator powers for a basis of the linear relations on their images. This is the kernel since the first two kinds of relations leave an elementary abelian quotient. Compute normal closure by adjoining missing conjugates by generators and their inverses, using the table for membership and compression. Each enlargement strictly increases the number of pivots. Use the resulting subgroup for the next coordinate. The whole calculation is polynomial in the matrix dimensions and $\log Q$.

In particular we obtain the integers
$$
                        d_\pm=\log_Q |P_\pm(K)|=\dim P_\pm .
$$
The last equality is the point count for smooth connected unipotent groups over finite fields by a split filtration and Lang. It uses the true reduced dimension even on nonsmooth input equations.

## 4. Detecting roots by two finite groups

**Lemma 2.** A difference direction contains a root of $C/U$ if and only if the group generated by $P_+(K)$ and $P_-(K)$ is **not** a $p$-group.

In rank zero both groups lie in $V(K)$. In rank one their images contain the two full opposite rational root groups. These cannot generate a $p$-group. One proof is to pass to the adjoint rank-one group over the algebraic closure, where these are opposite translation groups on a projective line. Each nontrivial translation has exactly one fixed point and the two fixed points differ. A nontrivial finite $p$-subgroup of $\mathrm{PGL}_2(\bar k)$ has a common fixed point. Indeed take a central element of order $p$. It has a unique eigenline since the ratio of its eigenvalues is a $p$-th root of unity in characteristic $p$, hence one. Centrality forces every member to preserve that line. The root groups have nontrivial images since a central quotient is injective on root groups. This proves the lemma.

For the decision it suffices to test whether the combined generator list has a common unitriangular basis on every named space. If so the generated group lies in a product of finite $p$-groups. If it is a $p$-group the fixed-space argument finds the bases. This test does not require a general finite matrix group order algorithm.

Each reductive root occurs among the weight differences by the tangent surjection from the reduced group onto $C/U$. Process one choice of $\beta$ per unoriented direction. The corresponding $d_++d_-$ count the dimensions of all tangent weights of $C$ on that direction. The zero weight has dimension $\dim T$ since $Z_C(T)=T$. If $l$ is the number of detected root directions, the reduced root system has $2l$ roots. Consequently
$$
             \dim C=\dim T+\sum_{\rm directions}(d_++d_-),
             \qquad \dim U=\sum_{\rm directions}(d_++d_-)-2l .
$$
Different directions may use different fields in this sum.

## 5. Recovering the actual reflection coefficients

For a detected direction let $R$ be the pure reversal permutation within each list of lines. Every representative $n_*$ in $N_L(T)$ of the nonidentity Weyl element has this permutation, since the reflection preserves each affine list and has slope minus one there. Such a representative exists geometrically by lifting a quotient representative and conjugating the lifted torus back to $T$ in the connected solvable preimage of the quotient torus.

For each generator $a$ of $P_-(K)$ try to factor in the list bases
$$
                     a R^{-1}=U_+ D_0 U_-
$$
with upper unitriangular, diagonal invertible and lower unitriangular factors. Eliminate from the last pivot without swaps. We recall why at least one attempt succeeds and why **any** success returns a connected representative $D_0 R$. This is the factorization argument in [Descent, Section 7.1](../TensorStabilizersByFlagsAndWeights/Descent.md), now applied to generators instead of special curves.

First suppose $a$ has nonidentity image in the negative root group. Such a generator exists by Section 2. Rank-one Bruhat decomposition puts the image of $a n_*^{-1}$ in the product of the positive root group, the quotient torus and the negative root group. Geometrically $V=V_+V_-$. Indeed the three tangent pieces of $V$ under the cocharacter have central piece zero since $Z_U(T)=1$. The product of the two contractions is injective by opposite triangularity and is surjective by counting over all common finite extensions using the two dimensions. Lift the Bruhat factors and put the residual element of $V$ between them, using normality. Absorb its two factors into the opposite contractions, moving the torus past them as necessary. This gives $a n_*^{-1}\in P_+ T P_-$. Since $n_*R^{-1}$ is diagonal, the proposed factorization exists and its uniqueness gives $D_0 R\in T n_*$.

If $a\in V$, the factorization cannot hold. Otherwise $a n_*^{-1}$ has an upper-diagonal-lower factorization in the same lists. On each named space take an $L$-composition series. It consists of coordinate subsets by the distinct weights. The factors in elimination preserve these subsets, since the allowed matrix pattern is transitive and a pivot correction uses only a product of two entries along a two-step path. Thus the factorization passes to the successive quotients in the induced orders. On each quotient $V$ acts trivially by the fixed-vector theorem for unipotent groups and normality. The action there of $a n_*^{-1}$ is the monomial action of $n_*^{-1}$. At least one quotient sees a moved letter, since the permutation preserves the successive subsets and is nontrivial. But a monomial matrix admitting this factorization must be diagonal, by the last pivot and induction. This proves the exclusion.

Each elimination is performed over the individual list field of Section 2. Only the scalar entries of the resulting monomial matrix, recorded separately, are needed. As in Descent Section 7.2, multiply the representatives along a Weyl word carrying the Frobenius chamber back to the chosen chamber. This takes at most $l$ reflections, by successively removing simple descents. A nonzero entry of the product is stored as the list of its factors in their individual fields, so the degree bounds persist. This constructs exactly the connected correction used in the rational count. The Weyl word and the count factors are computed by [Components, Sections 5 and 7](../TensorStabilizersByFlagsAndWeights/Components.md).

The proof has invoked smoothness only for reduced algebraic groups and their indicated structural subgroups. In particular it never identifies the tangent space of the input equations with that of the reduction. This proves Theorem 1.

## 6. A nonsmooth example for both GL and SL

In characteristic two take $V$ with basis $e_0,e_1$, and $W=\operatorname{Sym}^2 V$ with basis $e_0^2,e_0 e_1,e_1^2$. Mark the bilinear multiplication $V\times V\to W$ and the endomorphism of $W$ projecting onto the first basis vector along the other two. The multiplication determines the action on $W$ uniquely. If the columns on $V$ are $(a,c)$ and $(b,d)$, preserving the projection requires
$$
                        c^2=0,\qquad ab=0,\qquad b^2=0.
$$
Indeed these are the unwanted coordinates in the images of the three monomials. The reduced group on $V$ is the diagonal torus, and $c$ is a genuine extra tangent direction. The same happens in determinant one, since the determinant on $W$ is the cube of the determinant on $V$. In both cases the geometric weights on each space are distinct. A polynomial curve in the stabilizer cannot have nonzero $c$ since $c^2=0$ holds identically.

Even in hidden bases the lines can be found over the ground field. The map $v\mapsto v^2$ computed by the table is Frobenius-semilinear. Its inverse images of the image and kernel of the marked projection are respectively the two coordinate lines. Solve by linear equations in squared coordinates, then take unique square roots. Their products give the three lines in $W$. A proposed presentation is checked by its tables. The new procedure gives the true reduced directions, whereas requiring every nonzero input tangent weight to integrate into curves would reject. One may adjoin independent copies on fresh spaces to any family in the theorem, or use the example alongside a graph incidence system. This does not change the comparison of the other factors under the separate GL or SL actions.
