# What partial tensor observations can encode

## One smooth family for two decision problems

For every computably enumerable set $E$ of nonnegative integers there is a smooth affine family over the integer parameter line, with geometrically integral rational fibres, such that the fibre at $n\ge 0$ has an integral point exactly for $n\in E$. It has sections over both $\mathbb Z[1/2]$ and $\mathbb Z[1/3]$. The very same fibres occur as

* schemes of rank-three matrix completions with binary observations of maximum degree seven and uniformly bounded bandwidth, and
* schemes of divided degree equations for extension to the two-sphere on a single finite simply connected four-complex with two prescribed degrees.

Here rationality of a fibre means birationality to affine space over its residue field. The statement about degree equations concerns obstruction coordinates, without identifying distinct extensions having the same degrees.

**Proof.** Choose an integer polynomial $P(n,w)$ representing $E$ with integer witnesses by the Davis–Putnam–Robinson–Matiyasevich theorem and four squares. Introduce independent variables $q,t,u$ and set

$$
H=(q-1)^2+q^2P(n,w)^2,\qquad
F=1+3(1+3t)H,\qquad Fu=1.
$$

Forgetting $u$ identifies this scheme with the principal open $D(F)$ in relative affine space. For $q=0,t=0,w=0$ one has $F=4$, yielding the first section. For $q=0,t=-1/3,w=0$ one has $F=1$, yielding the second. Thus every geometric fibre is a nonempty open of affine space, proving all geometric assertions. Every local ring admits one of the two sections since 2 and 3 are comaximal. The sections have no obligation to agree over their intersection.

Over $\mathbb Z$ the unit $F$ must equal 1 by reduction modulo 3. Since $1+3t$ cannot vanish, $H=0$, so $q=1$ and $P=0$. Conversely any witness gives a solution with $q=u=1,t=0$. In particular the argument does not use disconnected components to distinguish global from local witnesses.

Introduce a variable for each circuit operation defining $F$, leaving $Fu=1$ as the last equation. This is an isomorphism by elimination. The Jacobian minor on gate outputs followed by $u$ is triangular with determinant $F$, a unit everywhere on the family. The [four-complex construction](topology.md) applies to these quadratic equations with the parameter as a degree. Its logarithmic dimension result applies to this minor at either section. For [matrix completion](completion.md) specialize the parameter by the binary accumulator there. Unique elimination of the accumulator and all normalized coordinates preserves the fibre over $\mathbb Z$. Only the bit stages grow with $n$. This proves both assertions.

**Uniform observation pattern.** For a given bit length use the same addition circuit even for a zero bit, with dedicated pinned bit variables. The only changes are the prescribed values at those bit positions. One can also keep the number of prescribed ones constant by pinning a fresh unused complementary scalar per bit, uniquely determined by its pin. Thus for a complete $E$, even the source pairing, graph per length, number of observations of each value, smoothness, geometric integrality and existence over all local rings can be fixed in this sense. No computable test of those data decides integral existence. Indeed a set constant on every bit length need not be decidable, but one can choose $E$ explicitly by encoding a complete set $A$ as $\{2m+2:m\in A\}$, with all odd inputs rejected. Every accepted input has a rejected successor of the same length.

## Scope of the comparisons

The cut price of a fixed integral tensor is the logarithm to base two of its rational flattening rank at a chosen bipartition. The complexity question for partial restriction fixes that tensor and varies a list of prescribed individual evaluations on unknown local vectors. A classification of sources for that problem would classify decision problems. It would not decide individual instances, or automatically classify other observation rules. None of the arguments here requires a general single-copy classification.

* [Marked lines](geometry.md) gives a polynomial-time equivalence over the rationals for smooth quartics, with good reduction at 5 and local lines. Applying it to the four-rowed minors and binary observations above transfers rational completion. Applying it directly to the smooth family would always give a rational yes instance because of the sections. This explains exactly where the integral information is lost.
* [Zero-error codes](capacity.md) keeps every cut price equal across graphs at each length while exact rank deficits recover the mixed code sizes. It concerns a sequence of constructed tensors, with no assumption on rank under tensor powers.
* [Extension and logarithms](topology.md) separates a fixed complex from a conditional realization on a closed six-manifold. The dimension calculation concerns an explicitly constructed split torus.

These are written research proofs with a Lean fragment in the matrix note. The cited recent preprints are identified where used. No priority claim is made.
