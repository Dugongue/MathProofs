# Unambiguous comparison from large defining-characteristic subgroups

Let $X\in A\otimes B\otimes C$ be a dense three-tensor over an explicit $k=\mathbb F_q$ of characteristic $p$. First assume that $C^*\longrightarrow A\otimes B$ is injective. This identifies the ordinary stabilizer $H$ with a subgroup of $\mathrm{GL}(A)\times\mathrm{GL}(B)$. For its individual projections $G_i$ on these spaces $V_i$, set

$$
 R(X)=\prod_{i=1}^2 [\mathrm{GL}(V_i):G_i]_p,
 \qquad t=\log_q R(X).
$$

The subscript takes just the $p$-part. The index of the joint image can have a much larger $p$-part. No generators are supplied.

**Theorem.** For each fixed polynomial budget $B_0\ge1$ in the explicit length, the condition $R(X)\le B_0$ has a UP test. On two inputs meeting this condition there is a unique polynomial-time transcript computing the exact comparison count, including zero, both for ordinary comparison and with prescribed nonzero determinants. Thus both GL and SL comparison are in promise $\mathrm{UP}\cap\mathrm{coUP}$ on this class. The positive and negative languages with the two membership tests conjoined are individually in UP. The theorem also applies after concise reduction, measuring the indices there.

There is no complete reducibility, field-size or mode-dimension bound. The condition restricts the stabilizers. For the flag transports the proof uses only the elementary width-one algorithm of [Widths](Widths.md) for polynomial-size fields. For larger fields it uses the triangular section arithmetic of [Panels](Panels.md). There is no assumption about membership in $M$.

## 1. A short list and a maximality test

Guess one pair $z$ of complete flags on $A,B$ in unique row-reduced encodings. Compute

$$
 P=H\cap(U_{z_1}\times U_{z_2}),
$$

where $U_F$ is the upper unitriangular group of a flag. This and all prescribed complete-flag transports use the induced third flag of [Panels, Section 1](Panels.md). Write $P_i$ for the projections. Test that the product of indices in the two unitriangular groups is at most $B_0$. This already implies the desired condition on $H$.

A $p$-group $S$ of matrices in dimension $d$ with loss $u=\binom d2-\log_q|S|$ fixes at most $q^{2u}$ complete flags. If its common fixed space has dimension $m$, there are at most $q^{2(m-1)}$ first lines. In the action on the quotient by such a line, the kernel has size at most $q^{d-m}$, since the difference from the identity maps into the line and vanishes on the fixed space. The loss drops by at least $m-1$. Induction proves the bound. This also gives an enumeration by linear equations with polynomial overhead per answer, since every partial choice extends and a one-dimensional fixed space requires no field enumeration.

Enumerate all pairs fixed by $P$. Compute their strict groups in $H$. Reject if any is larger than $P$. This test is exact. Every containing Sylow subgroup fixes such a pair and is then the whole strict group of that pair. Conversely a Sylow cannot be enlarged. Henceforth $P$ is Sylow, its projections are Sylow, and the computed loss is $t$. Every listed pair has the same strict group $P$. The list has size at most $R(X)^2$.

In particular we can test an arbitrary flag pair for being fixed by **some** Sylow, with immediate rejection if the initial budget fails. This test makes no further guesses of flags.

## 2. The cost of an irreducible exception

There is an absolute constant $c>0$ such that for $J\le\mathrm{GL}_b(q)$ irreducible with $b\ge2$,

$$
 \mathrm{SL}_b(q)\not\le J
 \quad\Longrightarrow\quad
 \binom b2-\log_q |J|_p\ \ge c b^2.                     \tag{1}
$$

For unbounded $b$, an imprimitive decomposition into $a\ge2$ blocks of size $h=b/a$ gives $\log_q |J|_p\le a\binom h2+a$ by the wreath product order. In the primitive case adjoin the scalars. This preserves the $p$-part, and for large $b$ cannot introduce $\mathrm{SL}_b$ by perfectness. The enlarged group is primitive over the prime field. A scalar $\lambda$ moving a block would make $1+\lambda$ send a nonzero block vector into two blocks, and any scalar-invariant decomposition is over $k$.

Apply [Jaikin-Zapirain and Pyber, Proposition 5.7](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n2-p04-p.pdf#page=18) as in the [primitive block argument](../GraphCertificateTransport/Tensor.md). Unless the order is $q^{O(b)}$, up to index $q^{5b}$ we have a natural alternating or classical group acting on a tensor factor of dimension $h$ over $E\supseteq k$, with $wh\mid b$ for $w=[E:k]$. The field in that proposition contains the scalars because they are central and lie in the generalized Fitting subgroup. An alternating group costs at most $(h+2)!$. For a classical group defined over $K\subseteq E$, the defining-characteristic parts in logarithms to base $|K|$ are bounded by $\binom h2$ for the linear group and $h^2/4+O(h)$ for symplectic, orthogonal and unitary groups (using the quadratic field of the natural module in the unitary case). These are the standard classical order formulas, see D. E. Taylor, *The Geometry of the Classical Groups*. Thus even the linear case costs at most $b^2/4+O(b)$ in base $q$ if $w>1$, $h<b/w$ or $K\ne E$. The remaining linear case contains $\mathrm{SL}_b(k)$. This proves the uniform quadratic gap for sufficiently large $b$.

For clarity we prove an auxiliary fact in **all** degrees. If $q>3600$ and the loss is less than $1/2$, then $J$ contains $\mathrm{SL}_b$. Put a Sylow subgroup in upper unitriangular form. Its intersection with each elementary upper root has more than $\sqrt q$ elements by the index bound. Let $L$ be generated by all $J$-conjugates of these partial root groups. It is normal and irreducible. Indeed the original partial groups generate a $p$-group with common fixed space exactly the first coordinate line. Every simple $L$-submodule contains that line. The sum of the simple submodules is $J$-invariant, hence the whole module, and distinct simples would have zero intersection.

Fix one original group $1+suf$ with $u$ a column, $f$ a row and $fu=0$. There exists $g\in L$ with both $fgu$ and $fg^{-1}u$ nonzero. Take a word $w$ with $fwu\ne0$ by irreducibility. In the concatenation of the words for $w$ and $w^{-1}$ vary every parameter separately over its partial root set. Each polynomial is nonzero by setting one half to identity. Their product has degree at most two per variable since a transvection and its inverse are linear in the parameter. Successive univariate interpolation gives the assertion.

The two partial groups at $u$ and $gu$ act as opposite partial root groups on their span and fix the complementary intersection of the two kernels pointwise. They generate the full special linear group on that plane. Indeed by [Dickson's list as given by Giudici, Theorems 2.1–2.2](https://arxiv.org/pdf/math/0703685#page=3), the projective image cannot lie in a point stabilizer, a torus normalizer, a proper subfield group or an exceptional subgroup. The fixed points differ and the latter three possibilities have $p$-part at most $2,\sqrt q,60$ respectively. Perfectness lifts projective surjectivity. This supplies the whole original root group. Repeating gives the full upper unitriangular group, which by irreducibility and [Panels, Section 2](Panels.md) forces $\mathrm{SL}_b$.

This settles bounded degrees as $q$ grows. In the finitely many remaining cases zero loss would again force $\mathrm{SL}_b$ by the same panel argument. Decreasing $c$ to a positive rational at most $1/4$ proves (1).

## 3. Which changes of flags suffice?

Fix for the proof any composition series of the two $H$-modules separately. Some pair on the list refines both series, by triangularizing the $p$-actions on their grades. Work at such a pair. Each grade is a consecutive interval of basis positions. Disjoint intervals in either space have independent diagonal upper unitriangular coordinates in the ambient strict group. Consequently the sum of losses on their induced images of $P$ is at most $t$ across the two spaces. This uses only the two individual ambient indices, by projecting **separately** in each space.

Ignore one-dimensional grades, which have no choices of flag. Call a grade of dimension $b\ge2$ exceptional if its image omits $\mathrm{SL}_b$. The sum of $b^2$ on these grades is at most $t/c$ by (1) and Sylow surjectivity. Call the remaining grades simple when $\mathrm{PSL}_b(q)$ is nonabelian simple, and small for $b=2$ with $q=2,3$. On both kinds the projection of $P$ is a full unitriangular group, so its fixed flag on that grade is unique.

### Simple grades

Take the image of $H$ on the grade actions, using projective images on the simple and small grades and full matrices on the exceptional ones. Let $D$ be the last term of its derived series. This perfect normal subgroup acts trivially on small grades, whose projective groups are solvable, and projects onto each simple $\mathrm{PSL}$, by perfectness and the abelian diagonal quotient. On these simple coordinates its image is a product of diagonal copies on disjoint classes, with possible twists by isomorphisms. Indeed on adjoining a coordinate to a subdirect product, the kernel over the previous coordinates maps either onto the new simple group or trivially. In the latter case a surjection from the previous product factors through one member because the images commute and are normal.

Intersect $D$ with the kernel on exceptional grades to get $K$. Its image in the product of diagonal copies is a normal subgroup, hence a subproduct (commute a nontrivial coordinate with its simple factor). Call the retained classes free. On a free class the whole diagonal simple group acts with every other grade flag fixed. On an omitted class every element trivial on the exceptional grades acts projectively trivially, since its commutators with $D$ lie in $K$. Here the centralizer of $\mathrm{PSL}$ in $\mathrm{PGL}$ is trivial. A lift centralizing projectively would act by a scalar character on $\mathrm{SL}$, trivial by perfectness, and the elementary matrices have scalar centralizer.

Within a class the conjugation actions of an element of $H$ on its simple factors correspond under the diagonal identifications, since $H$ normalizes $D$. Thus its projective action on one grade determines that on all others. The dimensions coincide by the $p$-parts $q^{\binom b2}$. The projected Sylow groups of $P$ correspond, as they act by inner automorphisms. Full flags are identified with Sylow subgroups of the simple group. The flag tuples obtainable from the starting tuple in a free class therefore correspond to a single arbitrary flag. Each panel move induces a panel move in every copy. Indeed an isomorphism matching the Sylows matches their normalizers and the atoms above the normalizers by [Panels, Section 2](Panels.md), which applies modulo scalars. The full set of such panel moves connects the flags, by adjacent elimination or sorting relative to a reference flag.

### Small grades

These require a separate argument even when there are many copies. The permutation actions on the $q+1$ lines are $S_3$ for $q=2$ and $A_4$ or $S_4$ for $q=3$, by the faithful projective action and the orders. They are affine actions with a regular translation group $W_j$ of order $3$ or $4$, respectively. Use the current lines as zeros. The linear groups are $C_2$ on $\mathbb F_3$ and $C_3$ or $S_3$ on $\mathbb F_2^2$. Thus each $W_j$ is a simple module for $H$ under conjugation. Partition them by module isomorphism type. In each class the linear parts correspond, so the actions of $P$, which fix the zeros, determine each other.

Project $H$ onto exceptional and small grades together. In this image take the kernel on the exceptional grades, and for $q=3$ intersect it also with the product of the alternating groups on the small grades. Denote the resulting normal subgroup by $M_0$. Put
$$
 W=\prod_j W_j,\qquad J_0=M_0\cap W .
$$
We have $[M_0,M_0]\le J_0$ because the quotients of $S_3$ and $A_4$ by translations are abelian. The subspace $J_0$ splits across the isotypic classes, since it is a submodule of a sum of simple modules. Explicitly each simple summand of the submodule can have nonzero projections only onto copies of its own type.

Let $P^0$ be the kernel in $P$ on all exceptional grades. Call a small class active if $P^0$ has nontrivial image in one, hence every, coordinate of that class. An element $a$ witnessing this maps into $M_0$ (a $3$-element is even). On this class it acts linearly without nonzero fixed vectors, also modulo the class part of $J_0$ by averaging over the coprime cyclic action. On this quotient every element $g$ of $H$ fixes zero. Indeed the image of $a^{-1}gag^{-1}$ belongs to $M_0$ and commutes with $a$ modulo $J_0$, so fixes its unique fixed point. It follows that $gag^{-1}$ fixes zero, whence $g$ fixes zero there. Thus all attainable line tuples on an active class are precisely translates by the class part of $J_0$.

These translations can be realized leaving every other flag unchanged. Lift the pure class translation from $J_0$ to $H$. It fixes exceptional grades, hence omitted simple classes. Correct all free simple classes by $K$, using the matching of flags in those classes. This proves the assertion without requiring a splitting of any extension of $H$.

### Consequence for orbits

Group the exceptional grades, the omitted simple classes and the inactive small classes together as the residual grades. Within the orbit of the starting pair, the following choices form a Cartesian product.

* Each free simple class chooses one flag, with the corresponding flags in its other copies.
* Each active small class chooses one tuple in its translation orbit.
* The residual grades choose one tuple in their joint orbit.

Indeed each of the first two types can be changed independently, so we can also cancel all their changes when realizing any residual tuple. The assertion holds as well for the set of **all** refinements of these series fixed by some Sylow, with the last factor now allowed to be a union of orbits. To see this, conjugate the fixing Sylow back to $P$. All the flags outside exceptional grades are then forced by $P$, and the independent changes just proved work for every choice on exceptional grades because the correcting elements act trivially there.

## 4. Locating a polynomial list of changes without knowing the series

We now show how to find enough changes at each listed pair, before the composition series are known. Work for now with $q\le\max(3600,B_0^2)$, so field enumeration costs polynomial time. A window of length $b$ is any consecutive interval of $b\ge2$ positions in either flag. On such a window the subquotient action on upper unitriangular matrices is a homomorphism. Mark the internal cuts of the following windows.

1. Take every window where the corresponding projection of $P$ has loss at least $c b^2$.
2. Form $P^*$ by requiring identity on every window of step 1 simultaneously. Take every window on which $P^*$ acts trivially.
3. In each mode separately take the windows where the action of $P_i$ is determined by its action on some disjoint window of that mode. This is the test that the kernel on the latter acts trivially on the former.

All tests use triangular group operations, including taking the kernels of subquotient actions by successive upper diagonals. For step 1 a fixed rational $c$ permits comparison of integer powers. We need only the existence of such an absolute constant for the polynomial-time theorem.

Here are bounds including spurious marks. In step 1 greedily take longest disjoint windows, discarding all intersecting a chosen one before continuing, separately in each mode. The sum of squared chosen lengths is at most $t/c$. All discarded windows lie within the corresponding chosen window extended by its length on each side. Consequently the union of their triangular entry sets and those of the chosen windows has size at most $9t/c$. This bounds both the number of marked cuts and $\log_q[P:P^*]$, since the entries in the union specify the joint image.

The sum of individual losses of the two projections of $P^*$ is at most $t+18t/c$. In step 2 all entries in the union of triangular windows are zero. Their number is bounded by this sum, by counting possible matrices.

For step 3, where the determining window is earlier, reveal columns left to right. Every upper entry in the determined window is forced by earlier columns. Thus the union of such triangular entry sets has size at most the individual loss, again counting possible matrices. Where the determining window is later, use rows from bottom to top. This bounds step 3 by $2t$ across both spaces. Each cut corresponds to an adjacent entry. In particular the union of marked cuts has size $O(t)$.

For a pair refining the composition series, step 1 covers the exceptional grades. Hence $P^*\le P^0$. Step 2 covers every omitted simple and inactive small grade. The **sum of squared dimensions** on all residual grades of dimension at least two is $O(t)$, by disjointness and $b^2\le4\binom b2$. Within each free or active class repeated in a mode, every copy there is covered by step 3. This uses determination on $P_i$, since $P$ projects onto $P_i$ and projective equality among unitriangular matrices implies equality. Their summed squared dimensions are again $O(t)$.

Enumerate all subsets of marked cuts, allowing additionally at most one arbitrary extra cut in each mode. Replace the refinements inside the resulting runs of consecutive selected cuts arbitrarily, leaving the other cuts fixed. For a run of $b-1$ cuts charge $b^2$. Retain only selections with total charge at most $L(t+1)$ for a fixed sufficiently large absolute $L$, for instance $1000(1+1/c)$. There are polynomially many selections. Enumerating refinements by adapted bases costs $q^{O(t+1)}$ per selection, polynomial here. Remove duplicates. This neighborhood includes

* every simultaneous residual change,
* every single free-class panel move in all its copies,
* every change of one active class tuple.

Indeed the covered runs inside distinct grades are separated by unselected grade boundaries, and a class occurring just once in a mode needs at most one additional cut there for its indicated move. Knowledge of the series was used only to prove coverage.

## 5. Recovering the stabilizer and selecting exactly one pair

For every $P$-fixed pair compute the full stabilizer of that pair inside $H$, and one transporter from that pair to each attainable neighbor inside $H$, using the width-one algorithm. Pool all these generators and transporters. They generate exactly $H$.

Indeed consider a starting pair refining composition series as in Section 3. A subgroup containing its pair stabilizer and one element for each indicated change contains **every** element effecting each such change, by the coset property. Hence it realizes the full orbit. For the simple factors, the panel changes at the starting flag together with its stabilizer suffice. One may transport the same panels along any path already realized by the subgroup, since an invertible map carries the panels at one flag to all the panels at its image. For the active and residual factors all choices from the starting tuple were already included. More explicitly, the subgroup contains the independent moves proved in Section 3, including a lift changing only the residual tuple for each of its possible values. These can be applied first, followed by adjustments of the other classes which act trivially on the residual grades. Orbit equality and containment of the pair stabilizer prove the assertion. Every operation at every other listed pair contributes only true elements of $H$.

There is now a particularly simple canonical choice of composition series. Every $H$-invariant subspace occurs as a cut of some $P$-fixed flag, by triangularizing the subspace and quotient. Filter the list of cuts by invariance under the pooled generators. This gives exactly the same subspace set for any starting Sylow. Starting at zero take a minimal strict enlargement in this set, resolving ties by the fixed ordering of reduced bases, and repeat in each mode.

Require the guessed pair to refine these two canonical series. Order the grades by mode and then position. On each grade fix the reference flag induced from the coordinate flag as in [Panels, Section 2](Panels.md). Give a grade flag a key consisting of its inversion number against this reference followed by its unique encoding. The inversion number is that of the permutation of successive intersection jumps described there. Use the lexicographic list of grade keys for the pair.

Reject if any neighbor refining the same series and fixed by some Sylow has a smaller key. Use Section 1 to test this condition, without a guess about the neighbor. This selects exactly the global minimum. Indeed by the product statement of Section 3 each free simple class is minimized by setting its first grade to the reference flag, which forces the other copies. If that first grade is unsorted, changing its line at a descent to the first induced reference line swaps the two labels and reduces the inversion number by one. The matching panel changes in all copies are in the neighborhood. For an active class or the residual tuple one may replace the entire tuple by its minimum, also within the neighborhood. If no improvement occurs, every factor is minimal in the ordering restricted to its positions, which gives the unique global minimum even when the positions interleave. Existence follows from Sylow triangularization on the canonical grades.

## 6. Exact orders and comparisons

No decomposition of the diagonal group needs to be computed for counting. Starting at the selected pair, process the canonical grades in order. For grade $j$ we need the size of the orbit of its flag under the subgroup of $H$ preserving all earlier grade flags. Use the attainable neighbors from Section 5 agreeing on all earlier grades. Count distinct grade flags there, with the following rule. If **every** one-cut alternate on that grade occurs, use the full flag count
$$
                       \prod_{i=1}^{b}\frac{q^i-1}{q-1}.
$$
This rule is sound since the group acting on this grade then reaches all adjacent flags and thus, by transporting panels, the connected flag graph. Otherwise use the number of distinct grade flags seen.

For a free simple class the first grade has all these alternates, and any later copy is forced. For an active or residual grade every possible choice with earlier grades fixed occurs already by making just the corresponding tuple change. This proves the rule. The product of the orbit sizes is the index of the pair stabilizer by successive orbit-stabilizer. Multiply by the prescribed-flag stabilizer order to get $|H|$. Its determinant image has polynomial size here and is generated by the determinant triples of the pooled generators. Division by the image order gives the homogeneous determinant kernel order.

On the target side enumerate all pairs fixed by the selected target Sylow. Compare the selected source pair against every such target pair with the required determinants. If a comparison exists, it conjugates the source Sylow onto a target Sylow. All target Sylows lie in the homogeneous determinant kernel since the determinant group has order prime to $p$. Conjugacy there permits a correction preserving the specified determinants and carrying the source Sylow to the selected target Sylow. The resulting flag pair is on the list. Conversely any successful test is a genuine comparison. Return zero if all fail and otherwise the appropriate source group order. In particular no multiplicity from choosing a successful test enters the transcript.


## 7. Large fields and concise reduction

Suppose $q>\max(3600,B_0^2)$. Then $t<1/2$. The list in Section 1 consists of one pair, since at every step two fixed dimensions would cost at least one unit of loss. Every invariant subspace must therefore occur in that pair. In particular it refines any composition series. Section 2 implies that all grades of dimension at least two contain the special linear group in their image. There are no small or exceptional grades. All simple classes are free. No class occurs twice in a single mode, since the triangular entries on one copy would be determined by a disjoint copy, costing at least one unit of loss.

It follows from Section 3 that the orbit on either mode separately consists of all refinements of the composition series. Within a fiber over the first flag, the second choices are arbitrary refinements on the unpaired grades and forced on the paired ones. All Sylow-fixed pairs lie in this one orbit, since each Sylow fixes only one pair.

Use the mobility tests and counts of [Panels, Sections 4–5](Panels.md). We justify the hypotheses needed for those tests even though the projections here need not be full unitriangular. Every first-mode cut inside a simple grade has either all alternates available alone or each alternate available with its unique corresponding alternate on one second-mode panel, by Section 3. The stabilizer of the pair acts equivariantly on those paired panels. For a specified first alternate its stabilizer inside the pair stabilizer acts nontrivially on the paired panel and fixes the corresponding alternate. Indeed the free diagonal simple group realizes the determinant-one diagonal with entries $s,s^{-1}$ on a basis adapted to the two lines, with $s^2\ne1$, and identity elsewhere on that grade. Its action on the paired panel is conjugate as a permutation. These are precisely the facts used for the affine fixed-point test. Cuts between grades are invariant. After fixing the first flag, unpaired second cuts can be tested by a single alternate alone.

Thus reference sorting, first on the first mode and then in its fiber, keeps exactly one pair. The product of full flag counts on mobile intervals in these two selections counts all Sylow-fixed pairs. Multiplication by the comparison count for the selected pairs is valid even with prescribed determinants, by conjugacy in the homogeneous kernel and uniqueness of the pair per Sylow. All arithmetic transcripts, including for zero counts, are as in the cited sections. When comparing inputs use a common budget and length for the two sides, checking any separate tighter budgets directly.

Finally one can pass to the three minimal supporting spaces, which are the images of the opposite contractions. Every comparison carries them to their counterparts. Reject dimension mismatches. In a mode with support dimension $s$ and complement dimension $r>0$, drop that determinant requirement on the support and multiply counts by $q^{rs}|\mathrm{SL}_r(q)|$ if a determinant is prescribed, or $q^{rs}|\mathrm{GL}_r(q)|$ otherwise. Indeed the off-diagonal shear is free and the complement map can supply any determinant. For $r=0$ retain the requirement with the basis corrections. Zero tensors are immediate. This proves the theorem.

## 8. A family with growing loss

Fix an odd $q$. In the space of upper triangular $d$ by $d$ matrices require zeros at $(1,2),(3,4),\ldots,(2h-1,2h)$, where $2h\le d$. Use the tensor of inclusion of this space in the matrix space, taking the third mode dual to the included space. The allowed matrices form an algebra. Its upper unitriangular units act independently on the left and right, giving $R\le q^{2h}$. In fact equality holds.

For a nonzero column factor $v$ let $D(v)$ be the space of row factors $w$ with $vw$ in the included space. If the last nonzero position of $v$ is $i$, the allowed columns start at $i$ with a possible deletion at the paired position. For a pair $a=2j-1,b=2j$, the locus
$$
 \dim D(v)\ge d-b+1
$$
together with zero is the union of the two spaces $\langle e_1,\ldots,e_{a-1},e_a\rangle$ and $\langle e_1,\ldots,e_{a-1},e_b\rangle$. Indeed a vector ending at $b$ qualifies exactly when its $a$ entry vanishes. The union determines its two maximal linear subspaces. Every projected $p$-group preserves both since $p$ is odd. It thus preserves the paired block boundaries and acts trivially on the two-dimensional quotient between the intersection and sum. For unpaired positions after the last pair, the analogous dimension thresholds give the ordinary initial spaces. The same argument for rows with order reversed bounds the other projection. The identical two-space test applies to each reversed pair and unpaired initial positions give ordinary initial spaces. Consequently each projected $p$-order loses at least $h$ powers of $q$, as asserted.

Taking $h=\lfloor\log_q d\rfloor$ for large $d$ gives unbounded indices within the polynomial budget, in three growing modes. The invariant proper initial segments have no invariant complements across a block boundary because of the independent upper shears. Thus this example also lies outside complete reducibility.


## 9. A mixed bound with just one large projection

The same argument improves [Widths, Theorem 2](Widths.md). It is enough there to require
$$
 [\mathrm{GL}(V_1):G_1]_p\le B_0
$$
in place of a full first Sylow. Keep the hypotheses on the second projection. In particular for a second Sylow $S$ its intrinsic flag $Y=F(S)$ has width $w$ with $q^w$ polynomial. If $s$ denotes the number of second Sylows, there are exactly $s^2$ accepting words on positives for either comparison, and none on negatives. When $s=1$ we get exact counts with unique transcripts. These statements use the flag transport bound in [Widths](Widths.md). The elementary version suffices with $q^{w^2}$ polynomial.

**Proof.** Guess $Y$ and a complete first flag $F$. Compute the strict kernel $P$ on both sets of grades inside $H$. Require $Y=F(P_2)$ in the intrinsic flag notation and require the first projection of $P$ to meet the index budget. Check every complete first flag $F'$ fixed by $P_1$ by Section 1. For each require
$$
             |\operatorname{Stab}_H(F',Y)|_p=|P|.
$$
Use the **full** stabilizer order here, as a larger group might act nontrivially on the second grades. The test certifies a Sylow of $H$. Indeed if a larger $p$-group contains $P$, the normalizer of $P$ in it strictly contains $P$. This normalizer preserves $Y$ by equivariance and fixes some listed first flag by triangularization. This contradicts the test. The converse is immediate. Genuine Sylows with the indicated flags are the strict kernels since these kernels are $p$-groups containing them.

For a fixed passing $Y$ put $L=\operatorname{Stab}_H(Y)$. It contains a Sylow of $H$, and all its Sylows are therefore Sylow in $H$. Their second projections equal the same $S$, since $G_2$ intersected with the strict group on $Y$ is a $p$-group containing $S$. Hence their intrinsic flags are all $Y$. The first projection of $L$ has the full $p$-order of $G_1$. Apply Sections 3–6 to the **single** module $V_1$ for $L$, keeping $Y$ fixed in every transport. The proof only uses subquotient actions on the moving modules. In particular all neighborhood and orbit arguments hold with one module, the pair stabilizers include any kernel of the first action, and the test just given replaces Section 1 for candidate first flags. This yields exactly one first refinement per $Y$, as well as $|L|$ and its determinant image.

Every second Sylow occurs, and distinct ones give distinct intrinsic flags by strict intersection. To compare two selected choices, enumerate all first flags fixed by the selected target first Sylow projection, keeping the selected target second flag. The determinant-preserving Sylow adjustment of Section 6 proves that every pair of choices works on a positive input. This gives the asserted number of words. When $s=1$, $L=H$ and Section 6 gives the count. $\square$

