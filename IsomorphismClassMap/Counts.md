# Counting with a common modulus and a prescribed total

Let $G,T,S$ denote graph, dense three-tensor and special-linear dense three-tensor comparison. In $S$ each of the three maps has determinant one. Allow explicit finite fields with binary characteristic. Let $A$ return the actual number of maps of any such comparison, including its sorted factorization for a positive count, using unique padding. Invalid queries return zero. Decisions are tests for a positive answer, and self-comparison returns the order of the stabilizer. Oracle access to this function can equivalently use its bit language.

## 1. Inputs and scope

For each query $x$ use the following statement, with a signed count meaning a difference of two #P counts.

$$
 [A(x)=d]\ \text{is a uniform signed count in }(x,d).
 \tag{1}
$$

For graphs one can see this directly. For a positive report give a subgroup $K$ of the source automorphisms by its canonical permutation table, check its order and give the least element of a transporter coset modulo $K$. In detail the table uses the successive point stabilizers on a fixed ordered base and the lexicographically first representative per image at each step. Check the generated group by recomputing the table. Each minimum in a coset is found greedily by successive orbits and point stabilizers, using polynomial-time permutation group algorithms as in [the graph proof](../TensorUniqueMaxima/Games.md). Include a single dummy record at zero. The true order on success has precisely one table and one coset. All lower positive orders divide the true one. Put $c(d)$ for this record count and $c_j$ for its sum at binary length $j$, with zero assigned length zero. Then

$$
 c(d)\prod_{j>\operatorname{length}(d)}(1-c_j)
$$

is the selector. Indeed only the true record occurs in its length row and that factor cancels every lower row. Check factorizations by sorted primes, product and primality, hence with no extra multiplicity. This also proves the decision result of [Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002) in this model.

For tensors we **invoke** [Orders, §2](../TripleCounts/Orders.md). It supplies (1) and the stronger report conditions used below, relying on [signed source rows, §7](../FiniteFieldTensorEPAudit/counting.md) and [positive prime records, §2](../FiniteFieldTensorEPAudit/matrix.md). The first requires divisibility into the actual source order even for lower reports. The second supplies one top weight $(h/\ell^{v_\ell(h)})^2$ per relevant prime on positive instances of order $h$. Their gcd is one, permitting a signed combination. These are substantive earlier mathematical inputs. The tensor applications here depend on them. The selector alone suffices through §2 and for the unrestricted adaptive part of §3.

## 2. How much oracle access can be removed?

A gap is a signed sum of polynomial-time tests on polynomial-bit words with contributions in $\{-1,0,1\}$. Sums over further guessed words, multiplication by explicit polynomial-bit integers and products of polynomially many uniform gaps are gaps. Use independent words and multiply signs for products. All clocks below bound every history.

**Adaptive theorem.** Under (1),

$$
 \mathrm{GapP}^{A}=\mathrm{GapP}.
$$

For an oracle gap machine guess the outer word and the sequence of proposed answers. Reconstruct each query in turn and multiply the signed contribution by the selectors (1) for the answers on that history. Use unique padding. Summing leaves exactly the correct history for each outer word. This proof covers external nondeterministic branches, different questions on those branches and polynomial adaptive depth. In particular every deterministic polynomial-time output with access to $A$ has an indicator for each of its values in GapP.

Here are consequences in [the Zoo counting terminology](https://complexityzoo.net/Complexity_Zoo%3AS). Lowness for a class means that adjoining the oracle preserves that class.

* Both polarities of every decision in $\mathrm P^A$ belong to $\mathrm{SPP}$, using a gap of zero or one. In particular they belong to $\mathrm{LWPP},\mathrm{WPP},\mathrm{AWPP},\mathrm{APP}$ and $\mathrm{A}_0\mathrm{PP}$. A constant normalization one suffices for exact gaps. To keep strict approximate ratios inside the open unit interval use $(2^{s+2}\chi+1)/(2^{s+2}+2)$ or the dyadic $(1-2^{-s-1})\chi+2^{-s-2}$ at precision $2^{-s}$. See [Fenner](https://eccc.weizmann.ac.il/report/2002/036/download/) for the approximate classes.
* The oracle is low for $\mathrm{SPP}$, $\mathrm{C}_{=}\mathrm P$, its complement and $\mathrm{PP}$ by testing the same gap for the appropriate values or sign. Both output polarities are in each class. An equality test for a bit uses the gap $1-\chi$, and a sign test uses $2\chi-1$. Gap tests with fixed length-only scales work unchanged as well. For coherent queries see [Quantum](Quantum.md).
* For an **externally supplied** binary modulus $m\ge2$, every oracle gap $u-v$ after elimination has an unsigned representative $u+(m-1)v$ modulo $m$. Thus for every fixed $k\ge2$ the oracle is low for $\mathrm{Mod}_k\mathrm P$ and its complement. Both output polarities are in all those classes, including parity. The same representation works for any ordinary polynomial-time prescribed modulus of polynomial bit length, including the unary convention of [ModP](https://complexityzoo.net/Complexity_Zoo%3AM). We do not use closure under complement of a composite-modulus class, or allow an oracle-dependent choice of modulus in this last assertion.
* One ordinary #P value suffices to recover an entire polynomial-bit deterministic output, hence also to decide the language in $\mathrm P^{\#\mathrm P[1]}$. Take the gap for its unsigned integer value by summing the indicators with their binary weights. Reduce modulo a power of two strictly exceeding the largest output. This also works for the value of a whole $\#\mathrm P^A$ function. It gives a metric reduction with postprocessing, with no claim of equality of the unsigned function classes.

The [quantum proof](Quantum.md) also supplies the corresponding approximate counting closures. Sign cancellation in this section carries no bound on the number of terms of either sign.

## 3. One test for two kinds of information

A fair-bit test outputs a label or discards. Its surviving total is the number of words not discarded. Padding a witness domain uses unique zeros. We couple a decision obtainable with accurate conditional probability to an entire family of adaptive counting questions.

**Theorem.** Let $Y(x)$ be a polynomial-length answer obtainable in a fixed number of adaptive batches of polynomially many calls to $A$. Let $g(x,z)$ be any uniform $\mathrm{GapP}^{A}$ statistic, with $z$ ranging over all strings of some polynomial length $l$. It may use polynomially many adaptive rounds. Given a binary modulus $m\ge2$ and a positive unary precision $r$, there is one polynomial-time test with two output registers such that

1. its surviving total is $2^p-1$ with $p$ prime, from a printable polynomial-size list of candidates all coprime to $m$ and pairwise coprime,
2. on survival its first register is $Y(x)$ with probability at least $1-2^{-r}$,
3. for **each** $z$ the number of surviving words with second register $z$ is exactly $C+g(x,z)$ for one explicit multiple $C$ of $m$. The second register also has one extra symbol $\ast$.

One may in addition have the value of $p$ determine **any prescribed polynomial-range statistic** of the true bounded-round transcript. In the absence of that whole bounded-round task, including $Y$, the surviving total can be prescribed in advance as a single sufficiently large prime-exponent Mersenne number coprime to $m$.

**Proof.** Apply §2. Add a balancing gap

$$
 g(x,\ast)=-\sum_{z\in\{0,1\}^l}g(x,z).
$$

This is a gap by guessing $z$. Fix a common word length $b$ for the two unsigned parts $u,v$ of all these gaps. Take $C=m2^b$. Each of the counts $C+g=u+(C-v)$ is realizable by disjoint tags, rejecting precisely the successful $v$-words inside a domain of size $C$. Guess the label once, including a unique encoding of $\ast$. These words have total $H=(2^l+1)C$. Put any fixed first output on them.

For the second part use [the transcript multiplicity theorem, Theorem 2](../IsomorphismAndExactPostselection/Positive.md) on a program which always accepts. Its rank $i$ is the lexicographic vector of sums of report lengths by batch, encoded in polynomial range. A proper positive divisor loses a bit of length and zero lies below every positive report, so the first deviant batch always lowers the score. The constant number of batches makes the product of the radices polynomial. Let $a$ be the prescribed statistic. Assign distinct primes $p_{i,a}$ in increasing blocks, first by rank and then by $a$, and write $T=2^{p_{i,a}}-1$. If $Y$ has $h$ bits, use the positive integer multiplicities

$$
 B=\left\lfloor T/2^{h+r+2}\right\rfloor,\qquad
 t(y)=B+\big(T-H-2^h B\big)[y=Y].
$$

Here all values are evaluated on the proposed transcript. Pick the initial prime so large that $H\le T/2^{r+2}$ and $B\ge1$. The multiplicities have bit lengths between $p_{i,a}-h-r-2$ and $p_{i,a}$ once the initial prime is sufficiently large. Choose the first length and gaps between consecutive blocks to meet the cited polynomial bounds, allowing the extra $h+r+3$ bits. The theorem supplies exactly these multiplicities at the truthful transcript. Give every word of this second part the extra symbol $\ast$. The combined total is $T$, and at most $H+2^h B\le 2^{-r} T$ words can have the wrong first register. The ordinary second-register counts are unchanged.

Distinct prime exponents give pairwise coprime totals by the gcd formula for $2^a-1$ and $2^b-1$. Hence at most $\lfloor\log_2 m\rfloor$ candidates in a list of distinct primes can fail the coprimality test. The [prime spacing argument](../IsomorphismAndRestrictedCounts/Targets.md) supplies polynomially many separated candidates of polynomial magnitude with that many spares. Test by gcd and discard the failures. This is a uniform construction and needs no factorization of $m$. In the last, unrestricted-only variant simply add $T-H$ words with label $\ast$ and the trivial first output. This proves the theorem.

**Examples.** Use $z$ to index exponentially many queries about different branches of a decision tree. Each $g(x,z)$ can count outer nondeterministic paths that make adaptive queries about factored stabilizer orders. A modulus larger than all these nonnegative counts recovers each count exactly by reduction. For a single bit take modulus two. Its designated label then has odd count exactly on yes-instances. If the bit also comes from the fixed batches, it may simultaneously be read as a high-probability conditional answer, as a parity, and from the list position of the prime exponent. The modulus may be the product of a polynomial list of desired moduli.

The extra symbol absorbs the balancing term and the large batch contribution. Coprimality makes the conditional weights interpretable modulo $m$ with a unit denominator. Recovering an exact count of words is a counting query. Conditional sampling alone does not perform that recovery.

## 4. Positive support and alternation

There are three different levels of information about accepting words.

1. **Empty negatives.** By [prescribed counts](../IsomorphismAndRestrictedCounts/Targets.md) and [Orders](../TripleCounts/Orders.md), every comparison and every polynomial-time monotone predicate of a list of comparisons is in $\mathrm{EP}\cap\mathrm{MNP}$. EP uses zero on negatives and powers of two on positives. MNP here means Mersenne acceptance, distinct from the Zoo's monotone class mNP. The machines can differ. One can require a prime exponent in the Mersenne case, or use factorial counts, and more generally any target set admitting polynomially long lists with any required polynomial spacing in bit length. This extends to predicates on actual factored counts increasing from zero and then under divisibility. Existence of one comparison, lower thresholds on its number of maps and connectivity through positive comparisons are examples. These bounds apply also with the [symmetric witness requirement](Witnesses.md) for the individual problems.
2. **Either decision with discard.** For an arbitrary Boolean function in a fixed number of adaptive batches, the earlier [exact probability laws](../IsomorphismAndExactPostselection/Observations.md) give probabilities $1/4,3/4$ on no and yes with a power-of-two total, and $1/3,2/3$ with a total of the form $3(2^j-1)$. This gives PostBPP, also called $\mathrm{BPP}_{\rm path}$, for either polarity, with amplification by requiring all repetitions to survive. The [earlier intersection](../IsomorphismAndExactPostselection/Classes.md) $\mathcal D\cap\mathcal O=\mathcal D\cap\mathrm{SPP}$ uses locally defined classes. Section 3 gives an additional simultaneous residue guarantee. Neither this nor the unit gap makes the negative language an EP language.
3. **Unique best word.** For graphs §1 already supplies one. For tensors the stronger [full-order argument](../TensorUniqueMaxima/FullOrder.md) is a separate dependency. Under it, each observation has a total polynomially bounded score with a unique best word reporting the full value. Sum scores within a batch and use mixed radices for a fixed number of batches. The highest score again has one word by the first-deviation argument. As in [Consequences](../TensorUniqueMaxima/Consequences.md), scan exact scores downwards to the first affirmative answer using a unique-solution promise question. Every question reached has at most one solution. To read the value, separate questions at each score by the desired output bit. The unique optimum can also be tested by a game in which each move must strictly improve the previous score or lose. The only winning improvement is the unique optimum, available from every lower score. Restrict the first move to the desired output. This gives globally unambiguous alternating polynomial time, UAP. For arbitrary polynomial adaptive depth invoke [the serialization theorem](https://cse.buffalo.edu/~regan/papers/pdf/CGRS04.pdf) $\mathrm{UAP}^{\mathrm{UAP}}=\mathrm{UAP}$ on the bit language of the oracle. Thus even $\mathrm P^A$ lies in UAP and its members are low for UAP under this stronger input. A smart sequence of promise questions also composes adaptively by running the searches one after another on the actual history.

The unique optimum may sit above many other witnesses. It gives neither a total UP oracle for the individual score questions nor an unrestricted UP upper bound for the original problems. See [the joint implications](../IsomorphismWorlds/Implications.md) and [graph criteria](../UniqueComparison/Graphs.md) for the difference.
