# One reversible detector and every enumerable degree of tail control

How large a finite list suffices to retain all but $2^{-k}$ of an output law? Knowing such a size can require strictly less information than knowing the probabilities in the list.

Let $B$ be an oracle. Let $P$ be the word weights of any universal prefix-free machine relative to $B$, in length-lexicographic order starting at zero. Write $W=P/\sum P$. For a probability $Q$ on the natural numbers call $m$ sufficient if

$$
Q((m(k),\infty))\le 2^{-k}\quad(k\ge1).
$$

All computations and degree comparisons below include $B$. Knowing a distribution means having arbitrarily precise approximations to the individual atoms, uniformly in the index. For a probability of known total one this also gives finite approximations in total variation by summing certified lower estimates.

[OpenAI, *Universal computation and algorithmic randomness in Newtonian gravity*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf), Theorem 1.1 and Corollary 4.11, supply this normalized law from a single coordinate given survival for six equal Gaussian bodies with $B$ computable. The same results below apply to the laws in [Beyond finite jumps](Powers.md), using $B=J_a$ and conditioning on a word being returned.

## The simultaneous theorem

Fix a uniform enumeration $(D_i)$ of all sets computably enumerable in $B$. There is one $B$-computable, strictly positive, reversible stochastic matrix with a computable stationary probability. For each nonempty $B$-decidable set $I$ of tags, a deterministic readout of this same matrix gives a full-support law $Q_I$ with the following properties.

* Its atoms taken together have degree $B'$ over $B$.
* An oracle can supply a sufficient function exactly when it computes the tagged join $\bigoplus_{i\in I}D_i$ over $B$.

The readout erases the tag, even for infinitely many tags. The singleton cases realize every relative computably enumerable degree. The stochastic matrix describes mathematical postprocessing.

### Construction

At stage $s$ let each enumeration introduce at most one previously unseen $e$ per tag. Put

$$
a_{i,s}=
\begin{cases}
2^{-e}&\text{if }e\text{ enters }D_i\text{ at }s,\\
2^{-s-1}&\text{otherwise}.
\end{cases}
$$

Use base states $b_s$ and marked states $t_{i,s}$, with stationary probabilities

$$
\pi(b_s)=2^{-s-2},\qquad \pi(t_{i,s})=2^{-i-1}\pi(b_s).
$$

Move from $b_s$ to $t_{i,s}$ with probability $2^{-i-1}a_{i,s}$, and back with probability $a_{i,s}$. Leave unused mass on the diagonal. These transitions satisfy detailed balance. With probability one half replace the transition by a fresh draw from $\pi$. The resulting matrix is reversible and strictly positive. Geometric truncation computes its rows uniformly in total variation.

Start at $b_s$ with $s$ distributed as $W$. Report $s+1$ on $t_{i,s}$ with $i\in I$ and zero elsewhere. With $h_I=\sum_{i\in I}2^{-i-1}$,

$$
Q_I(s+1)=\tfrac12 W(s)\sum_{i\in I}2^{-i-1}a_{i,s}
        +\tfrac12 h_I\,2^{-s-2}.
$$

The multiplier is positive and computable. Subtracting the known term and dividing recovers every $W(s)$, hence $B'$ by the cited Corollary 4.11. Conversely $B'$ computes $W$ and therefore the full output law. The reset component gives full support.

### Upper and lower bounds for the size of the list

Given the join, fix $n=k+3$. For $i<n$ in $I$ ask which $e<n$ belong to $D_i$ and wait for those entries. Choose a cutoff $M$ larger than all their stages and at least $n+1$. For $s+1>M$ every low tag has $a_{i,s}\le2^{-n}$, and the remaining tags have total weight at most $2^{-n}$. The reset tail is at most $2^{-n}$. Thus $M$ suffices at accuracy $2^{-k}$.

Conversely a single prefix-free machine on $1^i0\,1^e0$ waits for $e$ to enter $D_i$ and prints the stage $s$. Universality gives $W(s)\ge2^{-i-e-2-c}$ on such entry for one fixed integer $c$. For $i\in I$ the displayed atom is then at least $2^{-2i-2e-4-c}$. Every sufficient function at $k=2i+2e+5+c$ therefore bounds $s+1$ if entry occurs. A finite wait decides the join. This proves both directions without seeing the accepted tag.

## When can any detector have computable tail control?

Let $K_s$ be any uniformly lower semicomputable rows of mass at most one, $Q=\sum_s P(s)K_s/Z$, with $Z>0$ the total retained mass. The following facts give useful endpoints for the spectrum.

1. $Q$ has a computable sufficient function exactly when the rows are uniformly effectively tight, meaning a single computable cutoff works for every row at each accuracy.
2. If the rows are not even uniformly tight, every sufficient function computes $B'$, and $B'$ supplies one.
3. For any nonnegative uniformly lower semicomputable loss $f$, its $Q$-expectation is finite exactly when $\sup_s\sum_j K_s(j)f(j)$ is finite.

For the first claim, a row bound integrates, with a fixed precision shift for $Z$. Conversely let $m$ be computable and sufficient. On program $1^k0$ search for a row with mass greater than $2^{-k}$ beyond $m(3k)$ and print its index. Strict excess is enumerable. Success gives the mixture tail at least $2^{-2k-1-c}$ since $Z\le1$, contradicting sufficiency for all sufficiently large $k$. Shifting to larger $k$ handles the finite exceptions.

For the second claim fix a rational $\epsilon>0$ below the uniform tail supremum at every cutoff. On a halting reference prefix program $p$ with padded running time $t$, search for a row with tail beyond $t$ greater than $\epsilon$ and print its index. The mixture tail there is at least $\epsilon 2^{-|p|-c}$. Thus $m(|p|+C)$ bounds the halting time whenever finite, for a fixed large $C$. Conversely the unnormalized atoms and their sum are left enumerable in $B$, so $B'$ computes the law. In particular every deterministic partial computable readout of infinite range has this maximal tail cost.

For the third claim only necessity needs proof. A machine on $1^k0$ can search for a row whose loss exceeds $2^{2k}$. If all searches succeed, the expectation exceeds $2^{k-1-c}$ for every $k$.

Consequently computable tail control is equivalent to finiteness of **some** computable nondecreasing unbounded moment. From an increasing sufficient function with $m(k)\ge k$ use $f(j)=\#\{k:j>m(k)\}$ and sum the tail bounds. In reverse, hardcode an integer upper bound on the moment and apply Markov's inequality. Thus the intermediate noncomputable examples have uniformly tight rows with no computable uniform bound, yet every computable nondecreasing unbounded loss has infinite expectation. Here the rows refer to the composed readout on base inputs. Their ordinary uniform tightness also follows directly by taking the finitely many actual low entry stages.
