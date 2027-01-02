# Coherent comparison queries with exact postselection probabilities

Let $A$ be the tagged joint oracle for graph isomorphism, ordinary three-tensor isomorphism and special-linear three-tensor isomorphism over varying explicitly presented finite fields. Allow the actual number of maps and its sorted factorization as part of the answer. Use dense arrays, binary characteristic, an explicit irreducible polynomial, fixed padding and a fixed answer on malformed inputs. Put $X_x$ for the actual set of maps for query $x$.

We use uniform polynomial-size circuits with Hadamards and reversible Boolean gates, basis ancillas and terminal measurements. Oracle gates act by reversible exclusive-or, including on entangled inputs. The gate convention matters for exact conclusions. The [Complexity Zoo entries for PostBQP](https://complexityzoo.net/Complexity_Zoo%3AP#postbqp) and [coNQP](https://www.complexityzoo.net/Complexity_Zoo%3AC#conqp) give the standard terminology. For restricted probabilities we use [Morimae and Nishimura, Definitions 5–16 and Theorems 3–7](https://arxiv.org/pdf/1502.00067).

Here are three conclusions.

* Coherent queries to $A$ preserve the restricted and unrestricted quantum classes in §1, even with polynomially many calls. Each decision and its complement have zero conditional error at an exact, length-dependent inverse power of two.
* Even coherent **swaps with the uniform state on all actual maps** and reflections about that state can be used in an ordinary bounded-error circuit while staying in $\mathsf{postBQP}_{\exp}$. This holds for arbitrary field sizes. Section 2 gives sharp arithmetic conditions for the gates themselves to have exact clean implementations.
* For $\mathcal C=\mathsf{postBQP}_{\exp}$ or $\mathsf{postBQP}_{\mathrm{size}}$ we have $\mathsf{BQP}^{\mathcal C}=\mathcal C$ with arbitrary coherent access to a total language in the indicated class. The proof in §3 preserves the required success probability exactly despite bounded error in the conditional answers.

## 1. The class map

The input from [Orders, §2](../TripleCounts/Orders.md) is the uniform unit selector
$$
 [y=A(x)]\ \in\ \mathsf{GapP}.
$$
Indeed the signed report sum selects the correct count, sorted factors have a unique checked encoding, and summing over counts supplies the decision bits. For tensors this uses the signed stabilizer-order and positive prime-record proofs specified there. No unambiguous full-order certificate is needed.

Recall the clean query construction of [Exact quantum queries, §1](../IsomorphismWorlds/Quantum.md). We give a matrix version for later use. Suppose $U_x$ is real orthogonal on $m$ bits and its entries times $2^d$ are uniform gaps, with polynomial parameters fixed by length. Represent the gaps by signed sums on $l$ bits, padding uniquely. From column $w$ prepare uniform superpositions of row $v$ and summation word, compute a nonzero-term flag, apply the sign by a phase and uncompute temporary work. Project the flag onto validity and the word and old column onto uniform states. The matrix entry of the successful operation is the signed sum times $2^{-l-m}$. Thus the operation is exactly $2^{d-l-m}U_x$, with clean work and the same scalar on every input. Pad $l$ as needed. All projections can be deferred to the end on fresh registers.

Apply this to the permutation matrix of the answer query. The scalar survives multiplication through every subsequent operation. The probability of joint success is therefore multiplied by a known length-dependent power of $1/2$, with all conditional statistics unchanged. With $\mathcal D^A=\mathcal D$ denoting lowness, this proves lowness for

$$
\mathsf{NQP},\quad\mathsf{coNQP},\quad\mathsf{PostBQP},\quad
\mathsf{postBQP}_{\exp},\quad\mathsf{postBQP}_{\mathrm{size}} .
$$

For NQP, positivity of acceptance is preserved by requiring all successful projections, and for coNQP use complements. See [Fenner, Green, Homer and Pruim, Theorem 3.3 and following](https://aleph0.clarku.edu/~fgreen/papers/nqp.pdf) for the counting characterization and [Aaronson](https://arxiv.org/abs/quant-ph/0412187) for $\mathsf{PostBQP}=\mathsf{PP}$. The subscript $\exp$ specifies success exactly $2^{-q(n)}$ for a known polynomial exponent. The subscript $\mathrm{size}$ allows any positive probability depending only on length. If a constructed exponent is merely polynomial-time computable and polynomially bounded, thinning with extra fair bits raises it to a fixed polynomial.

The same lowness holds for
$$
 \mathsf{postBQP}_{\mathrm{FP}},\quad
 \mathsf{postBQP}_{\mathrm{FQP}},\quad
 \mathsf{postBQP}_{\mathrm{aFP}},\quad
 \mathsf{postBQP}_{\mathrm{asize}}.
$$
One must account for oracle access in the probability specifications too.

* For the first two, normalize before removing the oracle. If success is $f(x)/2^k$ with positive $f$ exactly computable using the oracle, take $t=\lceil\log_2 f\rceil$. With probability one half run the original test, otherwise succeed with probability $(2^t-f)/2^k$ and give a fair answer. Thin successes by $2^{-t}$. The new success probability is $2^{-k-1}$ and at least half the conditional weight is original, so ordinary conditional amplification suffices. This is the normalization of [Morimae and Nishimura, §V](https://arxiv.org/pdf/1502.00067), also valid with the oracle.
* For the approximate versions the success probability must be relatively accurate to arbitrary inverse-exponential precision against a positive scale divided by $2^k$. For the length-dependent gap scale in $\mathrm{asize}$, erase any oracle in the scale by guessing its complete response transcript and multiplying the unit selectors. Then absorb the clean-query factor into the denominator.
* For $\mathrm{aFP}$ with scale $f(x)$ computable in $\mathsf{FP}^A$, before erasure thin by $2^{-b}\lfloor 2^b/f(x)\rfloor$. If $f(x)\le 2^m$ and $b\ge m+r+4$, this factor times $f(x)$ differs from one by at most $2^{-r-4}$. Starting with relative error at most $2^{-r-4}$ gives relative error below $2^{-r}$ against the new length-only scale $2^{-k}$, also under the convention that the relative error is measured against actual success. Conditional outputs are unchanged. Erase $A$ as above. Any constant adjustments of the conditional error can be made before this thinning.

These results concern fixed oracle gates in uniform circuits whose descriptions are generated without oracle advice. The approximate classes equal $\mathsf{AWPP}$ and $\mathsf{APP}$ respectively by [Morimae and Nishimura, Theorems 3–4](https://arxiv.org/pdf/1502.00067). In particular
$$
 \mathsf{BQP}^{A}\subseteq\mathsf{postBQP}_{\exp}
 \subseteq\mathsf{AWPP}.
$$
We do not conclude $\mathsf{BQP}^A=\mathsf{BQP}$.

## 2. Coherent operations on genuine maps

Encode maps by $m$ bits with unique padding. Give the output space extra tagged basis states including a blank $b$, a negative answer, an unused spare and polynomially many auxiliary indices. Define
$$
 u_x=|X_x|^{-1/2}\sum_{g\in X_x}|g\rangle
$$
when nonempty and use the negative answer state otherwise. We consider the reflection $I-2u_xu_x^t$ and the involution interchanging $b,u_x$ and fixing their orthogonal complement. Both leave the query $x$ unchanged.

**Theorem.** Either controlled gate admits, at arbitrary inverse-exponential operator accuracy, a clean successful operation with exactly length-dependent dyadic success. For exact implementation with a common scalar of squared modulus $2^{-k(n)}$, the reflection is possible exactly when every positive $h=|X_x|$ is a power of two, and the interchange exactly when every such $h$ is a power of four.

*Proof.* Fix an accuracy parameter $s$. For $h>0$ put
$$
 a=\lfloor 2^t/\sqrt h\rfloor,\qquad R=4^t-ha^2
$$
with $t=m+2s+12$. These are polynomial-bit integer operations by testing $ha^2\le4^t$. Write $R=\sum_j c_j^2$ canonically using its binary expansion. Each even bit position $2i$ contributes the square of $2^i$ and each odd position $2i+1$ contributes two copies, with zeros for unset bits. Form the unit vector
$$
 v_x=2^{-t}\left(a\sum_{g\in X_x}|g\rangle+\sum_j c_j|\mathrm{aux},j\rangle\right).
$$
For $h=0$ use $v_x=u_x$. On positives
$$
 \|v_x-u_x\|^2=2(1-a\sqrt h/2^t)\le 2\sqrt h/2^t .
$$
All entries of $2^t v_x$ are gaps. Check map validity directly, and sum the specified integer weights against the true count selector. Products and differences of polynomially many uniform gaps used here are gaps by multiplying signs and guessing indices.

Use the matrices
$$
 I-2v_xv_x^t,\qquad I-(b-v_x)(b-v_x)^t .
$$
They are exact orthogonal transformations with entries scaled to gaps by $4^t$. Each differs from its desired counterpart by at most $4\|v_x-u_x\|<2^{-s}$ in operator norm by expanding the difference of outer products. Section 1 realizes them coherently. On a prepared positive state, conditioning further on the genuine-map tag gives exactly the uniform state. That additional conditioning is unnecessary for the operator approximation and need not have length-only probability.

For exactness, if $h$ is a power of two the reflection entries have dyadic denominator bounded by $2^m$. If $h$ is a power of four the same holds for the interchange. Again use the selector and §1. Conversely a circuit with $H$ Hadamards has matrix entries in $2^{-H/2}\mathbb Z$ on any specified clean success block. The spare state forces the common scalar itself to be in this set. Its squared modulus is $2^{-k}$, so after division all implemented entries are dyadic rationals. The reflection has off-diagonal entry $-2/h$ on distinct maps when $h>1$, and the interchange has an entry $1/\sqrt h$. The asserted necessary conditions follow. $\square$

Polynomially many calls in a bounded-error circuit cost at most the sum of the operator errors by telescoping. First amplify the ideal bounded-error computation, then take $s$ sufficiently large. Since the implemented operations are exactly scalar multiples of orthogonal ones, their success probabilities multiply independently of the intervening states. Thus even this extension of $\mathsf{BQP}^A$ lies in $\mathsf{postBQP}_{\exp}$. The argument also covers any explicitly verifiable witness family with a unit-gap selector for the total count, including the projective comparisons of [Orders, §5](../TripleCounts/Orders.md). It does not imply an efficient unconditional sampler.

## 3. Coherent use of bounded-error conditional answers

Let $\mathcal C$ denote either $\mathsf{postBQP}_{\exp}$ or $\mathsf{postBQP}_{\mathrm{size}}$. We prove
$$
 \mathsf{BQP}^{\mathcal C}=\mathcal C .
$$
The superscript ranges over a fixed total oracle in the class for each outer computation. More generally the oracle can be a polynomial-length string function computed correctly with conditional probability at least $2/3$ in the same success regime.

Amplify the conditional answer to error $\epsilon$ by independent repetitions requiring all successes, with majority on strings. The resulting success probability $c$ depends only on query length. Keep the query $x$ unchanged by using a copy in the computation. Let $p_y$ be the conditional probability of string $y$ on this query and let $X_y$ denote exclusive-or by $y$ on the answer register. A clean block of the approximate operation is
$$
 c M,\qquad M=\sum_y p_y X_y .
$$
Indeed run the algorithm, project onto success, apply the answer permutation controlled by the output, reverse the algorithm and project its work back onto zero. Copy the first success bit out before reversal to defer its projection. The squared norm of this block generally depends on the query and answer state.

The required correction follows from the operator identity
$$
 I-M^\dagger M=
 \sum_{y<z}p_y p_z (X_y-X_z)^\dagger(X_y-X_z),
$$
obtained by expanding both sides and using $\sum_y p_y=1$. Use a fair coherent branch choice with the branch tag retained.

1. In the first branch use the clean block above with an additional amplitude factor $1/2$ by projecting two fair bits onto zero.
2. In the second branch run two independent copies, retain both work registers and require both successes with outputs $y<z$. Apply $(X_y-X_z)/2$ by choosing coherently with a Hadamard and projecting the choice onto the minus state. The choice controls only classical reversible operations.

The two branches are orthogonal. In the second, different pairs of outputs are orthogonal as well. One implementation runs both branch circuits with separate registers, routing the query and answer by controlled swaps, using fixed dummy inputs for the inactive circuit and ignoring its flags. Route the answer back and test only the active flags. In the first branch all inactive registers are in a fixed state independent of the data. This avoids requiring controlled Hadamards.

By the identity the combined success operator $V$ satisfies
$$
 V^\dagger V=(c^2/8)I .
$$
This holds on the whole query space since distinct queries are retained in orthogonal registers. Consequently the normalized operation is an isometry even on entangled inputs. Its first branch is $M$ with fixed ancillary state. For true output $y_*$ we have $\|M-X_{y_*}\|\le2\epsilon$. The squared norm of the other branch on any unit vector is at most $\|I-M^\dagger M\|\le4\epsilon$, since $\|M\|\le1$. Thus the normalized operation differs from the ideal oracle with that fixed ancillary state by at most $3\sqrt\epsilon$ for $0<\epsilon\le1$.

Use fresh registers per query and require all successes at the end. The success probability is exactly the product of the length-dependent factors $c^2/8$, an inverse power of two with known exponent in the $\exp$ case. Since the outer circuit has fixed query widths and polynomial size, summing the norm errors gives bounded error after amplifying the ideal outer circuit and choosing sufficiently small $\epsilon$. The opposite inclusion uses one query. This proves the equality. In particular these conditional answer oracles can be mixed with $A$ and the state operations of §2 at the same cost.

The outer computation here is ordinary bounded-error quantum computation. An additional outer postselection could change its own exact success probability when an approximate oracle is substituted. We give an upper bound for that setting next.

## 4. Closure with approximate normalization

For total classical oracles,
$$
 \mathsf{AWPP}^{\mathsf{AWPP}}=\mathsf{AWPP},\qquad
 \mathsf{APP}^{\mathsf{APP}}=\mathsf{APP}.
$$
We give a direct proof using the counting definitions in [Fenner](https://eccc.weizmann.ac.il/report/2002/036/download/) and [Morimae and Nishimura, §§II–III](https://arxiv.org/pdf/1502.00067). Use a gap numerator $G(x)$ with $0\le G(x)\le D(n)$ and ratio approximating the correct bit to error $2^{-r(n)}$ for each requested polynomial $r$. In AWPP the denominator is a power of two with polynomial exponent, and in APP it is a positive length-dependent gap. An FP positive scale in AWPP can also be changed to a power of two by a sufficiently accurate rounded-down dyadic reciprocal, using extra initial precision. All the gap operations in these conventions allow a common oracle.

Fix outer precision $r+5$. For a gap computation with the inner oracle, guess one signed word and all successive replies. At each queried string $z$ use the inner gap numerator for a proposed one and its difference from the denominator, in the order denominator minus numerator, for zero. After division by the inner denominators these are probabilities with wrong-answer mass at most $\eta$. Take one common denominator for all possible query lengths up to the polynomial time bound by multiplying their denominators, multiplying each numerator by all the unused factors. Pad to the same number of calls by inserting this common denominator at unused calls. In this way a gap $\widetilde G$ divided by a length-only factor $B$ represents the signed sum averaged over the proposed replies. Use the same time bound and $B$ for the APP denominator computation on $1^n$. For AWPP use the exact denominator multiplied by $B$.

If at most $2^m$ signed words with weights in $\{-1,0,1\}$ and at most $k$ queries per word occur, the absolute error in each simulated gap after removing $B$ is at most $2^{m+1}k\eta$. Indeed for each word the first wrong reply occurs with probability at most $k\eta$. The required $\eta$ may be exponentially small in the outer input length even for short queries. To implement this uniformly for query length $l$, amplify the constant-error inner ratio by taking the majority of polynomially many independent formal trials, using the product of their denominators. This costs polynomial gap descriptions since the number of trials depends on the outer input length. Use the same number of trials at every length.

Choose the error bound at most $\delta=2^{-r-6}$ for each simulated gap. With $\widetilde D$ the scaled denominator we have $\widetilde D/B\ge1-\delta$. Since $0\le G\le D$, the simulated ratio differs from the original by at most $2\delta/(1-\delta)<3\delta$. To restore the exact interval $[0,1]$, replace a simulated ratio $u$ by
$$
 (1-8\delta)u+4\delta .
$$
This maps $[-3\delta,1+3\delta]$ into $[0,1]$ and retains error below $2^{-r}$ from the true bit. Clear the dyadic coefficients. The denominator remains a power of two for AWPP and a positive length-dependent gap for APP. This proves both closures, with the reverse directions immediate.

Consequently
$$
 (\mathsf{postBQP}_{\exp})^{\mathsf{postBQP}_{\exp}}\subseteq\mathsf{AWPP},
 \qquad
 (\mathsf{postBQP}_{\mathrm{size}})^{\mathsf{postBQP}_{\mathrm{size}}}\subseteq\mathsf{APP}.
$$
Indeed the usual quantum path expansion with Hadamards gives both success and joint yes-success probabilities as oracle gaps divided by one common power of two, by pairing paths ending in the same basis state. A classical reversible oracle contributes its checked answers to the paths. With success depending only on length, the numerator for success may be evaluated on $0^n$. For $\exp$ it is a known power of two after clearing denominators. Conditional amplification gives the required accuracy in either ratio, so the counting inclusions hold also relative to the inner oracle. Apply the two closures. No equality with an exact postselection class is inferred from these approximate bounds.
