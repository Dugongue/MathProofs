# Short lists for arbitrary incidence of the pair factors

Let $n$ be total concise dimension. For each fixed positive integer $a$ set
$$
                  B_a(n)=1+n\,2^{-a(\log_2(n+1))^{1/3}} .
$$
Use the geometric factor vertices and the active pairs of [the normalization argument](Blocks.md). In this note keep the original multiplicities $m_e$ without the optional covector splitting. Set $W=2^{C\lceil(\log_2(n+2))^{1/3}\rceil}$ for a sufficiently large constant depending on $a$. Call a Frobenius orbit of pairs exceptional if $m_e>1$ and $q^{d_e m_e}>W$, with $d_e$ its period.

**Theorem.** For both ordinary and special-linear comparison a polynomial-time verifier needs at most
$$
         O_a(B_a(n))+
         O\left(\sum_{\text{exceptional orbits }e}
                   \left(\log(n+2)+d_e m_e^2\log q\right)\right)
$$
bits of choices besides uniquely verified arithmetic. The number of accepting words is at most two raised to this bound on positives and zero on negatives. In particular the first term alone suffices in multiplicity one over **all** explicit finite fields with arbitrary radicals. Periods, support incidence and orders of the orbits of the scalar classes are unrestricted. If the characteristic is polynomial in the explicit input length, the same bound applies to all guessed bits.

The size parameter in the first term counts dimensions. Even a large table of triangles does not require a vertex for each triangle in the selection of pins.

## 1. The small components

Prescribe the images and matrices of all exceptional orbits as in Section 5 of the normalization argument, including the two factor endpoints of a representative. Distinguish their endpoints, pair vertices and conjugates individually. Carry along the homogeneous version of every restriction for the source stabilizer.

Apply the [two-stage graph construction](../GraphPinsAndAmbiguity/History.md) to the binary table on **factors and active pairs only**, with ordered endpoint incidences and directed Frobenius arrows distinguished in the colors. There are at most $2n$ vertices. The construction spends $O_a(B_a(n))$ guessed image bits. Recall its output after matching those images. Stable cells are computed after the first pins. The exception graph retains pairs whose two-sided table entry differs from the strict majority on its stable rectangle, including all pairs if there is no majority. Default entries are recovered by the rectangle majority. The second pins cut the large components into separately colored sets. The final automorphism group of the pinned binary data is a direct product of a part with individual orbits of size at most $W$ and independent wreath products permuting the copies of each isomorphism type of the small components. Each small component has size at most $W$. Increase $C$ to absorb all constants. The construction computes generators and a reference matching, or proves none exists. Target tests are relative to the prescribed images, without requiring a greedy target selection.

The following locality is important.

* Every singleton stable cell is isolated in the exception graph by stability. A pair vertex has singleton color if and only if both its endpoints do. In one direction use the unique endpoint in each named sort and stability. In the other use uniqueness of the active pair with given endpoints.
* The incidence of a pair to a nonsingleton endpoint is exceptional. Its row has that endpoint in exactly one column of the endpoint cell, so its two-sided symbol cannot be a strict majority. Frobenius carries nonsingletons to nonsingletons by stability in both directions, and every nonloop arrow between them is exceptional by the same argument.
* In a triangle all nonsingleton factor vertices and all nonsingleton active pairs belong to **one** exception component. Indeed every two factors are joined through their incident active pair if both are nonsingletons. A pair with just one nonsingleton endpoint attaches to that endpoint.

These statements use the first, stable partition before the large components are cut up. Singleton vertices can be put into the first part, since they are individually fixed.

## 2. Keeping shared maps consistent

Let $D=W^6$. Put every repeated type with at most $D$ copies into the first part. Individual orbit sizes there are now at most $DW$. In a type with more than $D$ copies call a singleton active pair a boundary pair if together with two other active pairs it makes a possible triangle touching a nonsingleton of that type. Count possible triangles even when their form is zero.

Each copy sees at most $2W$ singleton factor neighbors, since its active pairs have two endpoints each. A boundary pair has both its endpoints among these neighbors, via the other two pairs of the triangle. Thus there are at most $4W^2$ boundary pairs per type. The set is the same for every copy since singleton colors distinguish the fixed endpoints. There are at most $2n/D$ such types.

Prescribe the matrices of the nonscalar, nonexceptional boundary pairs, once per Frobenius orbit touched. On a singleton pair the image is already fixed. The cost per prescription is $O((\log W)^2)$ because $d_e m_e\log q\le\log W$. The resulting $O(nW^2(\log W)^2/D)$ bits fit the first term by increasing $C$. Leave all scalar variables free. These choices are made from the source alone. In the target a chosen basis is replaced by its prescribed image, and the homogeneous source subgroup acts identically on that basis.

## 3. The full comparison after prescriptions

Extend the binary matching group by the coherent linear groups on the remaining nonscalar blocks as in [Section 3](Blocks.md). All vector alphabets there have size at most $W$. In particular a Frobenius orbit of nonsingleton pairs cannot link distinct exception components. For fixed matrices use ordered basis coordinates instead of full alphabets. This gives independent actions in the first part and in the large repeated types, before the triangle tables are tested. Coordinate lists of prescribed vectors are treated as fixed positions.

Each expanded triangle row is now in the first part or one repeated piece. A fixed singleton scalar or a prescribed basis input may occur in many rows, but the row permutations respect this decomposition. In particular no unfixed boundary **matrix** acts jointly on different pieces. An individual piece or the first part has row orbits of size $W^{O(1)}$, by the bound on vertex orbits and the constant tuple length. The same holds for the scalar Frobenius rows. Thus ordinary zero tests and colors can first be imposed by small-domain string comparison, grouping the repeated pieces by the refined isomorphism types, including the fixed data. All copies of one type can be identified by chosen internal comparisons.

The remaining translations from the monomial equations may couple any pieces, for instance through a single scalar at a fixed pair. Apply [the repeated-piece theorem](Quotients.md) to these translation systems, as in [the coefficient step](Blocks.md). That theorem restores the joint equations, so the test never uses different choices of a shared scalar on different pieces. Recover the full coset before imposing the determinant homomorphism. Apply the determinant calculation only now. This proves the claim, since a successful transporter supplies all the guessed images and matrices after normalization, and every successful branch checks one simultaneous lift.

If only multiplicity one is of interest the boundary matrix step disappears. Arbitrary coefficients still require the joint scalar test. The resulting sublinear bound does not imply quasipolynomial ambiguity as a function of $n$.
