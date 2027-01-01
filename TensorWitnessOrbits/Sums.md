# Arbitrarily many direct summands over fields of arbitrary size

A polynomial bound on a **list** of candidate records for each indecomposable comparison can be used without multiplying the list lengths. We give an exact determinant count. The issue for a large ground field is that the determinant values in a record need not have efficiently selectable representatives.

**Theorem.** Work over any explicit finite field $k$. Suppose that for every pair of indecomposable summands of the two concise tensors, including self-comparisons, the formal records of [Dimension, Theorem 2](../TensorAmbiguityAndWidths/Dimension.md) can be listed in polynomial time with unique transcripts, or a polynomial covering list can be so produced. It suffices to cover the ordinary feasible records. Then exact ordinary and prescribed-determinant comparison counts, including zero, have unique polynomial-time transcripts. The number of summands, their dimensions and the numbers of isomorphic repetitions are unrestricted.

For instance each summand may have at most a fixed number of simple factors across its pair algebras and all its part multiplicities one. The matrix sizes, center degrees and radicals are unrestricted. More generally the product of the center-choice counts and projective group orders in the cited record theorem need only be polynomial **per summand pair**. This is a sufficient listing condition because all field identifications come from Frobenius shifts, and projective matrices can be listed with first nonzero entry one. For a nontrivial projective factor with polynomial order, enumerating full matrices costs polynomial time too, by the general linear order formula.

## 1. Decomposition and ordinary counts

The centroid consists of triples of endomorphisms whose three individual insertions give the same trilinear form. Compute it by linear equations. It is a commutative algebra on a concise three-tensor. For two elements, insertion of their product on one slot can be moved by moving one operator to a second slot and the other to a third. This expression is independent of their order on the original slot, since on different slots they commute. Conciseness gives equality of the endomorphisms. Moving both to another common slot now proves closure under multiplication.

Split the algebra by primitive idempotents. For clarity, in a finite commutative algebra over $k$ the $q$-power fixed algebra is a product of copies of $k$, one per local factor. Indeed a fixed element in a local factor reduces to a ground scalar and its difference from that scalar is fixed and nilpotent. The fixed algebra is computed by linear equations. The simultaneous eigenspaces for multiplication by an echelon basis give the factors, and projecting the unit gives the idempotents. Use the uniquely verified polynomial factorizations of [Dimension, Section 5](../TensorAmbiguityAndWidths/Dimension.md). Orthogonal idempotents kill mixed terms by moving insertions. Conversely a decomposition gives just such projections. Thus these are the indecomposable summands, and comparisons permute them. Order them by the idempotent codes and use echelon bases, retaining the determinant constants in the full adapted bases.


Deduplicate lists and evaluate every record count, computing the ordinary pair counts without choosing a comparison. Group summands by nonzero ordinary counts. If any multiplicity differs, all answers are zero. Otherwise fix the order-preserving matching within each type. The full number of ordinary comparisons is
$$
                  C=\prod_\tau n_\tau!\ \prod_i C_i,
$$
where $n_\tau$ are the type multiplicities and $C_i$ are the matched comparison counts. This follows by permuting matched targets and composing with fixed isomorphisms between isomorphic summands. Such isomorphisms are used for the counting proof only.

## 2. Symbolic determinant values

Let $A=(k^\times)^3$. For a fixed ordinary feasible record of a pair, its determinant set can be represented by a polynomial system of multiplicative equations in finite extension fields, with the three outputs given by monomials times constants. This is exactly the scalar elimination of [Dimension, Sections 2–3](../TensorAmbiguityAndWidths/Dimension.md) with no determinant conditions imposed. The pair-unit determinant variables must be retained, including their norm powers. Strict corrections have determinant one. Every satisfying assignment gives a realizable determinant value and every such value arises. The representation can be built unambiguously even if the equations do not suggest a choice of individual roots.

We use two consequences. Any product of polynomially many such sets with arbitrary signed powers of polynomial bit length has a membership test with a unique transcript. Use independent copies of the variables and impose the three final monomial equations. A power of a set here means the set of powers of single elements. For the image of a homogeneous system, its order is the count of solutions before imposing output one divided by the count after imposing it, by equal fiber sizes. These operations use just the counting algorithm in the cited Section 5. For an identity record take identical bases on the two sides and the identity projective maps. The two tensor prefixes in scalar elimination can be adjusted identically, so its determinant system is homogeneous. Equivalently for any nonempty system of this form, dividing the assignments by one abstract assignment gives the homogeneous system defining its group of differences. No assignment needs to be computed.

For summand $i$ let $A_i$ be the determinant image of the kernel of its record homomorphism, calculated using its identity record. Each feasible record of a comparison from this summand has determinant set a coset of $A_i$ by composition. Form $A_0=\prod_i A_i\le A$ using a product system. Compute its order as above.


## 3. Combining the images without a Cartesian product

In $A/A_0$ take one **symbolic** generator per feasible source self-record on each summand. Its value in this quotient is independent of all choices. Add the vector
$$
                    ((-1)^{d_1},(-1)^{d_2},(-1)^{d_3})
$$
for each type occurring at least twice, where $d_j$ are that type's three dimensions. Indeed a transposition between isomorphic summands can use one map and its inverse. Their determinants cancel, leaving the three block-swap signs. The full determinant image $B$ of the ordinary source stabilizer satisfies $B/A_0=\langle\text{these generators}\rangle$ since transpositions together with internal symmetries generate the stabilizer.

Let $r_i$ be the number of feasible self-records at summand $i$, and put
$$
                  L=\operatorname{lcm}(2,r_1,\ldots,r_s).
$$
All generator orders in the quotient divide $L$, since the determinant map modulo $A_i$ factors through the finite group of self-records. While $L$ may be large, its bit length is polynomial and every prime-power divisor is at most the largest of the listed integers. Compute its factorization by trial division on those integers.

For each prime power $\ell^a$ exactly dividing $L$ choose the exponent $e_\ell$ equal to one modulo $\ell^a$ and zero modulo the coprime part of $L$. Enumerate the subgroup generated by the $e_\ell$ powers of the symbolic generators by traversal from identity. Each stored element is a word, or a vector of exponents reduced modulo $L$. Two words are equal exactly if their quotient can lie in $A_0$, a test by Section 2 since every evaluation represents the same quotient element. The traversal is polynomial. Indeed $A/A_0$ is a quotient of a product of three cyclic groups. Its subgroup killed by $\ell^a$ has size at most $\ell^{3a}$ by the finite abelian group structure theorem. Multiply the sizes of the lists to obtain $|B/A_0|$. There is no need to form the product list.

Choose the first feasible comparison record for each pair in the fixed matching. Their product, with the block permutation and basis constants, gives a symbolic class $z$ in $A/A_0$. The desired determinant triple $d$ occurs precisely when $x=d z^{-1}$ belongs to $B/A_0$. First check $x^L=1$ in the quotient. Then check membership of $x^{e_\ell}$ in each enumerated list by the same equality tests. This is sufficient since the sum of the exponents is one modulo $L$. Return zero if any test fails, and otherwise return
$$
                           C/(|A_0|\cdot|B/A_0|)
$$
by equal sizes of determinant fibers. For only some determinants prescribed, project every determinant system and every sign to those positions at the outset. This also handles concise reduction as in [Permutations](Permutations.md).

All list orders and traversals can be fixed deterministically given the unique arithmetic transcripts. No matching, record or group element is selected by an unverified guess. This proves the theorem. The list hypothesis is stronger than a bound on the number of feasible records. Few accepting words alone would not certify a complete list.

