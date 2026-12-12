# Projective morphisms, iteration and isomorphism

Four research drafts on decision problems for smooth projective varieties. The common question is how much arithmetic survives when one forgets the coordinates used to construct a variety. The strongest example asks about a single variety and the second iterate of an arbitrary self-map.

## The main construction

[Nonconstant morphisms and two iterations](Nonconstant.md) starts with any computably enumerable set $I$. The construction gives a fixed smooth projective $X$ and one smooth projective family $Y_t$ over an abelian variety, all over $\mathbb Q$. Write $Y_n$ for the fibre at $[n]P$ for a fixed rational point $P$ of infinite order.

For every characteristic-zero field, the following are equivalent.

1. $n\in I$.
2. There is a nonconstant morphism $X\to Y_n$.
3. There is a closed immersion $X\hookrightarrow Y_n$.
4. The single variety $X\times Y_n$ has a nonconstant endomorphism whose square is constant.

The proof forces every nonconstant map $X\to Y_n$ to be a closed immersion. On either factor separately every nonconstant endomorphism is an automorphism. The varieties have irregularity zero. The products all have the same birational type and the same smooth manifold over $\mathbb C$. Choosing a computably enumerable complete $I$ makes each of the geometric questions as hard as the halting problem on this input sequence.

The [earlier containment construction](https://github.com/Dugongue/MathProofs/blob/183b1e85cf441d042705dc08a61de19d8a14c574/ManinGanzProjectiveContainment/README.md) always admitted maps onto curves. The new proof uses a free finite quotient. Every nonconstant map must lift with a prescribed relation between the group actions. A subgroup acting trivially on the abelian base has no fixed point on the target projective fibres. This rules out maps that forget the source projective fibres. The remaining maps have to satisfy the arithmetic encoded by the line bundles.

Sections 6 and 7 give variants with a fixed target, with equal dimensions, and with embeddings over every finite ring outside a fixed finite set of primes. In the last variant the obstruction survives in the compatibility of lifts through all powers of a single prime.

## Three complementary results

| Draft | What the proof establishes | Essential qualification |
| --- | --- | --- |
| [Sections, retractions and dominant composites](Products.md) | Undecidability of a section over a fixed fourfold, an abstract retraction onto a fixed fivefold, and a dominant composite through a varying variety starting and ending at a fixed sixfold. | The fourfold projection has a section on a neighborhood of every proper closed subscheme. In the sixfold problem an embedding and a smooth surjection always exist separately. |
| [Coincidence spectra of automorphisms](Dominance.md) | On a fixed elliptic power, one varying conjugate among fixed graph tests realizes arbitrary computably enumerable membership. Fixed tests alone prescribe the possible counts of transverse coincidences. | Graph avoidance is part of the problem. Blowups and resolution convert the tests into projective section and lifting questions. |
| [Isomorphism of products of split projective bundles](Isomorphism.md) | Geometric isomorphism is decidable from projective equations under the stated structural promise. Over number fields the general version in this class is Turing equivalent to solubility of abelian torsors. | The inputs must admit presentations as fibre products of split projective bundles over an abelian torsor. The geometric algorithm needs no supplied splitting. |

## Limits and status

The proofs are research drafts for independent scrutiny. They use no provisional arithmetic claims. The constructions are high dimensional. In the equal-dimensional variant of the first paper every nonconstant image still has positive codimension. Unrestricted dominance between equal-dimensional smooth projective varieties and unrestricted smooth projective isomorphism remain unresolved here.

A useful distinction for further work is that the embedding problem can test one column of an integral matrix against many quadratic forms. The isomorphism problem in the split class transports all the forms simultaneously, which permits arithmetic group algorithms. A route to unrestricted dominance would have to retain the freedom of that column while forcing full image dimension.
