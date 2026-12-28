# Simultaneous layer maps remove the derived length bound

**Theorem.** In the comparison coset theorem of [the layer lifting proof](solvable.md), one may omit the fixed derived length bound altogether when all prime divisors are polynomially bounded. This holds for arbitrary signed membership predicates on genuine comparisons whose positive set is promised empty or a coset. Neither side need have a supplied automorphism group.

The important distinction is between a filtration of *one* solvable input group and the group of *all* changes of coordinates in its abelian factors. We project onto all factors at once. For a fixed point of this projection every ambiguity group that occurs in the lift is solvable, even when the unrestricted automorphism group is not.

## 1. Preprocessing

Use the preferred series of [the coordinate theorem](groupy.md) on the solvable input groups $G,H$, with its derived tails recorded. The deterministic replay records every tail, its words and its abelian layer. Work throughout with these fixed coordinates and presentations as in [Section 1 of the layer lifting proof](solvable.md). There are at most $b$ strict layers for $b$-bit encodings. Check that the lengths and corresponding abelian types agree. Write
$$
 Q_i=G/G^{(i)},\qquad A_i=G^{(i)}/G^{(i+1)}
$$
and use primed letters for the target. Thus $Q_0=1$ and $Q_{i+1}$ is an extension of $Q_i$ by $A_i$. Map representations use images of the prescribed generators. Composition uses their fixed word coordinates. To invert an isomorphism, express the target generators by words in the images, using generated solvable coordinates and retaining straight-line provenance. Alternatively a guessed inverse is unique and is checked by both compositions and the presentations. No power of a growing word is expanded into a list.

## 2. The fibre over every layer map

Fix a tuple of abelian comparisons $\beta_i:A_i\to A'_i$. Inductively maintain either failure or
$$
                     \mathcal T_i=f_i R_i,
$$
all comparisons of $Q_i,Q'_i$ inducing the prescribed earlier maps, by one comparison $f_i$ and generators of the group $R_i$ acting trivially on the earlier layers. Initially use the unique trivial data.

For $r\in R_i$ test whether $(f_i r,\beta_i)$ lifts to a comparison of $Q_{i+1}$ and $Q'_{i+1}$. Use exactly the affine relation calculation of [Section 3](solvable.md), without any additional comparison predicate. This is a direct test on $r$ and the fixed presentations. Its accepted set is empty or a coset of
$$
             S_i=\{r\in R_i:(r,1_{A_i})\text{ lifts on the source}\}
$$
by taking ratios of lifts. Once $R_i$ is known to be solvable the [coset selector](groupy.md) returns failure or a preferred $r_0$ and generators for $S_i$. Lift $(f_ir_0,\beta_i)$ by solving the affine equations, obtaining $f_{i+1}$. Lift the generators of $S_i$ with identity on $A_i$ using the source equations. Adjoin generators of the homogeneous shift kernel from those same equations, with both endpoints the identity.

These generate precisely $R_{i+1}$ by projection and the kernel description. The kernel is abelian, consisting of crossed homomorphisms into $A_i$. Since $S_i$ is a subgroup of $R_i$, induction proves solvability of every $R_i$. By the same argument the entire next fibre is $f_{i+1}R_{i+1}$. At the end test the required external predicate on $f_i r$ in this final generated solvable group. Its accepting set is itself empty or a coset by intersection. This produces the signed bit for existence over the specified tuple.

## 3. Size and independence of the tests

This is a polynomial sequence of calls to a **fixed** signed selector on successive explicit data. The predicate in its input never asks whether an element belonged to a previously selected coset. It tests a new affine relation system on given group maps. To make this precise, store a map in the fixed word coordinates on the original series generators of the current quotient, together with its inverse. Check the defining relations and both composites. Composition and evaluation use the original group operations and queries for the original word coordinates, which are a fixed signed interface at every level. An element of a quotient is a truncated word with the omitted digits zero on lifting. The inverse of a newly obtained isomorphism can always be supplied by the unique inverse check. Thus the operation of multiplying automorphisms in the selector never invokes the induction constructing $R_i$.

One may shorten each generating list by retaining only generators outside the span of earlier ones using generated subgroup membership, or replace it by its preferred prime series. Its length is bounded by the bit length of an automorphism encoding. The homogeneous solutions likewise have a polynomial-size generating list. Re-encode all answers as actual maps on the fixed generators before the next step. None of the signed test witnesses for obtaining these answers need be passed to a subsequent call. Polynomially many adaptive calls with these polynomial-size arguments are simulated by one transcript with private tests for each answer. This is the same bounded substitution depth as a single polynomial algorithm calling the selector, irrespective of the derived length. The arbitrary external predicate is used only at the last step.

## 4. Joint selection

On all abelian layer comparisons the test just constructed has accepting set precisely the projection of the original comparison coset. A nonempty projection is a coset under the image of its underlying subgroup because all the layers are characteristic. After the fixed abelian identifications the ambient group is the single product
$$
                         \prod_i \operatorname{Aut}(A_i).
$$
Apply [the primary kernel theorem](bridge.md) for products with polynomially bounded primes, equivalently Section 2 of [the layer proof](solvable.md) on the concatenated list. The residue factors are treated jointly by [the mixed-field matrix theorem](matrix.md), so this introduces one bounded-depth substitution, regardless of the number of layers. This proves the theorem.

In particular one may use this result at the small primes anywhere in the [metabelian proof](metabelian.md) or related nilpotent extensions. The proof does not assert that arbitrary membership cosets in a matrix product of unbounded characteristics have a uniform signed selector.
