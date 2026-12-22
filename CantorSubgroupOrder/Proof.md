# Third-order arithmetic in the inclusion order of Cantor subgroups

Let $C=2^\omega$ with coordinatewise addition modulo two. Write $\Gamma$ for the universally Baire subsets of $C$, and let
$$
 P=\{H\in\Gamma:H\le C\}
$$
carry **only inclusion**. Let $A$ be standard arithmetic with two additional sorts, all subsets of the natural numbers and all members of $\Gamma$, with the two membership relations. The third sort is restricted throughout.

**Theorem.** In ZFC the first-order theories of $P$ and $A$ translate into one another, without naming parameters in sentences. More precisely, a single first-order condition on a finite tuple in $P$ suffices to interpret a copy of $A$ for every tuple satisfying it. There is such a tuple of Borel subgroups.

For a set forcing extension in which canonical interpretations of ground members of $\Gamma$ belong to the new $\Gamma$, the following are equivalent.

* Canonical interpretation is elementary on $P$.
* The standard inclusion on numbers and reals together with canonical interpretation on the third sort is elementary on $A$.

This concerns formulas with arbitrary ground parameters, including subgroup parameters. No assertion of full Sealing is required for the equivalence.

## Arithmetic from inclusion

Below are instructions for a finite first-order formula. All auxiliary subgroups used as parameters are quantified in the sentence translation.

The bottom is the least element. Nonzero vectors are atoms, since each line over the binary field has just one nonzero point. Include the bottom as the zero vector. Incidence is order. The sum of distinct nonzero vectors is the third atom under their join, which exists since their span is finite. The other cases are immediate. We need no unrestricted join operation.

Choose disjoint subspaces $D,B$ (intersection zero), a second disjoint copy of $D$ and an isomorphism onto it. A linear map between disjoint spaces is represented by a subgroup of their sum whose elements are uniquely of the form $x+f(x)$, one for each input. These are first-order tests using vector addition. Use the copy for endomorphisms of $D$. In the concrete realization take three disjoint infinite coordinate blocks, let both copies of $D$ consist of finite supports on their blocks and take the full product on the block for $B$. Use the coordinate identification on the copies.

Choose $u\in D$ and an injective linear map $T:D\to D$ with $u\notin TD$. Require that no proper subgroup in the order inside $D$ containing $u$ be invariant under $T$. The span of the forward orbit is countable, hence Borel, so it must be $D$. The orbit is independent by cancelling the lowest power of $T$ in a putative relation. Thus $D$ is the polynomial module $\mathbb F_2[t]$ with $u=1$ and $T$ multiplication by $t$. The ordinary forward shift realizes the requirements.

All linear maps out of $D$ into either space have countable graphs in this representation. In particular the endomorphisms commuting with $T$ form the polynomial ring, by evaluation at $u$. Composition and pointwise addition are definable. Identify the ring with $D$ by that evaluation. The powers of $t$ including $1$ are precisely the nonzero polynomials all of whose irreducible divisors equal $t$, by unique factorization. These vectors form our number domain $N$, with successor given by $T$ and addition by polynomial multiplication.

To supply multiplication of indices choose three linear endomorphisms of $D$. Require their joint values on $N$ to be triples in $N^3$, giving the graph of a total single-valued operation on the first two coordinates satisfying the zero and successor recursions for multiplication. This is a finite test. It is realizable by enumerating the triples on the basis, and the recursions determine multiplication because the indices really are standard.

## Reals and sets of reals

Choose a subgroup $J$ of $B$. For $x\in B$ allow a graph $f:D\to B$ with $f(u)=x$. To force its subsequent values, choose a linear endomorphism $L$ of $B$ using a further disjoint copy and identification, and require $fT=Lf$. Existence and uniqueness follow by the basis property. Read bit $n$ of $x$ as one exactly when $f(t^n)\notin J$. Require distinct vectors to have distinct readings and require every trace on $N$ of a subgroup inside $D$ to occur. Every subset of $N$ occurs as such a trace by taking its span. Concretely use the left shift and the kernel of the initial coordinate, splitting off a fourth infinite coordinate block for the copy. All the additional concrete graphs are closed or countable.

One precaution is essential. With arbitrary parameters the reading bijection $b:B\to C$ must respect the pointclass. We give a finite test that avoids having to assume regularity of a projected graph.

For each real represented in $B$ form its prefix vector, the vector whose reading marks the indices of all its finite initial segments under a fixed arithmetic bijection between finite binary strings and numbers. This is definable with number quantifiers. Interpret a subgroup inside $B$ by its trace on these prefix vectors, identifying equal traces. In the concrete coordinate presentation the traces are exactly $\Gamma$, as proved below. In arbitrary presentations the preceding requirements alone need not establish that conclusion. We therefore use the following additional test.

Call a subgroup a hyperplane if it is maximal proper in the order. This means exactly index two. Indeed if the quotient has more than two points, adjoining one outside vector gives a proper larger subgroup, a union of two translates and still universally Baire. Every such hyperplane is clopen. It has the Baire property and is nonmeager by finite index. It is comeager in some nonempty open set, so every sufficiently small translate meets it by the Baire category theorem. Thus it contains a neighborhood of zero.

Require that every vector outside $B$ be separated from it by a hyperplane containing $B$, and that for each number the vectors in $B$ reading zero there be the intersection of $B$ with some hyperplane. Both tests hold for the concrete coordinate blocks. They imply that $B$ is closed and that $b$ is continuous, hence a homeomorphism by compactness.

Consequently every trace is universally Baire by continuous pullback. Conversely let $K(x)$ be the prefix vector of $x\in C$ in $B$. For $E\in\Gamma$ take
$$
 H_E=\operatorname{span}_{\mathbb F_2}\{K(x):x\in E\}.
$$
A sufficiently long prefix separates any one member of a finite distinct family from the others. Hence the vectors are independent and the trace is exactly $E$.

To see that $H_E$ belongs to the order, cover all nonempty sums of distinct prefix vectors by countably many charts. Fix a finite increasing list of distinct strings of the same length in lexicographic order. On the product of their cylinders the sum map is a continuous injection by independence, hence a homeomorphism onto a compact set. Retain those points in the image for which every inverse coordinate belongs to $E$. Each test is universally Baire, since the inverse coordinates on a closed subset of Cantor space extend continuously to the ambient space (extend their clopen bit partitions one at a time). Take the countable union and include zero. This uses only continuous inverse images and countable Boolean operations.

This finishes the interpretation. Prefixes and the arithmetic used to code them are ordinary first-order arithmetic relations. All requirements above are single formulas or finite lists of formulas, including the quantification over hyperplanes. Existentially binding the tuple and requiring these tests before translating a sentence removes the parameters. Conversely $A$ directly defines $P$ by the subgroup test on its third sort, since coordinatewise addition is arithmetic in the inputs.

## Transfer and the tower application

Recall the tree description of universal Baireness. For the forcing in question use ground trees projecting to a set and its complement and remaining complementary in the extension. The first projection there gives the canonical interpretation. Two choices agree because a tree searching for a real in opposite projections would already have had a branch in the ground universe. Indeed synchronize their real coordinates and use the ordinal rank of the well-founded product tree. The same argument with three inputs and the closed equation $x+y=z$ preserves the subgroup test. Inclusion is preserved, and old counterexamples remain counterexamples.

Canonical interpretation commutes with the countable Boolean operations and continuous pullbacks above. For a countable union use a choice of summand on the positive side and simultaneous witnesses for all complements on the negative side, scheduling finitely many initial segments at each level. For a continuous pullback synchronize with the closed graph. These constructions remain complementary and Borel codes therefore have their usual interpretations. In particular the fixed concrete tuple continues to work, its prefix map is unchanged on old inputs, and $H_E$ goes to the span for the interpreted $E$ by the compact charts. Every ground third-sort parameter thus has a representative transported correctly. Elementarity of the order implies elementarity of $A$ by translating with this tuple and these representatives. The direct definition of the order proves the converse.

**Regularity.** Suppose $\mathcal P(C)\cap L(C,\Gamma)=\Gamma$. Every relation on finite tuples of vectors defined in the order with arbitrary subgroup parameters is universally Baire, identifying vectors with atoms and zero. Indeed the inner model has the entire order as a set by separation from $\Gamma$, and satisfaction for that set structure is absolute. Interleave the bits of a tuple and apply the assumed equality. Conversely if this regularity holds for the order, the concrete interpretation gives universal Baireness for every real relation first-order definable with parameters in $A$, by continuous pullback along the coordinate embedding. This last conclusion concerns definability in a set structure only.

**Towers.** Let $j:V\to M\subseteq W$ be a well-founded generic ultrapower in a forcing extension, with $j(\Gamma)=\Gamma^W$. Then $M$ contains every real of $W$ by considering singletons. It computes the same order as $W$. For each ground $E\in\Gamma$ choose complementary trees for this forcing. Their images under $j$ project to complementary sets in $M$, and each branch in $W$ through an original tree gives a branch through its image by applying $j$ to the ordinal labels. The resulting branch belongs to $M$ in the stationary tower setting when $M$ is closed under countable sequences from $W$. In fact closure is unnecessary. For the given real in $M$, a section with an external branch cannot have an ordinal rank in $M$, so has a branch there. Thus $j(E)$ is exactly the canonical interpretation. Elementarity of $j$ now gives the elementary order map. Moreover whenever a ground definable vector relation is universally Baire, its canonical interpretation is precisely the relation defined by the same formula with transported parameters, even on new vectors. Apply $j$ to its defining equality.

For the set-theoretic inputs see Alejandro Poveda, [The Failure of the Ultimate-L Conjecture](https://alejandropovedaruzafa.com/wp-content/uploads/2026/12/Arxiv.pdf), December 22 preprint, Definition 3.1 and Theorems 3.4 and 3.7. Under a supercompact and a proper class of Woodin cardinals the manuscript asserts the tower equality for the two stationary towers at the supercompact and the ground regularity hypothesis above, respectively. We use the usual equivalent coding of reals by binary sequences. The applications are conditional on those inputs. The order interpretation and transfer equivalence are independent of the manuscript's large-cardinal argument.

## Rigidity and recovery of the pointclass

In fact take any family of subsets of $C$ containing the Borel sets, consisting of sets with the Baire property and closed under continuous inverse images and countable Boolean operations. Form the corresponding order. An isomorphism between two such orders exists **if and only if the two families coincide**, and all isomorphisms are induced by unique continuous linear automorphisms of $C$.

Indeed the atoms determine a linear bijection as above, and every subgroup in the order is determined by its atoms. The preimage of each coordinate kernel is a maximal proper subgroup, hence clopen by the hyperplane argument. Thus the bijection is continuous and is a homeomorphism by compactness. Pulling images back by this homeomorphism shows that exactly the same subgroups occur on both sides. Now for any set in the first family use the independent prefix vectors directly in $C$, with its usual coordinates. The compact chart argument places its span in both orders, and continuous pullback recovers the set in the second family. Reverse the roles to conclude. Conversely every continuous linear automorphism acts on the order by the assumed closure. Uniqueness follows from the action on atoms.
