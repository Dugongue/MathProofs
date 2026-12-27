# From graph parity to tensor transporter characters

Four research notes for review. Write $J$ for the Jacobson radical of a finite-dimensional associative unital algebra. The main comparison uses its square and cube to distinguish two classes of inputs. It makes no assertion that the two complexity classes are distinct.

## The algebra comparison

* [Square-zero radicals](four-algebra.md). For arbitrary isotopes of multiplication with $J^2=0$, a graph-isomorphism oracle recovers the entire transporter determinant coset in polynomial time in fixed characteristic. Over each fixed odd field a single determinant sign in this family is GI-hard even with an ordinary transporter supplied. The sign comes from a permutation on the odd matrix blocks of the geometric quotient.
* [Cube-zero radicals](four-cube.md). Over each fixed finite field of more than two elements, the full special-linear three-tensor problem reduces by a constant list of nonadaptive tests to determinant-one algebra isomorphism with $J^3=0\ne J^2$. The algebras are connected and split basic. Every isomorphism in the construction fixes the quotient vertices individually. Thus recovering permutation signs alone misses the full difficulty. Over the ternary field seven determinant-one questions on algebras with at most six quotient vertices suffice.

For the second result, each primitive cyclic character of the unknown transporter triple is read by the determinant on one algebra. Extra free products set the coefficients of the input determinants and control exactly the ambiguity contributed by auxiliary maps. This leaves a concrete sufficient goal for the unrestricted reduction over each fixed field. It would suffice to convert determinant-one isomorphism for those algebras to ordinary tensor isomorphism.

## What transfers from graphs

* [Parity and simultaneous determinant constraints](four-graphs.md). Even graph isomorphism and two monomial versions are polynomial-time Turing equivalent to GI over fixed fields. The two monomial actions require different corrections. A single oracle transcript recovers simultaneous character constraints, fiber counts and witnesses for weighted arrays over fixed fields.
* [Adaptive marking costs](four-actions.md). When a target twist is hidden and accessible only through auxiliary markings, even exact counts need exponentially many queries to recover a determinant bit in the stated width range. The upper bound matches up to a field-dependent constant. The argument uses the earlier result *Sharp finite-field width for enforcing determinant one by fixed tensors*.

The last result restricts how a query is constructed. It leaves algorithms that read and transform the raw target unrestricted. The general polynomial-time reduction from special-linear to ordinary tensor isomorphism remains open.
