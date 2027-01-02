# Recovering hidden fields from powers of the projected stabilizer

Write the concise tensor as a matrix pencil $X:S\to\operatorname{Hom}_k(U,V)$ over $k=\mathbb F_q$, and let $r=\dim S\ge2$. Write $P\le\mathrm{GL}(S)$ for the image of the **ordinary** stabilizer. No generators are supplied. Every ordinary comparison conjugates these groups, including when we eventually impose determinants. Use the [projective slice theorem](../TensorComparisonBySliceRankAndSymmetry/Projective.md) with its multiple-extension version and the [field constraints](../UniqueMaximaAndTensorSymmetries/Singer.md). These earlier arguments give exact counts under specified projective line matches with a unique polynomial-time arithmetic transcript even for zero. They include arbitrary prescribed determinant products.

## 1. A power test for a maximal étale algebra

Fix an integer $e\ge1$ of polynomial bit length, the same for both objects. Suppose
$$
           E=k[h^e:h\in P]\subseteq\operatorname{End}_k(S)
$$
is a commutative reduced algebra of dimension $r$ and that
$$
                  k[h^e:h\in P\cap E^\times]=E.                 \tag{1}
$$
The second condition is a generation hypothesis. It is automatic, for example, if already the powers of a normal abelian subgroup of order prime to the characteristic generate a maximal étale algebra and all $e$th powers of $P$ belong to that algebra.

**Theorem.** On this promise $E$ can be recovered with one polynomially verified transcript. If $E=\prod_d(\mathbb F_{q^d})^{m_d}$, both comparison problems have a verifier with at most
$$
                          \prod_d d^{m_d} m_d!
$$
accepting words. If the bound is polynomial on both inputs there is a unique transcript for the exact number of comparisons including zero. In particular for a field one obtains $\mathsf{UP}\cap\mathsf{coUP}$ without requiring that its entire unit group acts.

Guess an echelon basis of a unital commutative reduced algebra $E'$ of dimension $r$. Test reduction by injectivity of the $q$-power map and decompose into fields. Over the algebraic closure each primitive idempotent has rank one, since there are $r$ nonzero mutually complementary images. The common pointwise stabilizer of their projective lines over $k$ is exactly $(E')^\times$. For a pair of lines $i,j$ impose also that the sum of chosen nonzero representative vectors spans a fixed line, including its entire Frobenius orbit. This extra mark tests equality of the two diagonal entries. Each pair works over an extension of degree at most $r^2$. The list of original lines spans, so the projective slice test applies.

The ratio of the two ordinary automorphism counts, before and after adding the mark, is the order of the image of the character $\lambda_i/\lambda_j$ on $P\cap(E')^\times$. Require for **every** distinct pair that this order not divide $e$. This is equivalent to (1) for $E'$ since the resulting $e$th powers separate the geometric coordinates. Indeed a unital subalgebra of the split diagonal algebra consists of the functions constant on classes of equal evaluations, by interpolation. Thus any passing $E'$ is contained in $k[h^e:h\in P]=E$. Dimensions force equality, and the true $E$ passes.

On positive inputs a comparison matches the primitive lines by a Frobenius-equivariant permutation. The number of such bijections is the displayed bound. Guess one and count comparisons with that matching by the projective slice theorem. Retain just positive counts. The matching of any actual comparison is unique, so when the list is polynomial we can instead sum all counts, using a fixed traversal of permutations and shifts of the cycles. This gives the exact count including zero on the two-sided promise. Unique transcript conventions are as in the field constraints. There is no need to construct a common splitting field for all line orbits.

## 2. Large free linear actions

Here is a criterion that does not assume (1). Suppose $P$ acts freely on $S\setminus\{0\}$ and
$$
                       |P|>240r^2\left(q^{\lfloor r/2\rfloor}-1\right).
$$
On this two-sided promise both comparison counts have unique polynomially verified transcripts. A different sufficient condition under freeness is that some $h^{240r}$ with $h\in P$ acts irreducibly on $S$.

To see this, a fixed-point-free finite linear group has order prime to the characteristic, since a nontrivial element of order $p$ fixes a nonzero vector. It is a Frobenius complement by its action on the additive group. We use the Frobenius complement structure theorem as recalled in [Bächle, Kimmerle and Serrano, proof of Proposition 4.6](https://doi.org/10.4153/S0008414X18000044). There is a normal cyclic $A$ with $[P:A]$ dividing $240r$. Here are the details of the bound.

For solvable $P$, the Fitting group $F$ is a product of a cyclic odd group with a cyclic or generalized quaternion 2-group. Choose $A=F$ in the cyclic case. Otherwise take the odd part times the center of $Q_8$, or times the characteristic cyclic maximal subgroup for a larger quaternion group. Then $[C_P(A):A]$ divides $24$. Indeed $C_P(F)\subseteq F$ by the Fitting theorem, hence equals $Z(F)$. Conjugation gives an embedding modulo $Z(F)$ into automorphisms of $F$ fixing $A$ pointwise. For $Q_8$ there are at most the $24$ automorphisms of $Q_8$ and the index divides $24$ by Lagrange. For larger quaternion groups the image has order dividing the size of the cyclic maximal subgroup, since an automorphism fixing it sends a chosen inverting generator to a multiple by an element of that subgroup. Here $[A:Z(F)]$ is half that size. Finally every character of $A$ occurring in the geometric representation is faithful by freeness. Each orbit of these characters has size $[P:C_P(A)]$ and multiplicities are constant on each orbit. That index divides $r$.

In the nonsolvable case there is a normal subgroup of index at most two of the form $\mathrm{SL}_2(5)\times Z$, where $Z$ has cyclic Sylow subgroups and $\gcd(|Z|,120)=1$. The factor $Z$ is characteristic there as the full Hall subgroup for the primes outside $120$. Its Fitting subgroup is cyclic and characteristic. The same conjugation calculation inside $Z$ gives index dividing $r$ there. This proves the asserted common bound in both cases.

Under the size condition, $|A|>r(q^{\lfloor r/2\rfloor}-1)$. All geometric characters of $A$ in $S$ are faithful, so they have the same Frobenius orbit length, the order of $q$ modulo $|A|$. That length divides $r$ and a smaller length would be at most $\lfloor r/2\rfloor$. Hence $A$ is irreducible and generates a field $E$ of degree $r$ normalized by $P$. Verify an embedded field $E'$ by the test
$$
                |P\cap(E')^\times|>r(q^{\lfloor r/2\rfloor}-1).
$$
Count on its eigenlines and divide by the kernel size at a fixed label map as in the field constraints. The true field passes. As $P$ normalizes $E$, every $r$th power from the tested intersection belongs to $E^\times$. The intersection is cyclic so its powers have order greater than $q^{\lfloor r/2\rfloor}-1$. They cannot lie in a proper subfield of $E'$. Thus $E'=E$.

Under the alternative irreducible-power hypothesis, all $240r$th powers belong to the same normal cyclic group. The irreducible one generates a field, and its centralizer is that field. This forces the whole normal cyclic group into the field. Moreover $h$ commutes with its own irreducible power, so it too belongs to the field. Thus (1) holds with $e=240r$, and Section 1 applies.

## 3. A family without a Singer cycle

Choose a prime $l>5$, put $r=l-1$, and take a prime $q>2l+1$ primitive modulo $l$ by Dirichlet's theorem. On $W=\mathbb F_{q^r}$ let $a$ have order $l$ and let $J=k^\times\langle a\rangle$. In a $k$-basis take the lines of $e_1+t e_i$ for $2\le i\le r$ and $2l+1$ distinct $t\in k$. Keep their distinct $J$-orbits as separate colors. Any linear map preserving each colored set belongs to $J$. For fixed $i$ at least three of the tested lines are taken to their images by the same power of $a$, by pigeonhole. After dividing by that power the map fixes three projective points in a plane, so is scalar on the plane. The resulting choices agree for all $i$ because they agree at $e_1$ and $J$ acts freely on nonzero vectors.

On labels $S=W^*$ use a diagonal pencil with one diagonal entry for each of these lines, a representative linear form repeated with multiplicity equal to its distinct positive color number. Each orbit spans by irreducibility, so the pencil is injective. It is concise on the other slots by its nonzero diagonal forms. Unique factorization of the determinant polynomial forces preservation of the color classes. Conversely such permutations lift by monomial row and column maps. Thus the projected group is the dual of $J$, free off zero, of order $(q-1)l<q^r-1$. The power $a^{240r}$ remains irreducible since $l$ does not divide $240r$. The power criterion applies to the pencil, with no Singer cycle and with arbitrary independent frame changes on either input.
