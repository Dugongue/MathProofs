# First-order tests over the complex field with moving isogeny orbits and CM

For a finite algebraic $j$-invariant $a$, let $O(a)$ denote its geometric isogeny class in the complex $j$-line. Let $\mathrm{CM}$ be the set of singular moduli. Consider first-order sentences over the complex field with arbitrary Boolean connectives, ordinary complex quantification and atoms

$$
F(x)=0,\qquad F(x)\in O(a),\qquad F(x)\in\mathrm{CM}.
$$

Input polynomials and anchors are given explicitly. Algebraic numbers use minimal polynomials and isolating data.

**Theorem.** Assume [OpenAI, *Effective Zilber–Pink for mixed Shimura varieties*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf). Fix bounds on quantifier rank, degrees of the polynomials and individual degrees of the algebraic coefficients and anchors. Truth of the resulting sentences is decidable in deterministic polynomial time. Neither the number of atoms nor the number of distinct moving isogeny predicates is bounded. Quantifier rank means maximum nesting depth, so the result permits arbitrarily many separately quantified subformulas.

The claim is for each fixed choice of bounds. Constants, including finite tables of singular moduli of bounded degree, can be hardwired. No effective running-time dependence on those bounds is claimed. This is a written conditional proof. For the qualitative context see [Scanlon on decidability of expansions by special predicates](https://arxiv.org/abs/2508.17485) and the [earlier orbit decidability argument](../IsogenyOrbitPredicatesOnTheComplexFieldDecidableUnderAnnouncedZilberPink/).

There are two ingredients. First, a countable collection of allowed witnesses for the special predicates lets us move all ordinary complex quantifiers past them. Second, after this step, a dependence on a new orbit variable in an algebraic test is detected by a finite fiber consisting entirely of eligible witnesses. Keeping the reductions polynomial requires controlling Boolean formulas on those finite fibers.

## A finite-fiber calculation

Call a quantifier *restricted* if it ranges over one specified $O(a)$ or over $\mathrm{CM}$. These sets are countably infinite. For example, the isogenous values $j(m\tau)$ are unbounded for positive integers $m$ tending to infinity. A restricted formula here is built from field polynomial equalities by Boolean connectives and restricted quantifiers only. It may have arbitrary free variables.

Let $Z(x)$ be a finite set of possible values of a scalar $y$, given by boundedly many field polynomial tests of bounded degree, and of size at most a constant $D$. Suppose $\Psi(x,y)$ is a restricted formula of bounded quantifier rank and polynomial degrees. The expression

$$
\exists y\in Z(x)\ \Psi(x,y) \tag{1}
$$

can be expressed by a restricted formula without $y$, in polynomial time, keeping rank and degrees bounded in terms of the original bounds. All newly produced coefficients have bounded individual degrees and polynomial bit size. If the formula defining $Z$ has additional boundedly many parameters, include them in $x$.

Write $\Psi$ as a Boolean combination of its top-level tests $P_i$, each being an equality or a subformula headed by a restricted quantifier. For each conjunction $A$ of at most $D-1$ signed tests try the cell $Z\cap A$. An empty $Z$ is harmless and we may assume $D\ge1$. Test nonemptiness of this cell and, for every $i$, nonemptiness of

$$
Z\cap A\cap P_i,\qquad Z\cap A\cap\neg P_i.
$$

Require exactly one of the two for every $i$, and evaluate the original Boolean matrix with the resulting truth values. Take the disjunction over $A$. This works because for any one witness we can exclude every other truth pattern on $Z$ by choosing at most $D-1$ distinguishing signed tests. It replaces one long Boolean formula by polynomially many nonemptiness queries, each involving a bounded number of top-level tests.

Proceed by induction on restricted rank. At rank zero, bounded-size systems of bounded-degree polynomial tests in a bounded number of variables admit fixed-size algebraically closed field elimination. This can be implemented by precomputing elimination with coefficient parameters for the finitely many templates and substituting the actual coefficients. Only boundedly many algebraic numbers are combined at a time.

At positive rank, push negations onto the quantifiers of the selected tests as needed. An existential restricted quantifier commutes with (1). For a universal one the relevant identity is

$$
\exists y\in Z\ \bigl(A_0(y)\wedge\forall t\in T\ P(y,t)\bigr)
\ \Longleftrightarrow\
\forall t_1,\ldots,t_D\in T\
\exists y\in Z\ \bigl(A_0(y)\wedge\bigwedge_{i=1}^D P(y,t_i)\bigr),
$$

where $t$ is absent from $A_0$ and $T$ is nonempty. If no witness works, one counterexample per candidate suffices, with repetitions to fill the list. Apply these operations to the bounded number of original top-level quantified tests, keeping the other conjuncts in $A_0$. The remaining matrix under the finite search now has strictly smaller restricted rank, since we removed the outer quantifier of each selected quantified test. Induction applies even if the remaining Boolean matrix is long. The new nested quantifiers per level are bounded, and branching by a polynomial at bounded depth is polynomial. This proves the calculation.

## Eliminating ordinary complex quantifiers

Replace a predicate atom $F\in T$ by $\exists t\in T\ (F=t)$. Treat ordinary quantifiers from the inside out, using complementation for universal ones. Suppose we must process $\exists y\,\Psi(x,y)$ with $\Psi$ restricted. For fixed $x$ choose $y$ transcendental over the countable field generated by the input, $x$ and all the sets of allowed restricted values. Such a choice exists in $\mathbb C$. Simultaneously for all restricted assignments a polynomial equality in $y$ then holds precisely when all its coefficients in $y$ vanish. Replacing each equality by these coefficient tests handles this generic case.

Any witness with a different outcome must make some nonidentically zero specialized polynomial vanish. Otherwise every equality would have its generic truth value at every restricted assignment. For each equality occurrence take the restricted variables on its path, rename them freshly and quantify them existentially over their respective sets. Under this choice require the polynomial to be nonidentically zero and use its root set for $Z$ in (1), testing the **original** $\Psi$ with its original quantifiers. When the polynomial specializes to zero, take $Z$ empty. The new existential choices only specify a finite search set and impose no changes on the old quantifiers. The disjunction of the generic case and these searches is exact.

Every path contains boundedly many restricted variables at the current stage. The degree and rank bounds at each step depend only on those from the preceding step. Ordinary quantification has bounded nesting depth, so processing the syntax tree yields a restricted sentence of polynomial size and bounded rank. The expansion cost is polynomial also when the original formula has many disjoint quantifier scopes, since disjoint subtrees contribute by sums of their sizes and there are boundedly many nested expansion stages.

## Algebraic tests on products of allowed sets

For a bounded list $T_1,\ldots,T_l$ of restricted domains put $\Omega=\prod_i T_i$. We need the following identity **on $\Omega$** for each field equation $F=0$. It is equivalent there to membership in a bounded union of products of constants and free modular blocks. Each block is an irreducible modular curve with all its coordinates nonconstant and mutually isogenous, allowing a single unrestricted line. A product can occur only when each constant belongs to its assigned set and the assignments within each free block are compatible. Compatibility means all assigned concrete orbits there coincide and, if a CM assignment occurs as well, that orbit consists of CM values.

Here is the argument including the extra CM predicate. Work on each irreducible component $Y$ of $F=0$, appending fixed coordinates for the concrete anchors. Let $r$ be the number of distinct non-CM isogeny classes of those anchors. Any point satisfying the assignments, with anchors appended, has defect $r$ since CM coordinates are special constants. Take a maximal irreducible subvariety through it of defect at most $r$ inside this anchored variety. This is an optimum. Its special closure is a product of modular blocks and CM constants. Fixing the anchors cuts dimension by at least $r$ since the distinct non-CM classes require distinct blocks. Equality is forced by the defect bound. Thus the optimum is a whole component of the anchor fiber of its special closure, precisely a product of the indicated kind. Conversely each compatible product in $Y$ has dense assigned points, and every point of the product in $\Omega$ satisfies the equation. This proves the exact identity on $\Omega$.

For the degree and time bounds use the [positive orbit intersection calculation](../ZariskiClosureWithMovingIsogenyPredicates/). Theorem 1.1 bounds the number and degrees of the needed optima solely in terms of the fixed bounds. Projections to pairs bound all modular levels, hence the free blocks come from a fixed finite list. Galois conjugation over the field of definition of the component and anchors permutes the optima, bounding the absolute degrees of their fixed coordinates. There are only boundedly many coefficients and anchors in **one** such calculation. For a coordinate constrained to a concrete orbit, list all possible fixed coordinates of bounded degree by modular polynomials through level $O((1+h(a))^2)$ as in the linked calculation. For a CM coordinate use the finite list of singular moduli of bounded degree, finite by the class number theorem for imaginary quadratic orders and the degree formula for singular moduli. The same list with a suitable degree bound tests CM of any concrete anchor. This use of finite lists is for fixed bounds only.

Test the candidate products for compatibility and containment in $Y$ and discard redundant ones. Although the search list may be polynomially large, the retained maximal products have bounded count. Indeed the compatible optima already cover all assigned points and are themselves among the candidates. Every retained candidate has a dense set of assigned points and is irreducible, so lies in one of those optima. All computations take polynomial time by bounded-degree elimination and the modular polynomial algorithm of the linked calculation.

## Eliminating restricted quantifiers

Finally process the restricted sentence inside out. For $\exists y\in T\,\Phi(x,y)$ the remaining variables $x$ have their own assigned domains, and $\Phi$ is now a Boolean combination of field polynomial tests. Replace each atomic equality by the preceding product description on the assigned domains.

In a given product, $y$ is either an unrestricted singleton block, a constant, or in a free block with another coordinate. In the singleton case membership is independent of $y$. In the other two cases membership defines a finite fiber in $y$ of bounded size, **all of whose points are in $T$** for the assigned $x$. For a constant this follows from its assignment. In a nonsingleton block, $y$ is linked by a modular equation to an assigned coordinate. The projection fibers are finite and isogeny preserves complex multiplication, so compatibility proves the assertion.

There is always a generic choice in $T$ outside all these finite fibers. Its truth test sets every finite-fiber product test to false, leaving the singleton tests unchanged. For the remaining cases take each finite fiber as $Z$ in (1) and test the Boolean formula there using rank-zero elimination. The result is an ordinary Boolean combination of polynomial tests on $x$, exact on their assigned domains. Complementation handles universal restricted quantifiers. Bounded rank keeps the total time polynomial, with no need to compose the number fields of all anchors at once. At the end only Boolean operations and exact equalities of algebraic numbers remain.
