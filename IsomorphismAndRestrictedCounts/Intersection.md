# When can powers of two be changed to Mersenne counts?

Use [the counting conventions](Targets.md). Say that a language has a supported unit gap if its characteristic function is a difference of two #P counts **both empty on negative inputs**. This condition is stronger in form than an SPP representation, which may cancel nontrivially on negatives.

**Theorem.** For a language in $\mathrm{EP}$ the following are equivalent.

1. It belongs to $\mathrm{MNP}$.
2. It has an unsigned test with zero words on negatives and a positive odd count from a polynomial-time printable polynomial-size list on positives.
3. It has a supported unit gap.

Lists in the second condition may depend on the input. All three conditions and their equivalence relativize. Compare [the common-prime argument](../CommonPrimeCounting/README.md), which gives the SPP inclusion without specifying this converse.

## Removing or introducing the last unit

The first condition implies the second by listing positive Mersenne numbers up to the size of the witness domain. To prove the second implies the third, consider any count $g$ with possible positive values in a printable list $W$ of positive integers of polynomial bit length. Put

$$
 K_W=\prod_{w\in W}w,\qquad
 Z_W(t)=\frac{K_W-\prod_{w\in W}(w-t)}{t}.
$$

This is an integer polynomial, since the constant terms cancel. Its coefficients have polynomial bit length by the product bound $\prod_{w\in W}(w+1)$ and can be formed by ordinary polynomial multiplication. Hence $Z_W(g)$ is a gap by guessing a monomial and independent witnesses. The product $gZ_W(g)$ equals $K_W$ on positives and has no terms of either sign on negatives. Apply this separately to the EP list and the odd list. The constants are coprime. Take their explicit integer Bézout combination, retaining the factor $g$ in every product. This gives the required support.

Conversely let $f$ be an EP count and take $W$ to consist of all powers of two up to its witness-domain size. Write $K=K_W$, $z=Z_W(f)$. Let $a_+-a_-$ be the supported unit gap. Represent $za_+=u-v$ as a difference of counts. Choose $T\ge1$ large enough that $2^T$ covers the full padded witness domain for $u$. Use the unsigned count

$$
 f(2^T-u+v)+(K-1)a_+ + a_- .
$$

The complement in the first term rejects exactly the successful words of the test for $u$ in a domain of size $2^T$. The whole expression vanishes separately on negatives. On positives $fz=K$, so the result is $2^T f-1$, as required.

In particular the intersection $\mathrm{EP}\cap\mathrm{MNP}$ is closed under polynomial-time positive truth tables. For EP use [the positive truth-table theorem](../PowerCountsAndWitnessSeparation/counting.md). For supported unit gaps, sum over accepting subsets, multiplying the chosen decision gaps and the complements of the omitted ones. Only the true subset can contribute, and on a negative outer input every accepting subset includes a false positive, which has no terms of either sign.

## A relative distinction

**Theorem.** There is a recursive oracle $O$ for which

$$
 \mathrm{FewP}^O\subsetneq
 \mathrm{EP}^O\cap\mathrm{MNP}^O\subsetneq
 \mathrm{EP}^O\cap\mathrm{SPP}^O .
$$

The first strict step is related to [the earlier oracle example](../CommonPrimeCounting/README.md). We give both constructions to ensure they coexist. For the first inclusion, given a polynomial bound on the number of accepting words, guess a nonempty increasing list of distinct accepting words and score it by length. The top list is unique. Apply [the first recurrence](Targets.md) with $D=1$ and separated powers of two or Mersenne numbers. The second inclusion follows from the supported unit gap theorem.

Use disjoint tags for two unary languages and their tables. Each table at length parameter $n$ has $N=2^n$ positions addressed by $n$ bits plus its fixed tag. Reject nonunary inputs. Leave unused tables empty.

**First language.** Allow a bottom and a top table. A negative input has both empty. A positive input either has a singleton bottom and empty top, or a singleton top and arbitrary bottom. A marked position, scored by its table, gives a unique highest word and hence both counts as above.

To defeat a clocked candidate FewP verifier with path time $d$ and ambiguity bound $b$, take a sufficiently large fresh $n$. If it errs on empty tables or some bottom singleton, use that setting. Otherwise choose one accepting path for each bottom singleton. Each path must read that marked bit or it would survive on empty tables. Connect two positions if either chosen path queries the other's bit. There are at most $Nd$ edges and an independent set of size at least $N/(2d+1)$ by the greedy degree bound on induced subgraphs (each retains outdegree at most $d$). Select $b+1$ independent positions and mark them. Mark one fresh top position avoided by those paths. All the chosen paths survive and are distinct, contradicting the bound on a legal positive input.

**Second language.** Use tables $A,B,C$ and $t=2^{\lfloor n/2\rfloor}$. Negatives have $A$ empty and $|B|=|C|$. Positives have $|A|=t$ and $|B|-|C|=1$. Counting $A$ gives EP, and the difference gives SPP.

Fix a clocked candidate MNP verifier at a fresh length with $d<t$ and $2d<N$, where $d$ bounds time per path. If any legal negative has an accepting path, take it. Otherwise when $A$ is empty the verifier must have zero accepting paths for **any** $B,C$. Indeed the replies to the at most $d$ queries of an accepting path could be extended to equal cardinalities, for instance $d$ in both tables.

Now hold $B,C$ fixed with difference one. The parity of the accepting count is a multilinear polynomial over $\mathbb F_2$ of degree at most $d$ in the bits of $A$, with constant term zero. For each guessed word expand its decision tree as a sum of products of queried literals and reduce repeated variables. Restrict to $2t-1$ positions and sum the polynomial over all $t$-subsets of them. A monomial using $1\le j\le d$ positions occurs

$$
 \binom{2t-1-j}{t-j}
$$

times, an even number. Indeed adding $t-j$ to $t-1$ entails a binary carry since $t$ is a power of two. The total number $\binom{2t-1}t$ of subsets is odd by the same parity criterion. Thus at least one positive setting has even count, impossible for MNP.

Interleave the requirements for all polynomial clocks and declared ambiguity bounds. At each stage choose the fresh table length beyond all earlier frozen addresses. Treat all other unset bits within the current clock as absent and freeze them through that clock and the current address length. The finite searches defining the stages terminate by the arguments above. Make the frozen length increase strictly. This defines a recursive oracle and preserves every diagonalization. No separation without an oracle is asserted.
