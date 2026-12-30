# A joint equivalence for parity and exponential hardness

Write $A$ for [the unrestricted lattice parity assertion](Pairing.md). Let $\mathsf{UE}$ be unambiguous time $2^{O(m)}$ on $m$-bit inputs, with at most one accepting path on every input. Let $H_U$ assert that some language in $\mathsf{UE}\cap\mathsf{coUE}$ has SAT-oracle circuit complexity at least $2^{\alpha m}$ for some $\alpha>0$ at every sufficiently large length, with the [circuit conventions used here](Coloring.md).

**Theorem.**

$$
A\land H_U\quad\Longleftrightarrow\quad
\mathsf{NP}=\mathsf{UP}=\oplus\mathsf P .
$$

In particular $A$ together with the original hardness assumption $H$ implies the triple equality without any interpolation hypothesis. The reverse direction of this theorem produces two-sided unambiguous exponential time. Deterministic exponential time in the original question is a stronger requirement.

## Forward implication

Use $A$ in the form $\oplus\mathsf P=\mathsf{UP}$. Since parity is closed under complement, every parity test has a unique accepting certificate for the correct signed answer. A deterministic polynomial-time computation using such tests therefore has a unique certified transcript.

Fix an NP verifier with witnesses of width $r$, and let $S$ be the set of witnesses on input $x$. For each $j=1,\ldots,r+1$ take an independent uniform affine binary map from $r$ bits to $j$ bits. Test whether the number of witnesses sent to zero is odd, accepting if any test succeeds. This is the [Valiant–Vazirani isolation argument](https://doi.org/10.1016/0304-3975%2886%2990135-0) with a parity test.

If $S$ is empty there is no success. Otherwise some $j$ has $\lambda=|S|/2^j\in[1/4,1/2]$. For that map let $Z$ count witnesses sent to zero. By pairwise independence,

$$
\Pr[Z=1]\ \ge\ \mathbb E[Z]-\mathbb E[Z(Z-1)]
\ \ge\ \lambda-\lambda^2\ \ge\ 3/16.
$$

Repeat the whole trial a constant number of times so the probability of success for nonempty $S$ exceeds $3/4$. On a fixed random tape this combined success predicate has a unique certified transcript for either outcome. In particular it is an NP predicate of $(x,\text{tape})$ with a polynomial-size SAT-oracle circuit, by the usual verifier-to-SAT reduction.

Use the [relativized truth-table generator theorem](https://www2.cs.sfu.ca/~kabanets/papers/exp_journal.pdf#page=8) in the form stated in the [sampling proof](Coloring.md). Choose a power of two $N$ polynomial in $|x|+2$ large enough for the success circuit and the random tape, with $N\ge8$ and above the fixed hardness cutoff. The generator needs the hard language's entire table on $c\log_2 N$ bits for a suitable constant $c$.

Guess this table **once**, with a signed accepting path for each entry in fixed order. The two-sided unambiguous hypothesis supplies exactly one successful guess. There are $N^c$ entries and each path takes time $2^{O(\log N)}$, hence the total cost is polynomial. Now enumerate all polynomially many generator seeds in order and certify the success bit for each resulting tape, including the negative answers. Accept if some bit is positive.

If $S$ is empty every bit is negative. Otherwise generator error at most $1/N$ ensures some positive bit. Enumerating the entire seed list keeps the verifier unambiguous even if many seeds work. This proves $\mathsf{NP}=\mathsf{UP}$ and gives the required equality.

## Reverse implication

The triple equality implies $A$. It also gives $\mathsf{NP}=\mathsf{coNP}$ by complement closure of parity, so the polynomial hierarchy collapses to $\mathsf{NP}=\mathsf{UP}=\mathsf{coUP}$.

Put $N=2^m$ and $s=\lfloor\sqrt N\rfloor$. Circuits of size at most $s$ have descriptions of $O((s+m)\log(s+m))=o(N)$ bits, so eventually some $N$-bit table avoids them all. Given $1^N$ and a prefix, ask if a table extending the prefix differs from each such SAT-oracle circuit at some address. This is a fixed polynomial-hierarchy predicate. Quantify the table, circuit and address, and use $\mathsf P^{\mathsf{NP}}$ evaluation for the specified circuit.

By querying prefixes, deterministically construct the lexicographically first avoiding table, taking zero whenever feasible. Thus on the unary scale the language of table bits is itself in the polynomial hierarchy, hence in $\mathsf{UP}\cap\mathsf{coUP}$. Use a fixed default at small lengths. On an $m$-bit address write $1^N$ and run the corresponding unambiguous verifier for the requested sign. This gives a language in $\mathsf{UE}\cap\mathsf{coUE}$ whose circuit size exceeds $\lfloor 2^{m/2}\rfloor$ eventually, proving $H_U$.
