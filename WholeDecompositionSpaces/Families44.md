# Whole optimal spaces in one-coefficient families

Let $k$ be a field of characteristic zero and $X\to\mathbb A^1_k$ an affine finite-type family with all geometric fibres nonempty. Fix $d\ge3$.

**Relative theorem.** There is a pencil $F_a$ of concise absolutely irreducible degree-$d$ forms, with just one varying monomial coefficient, for which the unordered shortest weighted Waring scheme over the parameter line is isomorphic to
$$
                       X\times R_0
$$
over that line, with $R_0$ smooth, rational and geometrically integral with a $k$-point. The length is the common geometric minimum $N$ for ordinary and Waring rank in every fibre. The isomorphism is preserved by arbitrary base change. The three-way tensor version has the same conclusion with a single varying tensor entry and the rational factor of [the matrix theorem](Matrix44.md).

**Proof.** In the matrix theorem present the total space over $k$ with a coordinate for the structure map. Add one equation pinning that coordinate to $a$. Use a separate equation edge for this linear equation and put $a$ in its prescribed scalar reading in the corner block $G$. All affine subspaces, probes, missing positions and tag vectors are constant. Thus only one entry of $N(0)$ in the notation of that proof varies, in the slice indexed by $f_0$. The pivot minor for the completed matrix remains invertible over the whole family.

Now apply [whole-space universality](Powers44.md). The numbered spaces and the auxiliary powers are fixed. The single changing tensor entry contributes to one monomial of the transversal, with nonzero coefficient. Split geometric optima exist in every geometric fibre. The matrix inverse operations and the no-mixing proof use local rings over $k$ with an arbitrary parameter element. In particular the argument reducing coefficients modulo their own ideal uses a fixed reduced auxiliary power scheme independent of the parameter. All subsequent choices of linear splittings, trivializations by fixed minors, and normalization charts work over the line. The permutations used to descend the product description act only on its fixed factor. This proves the relative isomorphism.

## 1. Algebraicity and smooth optima

Use the affine test in [the branched-cover theorem, §6](Arithmetic44.md) over $\mathbb Q$. Thus the tested fields have bounded constant degree and admit the specified local embeddings into bounded-degree covers of special varieties under the Albanese conditions there, or the stated towers. Fix the bounds, including one for finite constant extensions, in advance. The input $a$ is any element of the tested field $L$. Write $L'$ for any of the permitted constant extensions, including $L$ itself. The arithmetic test has an $L'$-point exactly when $a$ is algebraic over $\mathbb Q$, has points over every completion at a nontrivial absolute value, and has points over two finite extensions of coprime degrees. Its geometric fibres are all nonempty by the constant alternatives. The arithmetic conclusions here use the Jaswal–Ryan rational witness input of that theorem.

By the relative theorem and the Galois description in [§6 here](Powers44.md), a shortest decomposition even with **unordered geometric terms** exists over $L'$ exactly on the algebraic inputs. The same holds for split decompositions. Both always exist over every completion. Likewise [the Gorenstein theorem, §5](Algebra44.md) applied to the affine test gives a one-entry local Gorenstein multiplication pencil of socle degree three. For ordinary and symmetric multiplication and for weighted cubes under the socle pairing its costs are a fixed threshold on algebraic inputs and exactly one higher on transcendental inputs. Every completion gives the lower cost.

For a different pencil replace the affine test by a finite disjoint union of affine pieces with smooth fibres, preserving points over all fields. Reduce, take affine opens away from component intersections smooth over the line on dominating components and smooth over the image point on vertical components, and use Noetherian induction on the remainder. Write $U$ for the resulting family. Add a disjoint constant component $\operatorname{Spec}\mathbb Q[z]/(z^b)$ with $b\ge2$ before applying the relative theorem. In every fibre the **full** unordered Waring scheme now splits into the open and closed pieces
$$
                 U_a\times R_0,\qquad
                 \operatorname{Spec}(L'[z]/(z^b))\times R_{0,L'}
$$
over $L'$, using base extension in the first expression too.

Consequently rank is constant and a split optimum exists over the parameter field. The first piece is precisely the smooth locus, with a smooth split optimum whenever it has a rational point. On transcendental inputs the completed local ring at **every** rational unordered optimum is exactly
$$
                  L'[[t_1,\ldots,t_{\dim R_0},z]]/(z^b).
$$
The same holds at ordered rational optima by étaleness. Over each completion smooth split optima exist. In comparison, the [pointed retractions](../ShortestListsAndSmoothPoints/Smooth42.md) gave a split copy of the truncated ring at such points. Here the entire local ring is specified.

## 2. Primitive extension degrees without a splitness condition

Use the fixed branch fields and variety of [the primitive-degree theorem](../ShortestListsAndSmoothPoints/Geometry42.md), under its stated inputs from Li. Given $B\ge2$ and independent computably enumerable families $\mathcal W_m$ of finite sets, $2\le m\le B$, this gives a smooth projective variety $V/\mathbb Q(t)$ such that over
$$
                    F_J=\mathbb Q(t)(\sqrt{p_i t}:i\in J)
$$
it has no point but admits a primitive closed point of degree $m$ precisely if $I\subseteq J$ for some $I\in\mathcal W_m$. Here $p_i$ runs over the specified sufficiently large primes. Primitive means that the residue field has no proper intermediate extension. All completions at nontrivial absolute values have points.

Apply the absolute whole-space theorem over $\mathbb Q(t)$ with $X$ the disjoint union of a finite affine open cover of $V$. This produces one form, with the following assertions simultaneous on all $F_J$. Its unordered minimum Waring scheme has no rational point, has points at all completions, and has precisely the prescribed primitive degree tests. Indeed over every extension its point predicate is identical to that of $V$. In a primitive extension a point on either side must have full residue field by the absence of rational points. The same conclusions hold for the smooth locus of the known-optimum variant obtained by adjoining the disjoint thickening above. In particular for $B=3$ one can arrange that the least degree of a field of definition of an unordered smooth optimum is two or three with undecidable choice on singleton inputs. Take the degree-two test complete computably enumerable there and the degree-three test always true.

This last assertion concerns the field of definition of a whole decomposition. No condition is put on the individual summands. It does not assert independent control over all imprimitive closed-point degrees.
