# Strategies with a global bound on the complexity of their answer tables

## 1. The joint problem

A constraint on one play does not measure the complexity of an entire strategy. For example, ask for a function $f(x,y)$ with $f(x,y)^2=x+y$. A response exists at every point of an algebraically closed field. Can we choose the responses so that the **same** bounded number of separated products suffices for every finite table? This question couples different plays. Here is a finite algorithm for a general version.

Take independent challenge variables on nonempty affine algebraic sets over an algebraically closed field $k$ of any characteristic. Allow the following local responses with arbitrary overlapping views, each a set of challenge indices.

* Projective responses as in the [strategy theorem](solve/Proof.md).
* Scalar responses $f_i$ with each coordinate subject to a monic polynomial of positive degree whose coefficients are regular functions of its own observed inputs. Vector outputs are lists of such coordinates.

Impose arbitrary further closed equations on a complete play, homogeneous in projective coordinates. Group any scalar outputs of the same view into tables. A group on a view $S$ with $b$ outputs gives, for any finite nonempty lists $I_j$ of challenges in each position $j\in S$, a tensor in
$$
 k^b\otimes\bigotimes_{j\in S} k^{I_j}.
$$
The entries are the actual function values. Allow finitely many such groups, possibly sharing scalar outputs. Require each group to have geometric border rank at most a specified $r$ **on every finite table**. For a singleton output this includes the usual matrix rank condition in two inputs.

**Joint theorem.** The existence of a simultaneous strategy is decidable. There is a computable bound on the side length of grids one must test, uniform over coefficients and characteristics for fixed formats, views and ranks. The positive test uses only bounded tensors, polynomial equations and algebraic solutions over the appropriate fields of observed inputs. One can also return uniformly bounded finite lists of possible local responses as in the strategy theorem. For each successful group, a single degeneration with bounded pole order describes its whole table, even on an infinite domain. There is no claim of efficient general bounds or definability of all branch choices.

## 2. Finite factorizations

A table obeys the rank bound on all finite lists if and only if it factors as
$$
 f(a)= C(u_j(a_j):j\in S), \qquad
 C\in k^b\otimes\bigotimes_{j\in S} k^r,\quad \underline R(C)\le r,
 \qquad u_j(a_j)\in (k^r)^* .                 \tag{1}
$$
We allow a separate collection of hidden functions for each group. The bound zero simply requires identically zero responses. In (1), $C$ contracts against the indicated covectors. The reverse implication is functoriality of border rank under linear maps.

For necessity, fix a mode $j$. Its slices indexed by $a_j$ are vectors in the space of $k^b$-valued functions of all other inputs. They span a space of dimension at most $r$. Otherwise $r+1$ independent slices are detected by finitely many evaluations, since coordinate evaluations span the dual on their finite-dimensional span. A grid containing these evaluations has a flattening minor contradicting the rank bound. Choose a basis from the slices in each mode. Express each slice in that basis, giving $u_j$, padding with zeros. Replacing inputs successively by their basis expansions shows (1) with $C$ the subtable on the chosen basis inputs, padded by zeros. This has border rank at most $r$ by assumption. Identically zero groups are immediate. The same argument applies to finite domains, where the one full table test implies all subtable tests.

The [shared degeneration theorem](transfer/Proof.md) supplies bounded motions for $C$. In every mode apply the single linear map sending a vector $v$ to the function $a_j\mapsto u_j(a_j)(v)$. Applying these maps coefficient by coefficient supplies the promised common motion, as finite sums of formal products of functions. The pole bound depends on $r$ alone. In particular we do not have to reconcile a separate choice of motion on each grid.

## 3. A closed observable problem with hidden affine variables

For each finite grid the rank conditions cut out closed subsets of the scalar table space. This is the definition of geometric border rank. It is effective uniformly in characteristic, for example by coefficient matching in the shared degeneration theorem with freely chosen nonzero constant vectors. An unrestricted degeneration can always be normalized to this form. Its bounded test is existential, with nonzero conditions, even though the resulting subset is closed in each field.

The scalar equations make each scalar variable finite over its own inputs. On a grid the product of all response spaces over the challenge entries is therefore proper, by base change, products and projectivity of the other responses. The additional equations and rank conditions are closed. Consequently the set of grids admitting consistent responses is closed. The same compactness argument as [Section 4 of the strategy theorem](solve/Proof.md) applies to the actual response variables, including the finite table constraints. Each scalar variable at fixed inputs has a finite set of possible values. In particular, feasibility on every finite grid yields a simultaneous global strategy over the original field satisfying all the rank constraints.

For the **generic** test, remove all rank constraints and instead introduce the hidden quantities in (1). Each $C$ is a response with empty view, subject to a bounded border-rank test. Each $u_j$ is an affine response seeing only one argument. Consistency between scalar outputs and all their groups is imposed on every play. This is a constructible problem, with no promise of properness for its hidden variables. By Section 2, on each finite grid existence with hidden quantities is equivalent to feasibility of the original observable problem.

Assume first that every challenge set is irreducible. The generic certificate lemma in [Sections 2–3](solve/Proof.md) applies to this hidden problem. It uses independent generic points, field automorphisms and finite descriptions of algebraicity. For affine challenges the same proof uses affine Noether normalization, or simply the generic points of the projective closures with membership in the given affine charts. Those charts are dense, and the lemma permits constructible tests. Every finite generic grid works exactly when there is a successful generic play with each response algebraic over its observed subfield. In particular $C$ has entries in $k$, and each hidden covector is algebraic over just one input. In testing the bounded condition on $C$ it suffices to use its quantifier-free field formula.

Success at generic grids now gives success at **all** grids by closedness of the observable problem. Apply compactness there and then re-extract (1) from the global tables. It would be invalid to use properness directly on the unconstrained hidden covectors.


For reducible challenges use the component expansion in Section 3 of the strategy theorem. Keep **one common core** $C$ per group across all choices of components, since its view is empty. A hidden function sees only its own component index and input. A finite component grid is thus a grid with labeled entries. Each index appears with one label, and overlaps can be treated as repetitions before forgetting labels. If all ordinary grids are feasible, the labeled ones are feasible by copying entries and their factorizations. In the other direction fix a label for each actual input and restrict. Closedness for the expanded grids follows by imposing the rank bounds on the combined labeled tables, using every combination of component labels. This proves the equivalence in general.

As in Section 4 of the strategy theorem, an unsuccessful finite grid and a successful generic certificate of finite degree are complementary alternatives. Both searches are first-order at each fixed bound. Affine components can be handled using the projective closures in a fixed embedding. These are precisely the components of the homogenized zero set meeting the affine chart, since restricting to the chart and taking closure removes components contained at infinity. Degree bounds for the cover therefore still apply. Compactness and effective elimination give a uniform computable cutoff, exactly as in that section.

For the finite lists use Section 5 of the strategy theorem on the generic certificate. Form leading polynomials for actual scalar coordinates as well as projective ratios. At an affine input the perturbed lift to its projective closure reduces into the affine chart, so its affine coordinates are integral for the valuation. Each observable scalar is integral too by its monic equation. The perturbation and copying argument gives compatible choices on every finite grid. The table tensors before reduction have bounded border rank by (1). Their reductions retain the rank bound because the entries are integral and the rank locus is closed over $k$. This last assertion uses the same field characteristic before and after specialization. For example one can reduce any defining polynomial with coefficients in $k$. Hidden covectors need not have finite limits. Compactness on the observable finite lists proves the stated conclusion.

## 4. Examples, obstructions and extensions

**Square roots.** In characteristic different from two, every choice satisfying $f(x,y)^2=x+y$ on the full affine plane has unbounded matrix rank on finite subgrids. Indeed take distinct $a_1,\ldots,a_m$. A nontrivial $k$-linear dependence of the functions $f(a_j,y)$ would imply a dependence among square roots of $Y+a_j$ in an algebraic closure of $k(Y)$. To see this, multiply the putative linear form over all sign choices. The resulting polynomial in $Y$ vanishes for every $y\in k$ and is therefore zero. At the generic point one factor must vanish. Yet the linear polynomials have independent square classes by valuations at their distinct roots, so independent sign changes exist. Subtracting one changed equation forces the corresponding coefficient to vanish. This excludes the dependence. In characteristic two the unique square root is additive and gives rank at most two. In contrast $g(x,y)^2=xy$ admits rank one in every characteristic by taking separate square roots.

**A boundary for compactification.** The matrix of values $f(x,y)=1/(x-y)$ for unequal arguments illustrates a different problem. The corresponding equation $(x-y)f=1$ is inconsistent on the diagonal. It works on every generic finite grid without a rank constraint. An affine coordinate escaping to infinity can invalidate the passage from generic grids to all grids. The monic condition prevents this particular loss.

**Additional closed constraints.** The same argument applies with a uniform first-order test for any family of Zariski closed table conditions preserved by independent linear maps of table modes and implying a computable bound on their flattening ranks. Use that bound for the dimensions in (1) and require the analogous condition on the padded core. If multiple conditions are imposed, bounded flattening ranks may also be requested separately. Every application must check closedness and the common-core condition under both padding and restriction. Ordinary tensor rank bounds alone can fail closedness.

This gives a way to incorporate the entire answer table into the geometric problem. It distinguishes independent solutions of the equations, coherent choices under limited information, and choices with a common bounded decomposition. See [JointCheck.py](JointCheck.py) for exact small-field checks of the square-root example and slice reconstruction. The [random-source problem](root/Proof.md) demands still more information, namely one finite implementation of the law, and admits an undecidability phenomenon despite analytic feasibility.
