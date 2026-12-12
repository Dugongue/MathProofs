# The polynomial hierarchy in bounded-variable sentences about units

Fix bounds on the field degree, the number of rational primes in $S$, the total number of variables, and the number of terms per polynomial. The input gives a number field $K$ by a monic irreducible integral polynomial, primes $S$, and a prenex sentence with quantifiers over $U=\mathcal O_{K,S}^\times$. All places above $S$ are allowed. The matrix is a Boolean formula of Laurent polynomial equalities, with coefficients in the power basis and signed binary exponents. The number of atoms is unrestricted.

**Theorem.** Assume [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). With $b+1$ nonempty alternating quantifier blocks, $b\ge1$, truth is $\Sigma_b^{\mathrm P}$-complete for existential first block and $\Pi_b^{\mathrm P}$-complete for universal first block. Hardness holds whenever the fixed bounds permit the examples below.

The hardness is unconditional already for $K=\mathbb Q$, $S=\{2\}$, one variable per block and binomials with polynomially bounded nonnegative exponents. In particular two quantified unit variables suffice for NP-completeness, while three suffice for $\Sigma_2^{\mathrm P}$-completeness. With only one block the upper bound is $\mathrm{UP}\cap\mathrm{coUP}$, or deterministic polynomial time given an integral basis and the listed prime decompositions as correct data.

This is a written implication in the **bounded total variable** regime. For context, [Chistikov, Haase, Hadizadeh and Mansutti](https://doi.org/10.4230/LIPIcs.MFCS.2022.33) study the complexity of unrestricted weak Presburger arithmetic. Here the arithmetic input is needed to obtain a polynomial list of linear tests on an abstract copy of the unit group in the moving field.

## Converting all atoms at once

Write $B$ for the input length. We use the height bound, small-unit listing procedure and unique arithmetic certificate from [moving unit equations](../UniqueCertificatesForMovingUnitEquations/). We recall their roles. For a true atom $\sum_i c_i x^{a_i}=0$, partition the nonzero terms into minimal vanishing blocks. Within each block choose an anchor $j$. Then

$$
\beta_i=x^{a_i-a_j},\qquad
c_j+\sum_{i\ne j\text{ in the block}} c_i\beta_i=0.
$$

Each $\beta_i$ has absolute logarithmic height at most $H=C B$. In fact the bounded-degree radical inequality (2) in the linked proof bounds the height of the complete term tuple in each minimal block. The total log norm of primes in its radical is $O(B)$ from $S$ and the coefficients, and the logarithmic discriminant is $O(B)$ by the input polynomial discriminant. Taking ratios and removing the coefficient ratio proves the assertion.

Given the arithmetic data we can enumerate in polynomial time a polynomial-size set of units containing all those up to height $H$, with all output heights $O(H+1)$. The same holds for any fixed multiple of $H$. Enumerate valuations over $S$ and dyadic archimedean boxes. For each fixed ideal and box, retain the box only if its weighted volume is within the fixed rounding factor of the ideal norm. Its scaled ideal lattice then has shortest length bounded below by the norm inequality. Fixed-dimensional lattice enumeration recovers all possible generators in the box. Filtering by ideal equality and the height bound with constant slack suffices. For each atom we try every partition and list choice for its ratios, checking the displayed sums. The term bound is fixed. Thus we have a polynomial-size disjunction of conjunctions of exact tests $x^a=\beta$ equivalent to that atom for every tuple in $U$. Trivial constant atoms can be evaluated separately.

We next construct an abstract identification

$$
U\simeq \mu(K)\times\mathbb Z^r
$$

with **explicit coordinates for every listed constant**. A full system of fundamental units may have very large height. The following construction only enumerates units of height $O(B)$.

## Recovering a saturated subgroup

Compute the roots of unity by bounded-order tests, since the field degree is bounded, and use the unit theorem for the rank $r$ from the signature and listed prime ideals. Work modulo torsion in the logarithmic embedding at all relevant places with norm equal to the height. The dimension is bounded. Distinct vectors are separated by a constant $\delta>0$ depending only on the degree bound, by Northcott and the characterization of height zero.

Let $\Gamma$ be generated modulo torsion by the constants in the binomial tests, and select a maximal independent list $g_1,\ldots,g_t$ among them. Here and below we identify units and their logarithmic vectors when discussing linear combinations. Independence and bounded rational coordinates can be computed by exact multiplicative tests, as follows.

For any independent list of at most $r$ vectors of norm $O(B)$, its lattice has index at most $\mathrm{poly}(B)$ in the full unit lattice within its real span. Indeed the half-open fundamental parallelepiped lies in a ball of radius $O(B)$ and distinct representatives are $\delta$-separated. Packing proves the bound. Moreover the covolume in that span is bounded below by the volume of a ball of radius $\delta/2$, since those translates have disjoint interiors. Replacing any basis vector by another vector of norm $O(B)$ gives determinant bounded by the volume of a ball of radius $O(B)$. Thus any further unit vector of norm $O(B)$ in the span has rational coordinates with a common denominator and numerators bounded by a fixed polynomial, by the index bound and Cramer's rule. These arguments also cover dimension zero by taking the zero lattice.

Consequently greedy independence tests can simply search those polynomial ranges, testing whether a power of the additional unit equals a product of the chosen powers up to a root of unity. All involved exponents have polynomial **value**, and field arithmetic is polynomial time. After selecting the independent list enumerate all units through height $\sum_j h(g_j)$ with a fixed upper rounding margin, or through a fixed sufficiently large multiple of $H+1$. Keep those lying in the span, using the same rational-coordinate test. This includes representatives of every coset of $\langle g_j\rangle$ in

$$
\Lambda=(U/\mu(K))\cap\operatorname{span}_{\mathbb R}(g_1,\ldots,g_t).
$$

The subgroup $\Lambda$ is saturated. Enumerate ordered $t$-tuples of the retained units in the **closed** parallelepiped of the $g_j$. Require independent columns and test by exact rational linear algebra that every retained vector has integral coordinates in the candidate basis. To justify existence, in the chosen coordinates $\mathbb Z^t\subseteq\Lambda\subseteq d^{-1}\mathbb Z^t$ for the finite index $d$. A triangular Hermite basis of $d\Lambda$ has positive diagonal entries at most $d$ since $d\mathbb Z^t\subseteq d\Lambda$, and entries in each pivot row can be reduced modulo its diagonal entry. After division by $d$ the entries are in $[0,1]$. Thus a basis occurs in the closed parallelepiped, and the enumerated unit lifts suffice. The search is polynomial since $t$ is bounded.

Write every original constant in this basis modulo torsion and compute the exact remaining root of unity by division. The exponents have polynomial value by the determinant bounds above. Since a saturated subgroup of a finite-rank free abelian group is a direct summand, these basis lifts extend to an abstract basis modulo torsion. The remaining $r-t$ coordinates of every parameter are zero. We need no actual lifts of the additional basis vectors. This constructs the promised abstract parameterized group and makes each test linear in integer coordinates with a separate bounded torsion test.

## Controlling quantified integer choices

We now have a fixed total number of integer variables, allowed to range over all of $\mathbb Z$, and bounded finite torsion choices. The atomic tests on integers are affine equalities with polynomial-bit coefficients. A quantified suffix can be summarized for the purpose of bounding witnesses by a polynomial list of affine equalities in the remaining variables and by their residues modulo one polynomial-bit integer $M$. The truth value is some Boolean function of these data. We do **not** need its truth table.

Initially $M=1$. Suppose one more integer variable $t$ is to be eliminated. Write its tests as $a_i t=L_i(x)$ for affine integral $L_i$. Retain the tests with $a_i=0$. If at least one other test holds, $t=L_i(x)/a_i$ for one of the nonzero $a_i$. Include all cross tests

$$
a_j L_i(x)=a_i L_j(x).
$$

Enlarge the modulus to $M\prod_{a_i\ne0}|a_i|$. This determines integrality and the old residue class of each candidate quotient, since it determines $L_i(x)$ modulo $|a_i|M$. If none of the tests with nonzero coefficient holds, every old residue of $t$ is possible by avoiding finitely many values in an infinite progression. Thus the attainable truth data, and both existential and universal projections, are determined by the new tests and residues. Each step at most squares the list size up to a constant factor and increases bit sizes polynomially. There are only constantly many steps. Torsion quantification uses only a fixed finite set of possibilities and can be incorporated in the Boolean functions.

For a fixed assignment of previously chosen variables, any attainable summary for the next integer has a representative of bit length polynomial in the input and the previous bit lengths. Either a nonconstant equality fixes its value as one of the above quotients, or we can pick an integer in its residue class avoiding a polynomial number of forbidden values. Iterating this bound a fixed number of times proves that all blocks except the last can be played with polynomially many bits. The argument treats arbitrary negations and both quantifiers.

The final block can be decided deterministically in polynomial time. For an existential block fix the finite torsion choices and consider the arrangement of integer affine equalities in that block. Try all subsets of at most the dimension of the block. For each subset solve the equalities by Smith normal form, and evaluate the Boolean matrix with precisely the tests identically true on that integer solution lattice marked true. If nonempty, the lattice realizes this assignment because finitely many proper affine hyperplanes cannot cover its integer parameters. This includes a zero-dimensional lattice. Conversely every actual assignment is represented by selecting an independent subsystem of all its true equalities. A universal last block follows by complementing. This removes one quantifier block from the alternating polynomial-time computation.

The arithmetic data have one valid certificate consisting of the sorted prime factorization of the defining polynomial discriminant and the canonical decompositions of the listed primes, as detailed in the linked enumeration proof. The factorization gives a deterministic polynomial-time maximal order computation. Verify the sorted ideal factors in Hermite form by quotient-field tests and multiplication. In an existential first block guess this certificate and reject invalid ones. In a universal first block quantify over the certificate as well and accept invalid ones. Exactly one is valid. With a single block use the certificate followed by deterministic last-block evaluation, or its complement, to obtain the unambiguous bounds.

## One variable per block for hardness

Start with a $b$-block quantified Boolean formula beginning existentially, using a three-literal CNF when its last block is existential and a three-literal DNF when its last block is universal. These restricted problems are complete at the corresponding level by the usual quantified Boolean formula characterization, or by adding gate variables to the innermost existential block and dualizing for an innermost universal block.

Use one unit $x_j=\pm2^{n_j}$ for each block $j$. Assign each Boolean variable a distinct odd prime from the first polynomially many primes. A variable in block $j$ is true exactly when $n_j$ is zero modulo its prime. Every Boolean assignment of a block is available by the Chinese remainder theorem, and every unit decodes to an assignment.

For a clause or term enumerate the residue choices of its at most three variables that make the clause false or the term true. Write $m$ for the product of their distinct primes. Each choice can be tested by

$$
\prod_j x_j^{A_j}=2^a y^m. \tag{1}
$$

Indeed choose $A_j$ equal to one modulo the primes belonging to block $j$ and zero at the others, and $a$ equal to the desired residues by the Chinese remainder theorem. Take representatives in $[0,m)$. Equation (1) has some unit solution $y$ exactly for that residue choice, since the exponent congruence is necessary and sufficient and $m$ is odd so signs cause no obstruction. All products, exponents and the bit lengths of $2^a$ are polynomially bounded. Repeated Boolean variables in the same short clause or term use the same residue.

For CNF, append one universal $y$ and require that none of the equations (1) for any forbidden choice holds. For DNF, append one existential $y$ and require that at least one equation for an accepting choice holds. In either case this adds precisely one alternating block. Negation gives the complementary hardness with universal first block. All hardness inputs have only binomial atoms and use the fixed group $\mathbb Z[1/2]^\times$.
