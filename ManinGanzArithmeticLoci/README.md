# Arithmetic loci in geometry and topology

Four research drafts. The first three use the [Burungale–Bhargava preprint](https://arxiv.org/abs/2612.08971) as a theorem, specifically its Diophantine definition of the integers over the rationals. The fourth is independent of that input.

## One set, three realizations

Fix any computably enumerable set $I$ of natural numbers. Choose the objects in these papers once for $I$. Then the following tests all have the same answer for every $n\ge0$.

| Input that varies | Geometric or algebraic test |
| --- | --- |
| $[n:1]$ on one projective line | Does the [smooth projective fibre](BBRank.md) have an automorphism moving exactly two independent directions on global one-forms, meaning $\operatorname{rank}(f^*-1)=2$? |
| $[n]P$ on one elliptic curve | Does the [projective bundle](BBGeometry.md) contain a smooth elliptic curve with trivial normal bundle? |
| $[n:1]$ in a central two-torus | Does the [circle quotient of one closed nilmanifold](BBTori.md) retract smoothly onto a two-torus? Equivalently, is some positive power of $c^n d$ a single commutator in the original lattice? |

The answer is yes precisely on $I$. In the first two constructions the complex projective fibres are mutually diffeomorphic within each family. In the third, passing to any connected finite cover preserves the answer. Taking $I$ complete gives undecidability for each test.

The common step is to realize rational witnesses on a projective scheme cut out by quadrics, retaining the input as a ratio of forms. The rank paper uses symmetric rank-one matrices, the elliptic curve paper uses line bundle pullbacks, and the nilmanifold paper uses decomposable bivectors. The need for rational witnesses survives even when the geometric test takes place over the complex numbers.

For a stronger quantifier, see §5 of the [rank paper](BBRank.md). In one fixed family the Zariski density of the rank-two locus on a specified line is $\Pi^0_2$-complete. The same question can be asked about fixed points on two lines of one fixed variety.

## How close are two polarized tests to ordinary isomorphism?

[Two polarizations on a single smooth projective family](BBProjective.md) gives a different phenomenon. All the rational fibres are isomorphic as unpolarized varieties. Each of two polarized isomorphism tests is decidable. Yet asking whether a finite chain of these steps connects two fibres realizes every computably enumerable equivalence relation, already on an invariant set with class bounds two and three. Bounds two and two give decidability for the integral linear actions considered there.

Section 6 reduces a sufficient condition for ordinary smooth projective isomorphism undecidability to four tangent coordinates. Realizing the prescribed full stabilizer remains open. The chain result alone does not settle [Ganz's question about ordinary isomorphism](https://hexagonmath.org/pdf/2612.00860v1#page=139).
