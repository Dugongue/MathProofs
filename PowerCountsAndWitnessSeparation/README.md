# Power counts and witness separation

**Status.** Research proofs for independent review. The main unrelativized claims are closure of EP under positive truth-table reductions and a ListP bound for tensor comparison over finite fields. We also separate two chains of verifier conditions relative to a single oracle. P versus NP remains open. No assertion of historical priority is made.

## Why a maximum helps

In EP a negative instance has no accepting witness and a positive instance has a number of witnesses equal to a power of two. [Borchert, Hemaspaandra and Rothe, Section 4](https://arxiv.org/pdf/cs/9907041#page=11) ask about union and disjunctive reductions. The answer given here is affirmative, even for a polynomial-time monotone function of polynomially many nonadaptive answers.

Here is the short route to the result. Guess an answer set accepted by the monotone function. Guess one witness for every claimed yes answer. If the true answer is no, no subset of the true yes answers will pass. If it is yes, the largest passing set is uniquely the entire true set. Its witness count is a product of powers of two. [Theorem 2 of the counting note](counting.md#3-only-the-first-successful-test-needs-to-respect-the-count-promise) turns the power of two at this single highest score into an ordinary EP verifier. All lower scores may have arbitrary counts. Its proof absorbs signed terms by counting strings that fail a specified deterministic test within a known interval.

There is also a [direct proof](counting.md#2-a-formula-for-an-arbitrary-monotone-decision) and an [extension to adaptive positive queries](structure.md#7-adaptive-queries-and-the-role-of-prefix-information). The latter works in EP for any fixed number of rounds. For two classes with signed representations it works for arbitrary polynomially many rounds.

## From tensor stabilizers to positive counts

Keep the subgroup and its two decorations until the last step. For a nonempty comparison coset, let $H$ be the source stabilizer and $P$ a Sylow subgroup. Summing over the conjugates of $P$ gives the exact positive count
$$
 [H:N_H(P)]\,[H:P]\,[N_H(P):P]=[H:P]^2.
$$
The first index counts codes, the second counts comparison orbits, and the third counts normalizer orbits. The unknown number of Sylow subgroups cancels by multiplication of indices. A score selects all the correct prime powers simultaneously. Integer tags normalize the top count without computing the stabilizer order.

[The tensor note](structure.md) uses the subgroup codes and uniquely verifiable section tests of [*Exact signed counting for tensor isomorphism over finite fields*](https://hexagonmath.org/pdf/2612.09926v1). In that explicit finite-field model the new witness count is zero on negative inputs and
$$
 Q(x)b^{(m+1)\Omega(|H|)}
$$
on positive inputs. Here $Q$ is computable in deterministic polynomial time, $b\ge2$ is any supplied binary base, $m$ is a fixed witness length for the input size and $\Omega$ counts prime factors with multiplicity. The scale and exponent are independent of $b$. This gives
$$
 \mathrm{TI}_{\rm fin},\ \mathrm{TI}_{\rm SL,fin}\in\mathcal G_2\subseteq\mathsf{ListP}
$$
even with simultaneous determinant equations. In $\mathcal G_2$ the allowed positive values are one known scale times powers of two. In ListP any polynomial-time computable polynomial-size list of positive integers suffices. The scale can have odd factors. The [scale-removal lemma](structure.md#4-removing-the-scale-when-the-exponent-is-accessible) gives EP on the promise of polynomially many Sylow subgroups per prime, including nilpotent stabilizers. Unrestricted EP membership does not follow.

The scale distinction persists under combinations. A monotone polynomial-time function of nonadaptive tensor comparisons stays in $\mathcal G_2$ even when each comparison has its own scale. In contrast, for general lists of size at most $r(n)$ and $k(n)$ conjuncts, the product bound $r(n)^{k(n)}$ being polynomial is the exact threshold for a uniform guarantee that relativizes. [Theorem 4](counting.md#6-conjunction-has-an-oracle-threshold-for-listp) supplies an oracle obstruction above the threshold. General ListP is closed under polynomial disjunctions.

## The two strict chains relative to one oracle

Use the [earlier verifier definitions and inclusions](../UniqueScoresAndIsomorphism/README.md). Each inclusion below holds without an oracle, with strictness claimed only relative to the constructed $O$.
$$
\begin{aligned}
 \mathsf P^O&\subsetneq\mathsf{UP}^O\subsetneq\mathsf{FewP}^O
 \subsetneq\mathcal A_0^O\subsetneq\mathcal A^O\subsetneq\mathcal M^O\\
 &\subsetneq\mathcal B^O\subsetneq\mathcal E^O\subsetneq\mathcal D^O
 \subsetneq(\mathsf{NP}^O\cap\mathsf{SPP}^O)\subsetneq\mathsf{NP}^O,\\
 \mathcal M^O&\subsetneq\mathsf{EP}^O\subsetneq\mathcal G_2^O
 \subsetneq\mathsf{ListP}^O\subsetneq\mathsf{NP}^O .
\end{aligned}
$$

| Condition | Evidence for the strict steps |
|---|---|
| $\mathcal A$ requires empty or binary affine witness sets. $\mathcal A_0$ also tests the direction space with zero space on negatives. | [The affine note](algebra.md) separates them even allowing randomized adaptive calls to the smaller class. It also gives a strict hierarchy by the number of affine languages in a union. |
| $\mathcal M$ requires a unique highest-scoring witness in a polynomial range. $\mathcal B$ allows a #P prediction of the next bit whenever just one child has a completion. $\mathcal E$ allows a signed prediction, equivalently an SPP test for extendible prefixes. | [The prefix note](circuits.md) separates both steps against deterministic adaptive access. In the first step even an oracle for polynomial lists with one unspecified singleton row is insufficient. |
| $\mathcal D$ requires two counts both zero on negatives and with difference one on positives. $\mathcal I_j$ uses $j$ counts all zero on negatives, at least one equal to one on positives. | [The counting note](counting.md#4-two-rows-against-adaptive-listed-counts) puts a two-row example outside randomized adaptive access to both ListP and $\mathcal E$ together. A second example separates $\mathsf{NP}\cap\mathsf{SPP}$ from simultaneous access to $\mathcal D$ and ListP. |
| $\mathcal G_2$ allows a known scale on power-of-two counts. | [Proposition 6](structure.md#6-how-much-does-the-scale-change) uses a modular sum for the first strict step after EP and the conjunction obstruction for the other two. |

For the combined oracle, assign distinct address tags to the constructions here and in the [earlier notes](../UniqueScoresAndIsomorphism/README.md). Interleave the countably many machine requirements. At each stage take a fresh block beyond all frozen lengths. Hold all unrelated bits fixed, with fresh bits provisionally zero, and freeze through every address reachable within the relevant clocks before continuing. The legal blocks always include the empty setting. This preserves each diagonal failure and every upper-class promise. The step from $\mathcal E$ to $\mathcal D$ uses $\mathcal I_2\subseteq\mathcal D$ via $x+y-xy$. The step from $\mathcal M$ to EP uses $\mathcal M\subseteq\mathsf{SPP}\subseteq\oplus\mathsf P$ and the [earlier parity separation](../UniqueScoresAndIsomorphism/algebra.md#two-polynomial-tests-for-counting-oracles).

Two proposed intermediates are even incomparable relative to this oracle. Let $\mathcal I_{\rm poly}$ allow polynomially many rows. The prefix note puts some $\mathcal B$ language outside deterministic adaptive access to $\mathcal I_{\rm poly}$. Conversely $\mathcal I_2$ already has a language outside randomized adaptive access to $\mathcal E$, hence to $\mathcal B$. The same incomparability holds for $\mathcal E$ versus $\mathcal I_{\rm poly}$.

## What remains of the one-bit question

One upper-end collapse has an exact shared condition,
$$
 \mathcal E=\mathsf{NP}
 \quad\Longleftrightarrow\quad
 \mathcal D=\mathsf{NP}
 \quad\Longleftrightarrow\quad
 \mathsf{NP}\subseteq\mathsf{SPP}.
$$
Indeed all NP witness-prefix languages are themselves in NP. Under the last hypothesis this gives $\mathcal E=\mathsf{NP}$, and the reverse implications follow from the inclusions. By the [earlier one-bit classification](../OneBitPredictionAndPairedOrders/counting.md), the same condition is equivalent to an exact GapP predictor for the first-negation promise there. Deterministic polynomial-time prediction on that promise is equivalent to $\mathsf P=\mathsf{NP}$.

The new proofs exploit the difference between a truthful maximizing transcript, an unspecified isolating row and signed cancellation. They give no deterministic method to identify the maximizing transcript for arbitrary SAT inputs. A strict ordinary inclusion in either displayed chain would separate P from NP. The oracle results rule out arguments for the corresponding equalities that work unchanged for all oracles.
