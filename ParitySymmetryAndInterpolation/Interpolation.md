# Ordered interpolation, circuit hardness and the other questions

Use the following two statements.

* **I.** Two disjoint existential second-order classes on finite ordered structures of a common finite relational vocabulary have a separating $\mathrm{FO}(\mathrm{LFP})$ sentence.
* **H.** Some $L\in\mathsf E=\mathrm{DTIME}(2^{O(m)})$ has worst-case SAT-oracle circuit size at least $2^{\epsilon m}$ for some $\epsilon>0$ and every sufficiently large $m$.

Here a separator accepts the first class and rejects the second, with no constraint elsewhere. We use ordinary explicit circuits with Boolean gates and SAT gates, charging wires including query inputs. Polynomial changes in this size convention preserve exponential lower bounds with a possible change of exponent. The quantifier on lengths in H matters.

## Results

Let **A** denote membership of bounded lattice-point parity in $\mathsf{UP}$, and **B** the variable-degree Sylow threshold assertion in $\mathsf{UP}\cap\mathsf{coUP}$.

$$
\begin{aligned}
\mathsf P=\mathsf{NP}&\ \Longrightarrow\ \mathrm I\land\mathrm H,\\
\mathrm I\land\mathrm H&\ \Longrightarrow\ \mathsf{AM}\cap\mathsf{coAM}=\mathsf P
\ \Longrightarrow\ \mathrm{GI}\in\mathsf P,\\
\mathrm A&\ \Longrightarrow\ \mathrm B,\\
\mathrm A\land\mathrm I\land\mathrm H
&\ \Longleftrightarrow\ \mathsf P=\mathsf{NP}=\oplus\mathsf P.
\end{aligned}
$$

In particular **either** A **or** the conjunction in the interpolation question suffices for B. The conjunction also suffices for the [construction with smoothness over the rationals and at the selected prime](Sections.md). No complexity collapse can remove the four-section bound under smoothness over the entire base.

These implications leave the unconditional truth of the conjunction unresolved. A [separate theorem](Oracles.md) realizes all four truth patterns of the complexity versions of I and H relative to oracles, including the joint positive case with a tally language of very small ambiguity outside deterministic polynomial time.

## Translating the logic

By [Fagin's theorem](https://s3.us.cloud-object-storage.appdomain.cloud/res-files/500-genspec.pdf) and the ordered fixed-point theorems of [Immerman](https://people.cs.umass.edu/~immerman/pub/RelationalQueriesSTOC82.pdf) and [Vardi](https://www.cs.rice.edu/~vardi/papers/stoc82.pdf), I is equivalent to the assertion that **every disjoint pair of NP languages has a polynomial-time separator**.

In one direction, use canonical encodings listing each relation in the given order. The two sets of encodings are disjoint NP languages, rejecting invalid encodings. A polynomial-time separator gives a polynomial-time property of ordered structures, hence a fixed-point sentence. In the other direction, encode a word by an order with a unary predicate for its ones, adding a fixed initial position to include the empty word. Restrict to valid encodings. The NP languages give existential second-order sentences, and evaluating the separator on the word structures is polynomial time. Private relation symbols, if present on the two sides, can be existentially projected away when the two classes of common reducts are disjoint.

Taking pairs of complementary languages gives $\mathsf P=\mathsf{NP}\cap\mathsf{coNP}$ under I. Also I implies $\mathsf P=\mathsf{UP}$. For an unambiguous verifier with fixed-width certificates, the pairs $\langle x,i\rangle$ having an accepting certificate with bit $i$ equal to 1 or to 0 form two disjoint NP languages. The separator recovers every bit on a yes input. Verify the assembled certificate to decide all inputs, since on a no input no string works. This argument needs unambiguity on every input. A uniqueness promise on a particular instance would not give a disjoint pair.

## A sufficient condition for both assertions

Assume $\mathsf P=\mathsf{NP}$. The first language of a disjoint NP pair is then a separator in P. We give the lower bound as well, since just counting truth tables would omit the uniformity required in H.

Put $N=2^m$ and $s=\lfloor\sqrt N\rfloor$. The size-$\le s$ circuits have descriptions of $O((m+s)\log(m+s))=o(N)$ bits, so some $N$-bit truth table differs from all of them. On the scale of input length $N$, consider the question with inputs $1^N$ and a prefix $z$.

> Is there an $N$-bit extension $T$ of $z$ such that for every valid circuit of size at most $s$ there exists an $m$-bit input on which the circuit differs from $T$?

All quantified strings have length polynomial in $N$. Evaluation of a specified circuit on one input belongs to $\mathsf P^{\mathsf{NP}}$, including for nested SAT gates. Thus the predicate lies at a fixed level of the polynomial hierarchy, which collapses to P under the assumption by eliminating one polynomial quantifier at a time. Starting with the empty prefix, choose 0 whenever an extension still exists, and 1 otherwise. This constructs the same missing table on all inputs of length $m$ in time polynomial in $N$. Output its bit at the input address. Handle the finitely many small lengths separately. The resulting language is in E and satisfies H.

## Consequences for graphs

Use the [Klivans–van Melkebeek hardness versus randomness theorem](https://doi.org/10.1137/S0097539700389652) in its exponential, almost-everywhere SAT-oracle form. Under H it gives $\mathsf{AM}=\mathsf{NP}$. The lower bound here is worst-case over inputs at each sufficiently large length. The result does not require assuming average-case hardness as an additional premise. Thus I and H together give $\mathsf{AM}\cap\mathsf{coAM}=\mathsf P$.

For completeness the inclusion of graph nonisomorphism in AM follows by a short counting protocol. For a graph $X$ on $n$ vertices let $S_X$ consist of pairs of a labeled copy $Z$ on $[n]$ and an automorphism of $Z$, in fixed-width encodings. Membership has an NP witness, namely an isomorphism from $X$ along with the direct automorphism check. Orbit–stabilizer gives $|S_X|=n!$. The sets for $X,Y$ of the same size coincide or are disjoint according as the graphs are isomorphic or nonisomorphic.

Take the eighth Cartesian power of their union. Its size is $M=(n!)^8$ in the first case and $256M$ in the second. Arthur chooses a uniform affine binary hash with range size $R$ a power of two in $[8M,16M)$. Merlin must give an element hashing to zero together with membership witnesses. Let $Z_0$ count the elements hashing to zero. Its mean is the set size divided by $R$, and pairwise independence bounds its variance by the mean. In the first case the probability of a hit is at most $1/8$ by Markov's inequality. In the second it is at least $1-1/16$ by Chebyshev's inequality. All strings and messages have polynomial length. Since GI itself belongs to NP, the claimed deterministic consequence follows.

The [Sylow proof](Sylow.md) now gives B. Independently, A implies $\mathsf{UP}=\oplus\mathsf P$ by the [lattice reductions](Lattice.md). Parity is closed under complement by adding a single accepting branch. The unconditional parity upper bound in the Sylow proof therefore gives B from A alone.

## Combining parity and interpolation

Assume A and I. Then $\oplus\mathsf P=\mathsf{UP}=\mathsf P$. Here is the [Valiant–Vazirani](https://doi.org/10.1016/0304-3975(86)90135-0) isolation argument in the form needed. Let $S$ be the set of accepting witnesses of length $r$ for an NP input. For each $k=1,\ldots,r+1$, choose a uniform affine map from $\mathbb F_2^r$ to $\mathbb F_2^k$ and use the parity algorithm on the witnesses hashing to zero. Accept on any odd answer. Empty sets never cause acceptance.

If $S$ is nonempty, some $k$ has $\lambda=|S|/2^k$ in $[1/4,1/2]$. For that choice let $Z$ be the number hashing to zero. Pairwise independence gives

$$
\Pr[Z=1]\ \ge\ \mathbb E[Z]-\mathbb E[Z(Z-1)]
\ \ge\ \lambda-\lambda^2\ \ge\ 3/16.
$$

The first inequality holds pointwise for the corresponding indicator. Constant independent repetition gives an RP algorithm. Thus $\mathsf{NP}=\mathsf{RP}$ under A and I.

Every bounded-error randomized polynomial-time language and its complement belong to AM by ignoring Merlin. With H as well we proved $\mathsf{AM}\cap\mathsf{coAM}=\mathsf P$. This gives $\mathsf{NP}=\mathsf P=\oplus\mathsf P$. Conversely the triple equality gives A immediately and gives I and H by the uniform truth-table construction above.
