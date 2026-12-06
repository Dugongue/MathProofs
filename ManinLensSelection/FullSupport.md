# Full-support priors give a strictly intermediate selection problem

Let \(A\) be a nonempty closed subset of Baire space \(\mathcal N=\mathbb N^{\mathbb N}\) specified by an enumeration of forbidden cylinders. Consider three selection tasks.

- Choose any probability measure supported on \(A\).
- Choose a probability measure with support exactly \(A\).
- Choose a probability measure with support exactly \(A\) that gives every nonempty cylinder section a specified positive mass reserve.

Here a measure is given in its usual computable weak representation. The third task uses fixed computable positive rationals \(w_s\) for finite sequences \(s\), with \(\sum_s w_s\le1/2\) and an effective tail bound. A mass reserve means \(\mu([s])\ge w_s\) whenever \(A\cap[s]\ne\varnothing\).

**Theorem.** The first task is Weihrauch-equivalent to closed choice \(C_{\mathcal N}\). The second is equivalent to enumerating the ill-founded indices in an arbitrary sequence of trees. This degree is strictly above \(C_{\mathcal N}\) and strictly below deciding all the ill-founded indices. The third is equivalent to that latter decision problem. It admits a single-valued solution rule depending only on the closed set \(A\).

The full-support and mass-reserve equivalences hold already on nonempty perfect closed sets, where the chosen measures may also be required to be nonatomic. On Cantor space, the full-support and mass-reserve tasks both have degree \(\lim\), and any supported probability has the closed-choice degree \(C_{2^{\mathbb N}}\).

## 1. Tree problems and arbitrary supported measures

Write \(E\) for the following enumeration task on sequences \((T_i)\) of trees with membership supplied as names. An output is a stream that lists precisely those \(i\) for which \(T_i\) has a branch. Pauses and repetitions are allowed. Write \(H\) for the corresponding task of outputting their indicator sequence. These are ordinary Weihrauch problems, so postprocessing may use the original input. The indicator version is the parallel well-foundedness test.

A negative name for \(A\) produces a tree with body \(A\) by keeping a sequence \(s\) when none of the forbidden prefixes enumerated by stage \(|s|\) is a prefix of \(s\). Conversely, the complement of the body of a named tree is enumerated by testing all its finite nodes. The same reasoning applies to the sections \(A\cap[s]\). A cylinder is clopen, so its probability is computable from the weak measure name, and positivity is semidecidable.

A chosen branch gives its Dirac probability. Conversely, from any probability supported on \(A\), start at the empty cylinder and search for a positive child. Each positive cylinder has such a child by countable additivity. This computes a branch all of whose prefixes meet \(A\), and closedness puts it in \(A\). These conversions prove the first equivalence. [Closed choice and measure representations](https://arxiv.org/abs/1002.2800)

## 2. Full support is exactly enumeration of analytic truth

From an \(E\)-output for all the section trees, enumerate the distinct live prefixes, meaning those whose cylinder meets \(A\). The list is infinite because \(A\) is nonempty. For each live prefix \(s\), compute a branch \(x_s\) using the same enumeration. At each step wait for an enumerated live child. For the \(j\)-th first discovery, put mass \(2^{-j-1}\) at its resulting branch, counting from \(j=0\). This defines a probability and every live cylinder receives positive mass. To compute its weak name to a desired precision, retain finitely many first discoveries using the geometric tail bound and compute the needed finite prefixes of their branches. The retained points can be replaced for the approximation by finite-prefix points in the ambient Baire space. In a bounded compatible metric, errors from that replacement and the omitted weights are bounded by their total mass and the chosen prefix diameter. Thus one \(E\)-call gives a full-support measure.

Conversely, from \((T_i)\) form
\[
 A=\{0^\infty\}\ \cup\ \bigcup_{i\ge0}\{(i+1)^\frown x:x\in[T_i]\}.
\]
This is closed in Baire space, with a computable negative name from the trees. The component beginning with \(0\) contains only the indicated fallback, and the others are clopen pieces. Given any full-support probability, enumerate \(i\) as soon as its mass on the cylinder \([i+1]\) is certified positive. This lists exactly the ill-founded indices. The reduction has a known point in its constructed closed set.

## 3. Both degree inequalities are strict

We have \(C_{\mathcal N}\le_{\mathrm W}E\le_{\mathrm W}H\). The first inequality follows by finding a branch from a live-prefix enumeration, the second by enumerating the positive entries of an indicator sequence. For strictness use the standard fact that the set of well-founded trees is coanalytic-complete and is not analytic. [Kechris, classical descriptive set theory](https://link.springer.com/book/10.1007/978-1-4612-4190-4)

Suppose \(E\le_{\mathrm W} C_{\mathcal N}\). Apply the proposed reduction to \((T,\varnothing,\varnothing,\ldots)\) with \(T\) variable. The selected closed-choice instance is nonempty. A tree \(T\) is well-founded exactly if there exists a valid closed-choice answer on which the postprocessor outputs an infinite enumeration with no occurrence of the index of \(T\). This is an analytic property of \(T\). Indeed validity of a candidate choice is a closed condition in its name after preprocessing, and producing infinitely many output entries with no designated index is Borel. Existential quantification over the candidate choice gives an analytic set, a contradiction.

Suppose \(H\le_{\mathrm W}E\). Apply it to the same input and consider the first output bit of the postprocessor. For that bit to report well-foundedness, it must do so after reading only a finite prefix of the answer enumeration. For each possible finite prefix, the condition that it is consistent with **some** valid enumeration answer is the finite conjunction that each index appearing in it names an ill-founded tree. This condition is analytic in \(T\), including the continuous preprocessing. Every such finite prefix can be extended to a correct enumeration because pauses and repetitions are allowed. Thus well-foundedness is equivalent to the existence of a finite consistent prefix on which the reported bit is negative. The union over finite prefixes is analytic, again a contradiction. These arguments work even if the preprocessors and postprocessors are merely continuous.

## 4. A known positive mass reserve has the decision degree

Given \(H\), decide which prefixes are live. For every live \(s\), let \(x_s\) be the lexicographically least point of \(A\cap[s]\). To compute it, at every step choose the least live child. The infinite sequence lies in \(A\) by closedness. Put \(w_s\) at each \(x_s\), and put the remaining mass at the lexicographically least point of \(A\). The effective tail bound for the \(w_s\) and weak approximation by finite prefixes compute this measure. The rule is single-valued and depends on \(A\) through its live prefixes and the fixed weights, without using the order of information in its negative name.

For the converse use the tagged union from Section 2. Approximating each mass \(\mu([i+1])\) to error less than \(w_{(i+1)}/3\) distinguishes zero from at least \(w_{(i+1)}\). This computes \(H\) in one call and also works when the output measure need not be canonical.

## 5. Perfect sets and the compact case

Interleave the coordinates of \(A\times 2^{\mathbb N}\) to code it as a nonempty perfect closed subset of Baire space. Projection of a full-support measure has full support on \(A\). For the lower reduction with mass reserves, each tagged component in Section 2 remains detectable by a specified finite prefix in the product encoding, on which the output has the promised gap.

For the upper bounds on an arbitrary perfect closed set, work inside each live prefix and build a full binary splitting tree of longer live prefixes. Perfection guarantees two incomparable live extensions of each live prefix. Search for them in the enumeration of live prefixes, or search in a fixed order using the decision oracle for a name-independent choice. Infinite paths down the splitting tree code distinct points of \(A\). The pushforward of fair-coin measure is a nonatomic probability supported in the initial prefix. Membership of a finite cylinder is resolved by a finite depth of the splitting tree, since each step strictly lengthens the prefixes. Use these nonatomic probabilities in place of the point masses in Sections 2 and 4. Their mixtures give full support, and the prescribed weights give the reserve in the latter construction. This proves both upper bounds under the perfect-set promise.

On Cantor space the liveness of a cylinder is a uniform \(\Pi^0_1\) question by finite branching. All answers are computable with one \(\lim\) call, yielding the upper bounds by the preceding constructions. To obtain the matching lower bound, take a sequence of binary streams \((p_i)\). Form the closed Cantor set containing \(0^\infty\) and containing \(0^i10^\infty\) exactly when \(p_i\) has no \(1\). A negative name is computable: reject strings with two \(1\)'s and remove the whole cylinder \([0^i1]\) as soon as \(p_i\) contains a \(1\). Full support lets us semidecide no occurrence of \(1\) by positive probability on \([0^i1]\). The original stream semidecides the other case. In parallel this decides all streams and hence computes \(\widehat{\mathrm{LPO}}\equiv_{\mathrm W}\lim\). This is also a lower bound for mass-reserve selection. Arbitrary supported probability has degree \(C_{2^{\mathbb N}}\) by the positive-child argument. Interleaving with a free binary factor proves the same full-support statements under a perfect-set promise. [Brattka and Gherardi on parallelized omniscience](https://arxiv.org/abs/0905.4679)

## 6. A convex characterization and the Manin/Lens transfers

For any of these closed sets, a probability belongs to no proper closed face of \(\mathcal P(A)\) exactly when it has full support. If its support is proper, the probabilities supported on that closed proper subset are a proper closed face. If its support is full, any closed face containing the probability contains all its conditional measures on positive cylinders. For a cylinder of mass in \((0,1)\) this follows by the face axiom applied to the decomposition into its two conditional probabilities. For a cylinder of mass one the claim is immediate. For any \(x\in A\), condition on its successive cylinders. The cylinder diameters go to zero, so the conditional probabilities converge weakly to \(\delta_x\). The closed face contains all Dirac probabilities, hence all probabilities by density of finite discrete measures.

Apply this criterion to the reversible Manin/Lens inverse fibres using the following exact feature of the prior construction. On a tree target the output law has priors in affine computable correspondence with probabilities on the tree body, via
\[
x_s=\tfrac14\,2^{-|s|}\mu([s]).
\]
The remaining coordinates are prescribed by the membership slack and the total mass condition. The posterior and reset retain this complete fibre and introduce no further priors. Affine homeomorphisms preserve closed faces. Consequently, given a marked tree target of that single reversible channel, finding a prior in no proper closed face is strictly harder than finding any prior and strictly easier than selecting a reserved-mass prior. The latter is as hard as parallel well-foundedness. The mass reserve is imposed on the rescaled \(X_s\) coordinate above.

The selector can take the observed law alone on these promised targets. At visible test coordinate \(j\), subtract the known reset, then divide by the mixing factor and the computable positive posterior coefficient \(c_j\). This gives the original paired test coordinate. Each membership test has two known separated possible values according to whether its node belongs to the tree. Approximating to less than half their separation recovers its membership bit. No separate tree name is needed.

The same conclusions hold for measures on the marked planar recurrence and scalar witness fibres, when the measures are represented on their decoded witness carriers. The whole fibres are computably identified with the corresponding closed branch spaces. Pushing forward and pulling back probability measures through these represented identifications preserves full support in the witness-space topology. For the marked cyclic-cover construction, its computable branch quotient and section transfer the result to decoded witness probabilities: require full support on the branch quotient, and lift the resulting probability through the section. This gives no claim about full support on all extension classes with that same quotient.

## 7. Finite-branch promises connect the probability and path classifications

On a Cantor closed set with its negative name, a full-support probability computes the entire pruned tree. Use positivity of the probability of a cylinder to semidecide liveness. Use the negative name and compactness of that cylinder to semidecide emptiness by a finite subcover of forbidden cylinders. These two tests decide every node. Conversely, a pruned tree computes a full-support probability, the mass-reserve probability, and the unique optimizer of the square-root objective. Use the earlier selection constructions with liveness supplied outright.

It follows from the finite-fibre classifications in the companion proof that, under a promise of at most \(k\) Cantor branches, all three probability tasks have degree \(\mathrm{Sort}_k\). With exactly \(k\ge2\) known, all three have degree \(C_{\mathbb N}\), and with a known singleton they are computable. For the exact-\(k\) statement the entire distinct branch list computes the pruned tree, and the pruned tree computes the least branch, whose lower bound is in the companion proof. A supplied coordinatewise finite bound gives the same results for closed subsets of Baire space by an effective finite-block coding. [Finite-fibre classifications](FiniteWitnesses.md) · [Square-root optimizer](ConcavePrior.md)

Without a coordinatewise bound, on Baire sets of known cardinality \(k\ge1\) all three tasks have the unique-closed-choice degree \(UC_{\mathcal N}\). The full branch list then gives the pruned tree and the preceding upper construction. For hardness, take the \(k\) disjoint tagged copies of a named closed singleton. Any supported probability yields a branch by positive-child selection. Removing the initial tag recovers the unique original point. This lower bound also works for the weakest supported-probability task.

These are written proofs. The degree separations apply to the stated represented selection problems. The channel theorem uses the earlier independently checked posterior diagnostic as one supporting identity.
