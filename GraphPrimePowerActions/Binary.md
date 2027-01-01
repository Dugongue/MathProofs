# Vertex-primitive graphs on two to a prime power

For clarity, the orders in this note are $2^\ell$ with **prime exponent** $\ell$. The graphs are finite simple graphs. Vertex-primitive means that the full automorphism group acts transitively and preserves no partition except equality and the universal relation.

**Corollary.** Let $\mathcal P$ consist of all vertex-primitive graphs of these orders. Then the following three ordinary languages are in $\mathsf{UP}$:
$$
 \mathcal P,\qquad
 \{(X,Y):X\in\mathcal P,\ X\cong Y\},\qquad
 \{(X,Y):X,Y\in\mathcal P,\ X\not\cong Y\}.
$$
On $\mathcal P$ the entire automorphism group has unique polynomial-time recovery, and on $\mathcal P\times\mathcal P$ so does the whole comparison coset, including emptiness.

**Proof.** Test the order condition directly. Complete and empty graphs are vertex-primitive with known symmetric group. Separate these cases deterministically, including in comparisons. For all other graphs in this degree range we claim
$$
                   X\in\mathcal P\quad\Longleftrightarrow\quad
                   X\in\mathcal D_1
$$
with $\mathcal D_1$ from [Recognition](Recognition.md).

Only the forward direction needs proof. In the classification of primitive groups of prime-power degree used in Recognition, Section 2, a non-affine product with at least two coordinates would have alphabet size $2^e$ and $a\ge2$ coordinates with $ea=\ell$. This forces $e=1$, incompatible with an alphabet of at least five points. A non-affine almost simple group would be doubly transitive because the exceptional degree $27$ is absent. That would give a complete or empty graph.

The full group is therefore affine. Its linear stabilizer is irreducible in dimension $\ell$ over $\mathbb F_2$. Any nontrivial permuted direct sum would have equally sized summands by irreducibility, hence consist of $\ell$ lines. Each line contains just one nonzero vector. The sum of these vectors is nonzero by directness and fixed by the whole stabilizer, a contradiction. Thus its linear action is primitive.

Apply Recognition on the remaining inputs. The deterministic initial split ensures unique transcripts even in the small degrees where symmetric groups themselves can be affine. $\square$

The third language asks for two vertex-primitive graphs. Nonmembership of an arbitrary graph in $\mathcal P$ is not one of the conclusions.
