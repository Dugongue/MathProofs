# Simultaneous diagrams for the Chang collapse

[AIM Problem 2](https://aimath.org/pastworkshops/innermodelproblems.pdf) asks whether $(\aleph_3,\aleph_2)\twoheadrightarrow(\aleph_2,\aleph_1)$ implies an inner model with a Woodin cardinal. Write CC for precisely this transfer in countable languages. The comparison difficulties are described in [Adolf, §3](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/2164-11.pdf). We isolate a countable completeness issue for the embedding obtained by collapsing a Chang witness. The criterion below has no continuum hypothesis in its statement. It does not yield iterability or complete the inner model comparison.

## A dichotomy before choosing the witness

Work in ZFC and assume CC. Write $\lambda=\omega_2$, $\kappa=\omega_3$. Let $\mathcal A$ be a family of at most $\kappa$ finitary relations on $\lambda$, with arities recorded. Fix a surjective enumeration by $\kappa$ for a nonempty family. For any countable list $R=(R_j:j<\omega)$ from $\mathcal A$, the diagram of $a\in\lambda^\omega$ records all coordinate equalities and
$$
 R_j(a_{i_1},\ldots,a_{i_k})
$$
for every $j$ and every tuple of indices of the corresponding arity, including repetitions. One may also record order by including $<$ in the family. Write $D_R(\xi)$ for the set of diagrams realized on $\xi^\omega$, $\xi\le\lambda$, with relations restricted from $\lambda$. Consider the assertion
$$
 \text{for every } R\text{ there is }\xi<\lambda\text{ with }D_R(\xi)=D_R(\lambda). \tag{1}
$$
The bound may depend on the list, but must be simultaneous for all tuples and all finite subtuples of each.

Take a sufficiently large regular $\theta$ and $X\prec H_\theta$ containing the family, enumeration and cardinals, satisfying
$$
 \operatorname{otp}(X\cap\kappa)=\lambda,\quad
 X\cap\lambda=\delta\text{ an ordinal of cofinality }\omega_1,\quad
 \omega_1\subseteq X .
$$
Such $X$ exist even after naming any prescribed set parameter in $H_\theta$. Here we use [Cox, §2, especially Theorem 5 of Foreman and Magidor](https://skolemhull.wordpress.com/wp-content/uploads/2012/11/changsconjecture_paper.pdf). To apply CC to a larger universe, put the restrictions of Skolem terms with ordinal outputs below $\kappa$ on $\kappa$, with a fixed default, and form the hull of the resulting witness. These terms ensure its trace on $\kappa$ is unchanged. Include the structure of Theorem 5. Adjoining all of $\omega_1$ to the generators preserves the supremum below $\lambda$ since the possible values below $\lambda$ of any term with old parameters and finitely many new arguments are bounded by an ordinal in the old hull below $\lambda$. Surjections from $\omega_1$ then give transitivity of the trace. Injections of each $\beta<\kappa$ into $\lambda$ in the hull for $\beta\in X$ bound every proper initial segment of the trace on $\kappa$ by $\aleph_1$, giving its order type.

Let $j:H_X\to H_\theta$ be the inverse collapse onto $X$. It fixes ordinals below $\delta$ and sends $\delta$ to $\lambda$. For $R_j$ in $X$, its collapse is its restriction to $\delta$. Here and below $R_j$ denotes a relation, and $j$ as a map denotes the inverse collapse.

**Theorem.** For every such $X$, (1) is equivalent to the following external realization property. For every countable set of tests from $\mathcal A\cap X$ and countably many seeds in $\lambda$, the seeds can be relabeled injectively in $\delta$ preserving and reflecting every test on every finite tuple of those seeds.

For the forward implication, the indices in $X$ of the countably many tests have a countable cover belonging to $X$ by [Cox, Lemma 9, proof](https://skolemhull.wordpress.com/wp-content/uploads/2012/11/changsconjecture_paper.pdf). Explicitly bound them below an ordinal $\beta\in X\cap\kappa$ and use a surjection in $X$ from $\lambda$ onto $\beta$. Their least preindices are below $\delta$ by elementarity and hence bounded by some $\eta<\delta$. Cover these preindices in turn by a countable initial image of a surjection in $X$ from $\omega_1$ onto $\eta$, enlarging $\eta$ if needed. Both maps and the countable cutoff are in $X$. This gives a covering list of tests belonging to $X$. For this list a bound in (1) belongs to $X$ by elementarity and is therefore below $\delta$. Applying (1) externally gives the relabeling. Finite lists or seed sets can be padded by repetitions, with the empty cases immediate.

Conversely if (1) fails, a failing list belongs to $X$ by elementarity. Each entry is in $X$. Taking $\xi=\delta$ gives a diagram omitted below $\delta$, violating the realization property. All quantifiers for this argument can be evaluated in $H_\theta$ by taking $\theta$ above the sizes of the relevant power sets.

In extender language, a test on a tuple $a$ is membership of $a$ in the image under $j$ of a collapsed relation. If the family contains equality, order and complements, simultaneous realization is the countable completeness test for these derived filters, with an order-preserving relabeling. Indeed any countable collection of memberships uses countably many seeds and relations. Conversely the entire positive and negative diagram is a countable collection of memberships by using complements. This concerns only the specified relations and seeds below $\lambda$.

## Transfer from a smaller universe

Suppose $W$ is an inner model of ZFC with CH. Assume every countable subset of $\lambda$ in the universe is covered by a set countable in $W$, contained in $\lambda$. Let $\mathcal B\in W$ be a family of relations on $\lambda$ for which the analogous countable covering property holds. Then (1) holds even for the family of all relations formed from $\mathcal B$ by coordinate substitutions and countable Boolean operations in the ambient universe.

To prove this, collect the underlying tests in countably many expressions. Each well-founded expression has countably many nodes by finite-path coding. Enlarge the resulting collection to a list $S$ in $W$ countable there. In $W$ there are at most $\aleph_1^W$ diagrams for $S$, each coded by a real. Since $\lambda$ is regular in the universe it is regular in $W$, and $\omega_1^W<\lambda$. Choosing a realization for each diagram in $W$ therefore gives a single bound $\xi<\lambda$.

Now any external sequence of seeds is contained in the range of a sequence in $W$ by covering. Realize the diagram of that **covering sequence** below $\xi$ in $W$. Reindex the realization externally to recover the original sequence, using equality to preserve repetitions. The reindexing need not belong to $W$. Truth agrees for all the external Boolean expressions by induction. This proves the assertion without asking the new diagrams themselves to be reals of $W$.

In particular it suffices that $W$ share $\omega_1,\omega_2,\omega_3$ and that $\mathcal B$ have size at most $\omega_3$ in $W$. Every countable subset of a shared $\omega_i$, $1\le i\le3$, is bounded there. Use a $W$-surjection from the preceding cardinal onto a bound and repeat on preindices until the domain is countable in $W$. The same proof applies to the indices of $\mathcal B$. In an application to the Chang theorem above the chosen family $\mathcal A$ must still have ambient size at most $\kappa$.

## Why individual tests do not suffice

For a single unary predicate both colors can be represented below a common bound with enough elements to realize every countable equality pattern. This holds also for finitely many predicates by their finite partition. If CH fails, choose an injection from $\lambda$ into $2^\omega$ and take its countably many coordinate predicates. Together they distinguish every seed, so (1) fails already on constant sequences. In particular replacing the inner-model family by all ambient tests would demand CH. The exact obstruction in general is a single countable list with diagrams whose least realization bounds are cofinal in $\omega_2$.

The missing step for AIM Problem 2 is substantial. Absence of a Woodin inner model has not here supplied the covering assumptions for the required comparison structures. Even completeness on the stated domain would still require a comparison argument ruling out the possible iterations. We therefore obtain a criterion for one part of the problem and no conclusion on the full implication.
