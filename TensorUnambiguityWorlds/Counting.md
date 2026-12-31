# Unique scores, smart queries and the price of a missing certificate

The results in this chapter that require $M$ take that premise as a hypothesis. A polynomial-time relation with fixed polynomial witness length and polynomially many ordered score rows witnesses $L\in M$ if its set of valid words is empty exactly outside $L$ and the highest occupied row on every yes input has exactly one word. Lower occupied rows may have arbitrary multiplicities. This is the polynomial-range convention.

## Signed counts, powers of two and promises

For a fixed input let $c_i$ count valid words at row $i$, $0\le i<h$. Then
$$
 \chi_L=1-\prod_{i=0}^{h-1}(1-c_i)
       =\sum_i c_i\prod_{j>i}(1-c_j).
$$
On empty input relations the product is one. Otherwise its highest occupied factor vanishes. In the sum only the winning row contributes. Replacing $c_i$ in the sum by the count at $i$ satisfying any polynomial-time predicate reads arbitrary bits of the optimal word, with zero default. These are GapP expressions by signed branching and concatenating polynomially many paths with multiplication of signs. Thus $M\subseteq\mathsf{SPP}$. The same calculus simulates an adaptive oracle computation by summing over guessed replies, multiplying the path weight by $\chi_L$ or $1-\chi_L$ at each query. Every wrong transcript has total weight zero. Therefore
$$
       \mathsf{GapP}^{G,S}=\mathsf{GapP}
       \qquad\text{under }G,S\in M.
$$
This gives lowness for PP, exact equality counting and fixed modular counting classes, including parity, by their gap characterizations. See [Fenner, Fortnow and Kurtz](https://www.sciencedirect.com/science/article/pii/S0022000005800248). Outside profile A this holds simultaneously with $\#\mathsf P^S\ne\#\mathsf P$ by [Queries](Queries.md).

There is also a power-of-two witness count, giving $M\subseteq\mathsf{EP}$ with the convention of zero on no instances and a power of two on yes instances. Process rows upwards, appending blocks of length $a=1+$ the word length. One block value is blank and there is one tagged value per word. Initially reject the empty tuple. A blank retains the old verdict, a tagged valid word in the new row reverses it, and every other block rejects. If the old accepting count was $C$ among $2^{ai}$ tuples, the new count is
$$
               C+c_i(2^{ai}-C).
$$
The top singleton resets the count to $2^{ai}$, after which it stays there. If all rows are empty it remains zero. This proves the claim without testing maximality.

A smart deterministic reduction to promise Unique-SAT asks only formulas promised to have zero or one solution on the correct computation. Compile each row to a circuit with uniquely forced gate values. Query from the top down, stopping at the first yes. Every query is promised, including the stopping query. Its word can be recovered bit by bit by restrictions. This puts $M$ in $\mathsf P_s^{\rm USAT}$ and thence in globally unambiguous alternating polynomial time by [Cai et al., Section 3](https://cse.buffalo.edu/~regan/papers/pdf/CGRS04.pdf#page=8). The smart class is complement closed and contains both UP and coUP.

## Outside profile A

Assume $G,S\in M$ and $S\notin U$, with $U=\mathsf{UP}\cap\mathsf{coUP}$.

* Both UP and coUP are proper subclasses of each of $\mathsf P_s^{\rm USAT}$, UAP and SPP. Take $S$ or its complement for the missing side and reverse for the other separation. In particular each strictness has an explicit language witness.
* The zero side of promise Unique-SAT has **no** UP verifier on its promise. Otherwise both replies could be verified unambiguously. A smart transcript then works exactly as in [Queries](Queries.md), because the first wrong answer occurs on a promised query. Thus promise UP and promise coUP differ. This argument does not identify a separating total language for UP versus coUP.
* Either $\mathsf{UP}\ne\mathsf{coUP}$ or $\mathsf P^{\mathsf{UP}}=\mathsf{UP}\subsetneq\mathsf P_s^{\rm USAT}$. Here the former oracle notation means access to a fixed total UP language, with a union over such languages. If UP equals coUP, unique simulation proves the equality. Under that equality the only remaining profiles are A, C2 and D3.
* If either tensor language $L$ lacks its positive polarity, $\mathsf{UP}\subsetneq M\subseteq\mathsf{EP}\cap\mathsf{NP}$, using single-row proofs for UP. Also $\#\mathsf P\subsetneq\mathsf{SpanP}$. Indeed every accepting path can output its own description, and outputting one fixed string on all accepting paths for $L$ gives the distinct-output count $\chi_L$ outside $\#\mathsf P$. The partial constant function with domain $L$ is single-valued nondeterministically and cannot be realized by an unambiguous accepting transducer. Similarly $\#\mathsf P$ cannot be closed under taking the nonzero bit even on the EP counts just constructed.
* In a one-sided profile the language with one polarity or its complement witnesses $\mathsf P\subsetneq\mathsf{UP}$ and $\mathsf{UP}\ne\mathsf{coUP}$. If only the negative polarity is known to be missing, the separation $\mathsf{UP}\ne\mathsf{NP}$ does not follow from this argument. Every profile outside A forces $\mathsf P\ne\mathsf{NP}$ since $S\in\mathsf{NP}\setminus\mathsf P$.

### Even zero or one as a signed count matters

Let $b$ be a missing polarity indicator, either $\chi_S$ or $1-\chi_S$. Thus $b\in\mathsf{GapP}\setminus\#\mathsf P$. Write it as $f-g$ with both counts using exactly $2^m$ potential words, padding with forced zeros as needed. A nondeterministic tree has two initial branches, enumerating all words in each. In the first branch split again on $f$-acceptance and in the second on $g$-rejection. It has $3\cdot2^m+b$ leaves. Add a subtree with $K+1-3\cdot2^m$ leaves for any efficiently computed polynomial-bit $K\ge3\cdot2^m$. One realizes any positive specified leaf count by recursively splitting into its two rounded halves until one remains. Consequently $K+b$ and $K$ both belong to TotP, using the convention of leaves minus one. Both also belong to $\#\mathsf P$, since in a binary tree the number of branching nodes equals leaves minus one and such nodes have uniquely encoded prefixes.

Taking a baseline divisible by any fixed integer $r\ge2$ gives a TotP function whose residue modulo $r$ is outside $\#\mathsf P$. Taking $K=2^{m+3}-1$ does the same for a specified high bit. Thus even subtraction of a known baseline with guaranteed difference zero or one fails for unsigned counting. In the leaf-coupling language, there cannot be a polynomial-time test on the larger tree selecting exactly the unmatched leaves with this difference, since guessing one such leaf would count $b$. Compare [closure properties of TotP](https://arxiv.org/abs/2504.20262) and [low sets for counting](https://arxiv.org/abs/2507.04110).

## A sharper consequence if UP equals coUP

Suppose $\mathsf{UP}=\mathsf{coUP}$. A bounded constant number of adaptive **rounds**, each with polynomially many parallel smart Unique-SAT queries, can be simulated in $U$. For the first round the language indexed by input and valid query position asking whether that query has a solution is a total UP language, since all those queries are promised. It therefore has unique proofs of both answers. At the next round attach the entire uniquely proved earlier transcript and one satisfying assignment to verify a positive answer at a given position. This again defines a total UP language, with absent positions answered no. Induction uses a different fixed verifier at each round. A constant number of rounds gives polynomial time. No uniform bound on the cost of this induction for growing depth is implied.

In C2 or D3 under this equality, every failing tensor language therefore requires unbounded round count in any smart reduction. In any $M$ presentation it has no total FUP shortlist of **constant** size containing its top score on every yes input. Otherwise sort and deduplicate that list and test the listed rows descending, stopping at the first yes. Prior FUP data can be attached uniquely inside the indexed verifiers. Likewise no NP verifier for it has a constant bound $c$ on the number of accepting words. Test for a sorted tuple of $j$ distinct words for $j=c,c-1,\ldots,1$ until the first successful query, which has exactly one tuple. These restrictions distinguish bounded rounds from the polynomially many smart queries supplied by $M$.
