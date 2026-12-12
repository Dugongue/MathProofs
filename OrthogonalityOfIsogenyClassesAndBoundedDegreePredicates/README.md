# Orthogonality of isogeny classes and arbitrary arithmetic predicates of bounded degree

Let $A\subseteq\overline{\mathbb Q}$ be any nonempty set whose elements have degree at most $d$ over $\mathbb Q$. They need not lie in a common number field. Let $T$ be a finite nonempty union of geometric isogeny classes of elliptic $j$-invariants with algebraic anchors. Name the individual classes on $T$. Give $A$ and $T$ any additional relations separately, of any finite arities, with no computability assumption. Expand the complex field by these sets and relations, each relation false off its specified domain.

On each domain use the structure consisting of its own named relations and the traces of all polynomial equalities with algebraic coefficients. Denote these structures by $\mathcal A,\mathcal T$.

**Theorem.** Assume [OpenAI, *Effective Zilber–Pink for mixed Shimura varieties*, Theorem 1.1 and its product construction](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf).

1. Every subset of $A^m\times T^n$ definable in the expanded complex field, even with complex parameters, is a finite union of rectangles $P\times Q$, with $P$ definable in $\mathcal A$ and $Q$ definable in $\mathcal T$. In particular both domains are stably embedded, and every definable map from a power of one into a power of the other has finite image. The same qualitative conclusions hold if the set of all singular moduli is included as another domain in the union defining $T$.
2. For algebraic parameters and the original finite union of anchored orbits, the rectangle decomposition is effective given the degree bound and fixed modular data. With recursively presented languages and all algebraic constants named in the field, the complete theory of the expanded field is **truth-table equivalent** to $\operatorname{Th}(\mathcal A)\oplus\operatorname{Th}(\mathcal T)$. In particular, in the absence of extra relations on $T$, the field theory has exactly the truth-table degree of $\operatorname{Th}(\mathcal A)$.

This is a written conditional result. The arithmetic set may itself encode an undecidable theory. The decomposition computes formulas and a finite Boolean combination of separate queries. It never assumes that membership in the extra predicates is algorithmically testable.

## A finite list valid for an entire arithmetic family

Write $O(a)$ for the isogeny orbit of $a$. By splitting into domain assignments we can work on $\Omega=\prod_{i=1}^n T_i$, each $T_i$ one specified orbit, or for the qualitative assertion the full CM set. Fix a polynomial $F(u,z)$ with algebraic coefficients, where $u\in A^m$ and $z\in\Omega$.

We claim that there is a **single finite list** of algebraic products $V\subseteq\mathbb A^n$ such that for every $u\in A^m$,

$$
\{z\in\Omega:F(u,z)=0\}
=\bigcup_{V\,\mid\, F(u,\cdot)|_V=0}(V\cap\Omega). \tag{1}
$$

To prove this, the coefficients of each specialized polynomial lie in an extension of the original coefficient field of degree at most $d^m$. The number and degrees of the absolute irreducible components of its zero set are bounded by its degree, treating the identically zero case separately. The components have fields of definition of bounded degree since their conjugates permute this bounded list. Adjoin the fixed anchors. These field-degree bounds are independent of the heights of the varying parameters.

For each such component $Y$ apply the optimum bound to $Y$ with the concrete anchor coordinates appended. We recall the argument from the [positive orbit intersection calculation](../ZariskiClosureWithMovingIsogenyPredicates/). At an assigned point the special dimension equals the number $r$ of distinct non-CM isogeny classes of anchors, even with extra CM coordinates. A maximal irreducible subvariety through it of defect at most $r$ is an optimum. In its special closure, fixing the anchors cuts dimension by at least $r$ because the distinct non-CM classes lie in different modular blocks. Equality is forced by the defect bound. The optimum is consequently a component of the whole fiber of that special closure. Its projection to the original coordinates is a product of constants and free modular curves, allowing singleton lines.

All these products have uniformly bounded degree. In a free block, projection onto any coordinate pair is a modular correspondence of level at most the degree bound. Thus only finitely many free blocks can occur. The fixed coordinates also have uniformly bounded **absolute field degree** since conjugation over the field of definition of the anchored component permutes the bounded list of optima. Every such constant is in its assigned set.

In a fixed algebraic isogeny class there are only finitely many elements of bounded degree and they can be listed effectively. Indeed [Gaudron and Rémond's isogeny estimate](https://arxiv.org/abs/1105.1230) with [Pazuki's height comparisons](https://arxiv.org/abs/1611.01094) bounds the least cyclic level in terms of the anchor height and field degree. One uses modular polynomials up to this bound. For the qualitative variant, singular moduli of bounded degree are finite by the class number formula for their degrees and class number growth for imaginary quadratic orders. We require no algorithm for that last finite list.

Taking all products from these finite choices gives (1). For the effective assertion the recursive bounds as the number of coordinates varies can be taken from the construction in §§3 and 8 of the assumed paper. Theorem 3.1 uses equations of the embedded variety, and the period data for powers of the modular curve are obtained by products and direct sums from a fixed finite record, as in the proof of Theorem 1.1. The statement uses those fixed data and makes no claim about recognizing an unknown Shimura structure.

For each listed $V$ the condition $F(u,\cdot)|_V=0$ is a finite conjunction of polynomial equalities in $u$ over $\overline{\mathbb Q}$. Reduce in the $z$ variables modulo a Gröbner basis of the ideal of $V$ and set the remainder coefficients to zero. This proves rectangle decomposition for every polynomial atom. In particular it handles mixed equations even if $A$ contains infinitely many elements with arbitrarily large height.

## Eliminating the ambient field

Here are the details ensuring that arbitrary alternations of field quantifiers do not introduce extra relations. Replace a predicate on field terms by fresh variables ranging over its own domain, equate the variables to the terms and apply the predicate to these restricted variables. We call a formula restricted if it uses only quantifiers over the named countable domains, polynomial equalities and tests of the extra relations on their own variables.

To eliminate an ordinary existential field quantifier $\exists y$ from a restricted matrix, first evaluate the generic case. With other free variables fixed, take $y$ transcendental over the countable field generated by all the domains, current parameters and free variables. At every assignment of the restricted variables, any polynomial in $y$ vanishes exactly when all its coefficients vanish. This gives a restricted formula for the generic outcome.

If another witness gives a different outcome, a polynomial occurrence must have a nonzero specialization in $y$ that vanishes there, at some values of its enclosing restricted variables. For each occurrence quantify fresh copies of those variables existentially over their domains to specify that polynomial. Search its finite root set $Z$, requiring that the specialized polynomial is nonzero. On $Z$ one must test the original matrix, with all its original quantifiers.

Such finite searches can be eliminated. Put the restricted matrix in prenex form. For $|Z|\le D$, $D\ge1$, and nonempty restricted domain $S$, use

$$
\exists y\in Z\ \forall t\in S\ \Phi(y,t)
\ \Longleftrightarrow\
\forall t_1,\ldots,t_D\in S\
\exists y\in Z\ \bigwedge_{i=1}^D \Phi(y,t_i).
$$

If no $y$ works, choose a counterexample for each candidate and repeat as necessary. Restricted existential quantifiers commute with the finite search directly. More generally process any Boolean combination of restricted formulas by putting it in disjunctive normal form over its outermost quantified subformulas and field or pure relation tests, pushing signs onto quantifiers. In a conjunction, move each outermost quantifier past the finite search using the identity above with the unrelated conjuncts kept inside unchanged. The copies created lose one level of nesting. After processing all original outermost quantifiers the remaining matrix has smaller restricted depth. Induction eliminates the search. At depth zero the pure relation tests are independent of $y$ and ordinary algebraically closed field elimination handles the field tests. This proves elimination of one ambient existential quantifier and hence all such quantifiers by induction and negation.

## Rectangles and truth-table reductions

All remaining variables now take algebraic values. If any complex parameters occur in a field polynomial, write its finitely many coefficients in a basis of their span over $\overline{\mathbb Q}$. On algebraic tuples vanishing is equivalent to vanishing of every coefficient polynomial in this basis. This step is qualitative for arbitrary complex parameters. For algebraic input it is unnecessary.

Use (1) on each remaining mixed field test. Every pure relation is already on one side. Finite unions of definable rectangles are closed under Boolean operations and projection of a variable from either side. These operations construct the asserted formulas, quantifying only within the appropriate structures. For a graph of a function each nonempty rectangle in the graph must have singleton output factor. This proves the finite-image assertion.

For a sentence with algebraic parameters the procedure gives a finite Boolean combination of sentences on the two separate domains before any oracle answer is requested. Conversely each separate sentence translates directly by restricting quantifiers in the expanded field and interpreting polynomial trace relations there. This proves the truth-table equivalence.

When the orbit side has no extra relations its theory is decidable directly. Restrict each variable to one orbit at a time, resolving overlaps by the effective isogeny test on the anchors. For a quantifier-free matrix of polynomial tests use (1) with no $u$ variables. Discard products incompatible with the assigned orbits. In a remaining product the variable to eliminate either ranges over a singleton free line independent of the others, is a specified constant, or is modularly linked to another coordinate. The last two conditions define finite fibers consisting entirely of eligible orbit elements because the other coordinates have their assigned orbits. In the first case the product test is independent of the eliminated variable. Evaluate the Boolean formula outside the finitely many finite fibers, always possible since the orbit is infinite, and also existentially on each fiber by field elimination. This gives ordinary polynomial tests on the remaining variables, so induction decides the sentence.

## Example with units

Take $A=\mathcal O_{K,S}^\times$ in a fixed number field and put no extra relations on either side. If one also assumes [OpenAI's effective truncated Vojta inequality, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf), the resulting joint theory is decidable. For an algebraic polynomial on unit tuples, expand its coefficients in a basis over $K$ first. Each equation over $K$ becomes a finite disjunction of systems of monomial equalities by partitioning the terms into minimal vanishing blocks and listing their possible unit ratios. For each block size the effective height cutoff follows by the determinant descent of the [effective radical bound](../Powerful/) over $K$, excluding $S$ and the coefficient supports. The section comparison there uses the same local calculation with normalized log norms. Equivalently one searches the positive multiples of the big log canonical bundle on each stratum for a section after subtracting an ample bundle, and applies Theorem A recursively to the exceptions. A computed basis and torsion generator of the finitely generated unit group now turn all monomial tests into integer linear equations and finite congruences. Presburger arithmetic decides the separate unit theory. The rectangle theorem combines it with all the anchored orbit predicates.
