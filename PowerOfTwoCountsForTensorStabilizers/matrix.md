# Small conjugacy classes and the remaining defining-characteristic case

## 1. A wider reduction

Use the model and conclusions of [the generalized Fitting argument](algebra.md). In particular $p$ is the characteristic of the input field $k$, $G=H/O_p(H)$ acts faithfully in dimension $n$, $F=F(G)$, and the relevant simple groups $T_i$ are the direct factors of the socle of $C_G(F)/Z(F)$. Their quasisimple lifts are $K_i$. Write $\mu(S)$ for the least faithful permutation degree of a nonabelian simple group $S$.

**Theorem 1.** The unique optimum, order recovery at the optimum and $\mathsf{EP}$ conclusions of the generalized Fitting argument hold if, for every $i$, at least one of the following is satisfied on positives.

1. $\mu(T_i)$ is at most a fixed polynomial in the input size. No permutation action or bound on the order of $T_i$ need be given as input.
2. $K_i$ has one of the large-component realizations of [the preceding theorem](algebra.md), including its natural special linear, paired and symplectic cases.

In the first alternative there is no restriction on the given matrix realization. By Section 2 below this alternative automatically handles alternating and sporadic groups and simple groups of Lie type in characteristic different from $p$. For Lie type in characteristic $p$ it also covers the case where $q^r$ is polynomially bounded, with $q$ the group's defining field size and $r$ its absolute Lie rank.

In particular it suffices that the stabilizer have **no nonabelian composition factor of Lie type in the input characteristic**. The actual hypothesis only concerns the displayed socle. Solvable series, centers, other subquotients and the number of independent components incur no separate promises. The conclusions apply to both ordinary and determinant-constrained tensor comparison. The condition is on the stabilizer after homogeneous constraints.

We use two elementary size implications with specific inputs from finite simple group theory, followed by a new certificate. No recognition algorithm for a hidden simple group from its tensor invariants is used.

## 2. Two bounds on classes

For a nonabelian finite simple group $S$ let
$$
       X_b(S)=\{x\ne1:|x^S|\le b\},\qquad m(S)=\min_{x\ne1}|x^S|.
$$
Here the conjugacy classes are taken **inside the single simple group**. There are absolute constants $C,c$ such that
$$
         |X_b(S)|\le C (b+1)^c,\qquad
         \mu(S)\le m(S)\le C(\mu(S)+1)^c .                       \tag{1}
$$
The left inequality for $m$ is the faithful conjugation action. We give the other bounds to specify the dependence on the classification.

For groups of Lie type use [Liebeck and Shalev, Theorem 1.10](https://www.ma.imperial.ac.uk/~mwl/chardeg3.pdf#page=5) at exponent two. The sum over conjugacy classes of the inverse squares of their sizes is bounded uniformly. Indeed the large-rank conclusion covers ranks above a fixed cutoff, and at each of the finitely many lower types the fixed-type conclusion applies as the field grows. Finite exceptions cause only an absolute constant. Hence there are $O(b^2)$ classes of size at most $b$ and $O(b^3)$ elements in them.

For $A_m$, a permutation of support $j$ has symmetric class size at least $j!/j^{j/2}$. On its support the centralizer size is $\prod_{i\ge2} i^{a_i}a_i!\le j^{\sum a_i}\le j^{j/2}$ for cycle multiplicities $a_i$. There are also the choices of support, and an alternating class has at least half the symmetric size. The bound $j!\ge (j/e)^j$ therefore forces $j=O(1+\log(b+1))$ for a class of size at most $b$. At a given $j$ there are at most $2\cdot 2^j$ possible alternating classes by counting ordered compositions as an upper bound on partitions. This proves the first estimate. A three-cycle has class size at most $m^3$, and $m\le\mu(A_m)$ by order. Sporadic groups and bounded exceptions can be absorbed into the constants.

For Lie type over $\mathbb F_q$ of rank $r$, we use only the coarse consequence
$$
                 q^r\le C_1(d+1)^{c_1}                            \tag{2}
$$
of the [Landazuri–Seitz cross-characteristic degree bounds](https://deepblue.lib.umich.edu/bitstream/handle/2027.42/22240/0000676.pdf%3Bsequence%3D1#page=2), for a nontrivial irreducible projective representation of degree $d$ outside the defining characteristic. The bounds grow at least as $q^{\epsilon r}$ up to absolute constants in the classical families, and as a positive power of $q$ in each exceptional family. Only this growth, allowing all bounded exceptions, is needed. In particular take a nontrivial complex constituent of a faithful permutation representation of degree $\mu(S)$.

For clarity, the unbounded-rank estimate can also be seen directly without sharp degree tables. A projective representation embeds $S$ in the linear group of its endomorphism space by conjugation. In the classical families one has an embedded special linear group of dimension $l$ proportional to $r$ over $\mathbb F_q$, using a pair of opposite totally isotropic spaces and inverse transpose on the opposite space, or a proper coordinate block in linear type. In unitary type one may use matrices over the subfield. In orthogonal type the image lies in the derived isometry group by perfectness for $l\ge3$. If the map to the simple quotient has scalar kernel the following subgroup and its indicated action still inject there. The elementary abelian row subgroup of order $q^{l-1}$ has all nontrivial characters conjugate by the complementary $\mathrm{SL}_{l-1}(q)$, by trace duality and transitivity on nonzero vectors. In cross characteristic it acts diagonally over the closure and some nontrivial character occurs. Thus $d^2\ge q^{l-1}-1$.

In the same unbounded-rank families there is a nonidentity element represented by a matrix differing from identity by rank at most two, using an elementary addition in the indicated linear subgroup. In dimension $D=O(r)$ over a field of size at most $q^2$ its conjugates number at most $q^{8D}$, since rank-at-most-two differences are products of a $D$ by two and a two by $D$ matrix. Passing to the simple quotient can only reduce this bound. In bounded rank the group orders themselves are $q^{O(1)}$, by the usual order formulas, for instance [Grizzard, Tables 1 and 2](https://sites.lafayette.edu/grizzarr/files/2017/10/table.pdf). In every case $m(S)\le(q^r)^{O(1)}$ up to constants. Together with (2) this proves (1), using the classification of finite simple groups.

For the automatic applications, some simple module constituent over the algebraic closure of the action of $K_i$ on the graded space is nontrivial. Otherwise the image would be unitriangular and could not be a nontrivial perfect group. On that constituent the center acts by scalars, and the projective image cannot be trivial by perfectness. This gives a faithful projective action of $T_i$ of degree at most $n$. Apply (2) for cross-characteristic Lie type. For $A_m$ use the faithful conjugation representation on the endomorphism space of dimension at most $n^2$. In odd characteristic take the commuting double transpositions on disjoint four-sets. In characteristic two take the commuting three-cycles on disjoint triples. A faithful representation of an elementary abelian group in coprime characteristic has dimension at least its rank, by simultaneous diagonalization and separation by the characters present. Thus $m\le4(n^2+1)$. This proves the asserted automatic bounds.

## 3. A canonical description from small classes

Choose a fixed polynomial cutoff $b$ sufficiently large by (1) for the promised permutation degrees, also covering every simple order below the cutoff for the direct matrix descriptions in [the generalized Fitting argument](algebra.md). Fix a polynomial cap on $|X_b|$ from (1). A sufficient condition for this section alone is that every component outside the direct matrix descriptions have $X_b\ne\varnothing$, with the size cap valid for all components. No minimum degree has to be computed.

Instead of listing a whole simple quotient $S$, use a nonempty conjugation-invariant subset $X\subseteq X_b(S)$. The intention is to force the entire $X_b(S)$ by a final score. For a component $D$ with quotient $S=D/Z(D)$ take the sorted matrix set
$$
               B_X=\{[\tilde x,\tilde y]: x,y\in X\}
$$
where tildes are any lifts. It has size at most $|X|^2$ and is independent of lifts. It generates $D$. Indeed $X$ generates the simple group by normality. The lifts therefore generate modulo the center, and removing that center by taking commutators gives the whole perfect group. More explicitly the group generated by $B_X$ is normal in $D$ by conjugation invariance, and the quotient is abelian because it is generated by commuting lifts together with the center.

Here are checks for arbitrary guesses.

1. Guess a sorted set $B$ of distinct matrices with cap the square of the cap on $X$ and let $D$ be the subgroup generated by it. Require the generators to be in the graded group and to permute $B$ by conjugation. The permutation image $\Sigma$ on $B$ is precisely $D/Z(D)$ because $B$ generates. Test that this image is nonabelian simple by a polynomial-time permutation group composition series, as in [Luks](https://www.cs.uoregon.edu/frames/reports.php?report=TR-1985-007). Thus no multiplication table of $\Sigma$ is required.
2. Guess $X$ as a sorted list of distinct nonidentity permutations in $\Sigma$ and check membership, the size cap, and invariance under the generators. Check each orbit size on the list is at most $b$. Because the set is invariant this tests actual class size. Obtain one lift of each listed permutation by permutation group sifting with words evaluated on the corresponding matrices. Check $B=B_X$ by all those commutators. This equality forces $D$ perfect since its generators are commutators in $D$. It also ensures that for a given $D$ and intrinsic subset of its quotient there is exactly one such code. No lift is separately counted.
3. Obtain generators of $Z(D)$ as follows. Use a point stabilizer chain for $\Sigma$ on $B$, recording lifts of all the transversals as matrices. For each original generator compare it with the lift obtained by decomposing its permutation into transversals and keep the central discrepancy. At each level use every generator of the current point stabilizer chain and every transversal at that level to form Schreier generators of the next stabilizer. Compare these matrices with the products of deeper lifted transversals given by their permutation sift, keeping all central discrepancies. Here one can use as level generators the union of transversals there and below. The number of comparisons is polynomial in $|B|$. The collected discrepancies generate the kernel. Indeed modulo them the original generators are products of lifted transversals. At each level Schreier rewriting moves a word fixing the current point to a product of deeper transversals modulo those same discrepancies. Iterating to the trivial permutation group proves the claim. The discrepancies are central, so no additional normal closure is needed.

All lifts can be tracked by straight-line programs in the ordinary stabilizer chain algorithm. For example close partial transversals by sifting the original generators and the Schreier generators, restarting on a missing entry. A failed sift fills a previously empty transversal position. Once the tests pass, Schreier's lemma proves completeness down the chain. Recording products as matrices avoids any expansion of a long word. Fix all choices by the input order. This also supplies the membership and permutation operations used below.

## 4. Transport, quotient and score

Use two kinds of component codes. The first is Section 3. The second consists of the large matrix descriptions of the preceding theorem. A direct matrix code scores zero for its class-list length. We allow overlap of eligibility. For every candidate require pairwise commutation, all center tests and all compatibility tests with $Y,D_{\rm large},A,L$ from that theorem. Here $D_{\rm large}$ denotes the large-prime part of $G_0\cap A^\times$ called $D$ there. The component product is $K$. Let $N_0$ preserve the Fitting data and transport the unordered component codes, preserving the kind and carrying each class list to the matched one. This is a subgroup containing $KYL$, since each $X$ is internally conjugation-invariant. Check class-code transport by matching the conjugated sets $B$ and then the lists $X$ using the induced bijections of those sets. The other components commute with each set. Distinct components cannot be equal because they commute and are nonabelian.

Use the same Fitting labels and direct matrix labels as before. For a class-code component use **its set of matrices $B$ itself** as a labelled permutation domain, tagged by the component. Let $\rho$ be the action on these combined labels and put
$$
                         \Lambda=\rho(KY).
$$
The group $L$ acts trivially. The image $\Lambda$ is computed by the known generators of $K$ and $Y$. In particular there is no need to enumerate all conjugates of a generating pair of an exponentially large simple quotient.

For the true components, with the complete lists wherever they are nonempty, $N_0=G$. Indeed the cutoff and class selection are intrinsic. When a class list is empty the direct matrix hypothesis supplies the other code, and those descriptions are intrinsic under the ambient conjugations as in the preceding theorem. The inverse image of $\Lambda$ is exactly $KF$. To verify this, first multiply an element of that inverse image by a suitable element of $KY$ so it fixes every label. It then centralizes each class-code component because it fixes all its matrix generators. On the direct matrix components its action is inner by the previous label calculation. Remove those inner actions by multiplication by elements of the corresponding components, which act trivially on all labels. The remaining subgroup of the pointwise kernel centralizing $K$ is normal in $G$. Its action on $F$ has nilpotent image and fixes $Z(F)$ by [the Fitting calculation](counting.md). The kernel on $F$ is contained in $C_G(K)\cap C_G(F)=Z(F)$. This subgroup of the pointwise kernel is therefore nilpotent and contained in $F$. The reverse inclusion $KF\le\rho^{-1}(\Lambda)$ follows from $F=YL$.

For the coset normalization of [the preceding proof](algebra.md), the only new operation is normalizing transport on a class-code component modulo right multiplication by that component. Order its source set $B$ and take the tuple of images of its elements in the target matrix set. The entries are distinct. Right multiplication permutes them by exactly $\Sigma$. Select the least tuple by a point stabilizer chain and realize the chosen permutation by a lifted word. Distinct entries make the minimizing permutation unique. Equality of normalized tuples means equality of the conjugations on the entire component, so corrections differ only by the component center. Across components this leaves precisely the same residual ambiguity as before, absorbed by the tested containment $Z(K)\le YD_{\rm large}$. Normalize finally by $Y$ on the translated algebra subspace. Each feasible code represents one coset modulo $KYL$ and has attainable label bijections $\beta\Lambda$. All these tests also work between two candidate systems.

Use the canonical permutation subgroup $\Pi$ containing $\Lambda$ with generator checks modulo $\Lambda$. Retain the certified order divisor
$$
 M=|P|\,|Y|\,|D_{\rm large}|\,|K/Z(K)|\,[\Pi:\Lambda].
$$
For class-code components the simple order in this formula is obtained directly from the permutation chain. The divisor proof holds verbatim with $N_0$ because $\rho^{-1}(\Lambda)$ contains $KYD_{\rm large}$. Use the four successive priorities of the preceding theorem, then maximize the sum of the class-list lengths. The true data reach $M=|H|$ by the kernel calculation. Equality forces preservation of the entire candidate system, and the original priorities force $O_p(H)$, the full Fitting subgroup and the intrinsic layer successively by the same normality, divisibility and perfectness arguments. For this layer, each list has cardinality at most that of its own $X_b(T_i)$. The true data attain the sum of all the bounds. Thus every nonempty full list is forced by the new priority. For each remaining component the direct matrix description is forced. The source code is unique, including all generator cosets by $\rho^{-1}(\Lambda)=KF$.

Concatenate the two optimal scores and retain the unique cross code for which the least bijection of $\beta\Pi$ belongs to $\beta\Lambda$. As before, feasibility is checked on the actual graded comparison coset, so negatives have no witnesses at any score. This proves Theorem 1 by the [unique optimum conversion](../UniqueScoresAndIsomorphism/structure.md). $\square$

## 5. A faithful special linear image on a simple section suffices

**Theorem 2.** One may add a third alternative to Theorem 1. Fix a polynomial-size functorial representation of the graded general linear group, including the original representation as a direct summand. The functor must have explicit polynomial-time actions on maps, including the maps between the two graded spaces. For example take the direct sum of all mixed tensor powers of bounded total degree with the original module. Write $\Psi$ for it. Put
$$
       A_i=k[\Psi(K_i)].
$$
It suffices that **one** simple matrix factor of $A_i/\operatorname{rad} A_i$ have the property that the induced projection maps $K_i$ isomorphically onto $\mathrm{SL}_d(E)$ inside $M_d(E)$, $d\ge3$. There is no condition on the other factors or the radical of $A_i$. Even the original representation with arbitrary additional constituents can therefore be used, and the required section need not be supplied.

**Proof.** For a candidate component $D$ guess the echelon basis of its algebra $A_D$ in the functorial space and the echelon basis of its radical. Check the ideal equations, nilpotence by successive multiplication, and semisimplicity of the quotient by full matrix decompositions with the unique arithmetic conventions of [the matrix-coordinate proof](algebra.md). A nilpotent ideal with semisimple quotient must be the radical. Use the quotient in its fixed echelon coordinates. Mark a nonempty subset of the simple factors claimed to have the stated property. For every marked factor with its fixed matrix coordinates guess a matrix on the **original** graded space lifting each elementary addition $x_{ij}(a)$ at a prime-field basis element $a$ of $E$.

Require each lift to belong to the graded group, to act by $\Psi$ in $A_D$ and to have the claimed projection. The following relations verify an actual section. For each fixed $i,j$ check commutation and $p$th powers one, thus defining the additive parametrization for every $a$ by its coordinates. On pairs of basis parameters require
$$
 \begin{aligned}
 [x_{ij}(a),x_{kl}(b)]&=1 &&(j\ne k,\ i\ne l),\\
 [x_{ij}(a),x_{jk}(b)]&=x_{ik}(ab) &&(i,j,k\text{ distinct}).
 \end{aligned}
$$
Here $[x,y]=xyx^{-1}y^{-1}$ and the equations are on the lifts. The first family extends by additivity. The right side of the second commutes with both root subgroups by the first family, so the second extends by biadditivity. These are the finite-field Steinberg relations for type A in matrix degree at least three. We use the finite-field presentation, for example [Rehmann, Theorem 1.1 and Remark 2](https://www.math.uni-bielefeld.de/~rehmann/Publ/trieste_notes.pdf#page=7). The group with these relations maps isomorphically to $\mathrm{SL}_d(E)$ over a finite field. Universality of a central extension at exceptional small fields is not required. Thus the lifts give a homomorphism whose composite with projection is identity. Its image is a verified quasisimple subgroup isomorphic to the indicated group.

All elements of the projected special linear group can be written in these generators by elimination, with binary powering on additive parameters. For a diagonal pair use
$$
 w(t)=x_{12}(t)x_{21}(-t^{-1})x_{12}(t),\qquad
 w(t)w(-1)=\operatorname{diag}(t,t^{-1})
$$
on the pair, with the same construction at any indices. Signed row swaps and such pairs suffice with additions. Membership in the lifted subgroup is tested by projecting the proposed map after applying $\Psi$, checking determinant one and comparing the lifted elimination word with the proposed original matrix. Require all marked factors to give the same subgroup by mutual membership on generators. Recompute its functorial algebra and require equality with $A_D$. For fixed $D$ and marked factors there is no choice in any lift since each projection is injective. Center generators lift from the scalar roots of degree $d$ by the same elimination.

Require transport to preserve this kind of code and carry the marked factor set to the target marked set. Algebra and quotient transport are obtained by conjugation by $\Psi(g)$ and all group equalities are checked by the generator tests. For a feasible subspace representative differing from an actual map by a unit centralizing $D$, the functorial action of that unit centralizes all of $A_D$. Hence checking transport and the induced labels needs no lift through the graded section test.

Use on **every marked factor** the special linear matrix identification labels of [the generalized Fitting argument](algebra.md), with their field and determinant classes. These form a polynomial list. The pointwise kernel induces an inner automorphism of $D$ by faithfulness of even one marked projection. To normalize a transported component modulo inner automorphisms, take the first marked source factor and normalize its transported matrix identification as there. The resulting required right correction in the special linear projection has a lift by the elimination formula. Its ambiguity is exactly the center. All label, coset and order arguments therefore continue to hold.

After the original layer priorities maximize the sum of the class-list lengths as before, then the total number of marked factors of this new kind. The full intrinsic sets of eligible factors are preserved under conjugation by functoriality, so the true choices attain these simultaneous maxima. The class code is forced whenever possible. On the remaining components with eligible factors the second maximum forces this new kind with every eligible factor marked. All other components use the direct descriptions. This proves uniqueness and Theorem 2. $\square$

## 6. What remains

This reduces the outstanding structural case to quasisimple components of Lie type in the field characteristic, with superpolynomial minimum permutation degree and matrix realizations outside both the direct descriptions and Theorem 2, in the precise family sense of Theorem 1. A promise of polynomial degree on the other components does not require supplying generators or even the degree. All components meeting the hypotheses may occur together. For general defining-characteristic embeddings, the existence of a small abstract presentation would not alone prove uniqueness of a certificate in its actual matrix coordinates. The result is a sufficient condition and gives no lower bound for the excluded case.
