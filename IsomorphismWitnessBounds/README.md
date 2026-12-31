# Witness counts for graph and tensor isomorphism

How many accepting paths are necessary to recover **both** answers to an isomorphism test? We give upper bounds in three models. All counts include the entire certificate and its auxiliary choices. These are informal mathematical proofs for review. The bounds do not settle uniform $\mathsf{UP}$ or $\mathsf{FewP}$ for unrestricted GI or TI.

Throughout, graphs are explicitly encoded. Tensors are dense over an explicitly presented finite field, including binary characteristic. Ordinary and special-linear comparison use independent changes of basis in each mode, with determinant one in each special-linear mode. Let $\mathcal O$ allow all three comparisons and their exact stabilizer orders. A computation may choose the next request from earlier answers.

## Results

| Resource | What it buys |
|---|---|
| [One advice string per length](Compression.md) | For direct problems and their complements on $n$ bits, $O(n\log(n+2))$ advice bits suffice for at most $e(\ln 2)n-\tfrac12\ln(n+2)+O(1)$ accepting paths. The same string works for both answers. The bound is on the chosen advice, equivalently on nondeterministic circuits. |
| [Public coins](Isolation.md) | For any deterministic polynomial-time computation with $\mathcal O$, the entire output multiset is within $2^{-b}$ of a Poisson number of copies of the true transcript. The ideal copies can carry independent uniform transporters. At mean one the probability of a unique correct word is at least $1/e-2^{-b}$. Direct positive comparisons reject all negatives on every seed. |
| [Two parallel oracle answers](Parallel.md) | Every nondeterministic polynomial-time computation with $\mathcal O$ has a simulation preserving each accepting path exactly, with two final questions to one total language in $\mathsf{NP}\cap\mathsf{coAM}$. The questions may depend on the guesses. Any fixed number of deterministic parallel rounds also reduces to one deterministic parallel round with polynomially many questions. |
| [One final oracle answer for graphs](Queries.md) | A single negative answer to a fixed total language in $M\cap\mathsf{coNISZK}$ many-one reducible to GI preserves every accepting path even for adaptive GI computations. For primitive automorphism groups $2\log_2\log_2 v+O(1)$ preliminary GI questions suffice to recover the full table unambiguously on $v$ vertices. |
| [Globally unambiguous alternation](Games.md) | Either decision on graphs has a game with at most $\lfloor(3v-1)/2\rfloor-b(v)+2$ blocks for $v\ge1$, with $b(v)$ the binary digit sum. A primitive group on the source alone gives $O(\log^2(v+2))$ blocks. Qualitative GI membership in $\mathsf{UAP}$ is due to [Crasmaru, Glaßer, Regan and Sengupta](https://cse.buffalo.edu/~regan/papers/pdf/CGRS04.pdf#page=9). |

For adaptive computations on $n$ bits, add $O(v\log(v+2)+L)$ to the advice bound, with $v,L$ the maximum query vertex count and dense tensor bit length. There is no multiplier for the number of requests. The proof includes arbitrary rectangular tensors, nonconcise inputs and varying order. At inverse-polynomial error the public-coin version for direct TI uses only $O(n)$ random bits. For every polynomial-time random oracle $R$ the [oracle simulation](Isolation.md) gives

$$
\mathsf{UP}^{\mathcal O}\subseteq\mathsf{FewP}^{R}(O(n+1)),\qquad
\mathsf{FewP}^{\mathcal O}\subseteq\mathsf{FewP}^{R}.
$$

Here $R$ furnishes auxiliary bits. The verifier on the right makes no isomorphism calls.

## Proof routes and dependencies

1. [Telescoping over orders](Telescoping.md) proves inverse-polynomial accuracy for adaptive **comparisons** of general finite group actions with computable order, efficient action and unique element encodings. The identity $\sum_{t=h}^{N-1}1/(t(t+1))+1/N=1/h$ normalizes an unknown stabilizer size. This argument needs no matrix subgroup theorem.
2. [Counting by normalizers](Orders.md) provides verified divisors of a hidden order $h$. At full order the choices for each prime have multiplicity exactly $h$ by Sylow conjugacy. The tensor argument uses [D. Ganz, *Exact signed counting for tensor isomorphism over finite fields*, Proposition 5.1](https://hexagonmath.org/pdf/2612.09926v1#page=12) for the unique coding of certain prime-power subgroups. The exponential-precision, short-advice and two-query results for unrestricted tensors use this input. Graphs use elementary permutation tables.
3. [Isolation](Isolation.md) filters orbit images before counting preimages. [Short advice](Advice.md) reduces the randomness cost by filtering the individual certificate sets and combining them in a tree. [Support reduction](Compression.md) keeps the logarithm of each relevant group order linear in the tensor bit length.
4. [Recovering permutation images](Tensors.md) gives separate uniform results. One supplied individualization path of polynomial defect suffices for deterministic group recovery. For an equivariant tree the existence of such a path is in $\mathsf{UP}\cap\mathsf{RP}$. On this promise the outputs have unambiguous and zero-error expected polynomial-time algorithms for deterministic tree data. The tensor applications include spanning line sets, flags under a rank condition and direct sums. Only the ordinary permutation action needs a good path for the special-linear transfer with fixed mode count.

## Interpreting class claims

* **Winner problems.** For the [standard PCW and PTW definitions](https://arxiv.org/abs/2510.19084), even one voter can encode an NP test. Rank all valid witnesses above invalid strings, breaking ties among valid witnesses lexicographically while tying the invalid strings. Use one extra candidate bit fixed to zero on valid encodings, leaving room for the validity bit in the score. Ensure at least two candidates. There is a strict winner exactly on positives. The stronger score condition $M$ used here requires polynomially many numerical levels, a unique highest witness on positives and no valid witness on negatives. A polynomial bit width alone does not give that property. A singleton among polynomially many witness buckets is yet another condition. Arguments for that condition cannot be transferred by giving it the same name as PCW.
* **Counting.** The identity for the full multiplicity supplies probabilities. It does not select a unique matrix record. Signed counts, power-of-two witness counts and ordinary unambiguity impose different requirements. In particular the arguments above do not imply a general inclusion of $M$ in perfect zero knowledge or a full class separation.
* **Randomness.** A unique witness with constant probability permits exceptional seeds with many witnesses. The linear path cap after fixing advice comes from exponentially small error. The universal partition bound in [Short advice, Theorem 5](Advice.md) quantifies over all equal-block partitions. It supplies no ambiguity lower bound for the fixed graph action. It gives no estimate of the distance to a uniform algorithm.
* **Oracles.** An unrestricted NP query could decide GI directly. The meaningful restrictions here concern which auxiliary languages are used, what may depend on the guesses, whether the full table or transcript is recovered, and how many paths survive. Off the true oracle answers a purported score need not have a unique certificate.
* **Structural promises.** A concise scalar-rigid quotient does not force the entire extension to be indecomposable. The direct-sum proofs use the actual centroid summands. A complete invariant need only separate orbits, whereas a canonical form must also be a member of its orbit.
