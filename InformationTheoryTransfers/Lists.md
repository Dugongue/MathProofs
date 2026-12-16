# How many simultaneous capacity estimates can be trusted?

A single impossibility of fixed additive approximation already constrains lists of answers. A stronger conclusion holds when a model directly realizes halting by a gap in a scalar value. In that case, even a joint randomized algorithm inspecting the entire batch cannot beat blind prediction in the worst case on the threshold bits.

## A list bound requiring only scalar inapproximability

Let $f$ be a real-valued function on an effectively enumerable class of finite inputs. Suppose no algorithm approximates $f$ everywhere to any fixed finite additive tolerance. Fix $m\ge1$ and a rational tolerance $e>0$. No total algorithm, on every batch of $m$ inputs, can output at most $m$ rational vectors one of which approximates **all** values within $e$.

**Proof.** Induct on $m$, starting with the assumption. Fix the first input $x$ and search all remaining tuples for a list whose first coordinates have diameter at most $4e$. Lists cannot be empty. If this always succeeds, its first entry estimates $f(x)$ to $5e$, a contradiction. So some fixed $x$ always gives diameter greater than $4e$. Hardwire this $x$ and any rational within $e$ of its value. Delete candidates whose first coordinate is farther than $2e$ from that rational. At least one is removed, and a correct vector survives. Dropping the first coordinate contradicts induction. The hardwired rational need only exist for this one input.

This argument applies separately to the scalar endpoints in Part A of anadim's *Multi-User Channels*, Table 0, using the stated fixed-error impossibilities as inputs. These include the broadcast, interference and Z-interference sums, relay and primitive diamond capacities, broadcast with feedback, cognitive and X-channel sums, generalized-feedback multiple access sums, three-encoder minimum sum rate, noisy index coding and noisy network values. Each application keeps the upstream input and error convention. In particular the argument does not convert a noiseless equality test into a numerical gap.

## Sharp prediction law for a direct gap

Suppose a computable transformation sends a program $p$ to a finite instance and rational threshold with a known margin larger than $e$ on either side. Above means $p$ halts on empty input, below means it runs forever. Reversing the signs also works. Allow a different transformation for each of $m$ positions. Give a predictor the entire batch, including thresholds. Let it return a list of at most $L$ binary strings of length $m$. It succeeds if **one** string makes at most $h$ mistakes.

Let $U(m,L,h)$ be the largest size of a union of $L$ Hamming balls of radius $h$ in the binary cube of dimension $m$. Then the largest worst-case success probability of a computable randomized predictor is exactly

$$
 \frac{U(m,L,h)}{2^m}\ \le\
 \min\left(1,\frac{L}{2^m}\sum_{j=0}^h {m\choose j}\right).
$$

Here the predictor must halt almost surely on every promised input. For exact prediction it gives $\min(1,L/2^m)$. Deterministic guaranteed prediction needs precisely the minimum size of a radius-$h$ covering code. In particular a guaranteed joint list of numerical $e$-estimates needs at least $2^m$ vectors, and allowing $h$ inaccurate coordinates still needs at least the covering number. These last statements are lower bounds for numerical estimation.

**Proof.** Translate a maximum union by a uniformly random binary vector. Every possible truth string is covered with the displayed probability. If the worst-case success exceeded $U/2^m$, take a rational $q$ strictly between the two. For a given tuple of programs simulate the predictor on their transformed inputs. For each possible truth string $b$, enumerate the probability mass of halting branches whose lists cover $b$. Finite prefixes give increasing rational lower bounds by dovetailing, counting disjoint halting cylinders. The sum of the true masses over $b$ is at most $U$ by counting on each branch. Therefore at least one string has mass strictly below $q$.

Since the predictor halts almost surely, the mass of halting branches missing $b$ eventually exceeds $1-q$ for some $b$. Select the first such string, breaking ties lexicographically. This is a total computable rule of the tuple. By simultaneous program self-reference there is a tuple whose $i$th member runs that selection on the tuple itself, then halts just when the selected bit $i$ is one. For completeness, take a template with index $s$ and arguments $(z,i)$ that computes the codes obtained by specializing program $z$ to $(z,j)$ for every $j$, runs the rule on those codes, then follows bit $i$. Specialize $s$ to $(s,i)$ for all $i$. Specialization writes a program with fixed arguments without running it. The resulting actual truth string is missed with probability greater than $1-q$, impossible.


## Allowing silence changes the answer

Suppose each instance also supplies its originating program, or an effective enumeration of its positive bit. For a stream of at most $L$ irrevocable guesses, success means eventually emitting the exact truth vector. A run may remain silent forever, which counts as failure. The sharp worst-case probability becomes

$$
 \min(1,L/(m+1)).
$$

For achievability simulate the programs in parallel. Begin with zero bits and record each newly observed halt in a deterministic order, one at a time. Guess a uniformly random subset of $\min(L,m+1)$ possible final halt counts. For **one output** take $L=1$ and wait for the guessed count. For **up to $L$ irrevocable outputs on a stream**, emit each guessed state when its count is reached. The final state appears with the claimed probability. In both cases a fair-coin machine can sample the finite uniform law by rejection.

For the upper bound fix $q>L/(m+1)$ and suppose all batches succeed with probability greater than $q$. Use the self-referential template above. Start at the all-zero vector. When the enumerated probability of ever emitting that vector exceeds $q$, allow program one to halt. Wait for the same certificate for the vector with just the first bit on, then allow program two to halt, and so on. Every program simulates the same deterministic enumeration up to its own stopping stage. If any stage stalls, its current vector is the actual halting vector, contradicting the guarantee. If all stages finish, the all-ones vector must also receive mass greater than $q$. The sum of the masses on these $m+1$ distinct vectors exceeds $L$, impossible. Thus a single guess with possible silence has optimal guarantee $1/(m+1)$, compared with $2^{-m}$ under almost-sure termination.

## The broadcast application

Use the direct accept/reject gap in the written broadcast construction in anadim's *Multi-User Channels*, Route A. The input needed here is a computable map from programs to finite rational broadcast channels with private sum capacity at least a computable benchmark $B$ on halting and at most $B-1$ otherwise. This use of the written gap is stronger than assuming only the upstream enumeration of candidate tests. Group $k$ copies of the same channel into one symbol, with integer $k>2e$. The sum capacity scales by $k$ since parallel repetition of a code gives one direction and serialization gives the other. Use a rational threshold within $(k/2-e)/2$ of $k(B-1/2)$. The sharp prediction law now applies to private sums. It also applies to finite region estimates in coordinatewise Hausdorff error $e$ by using $2e$ as the sum tolerance. The silence result allows the original program as side information throughout.

These are written reductions. The numerical and direct-gap inputs from the cited work are external. No claim about computationally efficient predictors or an average under a fixed distribution of channels is needed.
