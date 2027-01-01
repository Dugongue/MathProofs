# Recovery from moving tuples of slices

This is a one-query version of the [layer construction](Layers.md) in which no selected slice span needs to be invariant. The source may use linear combinations over an extension field, even if the tensor comparison is over the ground field. The input field $k$ is any explicit finite field.

Use an injective pencil $A:V\to\operatorname{Hom}(X,Y)$, and optionally matched flags on $X,Y$ as in the layer theorem. The flags may be trivial. For any layer $D$ of either flag take a tuple $s=(s_1,\ldots,s_l)$ of source labels. Write
$$
 b_D(s)=\dim\operatorname{im}\left(\{(u,v):vA(s_i)=A(s_i)u\text{ for all }i,\ u,v\text{ preserve the respective flags}\}\longrightarrow\operatorname{End}(D)\right).
$$
The length of a tuple can be polynomial. Repetitions or dependencies are allowed.

## 1. A family of tuples

**Theorem.** Suppose that for each layer we have, on each side, a polynomial list of polynomial parametrizations of tuples of labels. Each parametrization uses at most a fixed number of variables and has polynomial degree. The following conditions suffice.

* Every actual comparison carries the union of images for the source to the union for the target, over every commutative coefficient algebra after scalar extension. The inverse also carries the images back. No correspondence of individual parametrizations is required.
* For each layer some source tuple in its family has $b_D(s)\le b$ for a fixed constant $b$, even if this happens only over an algebraic closure at a generic point of one parametrization. More precisely, we require either a supplied such tuple over an explicit extension of polynomial degree, or the bound at the generic point of at least one parametrization.

Then arbitrary joint determinant prescriptions reduce deterministically in polynomial time to one ordinary three-tensor comparison over $k$. The time includes the bit length of the field. The families may differ between layers.

For the generic option, the two ranks needed to determine $b_D(s)$ are the rank of the ordered linear system $L$ on $(u,v)$ and the rank after appending the entries of the layer projection $\pi$. Their difference is $b_D(s)$, by comparing nullities. Nonzero maximal minors witnessing both generic ranks have product of polynomial degree. Larger minors vanish identically. A grid longer in each coordinate than this degree contains a simultaneous witness, by successive univariate root bounds. Enumerate such grids for all parametrizations and retain any successful tuple. The number of parameters is bounded. If the field is small, construct an extension of polynomial cardinality by testing monic polynomials for irreducibility. The grid can be the same for all layers.

Fix this source tuple. For $C=A,B$ use the linear equations on flag-compatible maps
$$
 H A(s_i)=C(t_i)G\qquad(1\le i\le l)
$$
for any tuple $t$ in the family for $C$. Impose the two local split ranks from [Layers, Section 2](Layers.md), using self ranks at $t=s$. The layer outputs are again the invertible projected matrices. The identity belongs to the self family. For any actual comparison $(f,g,h)$ over $k$ the change
$$
 (t,G,H)\longmapsto (ft,gG,hH)
$$
gives the required bijection of families over all coefficient algebras. In particular $f$ is never required to preserve the chosen tuple. The determinantal charts in that proof apply separately after each substitution for $t$. The number of variables remains bounded and degrees remain polynomial. Use [Layers, Sections 1 and 3](Layers.md) to force the actual determinants of the layers and of the blocks of the label filtration.

Here are field details for this argument. The two layer families for a block have to be used over a common field. For grid points we already have one. For separately supplied fields use their tensor product over $k$, a product of finite fields. Alternatively, to avoid needing any field factorization, use the tensor product as the coefficient algebra throughout that block computation as follows. All ranks used to compress either kernel come from the supplied point over its own field and remain split upon extension. In the family construction for the block use the full list of substituted presentations over the tensor product. Ideal membership is checked by the same degree bound on each field component, hence by one linear system over the product. For the quotient spaces of polynomials in the block matrix entries, take **only the span over $k$** of the substituted coordinate monomials, representing coefficients in a $k$-basis of the product. This last convention works for a single extension as well.

To justify that convention, use the family of all block outputs over commutative algebras over the coefficient product. The relevant transformations are by actual block maps over $k$. The subspaces of relations on polynomials with coefficients in $k$ are therefore respected in both directions, and identity evaluation still detects a nonzero determinant. For local coverage one can reason separately in each field component, since every algebra over the product is the product of its idempotent parts. The determinant must be expressed in the $k$-span computed by successive multiplication. Indeed its formal expansion is a $k$-linear combination of monomials. Its substituted values are computable directly in polynomial time, for instance by the division-free characteristic polynomial algorithm, or by interpolation in the boundedly many parameters over a sufficiently large scalar extension. Thus neither a common compositum for all layers nor a choice of field factors is needed.

## 2. Two concrete sources

**Unordered subspaces.** Suppose a polynomial list of subspaces of labels, each of bounded dimension, is permuted as a set by comparisons. Use tuples of a constant number of independently chosen vectors, each from any subspace in the list. All products of the corresponding linear parametrizations form a polynomial list. The requirement over commutative algebras follows from the actual permutation of the subspaces. This includes projective points without enumerating their scalar multiples. If such a tuple contains an invertible slice and the normalized matrices of its other members have bounded-dimensional common centralizer, the hypotheses on both slots hold for trivial flags. Indeed the invertible slice determines one endomorphism from the other. To find this case one may take bases of the selected subspaces instead of searching for the individual vectors, since adding ordered equations only decreases the image dimension.

**Veronese coordinates.** Suppose on the two sides there are polynomially many projective Veronese subvarieties, matched as a set, of the label space, specified by linear embeddings of their monomial coordinate spaces. One can match the ambient subspaces and the spaces of formal quadratic relations there. The underlying number of variables per variety is bounded, and the degrees can grow. Take tuples of a bounded number of scalar multiples of the monomial vectors. The projective argument of [Flags, Section 6](Flags.md) shows that actual linear maps preserving the given data act on the parametrizations by invertible linear substitutions and scalar multipliers. The identities are polynomial, hence valid on all coefficient algebras. This uses formal quadratic relations even when the base field is too small for rational points to detect them. No span of the chosen points has to be fixed.

For unmarked inputs these collections and coordinates have to be recoverable in polynomial time and respected by every actual comparison. They are extra hypotheses. Small ordered endomorphism algebra at one arbitrarily chosen tuple by itself does not establish the reduction.
