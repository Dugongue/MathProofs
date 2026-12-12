# Fixed surfaces, automorphisms and projective dominance

Five research drafts on how much arithmetic can survive when the source, the ambient variety or even both varieties are fixed. They extend [the papers on morphism diagrams](https://github.com/Dugongue/MathProofs/tree/08e2e078b73bbf49aa8031c24e472a9dbd68fe8c/ManinGanzMorphismDiagrams).

## Start with the fixed surface

There is a smooth projective surface $S$ over $\mathbb Q$ with ample canonical class, geometric Picard number one and irregularity zero. For every computably enumerable relation $R$ on tuples of natural numbers, the first draft constructs a smooth projective family $Y_z$ over a power of an elliptic curve such that
$$
 S\longrightarrow Y_{([n_1]P,\ldots,[n_k]P)}
 \text{ admits a nonconstant morphism}
 \quad\Longleftrightarrow\quad
 (n_1,\ldots,n_k)\in R .
$$
Here $P$ is a fixed rational point of infinite order. Every nonconstant morphism is a closed immersion. A universal binary relation lets one keep the entire family fixed as well, using one parameter for the program and one for the input.

There is also a result with **both source and target fixed**. For any computably enumerable $I\subseteq\mathbb N$ one can choose a smooth projective $Y$ and $d>\dim Y$ such that the scheme of maps from $S$ to $Y$ over $\mathbb C$ is smooth everywhere and its connected component dimensions form exactly
$$
 \{\dim Y\}\ \cup\ \{d+n:n\in I\}.
$$
The isolated value comes from constant maps. This is a statement about all connected components of a scheme locally of finite type. The dimensions are unbounded when $I$ is infinite.

## The papers

| Paper | Main result |
| --- | --- |
| [A single surface testing all computably enumerable relations](FixedSurface.md) | The two theorems above. Section 2 controls all independent pairs of elliptic directions at once. Section 3 selects the surface over $\mathbb Q$. Section 7 determines the entire scheme of maps. |
| [The threefold construction](Maps.md) | A fixed threefold with the analogous nonconstant-map result. Its finite cover supplies the ambient geometry for the surface. There are two proofs of the line bundle test. |
| [Chern numbers and deformations of retract surfaces](Surface.md) | In one smooth projective ambient variety the joint values of two normal Chern numbers and a deformation dimension realize an arbitrary computably enumerable ternary relation up to explicit scalings and translation. The dimension spectrum alone can be undecidable even when the underlying topological complex normal bundle is fixed. |
| [Fixed loci and invariant differentials](Fixed.md) | Undecidability of existence of a nonidentity automorphism with connected fixed locus. On one variety even membership among the possible numbers of connected components can be undecidable. A related rank test is equivalent to Hilbert's tenth problem over the rationals. |
| [Dominance with a common smooth normalization](Projective.md) | Undecidability of unrestricted dominance for integral projective varieties of equal dimension. The singular sets can have arbitrarily high codimension. In one construction every dominant map is a finite birational universal homeomorphism. |

## Where the boundaries lie

The projective dominance examples are **nonnormal**. The normalization is fixed and smooth, and all the arithmetic there comes from which identifications or first-order conditions an automorphism respects upon descent. The unrestricted dominance problem for smooth projective varieties of equal dimension remains open in this work.

The fixed surface is chosen by existence and specialization arguments. Its equations can be fixed for the reductions, but the proof gives no small explicit model. Target dimensions are large. The rational Diophantine equivalence in the automorphism paper leaves the rational decision problem unresolved.

These are research drafts for independent review. No provisional arithmetic claims are used. The proofs use classical algebraic geometry and computability theory, with references in the individual papers.
