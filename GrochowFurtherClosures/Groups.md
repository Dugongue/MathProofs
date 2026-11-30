# Generators of unit groups of compact finite rings

Let $R$ be a finite associative unital ring. Present its additive group as a direct sum of cyclic groups with moduli in binary, and give the products of additive generators and the identity in these coordinates. An additive-generator presentation with integer relations and multiplication structure constants can be converted to this presentation by Smith normal form.

**Theorem.** There is an algorithm to output additive coordinates of a generating set for $R^\times$ with the following guarantees.

1. Deterministic time polynomial in the input bit length and the largest prime factor of $\operatorname{char}(R)$.
2. Randomized time polynomial in the input bit length and $s$, with probability at least $1-2^{-s}$ of producing a generating set, for arbitrary characteristic. Every output element is a unit. The algorithm needs an integer factorization only for primes below a polynomial cutoff, found by trial division.

Moreover, a deterministic bit-polynomial algorithm for this generating-set problem would give deterministic bit-polynomial factorization of univariate polynomials over finite fields of odd characteristic.

Grochow and Qiao's Open Problem 8.2 asks for unit generators of finite $\mathbb Z$-algebras, extending their Theorem 5.7, whose stated running time is polynomial in the matrix dimension and the **size** of the ground field. The first part below gives a deterministic characteristic-dependent extension of that time convention. The second gives a randomized bound in the compact bit model. Deterministic polynomial time in the input bit length for arbitrary characteristic remains open in this work. [Grochow–Qiao, Theorem 5.7 and Open Problem 8.2](https://arxiv.org/pdf/1309.1776#page=49)

## Small characteristic primes

The additive exponent of $R$ is its characteristic $m$. Indeed, $m1=0$ kills every element of $R$, and the additive exponent kills $1$. Compute $m$ from the cyclic moduli. For a coprime factorization $m=ab$, the scalar Chinese remainder idempotents decompose $R$ as the direct product of rings with identities $e_a$ and $e_b$, where $e_a$ is the image of an integer congruent to $1$ modulo $a$ and $0$ modulo $b$, and $e_b=1-e_a$. Both factors and their coordinate maps are computable by integer linear algebra. Unit generator lists for a product are obtained from the factors by inserting the identity in each other coordinate.

Consider a component $S$ of characteristic $p^e$. Write $J=J(S)$ for its Jacobson radical. The ideal $pS$ is nilpotent, so $J$ is the inverse image of $J(S/pS)$. The latter radical, the field presentations and matrix units of the simple factors of $(S/pS)/J(S/pS)$, and generators of the corresponding general linear groups can be computed deterministically in time polynomial in $p$ and the input bit length. These are the characteristic-dependent finite-field steps in Skresanov's Section 4, including Lemma 4.2 and its use of Shoup's finite-field multiplicative generators. That part of the computation acts on a structure-constant algebra of dimension at most the number of additive generators. [Skresanov, §4](https://arxiv.org/html/2602.15497v1#S4)

For completeness, the rest of the procedure uses only compact additive operations. The map $S^\times\to(S/J)^\times$ is onto. To see this, lift an invertible residue and its inverse to $x,y$. Then $xy$ is in $1+J$ and invertible by the nilpotent geometric series, so $x$ has a right inverse and is a unit in the finite ring. Thus any additive lift of a quotient generator is valid. The kernel is $1+J$. Compute additive generators of $J^i$ successively by taking products of generators of $J$ and of $J^{i-1}$ and taking their additive span. Smith normal form suffices for these computations, preimage computations, and the lifts. For additive generators $u$ of each $J^i$, output $1+u$. Modulo $1+J^{i+1}$ these elements generate $(1+J^i)/(1+J^{i+1})$, since $J^{2i}\subseteq J^{i+1}$. Descending through the filtration proves that all these elements generate $1+J$. A strictly decreasing chain of additive subgroups has length at most $\log_2|S|$, and the nonzero powers of the nilpotent ideal form such a chain.

For the deterministic bound, factor $m$ by trial division until all primes have been found. The trial divisors never need to exceed the largest prime factor of $m$. Apply the preceding algorithm to every primary component. The zero ring has trivial unit group and can be handled directly.

## Arbitrary characteristic in randomized bit-polynomial time

Let $B=\max(1,\lceil\log_2|R|\rceil)$, computable from the additive moduli. Divide out the complete powers of primes at most $4B+1$ from $m$, and apply the preceding procedure to those components. Let $T$ be the remaining factor, with all characteristic primes greater than $4B+1$. If $T$ is the zero ring, there is no further work.

The semisimple quotient of $T$ is a direct product of matrix rings $M_{n_i}(\mathbb F_{q_i})$. Every $q_i$ has characteristic dividing $\operatorname{char}(T)$, so $q_i>4B+1$. There are at most $B$ factors because the additive group of the quotient has size at most $2^B$. A uniformly random $n$ by $n$ matrix over $\mathbb F_q$ is nonsingular with probability $\prod_{j=1}^n(1-q^{-j})$, by choosing its columns in order. The failure probability is at most $\sum_{j\ge1}q^{-j}=1/(q-1)$. Uniform additive elements have uniform residues, and a residue is invertible exactly when its lifts are invertible. By the union bound,
$$
\frac{|T^\times|}{|T|}\ \ge\ 1-\sum_i\frac{1}{q_i-1}\ \ge\ \frac34.
$$
The algorithm does not compute this semisimple decomposition.

Draw independent uniform elements of the additive group of $T$ and keep a draw $x$ exactly when the equation $xy=1_T$ has a solution $y$. This is an integer linear system in the additive coordinates, and a right inverse in a finite ring suffices. Given any proper subgroup $U<T^\times$, at least half the units lie outside $U$. Therefore until the sampled units generate $T^\times$, each draw has conditional probability at least $3/8$ of enlarging the subgroup they generate. There can be at most $B$ strict subgroup increases. Partition the draws into $B$ blocks of
$$
r=2\left(s+1+\lceil\log_2 B\rceil\right)
$$
draws each. If the current subgroup is proper when a block begins, the conditional probability of no increase during the block is at most $(5/8)^r$. If the final subgroup is proper, at least one block must have started with a proper subgroup and made no increase. Its probability is at most $B(5/8)^r\le 2^{-s-1}$ because $(5/8)^2<1/2$.

To implement the draws with a bounded number of random bits, choose an integer uniformly below the next power of two at least $|T|$, reject if outside $[0,|T|-1]$, and decode accepted integers in mixed radix. Cap the rejection trials for each draw at $s+1+\lceil\log_2(Br)\rceil$. The probability that any cap is reached is at most $2^{-s-1}$. On a capped run the algorithm can return the units it has already found, embedded in the full ring together with the generators from the small-prime components. This yields the stated bit-polynomial running time and error bound.

## Reduction from finite-field factorization

Suppose a deterministic bit-polynomial unit generator algorithm is available. Given a polynomial over an explicitly presented field $\mathbb F_q$ of odd characteristic, first apply square-free and distinct-degree decomposition. These steps require only gcds, Frobenius powering, and extraction of $p$th roots when a formal derivative vanishes. It suffices to factor a square-free $f$ whose irreducible factors all have the same degree $d$. Form $A=\mathbb F_q[X]/(f)$ in additive coordinates and compute unit generators $g_1,\dots,g_t$.

For each $g_j$ compute $h_j=g_j^{(q^d-1)/2}$. In each field factor of $A$, the residue is a sign. In the Chinese remainder decomposition the map from $A^\times$ to the list of signs is a surjective homomorphism, because each field factor has cyclic multiplicative group of even order and the Chinese remainder coordinates are independent. Therefore the signs of the generators span the full group of sign lists. Any two field factors must have distinct sign profiles across the generators. Splitting the current factors by $\gcd(f_{\rm current},h_j-1)$ for all $j$ thus recovers every irreducible factor. These operations take polynomial time in the degree and field presentation length.

This also implies that deterministic compact unit generation would deterministically find a quadratic nonresidue in a prime field, by testing its output units with the Legendre symbol. The reduction concerns generating sets only and does not require a presentation of the full unit group or discrete logarithms.

Kreuzer and Walsh compute unit generators for commutative rings that are finitely generated as additive groups, including rings of positive additive rank. Hofmann's Theorem 4.5 reduces generators for finite rings to integer factorization, and his results on effective presentations also address expressing units as words in the generators. The randomized algorithm above concerns generator lists in the finite-cardinality case and uses no complete factorization or discrete-logarithm oracle. [Kreuzer–Walsh, §§4–5](https://arxiv.org/html/2405.07002#S4) · [Hofmann, Theorem 4.5](https://arxiv.org/html/2506.00266#S4.SS3)

**Verification.** Informal proof. The deterministic characteristic-dependent components use Skresanov's finite-field algorithms. The bounded-rejection sampling argument uses only compact additive arithmetic for the large-prime component. Publication priority for the compact randomized result and the factorization reduction has not been established.
