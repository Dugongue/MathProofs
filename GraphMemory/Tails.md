# How much information is hidden by the forest?

Use the sixteen-letter graph pair with a universal vertex from [the one-edge construction](Edge.md). Its source reads independent fair bit streams $`z,r,b`$ and emits $`(z_j,v_j,r_j,b_j)`$. At each site a rule on $`z`$ gives either a mark or a pointer to a strictly earlier site. A mark gives $`v_j=r_j`$ and a pointer to $`i`$ gives $`v_j=r_j\oplus r_i`$. Let $`L`$ be the pointer length at zero, set to zero at a mark. The decisions must be translates of a single almost surely terminating finite inspection of $`z`$. The value before insertion is three bits and the value after insertion is

```math
3-\tfrac14\Pr(0\text{ has infinite ancestry}\mid z_0=0).
\tag{1}
```

Here infinite ancestry means that following pointers never reaches a mark. The larger graph pair in the same proof gives the identical conclusions with the appropriate scale.

**Theorem.**

* With an effective summable tail for $`L`$, every individual value in (1) is computable. Uniform evaluation to all precisions requires exactly the power of one finite batch of halting questions, with the batch fixed before precision is specified. Attainment on strict-past rules is $`\Sigma^0_1`$-complete. For general rules the decision has exactly the power of arbitrary finite Boolean combinations of halting questions. Even the lower bounds can use exponentially decaying tails for the inspection radius.
* With a single universal bound $`\Pr(R>n)\le c/(n+1)`$ on the inspection radius $`R`$ including the pointer read, the possible degrees are exactly the computably enumerable degrees and attainment is $`\Pi^0_2`$-complete. In this family every moment of order strictly below one is finite.

An effective summable tail means a supplied rule for making $`\mathbb E (L-M)_+`$ smaller than any given positive error by choosing $`M`$. All complexity assertions concern indices under the stated promises. The precision-independent batch assertion means the answers suffice to produce a procedure for the entire real, and conversely the real for a single suitably chosen instance recovers answers to any given finite list.

## Finitely many paths crossing each cut

At cut $`a`$ list all edges $`j\to i`$ with $`i\le a<j`$. The expected count is $`\sum_{d\ge1}\Pr(L\ge d)=\mathbb E L`$, so the list is almost surely finite. For $`n\ge1`$ retain just those edges whose head on the right, namely the site $`j`$, has a descendant at or beyond $`a+n`$. Count $`j`$ itself as a descendant. Call this count $`N_n(a)`$. It decreases to the number $`N_\infty(a)`$ of edges with arbitrarily distant descendants.

The expectations $`\mathbb E N_n(0)`$ are uniformly computable for finite $`n`$. To count the retained edges it suffices to start at the right-hand sites of all edges crossing cut $`n-1`$, and follow their paths down to cut zero or to a mark, counting distinct crossings of zero. Every path from a site at least $`n`$ reaching zero or below crosses both cuts. Truncating the list at cut $`n-1`$ to starting sites within $`M`$ of the cut loses at most the omitted count, of expectation $`\mathbb E(L-M)_+`$. Each retained computation has bounded count and terminates almost surely, since a descending path above the target cut takes only finitely many steps. Probabilities are computable by enumeration of certifying cylinders.

Almost surely $`N_\infty(a)`$ is the same deterministic integer $`k`$ at every cut. In fact each persistent crossing at $`a`$ has at least one persistent continuation at $`a+1`$ because the latter list is finite. Distinct crossings have disjoint continuations by uniqueness of ancestry. Stationarity and finite expectation force equality, and ergodicity makes the common count deterministic. The continuations are therefore bijective, so a persistent crossing extends through every earlier cut and has infinite ancestry.

Consequently $`k=\inf_n\mathbb E N_n(0)`$ by dominated convergence. A computable integer upper bound follows from $`\mathbb E L`$. Which of the finitely many positive integers $`i`$ up to that bound satisfy $`k<i`$ is decided by a finite batch of halting questions testing whether some $`\mathbb E N_n(0)<i`$. For one individual instance $`k`$ is simply a finite constant.

## Extracting the mass once the integer is known

At cut $`-n`$ the probability of any nonpersistent edge with a descendant at or beyond zero is at most

```math
\mathbb E N_n(0)-k.
```

The event that the ancestry of zero crosses $`-n`$ is decidable by almost surely finite inspection. It contains infinite ancestry. On the excess event the crossed edge is nonpersistent since persistent crossings extend forever to the left. Thus the probability of crossing together with $`z_0=0`$ approximates the corresponding infinite-ancestry probability with the displayed error. Given $`k`$ this yields arbitrary precision by increasing $`n`$ until the error is certified small.

Attainment means specifically that infinite ancestry has zero probability **at zero bits**. To classify this event one must allow a persistent path carried entirely by sites with bit one.
 This explains why knowing the integer suffices to compute the value but may still leave a zero test for a computable real. To decide positivity of the unpinned zero-bit mass, ask one further halting question for each possible $`k`$ in advance. Ask whether the preceding approximation with this guessed $`k`$ ever certifies strict positivity. Only the correct guess needs to have the stipulated behavior.

If the decisions depend only on the strict past of $`z`$, infinite ancestry at zero is independent of $`z_0`$. It has positive probability exactly when $`k>0`$. Indeed when $`k=0`$ the crossing bound gives probability zero. Conversely if this probability were zero, by countability no site would have infinite ancestry almost surely. Thus attainment for these rules is recognizable by some $`\mathbb E N_n(0)<1`$.

## Finite batches are necessary

To recover the answers to $`m`$ given halting questions, use levels indexed by the number $`e`$ of consecutive zeros immediately before the site, truncated at $`2m`$. The weights below the truncation are $`2^{-e-1}`$. Mark every site except possibly at levels $`e=2i`$ for $`0\le i<m`$. At such a level inspect the run of zeros immediately preceding the one terminating the first run. If question $`i`$ has a positive answer witnessed within that second run length in stages, mark the site. Otherwise point to the previous occurrence of the same level. This is a strict-past rule.

If the answer is positive, marked occurrences of that level have positive probability and recur arbitrarily far to the left almost surely by ergodicity. All sites of the level are pinned. For a negative answer none are pinned. Hence the unpinned probability conditional on $`z_0=0`$ is the sum of the weights $`2^{-2i-1}`$ for negative answers. Each weight is greater than three times the sum of the later weights in this finite list. This recovers the whole list from (1). Inspection has an effective exponential tail, with constants allowed to depend on $`m`$, since each of finitely many words recurs with a geometric bound using disjoint trials. This proves the claimed precision-independent equivalence. Taking a single question also proves $`\Sigma^0_1`$-hardness of strict-past attainment.

## Boolean decisions for general rules

For general rules we can realize every finite Boolean combination of halting questions by testing failure of attainment. The complement then gives the same assertion for attainment. Expand the desired predicate as a finite disjunction of terms of the form

```math
P_i\text{ halts and }Q_i\text{ never halts}.
```

Here $`P_i`$ waits for all the positive literals, and $`Q_i`$ for any violation of the negative literals. Assign a distinct binary word of one common positive length $`d`$ to each term. The word immediately preceding a site selects its term. Unassigned words give marks. For any assigned word let $`s`$ be the length of the zero run immediately preceding that word. Use these rules.

* At a site with current bit one, mark it if $`Q_i`$ halts within $`s`$ stages. Otherwise point to the previous one-bit site for that term.
* At a site with current bit zero, point to the previous one-bit site for that term if $`P_i`$ halts within $`s`$ stages. Otherwise mark it.

The one-bit sites form a chain interrupted by marks arbitrarily far to the left if $`Q_i`$ ever halts. If $`Q_i`$ never halts their paths are infinite. A positive proportion of zero-bit sites attach to such a chain exactly when the corresponding $`P_i`$ halts. These assertions follow from positive probability and recurrence of the required finite patterns. Again the inspection tails are effectively exponential. Together with the upper bound this identifies the uniform decision problem with finite, nonadaptive halting queries.

## The reciprocal tail

Remove the truncation in the strict-past construction. For a computably enumerable set $`K`$ take level $`2i`$ to test membership of $`i`$ by the same second run rule, marking all odd levels. Conditional pinned probability is

```math
\rho=\sum_{e\ {\rm odd}}2^{-e-1}+\sum_{i\in K}2^{-2i-1}.
```

Each active weight is three times the sum of its successors. This gives exactly the degree of $`K`$. To obtain the totality test let $`K`$ be the domain of a program. The reverse bounds follow from the upper semicomputability of the unpinned mass, since pinning can be recognized by following finitely many certified pointers to a mark. Its strict rational upper cut is computably enumerable with the same degree as the real, using comparison and bisection for irrationals, with both degrees zero for rationals. Vanishing is a $`\Pi^0_2`$ condition.

We verify one radius bound independent of $`K`$. The second run and the level have geometric tails. Given level $`e`$, write $`a=2^{-e-1}`$. The word consisting of one followed by $`e`$ zeros has probability $`a`$. Its distinct overlapping occurrences are impossible. In a fresh block of length $`4/a`$ the number of occurrences has mean at least two and variance at most its mean by the nonpositive covariances. Thus absence has probability at most one half. Disjoint fresh blocks give independent trials.

For $`e+1\le n/4`$, the history strictly before the defining word contains at least $`n/2`$ fresh sites within radius $`n`$, for large $`n`$. Finding the word there suffices to locate the previous level occurrence by inspecting the intervening sites. The conditional failure probability is at most $`C\exp(-cna)`$ for absolute positive constants. Taking also the level and second run costs into account gives

```math
\Pr(R>n)\le C'2^{-n/4}+C'\sum_{e\ge0}2^{-e-1}\exp(-cn2^{-e-1})=O(1/n).
```

Indeed the weights below $`1/n`$ sum to at most $`2/n`$ and the dyadic bins above it give a constant times $`\sum_{j\ge0}2^j\exp(-c2^j)/n`$. This proves the bound. Inspection radius measures spatial reach, with no restriction on the work done inside a window.

Thus the transition from a computable integrable tail to a reciprocal bound permits individual noncomputable values in this fixed graph comparison, even with strict-past forest decisions. Both unrestricted graph capacities stay equal.
