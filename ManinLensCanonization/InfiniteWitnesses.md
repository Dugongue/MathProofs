# Choice and canonical witnesses in the Manin–Lens realizations

The deposited conservative square and one-register strip give full marked witness spaces, uniformly and with computable forward and inverse maps. The cyclic cover gives a retract of the relative homotopy-class space. This note determines the represented choice and lexicographic canonization problems obtained from those results. It also gives a cyclic-cover version with effective names for the homotopy classes.

## 1. One fixed program for all negatively named closed sets

Let \(\mathcal N=\mathbb N^{\mathbb N}\), and let \(C_{\mathcal N}\) denote closed choice on Baire space. Its input is an enumeration of basic cylinders whose union is the complement of a nonempty closed \(A\subseteq\mathcal N\). Its output is any point of \(A\). A Weihrauch reduction here uses one call to the target choice problem with computable preprocessing and postprocessing. The latter may also use the original input.

Fix a computable coding of finite sequences by positive integers. Use binary input \(x\) to stream unary records \(0^j1\). A completed record with \(j>0\) names a forbidden cylinder, and \(j=0\) is a no-op. Let \(A_x\) be the set of \(y\) that avoid every forbidden cylinder completed in \(x\). The set of pairs \((x,y)\) with \(y\in A_x\) is effectively closed. A violation is witnessed jointly by a finite binary prefix containing a complete record and a finite prefix of \(y\). Every negative name for a closed set can be put on this visible tape computably, using no-ops to fill idle output positions. Conversely, \(x\) allows effective enumeration of the forbidden cylinders.

Use this one relation in the planar construction and its scalar analogue. On the square fix the program mark once, supply the first-axis binary code \(x\), and seek a recurrent point in the marked vertical fibre. The second axis encodes \(y\) by
\[
U(y)=0^{y(0)}1\,0^{y(1)}1\cdots.
\]
The interpreter is the deposited closed-relation verifier: it requires infinitely many completed blocks while checking that each forbidden record seen so far is avoided. Returns to the one fixed slab are exactly the infinitely many successful tests. The marked point and the full orbit determine each other, with recovery at time zero. The Cantor gap coding computes the binary digits from a fast Cauchy name of the ordinate, and the unary decoder computes each successive coordinate of \(y\) when its delimiter appears.

For the scalar construction fix the strip, the initial mark, and the same closed relation, and supply the observed stream \(J(x)\). This stream is computable from \(x\) by the deposited level serialization and fixed-width binary framing. Parse positions follow one selected node at each level, and every marked infinite lift uniquely determines the node choices and the unary branch. Conversely a branch determines the parse and every clock load from its next factor endpoint. Each finite segment can therefore be computed from \(x\) and finitely many branch digits. Use product names for integer trajectories and restrict observations to the image of \(J\). The framing supplies a computable inverse from observed names to visible tapes. A fixed past marker gives the same conclusions for the indicated two-sided lifts.

**Theorem 1.** For these fixed programs, the task of finding any marked recurrent witness is Weihrauch equivalent to \(C_{\mathcal N}\). The same holds for finding any marked scalar lift on its coded observations.

To obtain a dynamical input from a closed set, write its negative name on the visible tape. Decode any witness back to its \(y\). Conversely enumerate the forbidden cylinders from the visible tape, call closed choice, and build the recurrence witness or the integer lift from the result. These reductions hold on the promised nonempty fibres, and use the deposited exact descriptions of the entire marked witness spaces. The inputs here may be arbitrary binary or Baire names. In particular, a finite natural-number index for a computable tree is a special case.

## 2. Least branches and the relativized hyperjump

For an oracle \(p\in\mathcal N\), let \(A_e^p\) range over all negatively enumerated closed subsets of \(\mathcal N\) using oracle \(p\), by a fixed effective list of oracle enumerators. Allow partial enumerators and collect every forbidden cylinder they actually emit. Define
\[
H(p)(e)=\mathbf 1_{\{A_e^p\ne\varnothing\}}.
\]
This is a standard form of the relativized hyperjump up to complementation and the choice of complete indexing. The usual effective analytic normal form shows its completeness. A negative closed set also has a tree presentation: for each finite string \(s\), reject it if a forbidden prefix was seen by stage \(|s|\) and is a prefix of \(s\). This is a \(p\)-recursive prefix-closed tree with precisely the given branches.

For a nonempty closed \(A\subseteq\mathcal N\), there is a unique lexicographically least branch \(\lambda(A)\). At every position choose the least natural number extending the current prefix to a cylinder meeting \(A\). The infinite sequence lies in \(A\) by closedness. With \(H(x)\) and the original name \(x\), these extendability tests can be answered uniformly for \(A_x\). Intersect the negative name with the candidate prefix cylinder and query the appropriate coordinate of \(H(x)\).

The matching reduction uses one always nonempty closed product for each oracle \(p\). This is Marcone's interleaved-tree argument for the leftmost-path principle expressed with negative closed names. At stage \(j\) of its coordinate order insert a bit \(b_j\), followed by one new digit from each track \(u_i\) for \(0\le i\le j\). Thus \(b_e\) occurs before all digits of \(u_e\), and each track is read in order. [Marcone, Theorem 6.5 and its proof](https://arxiv.org/pdf/math/9408204#page=17)

Impose
\[
 (b_e=0\ \wedge\ u_e\in A_e^p)
 \quad\text{or}\quad
 (b_e=1\ \wedge\ u_e=0^\infty)
 \qquad\text{for every }e.
 \tag{1}
\]
This gives a closed set \(P^p\) with a uniformly \(p\)-enumerable complement. Failures of (1) are detected by finite information, using the oracle enumerations for the closed-set clauses. Every \(P^p\) contains the same computable fallback, with all bits one and all tracks zero. For the least branch, when \(b_e\) is first reached, no previous digit restricts its track. Choices on all tracks are independent. Thus \(b_e=0\) is extendable exactly when \(A_e^p\ne\varnothing\), and
\[
H(p)(e)=1-b_e.
\tag{2}
\]
The index of the coordinate of \(b_e\) is computable from \(e\).

**Theorem 2.** Selecting the marked recurrent witness or scalar lift with lexicographically least decoded branch is Weihrauch equivalent to \(p\mapsto H(p)\). This remains true for the lower reduction restricted to inputs whose fibre contains the above computable fallback in branch coordinates.

For the upper reduction use the hyperjump to compute the least branch, then form its actual witness with the deposited map. For the lower reduction enumerate the complement of \(P^p\) on the visible tape and read (2) from the returned witness. On the planar construction with the increasing Cantor digit convention \(0<1\), canonization is literally maximization of the second coordinate. At the first unequal Baire digit, the smaller entry puts a \(1\) earlier in the unary stream. Hence unary coding reverses the lexicographic order, and positive affine marking preserves the reversed order of the ordinates. In particular the greatest ordinate exists on every nonempty fibre of this program, even when that fibre is not closed in the square. For the scalar system the order used here is explicitly the order on the decoded branches.

Let \(p=0^\infty\) in (1). One computable marked input in each realization has a computable ordinary witness, while its designated canonical witness has Turing degree exactly \(H(0^\infty)\). The degree upper bound uses the extendability algorithm, and the lower bound uses the computable coordinate readout (2). This conclusion concerns the specified canonical order.

## 3. High-probability recurrence with a hyperjump-hard greatest point

There is a strengthened planar example using the deposited realization of all effectively \(G_\delta\) relations on the binary axes. Fix \(k\ge1\). Reserve the top witness cylinder \([1^k]\), and declare every point outside it to be recurrent. Inside it use the binary code
\[
 1^k\,0U(y)(0)\,0U(y)(1)\,0U(y)(2)\cdots,\qquad y\in A_x.
 \tag{3}
\]
The forced zero positions describe a null closed subset of the cylinder. The requirement of infinitely many delimiters is effective \(G_\delta\), and forbidden prefix violations are effectively open on the coded carrier. Thus the prescribed recurrent relation, including the outside clopen part, is effective \(G_\delta\) and is realized by one fixed program marking of the same square map for this \(k\). Equation (3) preserves the order of the unary streams. Every point in the top cylinder lies above every point outside it under the increasing Cantor convention.

Use the computable visible tape enumerating the complement of \(P^{0^\infty}\). Its section is nonempty on both parts. It has a displayed computable ordinary witness outside the top cylinder. Fair-coin sampling of literal second-axis bits returns a recurrent point with probability exactly \(1-2^{-k}\), since the hard part is null. Its greatest recurrent ordinate comes from the least branch in the top cylinder and has degree exactly \(H(0^\infty)\). This is a statement about fair-coin measure on the witness Cantor coordinates. It does not condition planar Lebesgue measure on a Cantor fibre.

There is an exact oracle threshold even for a randomized procedure trying to output the designated greatest point with positive probability. Let \(B\) be any deterministic oracle. Suppose an algorithm with access to \(B\) and a fair-coin tape outputs on this computable input a name of the greatest point with positive probability. Postprocess valid names to read the branch. The event on which the whole correct branch is produced has positive probability and is measurable, because giving each finite correct output prefix is an open condition on the coin tape. Some finite coin cylinder has conditional probability greater than \(1/2\) for that event. This follows by approximating a positive-measure event in measure by a clopen set, then using one of its constituent cylinders. Fix such a cylinder in a deterministic procedure. For each branch digit, enumerate enough finite coin computations to find the unique value attained on a subset of this cylinder of conditional measure greater than \(1/2\). Halting with that digit is effectively open relative to \(B\), so its measure has approximable lower bounds. The search terminates, and every digit is thereby computable in \(B\). Equation (2) gives \(H(0^\infty)\le_T B\). Conversely such an oracle computes the designated greatest point and can ignore the coin tape. This is the usual positive-probability computability argument applied to the marked point name. [De Leeuw, Moore, Shannon and Shapiro](https://www.jstor.org/stable/j.ctt1bgzb3s.8)

The same majority argument applies to the scalar canonical lift and to the index-based planar problem for a recursive tree family. Given finite indices for computable inputs, a fixed oracle above \(H(0^\infty)\) suffices uniformly for minimum-branch selection, since extendability is uniformly analytic in the index and a tested prefix. The single computable input from (1) forces that oracle for any such solver.

### Transfer to a compact strictly convex Hamiltonian energy surface

The separate Hamiltonian construction realizes the same balanced prefix table as the return map on the phase-zero page of a fixed strictly convex smooth Hamiltonian in \(\mathbb R^4\). On its fixed compact energy level, the marked page embedding and its projection inverse are computable. The embedding retains the two ordinary planar coordinates. During the fixed observation phase the planar rotating coordinate is constant and one full phase advances it by exactly one table step, so the flow-recurrence condition is identical on every marked input. It follows that Theorems 1–2 and the \(1-2^{-k}\) example hold also for marked Hamiltonian starting points on that level, with the canonical point maximizing the original second planar coordinate. The same transfers hold for the Reeb flow on the level, since its positive time change preserves arbitrarily late visits. [Strictly convex Hamiltonian construction](HamiltonianRealization.md)

## 4. Effective cyclic-cover readout and section

Use the cyclic cover of the common-tree construction, indexed by a uniformly recursive tree family. A map name supplies, on request, a rational piecewise-linear sphere-valued uniform approximant on any finite block window with error at most \(2^{-m}\) for a supplied \(m\). Regard the sphere as a fixed rational triangulated polyhedral sphere. The representation names every continuous map since each finite window admits arbitrarily close simplicial approximants with finitely subdivided target. A homotopy-class name is any such name for an extension in the relative class. Use compatible finite triangulations of the block pairs and the port identifications, with the standard signed degree maps chosen once as effectively produced PL maps. This is a representation by local approximations of actual maps.

**Theorem 3.** With these names the branch-space retraction in the cyclic-cover construction is computable and has a computable section. Thus, for this indexed family on extendible inputs, finding any relative extension class and finding any branch are mutually reducible by uniform oracle procedures. The canonical class obtained by the section from the least branch has exactly that branch's information.

For readout, on each protected core use an approximant close enough that the sphere restriction is homotopic to the true restriction, by a fixed positive uniform homotopy radius on the sphere. Restrict to the triangulated core after finite subdivisions and compute its degree by simplicial homology. The readout is invariant under relative homotopy and therefore descends to classes in the represented space. The successive degrees give the deposited machine history. To read one tree guess, evaluate the finitely many further blocks needed to reach it. The finite countdown and the termination of each finite verification ensure that every requested guess is reached.

For the section, choose the deposited history with fixed feeder past and countdown zero. A branch computes its states and auxiliary values on each finite window. Auxiliary integer witnesses can be chosen by a fixed enumeration and finite checking of the local transition equations. To fill a block, use the prescribed PL maps on its ports and, at the marked block, also on the protected marking. Degree maps for each integer are obtained by searching simplicial sphere maps of that degree on successively subdivided domains. Such a map exists by the ordinary simplicial approximation theorem. The prescribed maps on the full port and mark union can be made simplicial by a finite domain triangulation refining the prescribed pieces. Relative simplicial approximation gives a simplicial extension on some iterated barycentric subdivision relative to the prescribed subcomplex, because the deposited local continuous extension exists. Search those subdivisions and all vertex maps into the fixed target triangulation for the first valid extension. The search halts on every admissible local tuple. It fixes the prescribed maps exactly, so the resulting blocks agree on the interfaces under the chosen gluing. Fold across the double as in the deposited construction. Each finite window is now computably supplied by its block maps with a common refinement, and can be used for its own uniform approximant. These searches make the topological section effective. [Zeeman, relative simplicial approximation](https://doi.org/10.1017/S0305004100037415)

The indexed lower example from (1) applies directly when the cover uses a universal enumeration of primitive recursive trees, or by including the single resulting tree as one extra index when choosing the uniformly recursive family in the common-tree construction. For \(p=0^\infty\), bounded simulation of the forbidden-cylinder enumeration gives such a primitive recursive tree with exactly the same branches. For an arbitrary fixed \(\Sigma^1_1\)-complete index family, completeness of nonemptiness alone need not supply an index with that particular branch space. The computable retract assertion holds for whichever recursive family the cover realizes. The canonical homotopy class here means the output of the fixed section at the least readout branch. Other classes may have the same readout.

## Scope and sources

The effective arbitrary-choice and hyperjump equivalences use the whole marked square and scalar witness spaces, with the binary data supplied as names. The cyclic cover result is for an indexed family and uses the specified compact-window quotient representation. A continuous retract alone supplies neither its computable section nor a description of all classes. No assertion is made about unmarked orbits, arbitrary observations outside the causal encoding, or selecting relative homotopy classes in another representation.

The Manin–Lens deposit proves the exact marked conservative recurrence, scalar lift, and topological cyclic-cover retract. Its measure classification concerns the mass of the recurrence fibre. The related countable-channel work establishes the closed-choice degree of exact inversion for its probability-law representation. The additional conclusions here are the corresponding witnessed dynamics reductions, their hyperjump-level canonization, the fixed high-probability section with a hyperjump-degree greatest point, and the effective version of the cyclic-cover retract. [Undecidable connectivity by rational curves on a fixed smooth projective variety, §§15–19](https://hexagonmath.org/2612.00539v1) · [Countable-channel inversion](https://github.com/Dugongue/MathProofs/blob/1ed82931c99a742bd6638b188622a4f25108553b/CountableChannelInversion/CountableChannelInversion.md)

Closed choice and its reducibility conventions are standard in computable analysis. The relative hyperjump identification uses the effective analytic normal form, and the probability argument above is given directly. [Brattka, de Brecht and Pauly](https://arxiv.org/abs/1002.2800) · [Kleene, Arithmetical predicates and function quantifiers](https://doi.org/10.1090/S0002-9947-1955-0070594-4)

Verification status. Written proofs with the stated deposited constructions and classical approximation theorem. No Lean claims.

