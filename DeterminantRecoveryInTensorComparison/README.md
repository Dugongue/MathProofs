# Determinant recovery in tensor comparison

Eight research notes over $\mathbb F_3$. The unrestricted polynomial-time reduction from special-linear to general-linear tensor isomorphism remains open. The results below treat different parts of that reduction and give two limits on proposed methods for the rigid case.

## What has to be recovered

After ordinary equivalence succeeds, all comparison triples form a coset of the source automorphism group. Encode the determinants by bits, with zero for $+1$. If $D\le\mathbb F_2^3$ is the image of the automorphisms, the attainable vectors form $v+D$. A special-linear comparison exists exactly when
$$
\lambda(v)=0\quad\text{for every }\lambda\in D^\perp .
$$
For each of the seven nonzero linear forms the reversal question asks whether the corresponding determinant product can be negative on an automorphism. The answers determine $D^\perp$. For a basis of that annihilator the comparison signs are constant, so reading them decides the problem. Even a unique comparison may have a negative sign.

The notes use named diagrams of linear and bilinear arrows and vector pins. An ordinary three-tensor fits by dualizing two slots and using the resulting bilinear arrow. Dualization preserves determinant signs over this field. Extra markings can be packed into ordinary TI as explained in [the weight calculation](nineteen-split.md). Rigid means that all rational automorphisms of a diagram are identities. It refers to the marked diagram before packing. An independent three-slot tensor on nonzero spaces has the unavoidable scalar kernel.

## Removing parts of the automorphism group

* [Congruence subgroups](nineteen-congruence.md) gives a deterministic polynomial-time ordinary TI reduction to find generators of $H\cap(1+J)$ for **any supplied nilpotent matrix algebra** $J$. For algebra cosets with an unknown complementary action it removes the kernel one layer at a time. The bound depends on the largest missing dimension in a layer. A quadratic refinement can avoid enumerating that full space.
* [Split torus weights](nineteen-split.md) computes the full reversal image without an oracle for smooth connected stabilizers with the stated split type A quotient, allowing an arbitrary unipotent radical. With disconnected stabilizers of the indicated type and logarithmic weight multiplicity on designated vertices, ordinary TI recovers every sign.
* [Residual centralizers](nineteen-centralizer.md) reduces fixed signs to ordinary TI and one rigid query when the torus-fixed unipotent subgroup vanishes and the rational center of the reductive quotient has bounded rank. It extends to the stated short filtrations via univariate formal curves.
* [Line stabilizers](nineteen-torus.md) gives a separate scalar removal criterion that permits unbounded rank. An oriented graph family shows why saturation of the relations alone does not bound earlier support widths.
* [Noncentral three-groups](nineteen-arithmetic.md) quotients by a supplied subgroup preserved under comparisons when a bounded tensor power contains its regular module. The comparison need not match specified generators. The note also gives tests without supplied generators.

## Direct search and its limits

* [Sparse quadratic defects](nineteen-rigid.md) lists possible images from a linear relaxation of the images and their products in time $3^{O(\sqrt{s})}\operatorname{poly}(N)$ for quadratic fiber dimension $s$, with a sharper bound from the pattern of missing products.
* [Truncated equations](nineteen-algebra.md) proves that a simultaneous multiplication test forces exactness at a larger degree. A rigid family needs nearly linear degree for the specified simultaneous and single-edge tests, although adaptive recovery is easy.
* [Plane sections](nineteen-geometry.md) reads a geometrically separated sign with bounded error and cost polynomial in a degree bound, without a supplied orbit chart. A pinned algebra with one moving vertex forces exponential separating degree.

The two lower bounds concern particular certificates. Neither excludes adaptive use of visible tensor entries. Conversely the positive results do not show that an arbitrary rigid comparison admits sparse quadratic equations or low-degree geometric separation. The rigid sign query remains an additional oracle wherever it occurs.
