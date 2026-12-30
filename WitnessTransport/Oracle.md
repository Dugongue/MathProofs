# A sharp distinction between listing and matching with black-box access

The [matching theorem](Matching.md) uses only membership tests and maps taking lists to equally long lists. Can a generic conversion always run in time polynomial in the bit length of a single witness, regardless of the size of the fibers? There is an unconditional negative answer in this access model. The proof also gives a single oracle separation.

## 1. An adversary with just one missing point

Fix $m\ge2$. Let the two colors use separate copies of a universe of $M>m^2+m$ labels. The red set is a known list of $m$ labels. The blue set consists of a public list of $m-1$ labels and one more label $b$ outside the list. Give both colors membership oracles. On a valid input list of $j$ distinct elements, the transfer oracle returns the first $j$ entries of the other list in its designated order, with $b$ last in the blue list. Invalid lists receive an error symbol. Thus the available transfers are consistent prefixes, a stronger property than needed for the matching theorem.

Charge one unit per membership test and at least $j$ units for a query on an explicit list of length $j$. We may even give the algorithm the public lists and the number $m$.

**Lower bound.** Any deterministic procedure that evaluates a correct injection from red to blue for every such input has worst-case cost at least $m$ on some single red element.

**Proof.** Suppose every call costs less than $m$. Run it separately on each of the $m$ red elements, answering as if there were no hidden blue label. Stop any run at the proposed budget. No query can use a list of length $m$. The only way a shorter query can detect the missing point is to mention it, as the requested prefixes do not depend on it.

Over all runs the number of labels tested or mentioned in queries is at most $m(m-1)$. Exclude them, the public blue labels, and all $m$ proposed outputs. There is still a choice for $b$. With that choice all the transcripts are genuine, so a timeout also contradicts the proposed bound. Every output that belongs to blue must be public. There are only $m-1$ public blue labels for $m$ inputs, which rules out an injection.

The bound is sharp for these examples in the stated query cost if the public red list is given. Submit it once, then select the entry at the input's index. The lower bound concerns access to the two sets, without any claim about a representation that exposes further structure.

## 2. A single oracle

**Proposition.** There is an oracle relative to which two polynomially balanced, polynomial-time verifiers have equal counts on every input and admit polynomial-time transfers in both directions for lists of every length, but have no polynomial-time witness bijection. In fact even forward injection is impossible.

Use instances $1^n$, red labels of length $3n$ with a known initial segment of size $m=2^n$, and $m-1$ public blue labels of that length followed by one hidden label $b_n$. At other instances take both sets empty. Use the prefix transfers of Section 1. Encode all membership bits and output bits of both transfers in one Boolean oracle. Queries include the instance literally, and a transfer query includes its full explicit input list, with an output index or a request for the validity bit. Use an unambiguous encoding and answer malformed queries by zero. Each output list is readable in time polynomial in the input list length including the written labels. Uniform validity checks also take polynomial time relative to the oracle.

Enumerate deterministic polynomially clocked oracle machines. Against the next machine, choose a fresh $n$ larger than every instance length already fixed, large enough that the time bound on input $(1^n,u)$ with $|u|=3n$ is less than $2^n$. Permanently choose arbitrary legal hidden labels at all still unassigned lengths other than $n$ that this stage's runs could query. Only finitely many lengths are involved because writing an instance costs its length.

For the designated length use the adversary of Section 1. A query for a single output bit still has to name the entire input list. The total number of blue labels mentioned in any run is bounded by the number of symbols written. Choose $b_n$ avoiding all tested labels, public labels and outputs, and fix it permanently. The universe of size $2^{3n}$ suffices. This forces failure of the machine without changing any earlier transcript. Complete unassigned lengths arbitrarily. Every polynomial-time oracle procedure has a clocked copy in the enumeration, proving the proposition.

Equality of the threshold predicates in this construction is semantic, and the transfers are actual oracle procedures. No claim of an unrelativized complexity separation is involved. The result pinpoints the cost of extending a conversion that can see the transfers only through their answers.
