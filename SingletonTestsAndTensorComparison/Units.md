# Finite algebra tools for small permutation actions

Let $A$ be a unital matrix algebra over $k=\mathbb F_q$, given by a basis. All dimensions below are polynomial in the explicit input. We use these tools in [one-slot comparison](Projection.md). We state the arithmetic details because the characteristic and the field size may be large. Polynomial time means polynomial in the binary input, including $\log q$. An operation with one transcript has exactly one accepting certificate of polynomial length for its output on every input in the stated domain. It can be chained with other such operations in deterministic order.

## 1. Modules and units

We use [Chistov, Ivanyos and Karpinski, Theorem 1](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf) to decide cyclicity of a finite-dimensional module and find a generator deterministically in polynomial time. For right modules use the opposite algebra. In particular if a matrix space is $gA$ with $g$ invertible, every right generator has form $ga$ with $aA=A$, so is invertible. Conversely an invertible member $g$ of a right module of dimension $\dim A$ generates it.

Write $J$ for the radical. We use matrix coordinates
$$
                    A/J\simeq\prod_j M_{s_j}(K_j),\qquad
                             [K_j:k]=e_j.
$$
The units surject onto the product of the general linear groups with kernel $1+J$, by nilpotence. Thus
$$
             |A^\times|=q^{\dim J}\prod_j |\mathrm{GL}_{s_j}(K_j)|,
 \qquad |\mathrm{GL}_s(K)|=\prod_{i=0}^{s-1}(|K|^s-|K|^i).
$$
On a specified $A$-module $V_i$, write $\mu_{ij}$ for the multiplicity of the natural simple module for block $j$. Obtain this by filtering by $J^l V_i$ and dividing each block dimension on the successive quotients by $s_j e_j$. For a unit with images $g_j$ the determinant on $V_i$ is
$$
                    \prod_j N_{K_j/k}(\det_{K_j}g_j)^{\mu_{ij}}.     \tag{1}
$$
Indeed determinants multiply on a filtration and restriction of scalars takes the norm of the determinant. Norms onto $k^\times$ are surjective. A list of determinant prescriptions therefore reduces to a monomial system over $k^\times$ with integer matrix $(\mu_{ij})$. Smith operations act by invertible monomial substitutions. For a diagonal entry $a\ne0$, $z^a=c$ is soluble exactly if $c^{(q-1)/\gcd(a,q-1)}=1$, with $\gcd(a,q-1)$ choices. A zero row requires target one. These tests and the number of solutions, including free coordinates, give the size of the determinant image and all nonempty fiber sizes by division. Polynomial bit bounds for integer normal forms are as in [Kannan and Bachem](https://doi.org/10.1137/0208040).

For a **single** determinant one can also construct a unit of prescribed feasible determinant with one transcript. Let $g$ be the gcd of the nonzero multiplicities, bounded by the module dimension. Take the first root of $z^g=c$ in a fixed field encoding, using the sorted complete factorization. Express $g$ by Bézout coefficients to assign the individual norm values as powers of $z$. Lift them by Section 2, put them in one diagonal entry per block and lift the block tuple by a fixed linear section. If all multiplicities vanish the image is trivial.

## 2. Arithmetic with one transcript

For clarity we detail a construction of the matrix coordinates, following the [finite algebra argument for tensor certificates](../FiniteFieldTensorEPAudit/circuits.md). Work throughout with unique echelon bases, fixed linear solves, ordered field encodings and sorted complete polynomial factorizations. A factorization in one variable of polynomial degree has a unique sorted certificate, verified by multiplication, monicity, multiplicity and the finite-field irreducibility test using successive Frobenius powers and gcds. All extensions used here have polynomial dimension over the base.

**Norm lifts.** Factor an extension degree by trial division and use a tower of prime steps. The subfields are fixed spaces of the appropriate Frobenius powers. For one step $D/F$ of prime degree $r$ and $c\in F^\times$, use an $r$th root in $F$ if possible. Otherwise $r$ divides $|F|-1$ and $r$ divides $1+|F|+\cdots+|F|^{r-1}$. Thus $X^r-c$ has a root in $D$ by cyclicity. Its degree is $r$ since it is outside $F$ and the step degree is prime. Its norm is $(-1)^{r-1}c$. When a sign correction is needed, successively take the first available square root starting at $-1$ in $D$ until no further root exists. The final element has order the full two-part of $|D|-1$. Its norm has order the full two-part of $|F|-1$ by norm surjectivity and cyclicity, so a power of this element has norm $-1$. Multiply to correct the sign. The number of steps is polynomial in the field bit lengths.

**Simple coordinates.** Guess $J$ in echelon form, check it is an ideal and nilpotent, then verify the quotient is semisimple as follows. Use the unique sorted list of primitive central idempotents. Check pairwise orthogonality, nonzero entries, sum one and that the center of each factor is a field. This last test can use the $q$-Frobenius on the commutative center, requiring zero kernel and a one-dimensional fixed space. Indeed injectivity excludes nilpotents and the fixed dimension counts the field factors. Verify full matrix coordinates on each factor. A nilpotent ideal is inside the radical and a semisimple quotient forces the reverse inclusion. Thus successful guesses of the ideal and central idempotents are unique.

Here are deterministic choices, with the indicated polynomial factorizations, for verifying a promised factor $M_s(E)$ with computed center $E$. Check that its dimension over $E$ is $s^2$. Starting at the central field, enlarge a field $D$ inside the factor by the first basis element of its centralizer outside $D$. If $[D:E]<s$ that centralizer is larger, by viewing the natural module as a vector space over $D$. Compute the minimal polynomial over $D$. If irreducible, adjoin the element. Otherwise evaluating a proper nonconstant divisor of that polynomial gives a nonzero singular element, since the complementary divisor also evaluates nontrivially and annihilates it.

If $[D:E]=s>1$, take a prime $r\mid s$, let $F$ have relative index $r$ in $D$ and let $\sigma$ be the $|F|$-power map. Solve for a nonzero $y$ with $yx=\sigma(x)y$ for $x\in D$, using the first basis solution. In the natural module, a line over $D$, such maps are exactly $a\sigma$ for $a\in D$. Thus $y^r=c=N_{D/F}(a)\ne0$. Take $z$ of norm $c$ by the preceding construction. Then $z^{-1}y-1$ is nonzero singular. Indeed $a/z$ has norm one and is $w/\sigma(w)$ for some $w\ne0$ by the kernel and image sizes, so $z^{-1}y$ fixes $w$ and is not the identity.

From any nonzero singular element $x$ solve $xux=x$ and take the idempotent $xu$. Recurse on its smaller corner, terminating at a rank-one idempotent $e$ in the original simple factor. The case $s=1$ uses the identity. Left multiplication on the ideal $Ae$ within the factor gives coordinates in a full matrix algebra, using the fixed basis over the center. Check products, unit and bijectivity. Every recursive choice is fixed, and inconsistent guesses can be rejected at any failed check. This proves the promised one-transcript bound.

## 3. Generators needed on a small orbit

**Lemma.** For a positive unary bound $P$, one can produce with one polynomial transcript a list of elements of
$$
               U=A^\times\quad\text{or}\quad
               U=\ker(\det:A^\times\to k^\times)
$$
in the given matrix representation, generating a subgroup $\Gamma$ with $[U : \Gamma]$ coprime to $P!$. Consequently on any $U$-orbit of size at most $P$ the generated subgroup induces the entire image of $U$ as a permutation group.

Include generators of $1+J$ by taking $1+x$ for prime-field bases of successive layers $J^i/J^{i+1}$ with fixed lifts. Each quotient uses addition, proving generation by induction. In each matrix block include elementary transvections on a prime-field basis of the coefficient field, in all off-diagonal positions. They generate the special linear group by row reduction, with the one-dimensional case trivial. Lift these tuples by a fixed linear section. All these generators have determinant one on the given module by (1).

The remaining quotient for the first group is $\prod_j K_j^\times$. For the second take the kernel of
$$
                   (z_j)\longmapsto\prod_j N_{K_j/k}(z_j)^{\mu_j}.
$$
It suffices to include generators for the primary parts at all primes $\ell\le P$ in this abelian quotient. In each field with nontrivial $\ell$-part start with the first nonidentity root of $X^\ell=1$ and repeatedly take an $\ell$th root while possible. The order increases by $\ell$ each time and the terminal element generates the full primary part. The degrees of the root tests are at most $P$.

For the determinant kernel start with these primary generators. If their joint image has order $m>1$, obtained as the maximum of their individual $\ell$-power image orders, raise the character to $m/\ell$. Choose the first generator with nontrivial powered image. Adjust all others by one of its first $\ell$ powers to kill their powered images, and replace the chosen generator by its $\ell$th power. These elements generate the kernel of the powered character in the current group since the quotient has order $\ell$ and the group is abelian. Repeat until the original image is trivial. This takes polynomially many steps without increasing the list length. Use diagonal matrices for the resulting tuples and lift as before. The missing index has no prime divisor at most $P$. For any permutation action on at most $P$ points the index of the image of $\Gamma$ divides both the original index and $P!$, proving the assertion. This argument does not say that a short orbit of $\Gamma$ certifies a short orbit of $U$.

## 4. Polynomial field size

If $q$ is polynomially bounded, all the operations above can be made deterministic. For full matrix coordinates one may use the fixed-characteristic-cost decomposition into primitive idempotents of [Chistov, Ivanyos and Karpinski, Proposition 11](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf), together with [Rónyai's radical algorithm](https://www.sciencedirect.com/science/article/pii/S074771710880017X). Concretely, on the semisimple quotient split the center using its $q$-fixed subalgebra by successive multiplication eigenspaces for all elements of a basis, testing eigenvalues in $k$. A primitive idempotent inside each resulting simple factor yields the natural matrix realization as in Section 2.

One can now generate all of $A^\times$. For each field $K_j$ use the deterministic list containing a primitive element in time polynomial in the characteristic and extension degree from [Shoup, Searching for Primitive Roots in Finite Fields](https://www.shoup.net/papers/primroots.pdf#page=2). Include every nonzero element of the list in the first diagonal entry of the corresponding block. This only uses the list, with no need to identify a primitive element. If a simple field presentation over the prime field is needed, one may construct an irreducible polynomial of the requisite degree by [Shoup's finite-field construction](https://www.shoup.net/papers/detirred.pdf) and obtain an embedding by factoring it in the given field. Here deterministic univariate factorization in small characteristic also follows directly on squarefree input by computing the prime-field Frobenius fixed space in the quotient ring and splitting by gcds against prime-field constants on a basis. Repeated factors can be handled by derivative gcds and inverse Frobenius on perfect powers.

Together with the radical and elementary generators these lists suffice. For a determinant kernel one may enumerate the image in $k^\times$ by group traversal, storing one lift per image element. Multiplying those lifts by each generator and correcting by the inverse lift of the resulting image gives kernel generators by telescoping. The same traversal constructs a lift of any attainable determinant.
