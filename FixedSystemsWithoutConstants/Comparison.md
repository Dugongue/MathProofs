# Comparing the tests and composing tensors

For a nonzero integral bilinear map $B$ write $\mathcal V(B)$ for its visible fields up to isomorphism and $\mathcal T(B)$ for the integer polynomial systems passing its [finite table test](Fields.md). Compare tests on the same **polynomial input**, allowing each map its own table size.

## Complete comparison

$$
 \mathcal T(B)\subseteq\mathcal T(C)
 \quad\Longleftrightarrow\quad
 \mathcal V(B)\subseteq\mathcal V(C).
$$

Field inclusion implies test inclusion by the exact test. Conversely, for each visible $K$ use just the minimal polynomial of a primitive element. A positive answer for $C$ gives an embedding into a field visible to $C$. Restrict its three linear maps to the embedded copy. Thus a single irreducible univariate equation detects any failure of inclusion, of degree at most the largest scalar projection rank of $B$. Equivalently, one need only check the maximal visible fields of $B$, since bounded degree terminates every chain of strict embeddings. The set of maximal fields need not be finite.

This invariant concerns the specified tests. It need not distinguish arbitrary many-one degrees or characterize all possible systems on the underlying maps.

## Tensor products

For $K\in\mathcal V(B)$ and $L\in\mathcal V(C)$ at least one field factor of $K\otimes_{\mathbb Q} L$ belongs to $\mathcal V(B\otimes C)$. Here the tensor product map takes paired pure tensors to the tensor of the two outputs. Tensor the three witnessing maps. Their product identity extends by bilinearity and the output on the unit is a nonzero pure tensor. The finite separable algebra is a product of fields, as follows by factoring a separable primitive polynomial of $L$ over $K$. At least one factor unit has nonzero output. Restrict to that factor. In particular for linearly disjoint fields the compositum is visible, with degree the product. Taking one field rational also proves preservation under tensoring with any nonzero map.

For multiplication maps of fields this is exact. The tensor map is multiplication on the product algebra. If another field is visible, project to a factor with nonzero output on its unit input. Normalizing there gives a field embedding by the multiplication identity in [the field examples](Fields.md). Conversely every subfield of every factor is visible by inclusion in that factor.

## Strict gain from repeated copies

For independent direct sums with independent output coordinates, each visible field projects to a visible field of at least one summand by choosing a component where the output on 1 is nonzero. Extension by zeros proves the reverse. Thus the direct sum gives exactly union of spectra.

Tensoring a map $B$ with the scalar dot product of length $s$ instead sums the $s$ values in a **shared** output. Suppose $K$ is visible to $B$ and $L/K$ has degree at most $s$. The relative trace form on $L$ is nondegenerate. Choose dual $K$-bases so that $\operatorname{Tr}_{L/K}(ab)$ is the dot product of the two coordinate lists. Apply the witnesses for $K$ coordinatewise and pad with zeros. The result is $h(\operatorname{Tr}_{L/K}(ab))$, nonzero on 1 in characteristic zero. Thus every such extension becomes visible.

For $B$ multiplication on $K$ the exact spectrum of this shared sum consists of fields $F$ for which **some** factor of $K\otimes_{\mathbb Q} F$ has degree at most $s$ over $K$. Sufficiency follows by the trace construction and restriction. For necessity extend any rational witnesses for $F$ by $K$-linearity to $K\otimes F$, using the $K$-bilinear dot product on $K^s$ as target pairing. The output is still nonzero on 1. Restrict to a factor whose unit survives. Both input maps on it are injective over $K$ by testing inverses, giving the bound.

For example two separate copies of rational multiplication still detect only rational points. Adding the two output coordinates detects all quadratic points as well. The equation $x^2+1=0$ separates the two constructions. More generally each increase from $s$ to $s+1$ for rational multiplication is strict by $x^{s+1}-2$ and Eisenstein's criterion.