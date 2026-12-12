# Perfect cuboids and an effective alternative

**What is gained.** [Stoll and Testa, §§1 and 7](https://arxiv.org/pdf/1009.0388) explain why a classification of low-genus curves on the cuboid surface, together with Bombieri–Lang, implies finiteness of perfect cuboids up to scaling. [Sato, December 9, Corollary 3](https://hexagonmath.org/pdf/2612.00964v1#page=2) explicitly assumes Bombieri–Lang and reports the needed geometric classification. The empty-boundary case of [OpenAI, Theorem C](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf) supplies that arithmetic input. The effective Theorem A gives a further algorithmic implication.

The [classification preprint](https://hexagonmath.org/2612.00964v1) is a **separate input**. Its own submission record marks the text as primarily AI-generated with no parts marked as understood by a human. We have not verified that classification. We give a version of the algorithm whose output can expose any unresolved low-genus obstruction explicitly.

**Alternative using only the stated effective Vojta theorem and established surface geometry.** A terminating procedure produces a finite list of primitive perfect cuboids and a finite list of geometrically integral curves over $\mathbb Q$ on the surface. Each curve has geometric genus at most one and meets the open set of nondegenerate cuboids. Every primitive perfect cuboid absent from the point list lies on one of the listed curves. If the curve list is empty the point list is exhaustive.

**With the classification.** The curve list must be empty. Hence an algorithm can return the entire finite list of primitive perfect cuboids, including a computable upper bound for their largest edge. No execution of the exceptional-set algorithm, numerical bound, or decision on actual existence is claimed here.

## One call on a surface

Write $a_i$ for the edge lengths, $b_i$ for the face diagonals opposite them and $c$ for the body diagonal. The projective model $\bar S$ in seven homogeneous coordinates is
$$
 a_i^2+b_i^2=c^2\quad(1\le i\le3),\qquad
 a_1^2+a_2^2+a_3^2=c^2.
$$
On the open $U$ where all seven coordinates are nonzero, a rational point yields a perfect cuboid by taking absolute values, clearing denominators and removing the common gcd. Sort the edges to remove permutations. Conversely every such integer cuboid yields one of these points. The singular points are outside $U$, as also follows from the independent Jacobian rows using the three nonzero $b_i$ and a nonzero $a_i$.

On the minimal resolution $\pi:S\to\bar S$ the canonical bundle is $\pi^*\mathcal O(1)$, big and globally generated, by [Stoll and Testa, §1](https://arxiv.org/pdf/1009.0388). Use the seven pulled-back coordinates for the height $h_{K_S}$, which is nonnegative. Apply effective Vojta over $\mathbb Q$ with empty boundary, degree one, $A=K_S$, identical height presentations, tolerance $1/2$ and prescribed constant $-1$. The discriminant term vanishes. Off the computed proper closed set $Z$ we would have
$$
 \tfrac12 h_{K_S}(x)\le-1.
$$
Thus every rational point of $U$ lies in $\pi(Z)$. Projective elimination computes this closed subset of dimension at most one. The singularities of $\bar S$ require no lifting choices on $U$.

## Finite descent on the exceptional set

Compute the geometric components over a common finite Galois extension. Discard components disjoint from $U$. Solve the zero-dimensional loci by polynomial elimination and rationality tests. A curve moved by the Galois group can contribute rational points only at its intersection with a distinct conjugate. This is another computable finite set. For a geometrically integral curve fixed by Galois, descend its equations to $\mathbb Q$, for example using a unique reduced Gröbner basis. Include all its singular rational points in the finite checks.

Normalize each remaining curve and compute its genus. For genus at least two the canonical system is globally generated and big. The same height argument with constant $-1$ confines the rational points to a computable zero-dimensional locus. Push those points down and test the open condition. Every smooth rational point has a unique rational lift. Retain only the curves of genus zero or one in the unresolved list. These operations terminate regardless of whether the proposed classification holds.

By the last paragraph of [Stoll and Testa, §7](https://arxiv.org/pdf/1009.0388), among the known low-genus curves the only ones defined over $\mathbb Q$ are conics parametrizing degenerate cuboids. Thus any retained curve would be a concrete exception to the claimed classification. With the classification as input, the finite checks above exhaust $U(\mathbb Q)$. Taking the largest primitive edge in the resulting list, or zero if empty, gives the promised bound. In particular the logical gain from the effective theorem is a stopping rule for a search that might otherwise run forever.
