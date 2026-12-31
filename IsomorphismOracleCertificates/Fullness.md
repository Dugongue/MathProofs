# A total noninteractive test on lists of Sylow generators

The objects are graphs under the symmetric group or systems of dense finite-field tensors under general linear groups on named spaces. Allow repeated spaces, duals and simultaneous restrictions $\prod_i \det(g_i)^{a_{ji}}=1$ with binary integer exponents. This includes ordinary and special-linear comparisons. A field is given in polynomial basis over its prime field. Charge the presentation, dimensions, exponents and tables in the input length. Include the action on a pair allowing independent changes and interchange of the positions.

Write $G$ for the ambient group, $x$ for a point, $H=G_x$, and $N=|G|$. Elements have unique encodings. A **record** gives the sorted prime factorization of $N$ and for every prime $\ell\mid N$ an integer $0\le a_\ell\le v_\ell(N)$ and a list of elements of $H$. Let $P_\ell$ be the subgroup they generate and $M=\prod_\ell \ell^{a_\ell}$. The record is full if
$$
|P_\ell|=\ell^{a_\ell}\quad\text{for every }\ell,\qquad M=|H|.
\tag{1}
$$
Allow repeated generators and identities. For $N=1$ the empty record is full. Syntax, the factorization and individual membership in $H$ are part of validation.

**Theorem 1.** A single total language $D\in\mathsf{NP}\cap\mathsf{coNISZK}$ accepts exactly when some record in a supplied list fails to be full. Malformed inputs are in $D$. A negative answer certifies the orders and supplies generators of each whole stabilizer by taking the union of its lists. There are no assumptions on the stabilizers.

With the additional counting input of [Positive](Positive.md), the same $D$ is in $\mathsf{EP}\cap\mathsf{coNISZK}$. The last property follows by divisibility of the generated order by all the prime powers in (1). The query contains no auxiliary proofs. Independent conjugations of Sylow subgroups in $H$ and replacements of generating lists preserve fullness. These freedoms are needed in [the quantum simulation](Simulation.md). The test on already certified divisors in [Parallel, Theorem 3](../IsomorphismWitnessBounds/Parallel.md) does not itself verify arbitrary generator strings.

## 1. Preliminary algorithms

The determinant map onto the product of copies of $k^\times$ is surjective, with fibers of size $\prod_i|\mathrm{SL}_{n_i}(k)|$. Use [Smith reduction with multipliers](https://doi.org/10.1137/0208040) on the exponents. Unimodular substitutions are invertible monomial substitutions. With $m=|k|-1$, an equation $z^c=1$ gives a cyclic group of size $d=\gcd(c,m)$ sampled by raising a uniform unit to $m/d$. Free variables use $d=m$. Transform back and adjust the first column of a uniform special-linear matrix in each mode. This gives the ambient order and an ideal uniform sampler. Matrices and permutations use [mixed-radix indices](../IsomorphismOrbitGaps/Quantum.md). Exchange adds one independent fair bit to the two copies. Reducing a uniform binary integer of $\lceil\log_2 B\rceil+s$ bits modulo $B$ costs at most $2^{-s}$ in variation from uniform. Field validity and factorizations use deterministic [primality testing](https://doi.org/10.4007/annals.2004.160.781) and polynomial irreducibility testing by Frobenius powering and gcd.

Each group is faithfully represented by matrices of polynomial dimension via permutation matrices, block diagonal matrices and a two-block permutation for interchange. Use a positive-dimensional faithful representation even for a trivial group. We use two black-box facts.

* Membership in a generated group has short straight-line proofs, by Babai and Szemerédi. Starting with $B=\{1\}$, store successive choices in a doubling cube $B\leftarrow B\cup Bg$ with disjoint translates. If $B^{-1}B$ does not cover the subgroup, take the first step leaving it along a generator word. The step has the form $g=b_1^{-1}b_2s$ with $b_i\in B$ and $s$ a generator or inverse, so costs linearly many operations in the current cube dimension. It doubles the cube. There are at most $\log_2 N$ such steps. Finally every requested element is a quotient of two cube elements.
* [Babai's sampling theorem as stated by Watrous, Theorem 1](https://arxiv.org/pdf/cs/0009002#page=6) gives a polynomial-time sampler supported on the generated group, to variation error $2^{-s}$ in time polynomial in the input and $s$. For the per-element formulation add the encoding length to the precision. This needs no supplied order of the generated subgroup.

## 2. An NP test for failure

We give an order certificate for a generated matrix group $K$ when its order is a power of a specified prime $\ell$. No uniqueness is needed.

In characteristic $\ell$, choose a basis making $K$ upper unitriangular. Such a basis exists by the fixed-vector argument on successive quotients, since the number of fixed vectors on each nonzero quotient is divisible by $\ell$ and includes zero. Use strict upper entries in increasing superdiagonal order expanded in prime-field coordinates. On the subgroup with preceding digits zero each next digit is an additive homomorphism.

In different characteristic choose a basis over an extension making $K$ monomial. Let its exponent be $\ell^a$. Some element has that order, and some eigenvalue has that order since the matrix is semisimple and all eigenvalue orders are powers of the same prime. Its field degree is at most the matrix dimension, so one such extension contains all needed roots of unity. The trivial case uses the base field.

Over this extension the representation decomposes into irreducibles by averaging projections. In an irreducible summand of dimension greater than one the image modulo scalars is a nontrivial $\ell$-group. Lift a nonidentity central projective element to a nonscalar matrix. Every group element permutes its eigenspaces since conjugation multiplies it by a scalar. There is more than one eigenspace, and they are permuted transitively by irreducibility. The stabilizer of one has a monomial basis there by induction on dimension. Transport that basis to each other eigenspace by one chosen group element. The resulting group matrices are monomial. The certificate gives the extension and basis and checks generator forms.

First stabilize the coordinate lines successively in the permutation action of the monomial group. There are at most the dimension many cosets at each step. On the resulting diagonal subgroup use successive diagonal entries, restricting earlier ones to one. Each image is cyclic and the order of a proposed image generator of claimed order $\ell^b$ is checked by powering.

**Verification.** Present each chain subgroup by a short generator list. Start with the given generators and end with the trivial subgroup. Verify each proposed next subgroup lies in the current one by straight-line proofs and fixes the required prefix. For a permutation step give one current group element per proposed image of the next line, with distinct images and identity for the original. Check membership by straight-line proofs. Check closure of the image list under all current generators and inverses and require $t_{s a}^{-1}s t_a$ in the next subgroup by straight-line proofs for each step from image $a$ to $sa$. Telescoping proves equality with the point stabilizer.

For a homomorphism step give a lift $t$ in the current group of a generator of the proposed cyclic image of size $d$, checking its image order. Require $t^d$ in the proposed kernel and conjugation by $t$ to send every kernel generator into that kernel. Check that each current generator is $t^i$ times a member of the proposed kernel by giving $0\le i<d$ and a straight-line proof. The kernel fixes the new digit or entry, so these checks prove the index is exactly $d$. Use $t=1$ for a trivial image. The product of indices must be the specified order. On a true $\ell$-group the genuine chain works with at most $\log_2 N$ generators per intermediate subgroup by successive strict growth.

**Refutation.** Any non-$\ell$-group $P_\ell$ contains an element of order not dividing $\ell^{v_\ell(N)}$ by Cauchy's theorem. Exhibit it by a straight-line proof. For an $\ell$-group of incorrect order exhibit the true order by the preceding certificate. Once all local orders agree, $M$ divides $|H|$. If this divisor is proper, some prime admits a strictly larger $\ell$-subgroup inside $H$. Give its generators, check that they fix the point, and give its prime-power order certificate. Each test is sound on its own. The last test compares against the declared prime power. This proves $D\in\mathsf{NP}$.

## 3. A randomized test for primary subgroups

For the entropy argument we need a one-sided test with arbitrarily small error. It works in any finite group with unique encodings.

**Lemma 2.** If $A\trianglelefteq K$, $C=[A,K]$ and $U<C$, a commutator of independent uniform $x\in A,y\in K$ lies outside $U$ with probability at least $1/4$. Normality of $U$ is unnecessary.

**Proof.** The distribution of $xyx^{-1}y^{-1}$ is central in $K$. In a complex irreducible representation of degree $d$ with character $\chi$ its average matrix is scalar, with value, by averaging over $y$ and taking traces,
$$
\frac{\mathbb E_{x\in A}|\chi(x)|^2}{d^2}.
$$
The restriction to $A$ has $t$ distinct constituents of equal degree $e$ and equal multiplicity $m$, because $K$ permutes the isotypic subspaces transitively. Thus the scalar is $tm^2/(tem)^2=1/(te^2)$. It is one when $A$ acts by scalars, equivalently when $C$ acts trivially, and at most $1/2$ otherwise. Apply this to the permutation representation on $K/U$. The squared projection of the unit vector at $U$ onto the $C$-fixed subspace is $1/[C:U]$ by averaging over its orbit. Hence the return probability is at most $1/2+1/(2[C:U])\le3/4$. $\square$

Let $L\ge1$ be an integer upper bound on $\log_2|K|$. Test that each generator has $\ell$-power order by powering by $\ell^L$. Starting from $A=K$, generate successive terms $[A,K]$ of the lower central series by independent commutators from the two samplers. Conditional on a correct current list, until the new list generates the next term the chance of growth at each sample is at least $1/8$ using sufficiently accurate samplers. Use $L$ batches of $O(s+\log(L+2))$ samples at each step. Failure to grow during a batch while still proper has probability at most $(7/8)^{\text{batch size}}$. At most $L$ strict increases are needed. Summing over batches and $L$ steps keeps the error below $2^{-s}$ for a suitable constant. Use fresh samples from the stored generator lists at each step. The work does not branch recursively. Require the term after $L$ steps to be trivial. A nilpotent group of this size certainly passes the series test since every sampled list lies in the true term. A finite nilpotent group generated by $\ell$-elements is an $\ell$-group by its direct product decomposition. Thus genuine primary lists always pass and other lists pass with probability at most $2^{-s}$.

## 4. Fullness is in NISZK

Use [Goldreich, Sahai and Vadhan's Entropy Approximation](https://people.seas.harvard.edu/~salil/research/niszk-abs.html), with yes for entropy at least one bit above a supplied integer threshold and no for at least one bit below it. The reduction always obeys its promise.

After deterministic validation and the primary tests of Section 3, take the following list of samplable sets and reference sizes for each record.

| Set | Reference size $B$ |
|---|---|
| Each generated group $P_\ell$ | $\ell^{a_\ell}$ |
| Orbit $Gx$ | $N/M$ |

If all records are full, all sizes match. If every listed group is primary but some record is wrong then **some set has size at most half its reference**. Indeed a local shortfall costs at least a factor two. Without any shortfall, $M\mid |H|$ and any error forces $|H|\ge2M$, giving the orbit shortfall. An arbitrary integer upper bound on the stabilizer order would not by itself give this gap.

To prevent excess elsewhere from cancelling a shortfall, cap each contribution. Ignore $B=1$ since a shortfall is impossible there. With $r$ remaining sets put $b=\lceil\log_2(r+1)\rceil+5$ and $t=4b+16$. For each take $t$ independent uniform samples and apply a fresh pairwise independent binary affine hash to the fixed-length tuple encoding, outputting **both** the seed and the hash value of length
$$
l=\lfloor\log_2 B^t\rfloor-b .
$$
Write $R$ for the total output length. At correct size the mean collision probability of the hash output conditioned on the seed is at most $2^{-l}+B^{-t}$. Shannon entropy dominates negative log collision probability by Jensen's inequality. Another application gives mean conditional entropy at least $l-\log_2(1+2^{-b})$. The total ideal entropy is at least $R-1/4$. At half size the tuple has support at most $(B/2)^t$, costing at least $t-b-1$ bits of capacity at each fixed seed. Other components contribute at most their own capacities.

On failure of a primary test output a fixed string of the same length. When all groups are primary the tests pass with certainty. For a nonprimary input the circuit has entropy at most $1+2^{-s}R$ by conditioning on the error event. Actual near-uniform sampling can be coupled to ideal sampling with total error $\delta$ so small that $1+\delta R<2$. This bounds the entropy change by conditioning on agreement. Choose polynomial precision after fixing output lengths. With at least one nontrivial reference, $R\ge t-b$, so threshold $R-5$ works in every case. If there are none, every ambient group is trivial and the question is deterministic. Malformed strings use fixed no circuits. This proves Theorem 1. $\square$
