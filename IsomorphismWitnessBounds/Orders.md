# Counting full certificates by normalizers

An exact order certificate need not provide a canonical generating set. For [public-coin isolation](Isolation.md) it suffices to know the number of certificates for the true order as a function of that order. The numbers for proper divisors can be arbitrary.

**Theorem 1.** Let $x$ be a graph or an explicitly presented dense tensor over a finite field. Use the symmetric group on graph vertices or the product of ordinary or special-linear groups on the tensor modes. Write $G$ for the acting group, $H=G_x$, $h=|H|$ and $N=|G|$. There is a polynomial-time test on polynomial-length records returning positive divisors $M$ of $h$. Exactly
$$
h^t,\qquad t=\#\{\ell\text{ prime}:\ell\mid N\},
$$
records return $h$. The full records supply the prime decomposition of $h$. This uses no bound on the characteristic, the number of Sylow subgroups or the order of the stabilizer. The tensor result uses the small-prime subgroup coding theorem specified below.

A tensor has explicit positive mode dimensions, and a field is given by its characteristic and a monic irreducible polynomial. The result also works for lists of dense tensors with shared named spaces and duals, with an ordinary or special-linear choice per space. Named dimensions are polynomially bounded by the input length. Use canonical padding and a fixed order on all lists.

## The counting identity

Require the unique sorted prime factorization of $N$, verified by multiplication and [deterministic primality testing](https://doi.org/10.4007/annals.2004.160.781). The ambient order is explicit by factorials and the general linear group product formula, dividing by $q-1$ for each special-linear factor. For each prime $\ell\mid N$ use a family of $\ell$-subgroups of $H$ containing every Sylow $\ell$-subgroup. Require one code per represented subgroup $P$ and one decoration $u\in H$ satisfying
$$
uPu^{-1}=P.
$$
Only a single normalizing element needs verification. Return $M=\prod_{\ell\mid N}|P_\ell|$. Every such value divides $h$. At equality every choice is Sylow. For each prime the number of decorated choices then equals
$$
\sum_{P\in\operatorname{Syl}_\ell(H)} |N_H(P)|
=[H:N_H(P_0)]|N_H(P_0)|=h
$$
by conjugacy, for any one Sylow subgroup $P_0$. This includes primes absent from $h$, with $P_0=1$. Independent choices give the formula. If $N=1$ use the unique empty record.

For graphs use the [canonical permutation table](../GraphAndTensorIsomorphismRecovery/Recovery.md). Recompute it from its entries. Require every generator to fix the graph and check the order. Test conjugated generators for membership, which suffices by equal orders. Alternatively use just a single table for a proposed subgroup without decorations, with full multiplicity one.

## Tensor codes

Write $k=\mathbf F_q$ of characteristic $p$, $n$ for the sum of the named dimensions, and $R=\prod_i\operatorname{End}_k(V_i)$. Check membership in $H$ directly on matrices. We use the prime-power subgroup method from [D. Ganz, *Exact signed counting for tensor isomorphism over finite fields*, Proposition 5.1 and Sections 6.1–6.2](https://hexagonmath.org/pdf/2612.09926v1#page=12). We need the following unsigned input of Proposition 5.1.

For $\ell=p$ or $\ell\le n$, each $\ell$-subgroup in the product of general linear groups has a unique polynomially verifiable code giving generators, order and membership tests. Auxiliary field data have unique verified transcripts.

Thus we can test inclusion in $H$ on generators, and normalization as for graphs. Special-linear constraints are checked by determinants. In defining characteristic the construction uses successive fixed-space flags and echelon generators in unitriangular coordinates. For other small primes the cited proposition constructs an intrinsic system of cyclically permuted spaces over a splitting field before imposing echelon conditions. Arbitrary choices of these spaces would invalidate the count.

For $\ell>n$ with $\ell\ne p$ we give the verification in more detail. Every $\ell$-subgroup of the ambient product is abelian and acts semisimply. Indeed over the algebraic closure take a simple constituent. If the image on it is nonscalar, the projective image is a nontrivial $\ell$-group. Choose a central projective element of order $\ell$. Its lift has scalar $\ell$-th power and conjugation multiplies it by $\ell$-th roots of unity. This character is nontrivial by Schur's lemma. Hence the spectrum contains an orbit of $\ell$ distinct eigenvalues, impossible in dimension below $\ell$. Complete reducibility follows by averaging since $\ell\ne p$.

Guess the unique row-reduced basis of a unital commutative reduced $k$-subalgebra $A\subseteq R$. Multiplication closure, unit and commutativity are immediate tests. Injectivity of the linear map $a\mapsto a^q$ checks reducedness, since a nilpotent is killed by some iterate and a finite reduced commutative algebra is a product of fields. Put
$$
P=(H\cap A^\times)_\ell
$$
for its unique $\ell$-primary subgroup. Require $A=k[P]$, tested below. A Sylow subgroup $S$ of $H$ is represented by $A=k[S]$, since this algebra is commutative reduced by simultaneous diagonalization and $S$ must already be the full primary subgroup of the intersection. Conversely a represented subgroup determines its algebra. For $u\in H$ the normalization condition is exactly $uAu^{-1}=A$. One implication uses $A=k[P]$, the other the characteristic primary subgroup of $H\cap A^\times$.

### Checking the span

We only need the $\ell$-part of the order of $H\cap C^\times$ for a given reduced commutative algebra $C$. Test this quantity for $A$ and every maximal proper unital subalgebra of $A$. Equality of orders of the primary parts for a proper subalgebra is equivalent to its containing $P$. Hence reject precisely when some maximal proper subalgebra gives equality.

In a product of fields, a maximal proper subalgebra either restricts one factor to a maximal proper subfield or identifies two isomorphic factors by a field isomorphism. Indeed a nonsurjective projection gives the first containment. Otherwise each projection factors through one field factor of the subalgebra by an isomorphism. If these factors are all distinct the inclusion is onto. This proves sufficiency of the list. Maximal subfields correspond to prime divisors of the degree and are found by Frobenius fixed spaces. To identify two isomorphic factors split their tensor product over $k$ and project to the first field component in fixed order. Both inclusions become isomorphisms there, and composing one with the inverse of the other, followed by Frobenius powers, gives every identification.

All these splittings use unique transcripts. In a finite product of fields the $q$-fixed subspace has dimension equal to the number of factors. Guess that many sorted nonzero pairwise orthogonal idempotents summing to one. Their supports partition the factors into singleton parts, so only the primitive list works. Use echelon bases throughout.

### A homogeneous primary order test

Write $C=\prod_j E_j$ with $[E_j:k]=d_j$ and $m_j$ the $\ell$-part of $q^{d_j}-1$. Every named space splits under the primitive idempotents as a sum of $E_j$-spaces. Their bases are obtained by greedily adjoining independent vectors using linear algebra over $k$. For a dual factor use the trace pairing to identify the dual coordinates with field copies on which units act by their inverses. The trace pairing is nondegenerate by separability.

In a tensor, expand by these direct sums and by the field-copy positions. Each resulting component lies in a tensor product of fields over $k$ whose dimension is at most the dense tensor size. It splits as a product of fields since the extensions are separable. On each nonzero projected component, stabilization imposes that the product of the corresponding embedded units, with signs for duals, is one. A determinant constraint adds a product of field norms, each with exponent the number of field copies in that named space.

For clarity, even when the total splitting field would be too large the following suffices. Take a reference field $E_*$ among the $E_j$ with $m_*=\max m_j$. For each $j$ fix embeddings of the common subfield of degree $\gcd(d_j,d_*)$ by the ordered isomorphism rule above. It contains all the $\ell$-primary units of $E_j$, because $m_j$ divides both orders and hence their gcd. For each component field $F$ of a tensor product choose an identification of its common subfield with $E_*$ in the same manner. Each participating $\ell$-primary unit in $F$ lies in this common subfield. Compare the maps into $E_*$ directly on bases of the common subfields of $E_j$ and $E_*$, using the actual tensor-product inclusions followed by the chosen identification. The discrepancy is a Frobenius power, found by testing the at most $d_j$ possibilities. For norm equations the exponent is $(q^{d_j}-1)/(q-1)$ and the values lie in $k$.

Thus all homogeneous equations hold in a common cyclic group of order $m_*$. Substitute one variable over that group per $j$, raised to $m_*/m_j$, with fiber size $m_*/m_j$. After including the Frobenius exponents, ordinary integer Smith reduction of the exponent matrix counts the solutions. Each nonzero diagonal entry $a$ contributes $\gcd(a,m_*)$ and each free variable contributes $m_*$. Divide by the product of the fiber sizes. This computes the desired order with a unique transcript, including the trivial case $m_*=1$. All arithmetic and all displayed field products have polynomial bit cost. For the more general inhomogeneous calculation see [Section 9 of the same paper](https://hexagonmath.org/pdf/2612.09926v1#page=26). This finishes Theorem 1.

## Comparisons as order queries, with exact multiplicity

For two points $x,y$ of the same action write $a=|G_x|$, $b=|G_y|$ and $e=[Gx=Gy]$. In the two-copy action with optional interchange, the stabilizer order is
$$
w=2^e ab.
$$
The block-preserving subgroup is the product. The other coset exists precisely when an exchange is possible.

Use a self record at each point returning $A,B$. A bit $f$ claiming an exchange must, when one, include a matrix tuple or permutation $g$ satisfying $gx=y$. Return $2^f AB$ and the auxiliary answers $A,B,f$. This value divides $w$. At equality both individual orders and the bit are correct. The number of records at equality is
$$
a^t b^t a^e.
$$
The last factor is the exact size of the transporter set on positives. No efficiency assumption concerning the order of a generated matrix group enters here. In particular there is no need for a canonical choice of transporter. All data in this formula are present on each full record. On a record check the claimed factors and divisibility, with a consistent choice of graph convention if using the alternative single table.

For comparison alone one may use this exchange record on either answer. For a test with perfect rejection on inequivalent inputs require the exchange bit to be one. For adaptive computations, require either bit to be justified by its proposed order as described in [the simulation proof](Isolation.md). In each case the acting group for hashing has known order and efficient operations. It is the original group for single orders and the wreath product of order $2N^2$ for exchange orders.

The identity for the top multiplicity is not uniqueness. In particular it does not prove that finite-field tensor comparison has a unique highest-scoring witness. Its use below is to set a sampling probability, which does not require producing a canonical matrix representative.
