# Intermediate degrees at variable observer budgets

We use Yuya Uezato, [*An Undecidable Automata Problem Easier than the Halting Problem*, version 1](https://hexagonmath.org/2612.07767v1). Lemma and section numbers refer to that version. We take its machine constructions and description estimates as inputs. The changes concern the observer budget, the required lengths and the order of degrees.

## Selection

Use deterministic one-way multihead automata on binary words as in §2.1. Heads start on the left endmarker and independently stay or move right, staying at the right endmarker once reached. Transitions see the scanned symbols without a head coincidence test. Loops reject. Size counts all states including unused ones.

Fix accepting and observing head counts $g,h$. A total computable positive integer function $s$ assigns an acceptor of size $q$ the observer budget $b=s(q)$. The profile of a nonempty word is its vector of answers to **all** $h$-head machines of size at most $b$. A single nonempty contiguous factor must match the entire vector.

Let $D(w)$ be any computable finite list of positive lengths containing $|w|$, depending on the candidate word alone. A word passes if its factors represent the profiles of every word at each length in $D(w)$. Select the first nonempty accepted passing word in length then lexicographic order, with $0<1$. Write $P(s,D)$ for the set of pairs $(M,n)$ where selection succeeds and the maximum constant run $\lambda$ has length $n$. Head counts are suppressed. In particular $D$ may request every length up to a computable bound depending on the word, however large, provided this includes its own length.

## A two-parameter order of degrees

Let $g,h\ge2$. All logarithms are binary. Assume $s(q)\sim\alpha q^a$ for some $\alpha,a>0$. For large $m$ put

$$
B_a(m)=(\log m)^{1/a}(\log\log m)^{1-1/a},
\quad \rho_k=3\cdot 2^k-2k-3,\quad
C=\frac{\rho_g}{a(\alpha\rho_h)^{1/a}}.
$$

**Theorem.** Fix the universal prefix-free machine and halting probability $\Omega$ of §2.3. For any infinite computable set $I$ of positive bit positions let $J(m)=|I\cap[1,m]|$ and read $\Omega_I$ in increasing order. Then

$$
\begin{aligned}
\liminf J(m)/B_a(m)>C &\implies P(s,D)\le_T\Omega_I,\\
\liminf J(m)/B_a(m)<C &\implies P(s,D)\not\le_T\Omega_I .
\end{aligned}
$$

The set $P(s,D)$ is computably enumerable and of intermediate degree. The test makes no assertion at equality.

**Corollary.** Even with $g=h=2$ and one fixed demand rule $D$, the schedules

$$
s_{a,\alpha}(q)=\lceil\alpha q^a\rceil,\qquad
(a,\alpha)\in ((0,1]\cap\mathbb Q)^2
$$

give a dense chain of distinct intermediate degrees, decreasing in lexicographic order. The endpoint $(1,1)$ with $D(w)=\{|w|\}$ is Uezato's two-head problem. The schedule $\lceil\sqrt q\rceil$ has threshold $(2/5)(\log m)^2/\log\log m$ there.

*Proof of the corollary.* A later schedule is eventually at least as large as an earlier one. The earlier one is unbounded and increases by at most one per step by concavity and the parameter bounds. For sufficiently large $q$ pad an acceptor to size $q'\ge q$ at which the earlier schedule equals the later budget. The language, demands, profile test and selection agree. For the finitely many exceptional sizes there are finitely many machines with at most one positive answer each. A finite table sends these cases to fixed yes and no instances. This gives a many-one reduction from later to earlier.

In the converse direction the earlier threshold $C B_a(m)$ either dominates the later by a ratio tending to infinity or has a strictly larger constant on the same scale. Choose a computable set of positions whose count is asymptotic to a rational multiple of the later scale strictly between the thresholds. Indeed, approximate the desired positive multiple of $B_a(m)$ within $1/4$ by a rational for $m\ge4$ and include $m$ if the count so far is below this approximation. The target diverges and eventually has increments between zero and $1/2$ by differentiation. The count catches up from below, waits out any initial overshoot and remains within two of the target. The theorem separates the degrees. Density follows by inserting a rational between the two values in the first differing coordinate. $\square$

## Proof of the theorem

Membership of a fixed word in the passing language is decidable by finiteness, so shortlex search enumerates positive answers. We give the changes to both sides of Uezato's §5 argument.

### Descriptions and records

Use $N_k(p)$ from §5.2, equation (4), for sufficiently large $p$. Its logarithm is $(\rho_k+o(1))p\log p$. The computable profile bound $\widehat F_h(b)$ in equation (3) satisfies

$$
\log\log \widehat F_h(b)=\rho_h b\log b+O_h(b).
$$

By Lemma 7 an accepted selected word can be specified together with $q$ in $\rho_g q\log q+O(q)$ self-delimiting bits. The description gives a decidable sublanguage containing that word and contained in the accepted language. Apply the same selection inside it using the original size $q$. This works even for very expensive finite demands.

For $p=s(q)-c_2$ use the record machine from §5.3 and its overhead $c_2$ in Lemma 10. Its input contains a list encoding $N=N_h(p)$ bits $\beta$. It halts exactly when the increasing approximation to $\Omega$ exceeds the binary fraction $0.\beta$. Let $A(p,t)$ be the greatest such bit string with a completed record of length at most $t$, undefined if none exists. This is a finite test, and for large $t$ the answer stabilizes to the first $N$ bits of $\Omega$.

If $w$ passes, $t\ge\lambda(w)$ and $t\le u=\lfloor |w|/2\rfloor$, then whenever $A(p,u)$ exists it equals $A(p,t)$. Indeed Lemma 10 applied at length $|w|$ forces a copy of its record preceded by as many zeros as the record has symbols. Thus the record already fits at $t$. This is the only demand needed here.

### Enough bits

For large $q$ find $t\ge n$ with $A(p,t)$ defined and agreeing with the oracle on the positions in $I$ through $N$. Stabilization guarantees such a $t$. Search through length $2t$ and answer according to the selection found there, returning no if none exists.

An error would give a selected $w$ with $\lambda(w)=n$ and $|w|>2t$. The preceding identity recovers $J(N)$ initial bits of $\Omega_I$ from $w,q$ alone by using $A(p,u)$. Randomness of the computable subsequence (§2.3) implies

$$
J(N)\le \rho_g q\log q+O(q).
$$

But $\log N\sim \rho_h\alpha a q^a\log q$ and $\log\log N\sim a\log q$, so

$$
B_a(N)\sim a(\rho_h\alpha)^{1/a}q\log q.
$$

The strict upper-side hypothesis rules out errors for all sufficiently large $q$. A finite table handles the small machines and exceptions, as an existence argument for a Turing reduction.

### Too few bits

Use the simultaneous fixed point of §5.4 for an enumeration $E$ of triples and a prefix-free request machine $V$. Lemma 9 gives $N_g(p)$ controlled machines of common size $p+c_1$. Machine $i$ accepts precisely the words $z_{p,i,n}$ for enumerated triples with $n\ge n_{\min}(p)$. Each such word is available effectively after enumeration, contains all words of lengths $1$ through $n-2$, and has longest run $n$. The compiler for $V$ has additive overhead $\kappa$ in the universal machine. For this lower bound approximate $\Omega$ by the enumerated weight outside the compiler prefix for $V$ plus $2^{-\kappa}$ times the accepted request weight so far. Inside the prefix, exact prefix simulation and the Kraft–Chaitin construction give precisely this limiting weight. A request of dyadic mass $2^\kappa\Delta$ therefore eventually increases the halting approximation by at least $\Delta$ from the stage of request. As in §5.4 truncate requests that would exceed mass one, and use the recursion theorem and Kraft–Chaitin theorem to obtain the indices. The estimates below preclude truncation.

For functional $e\ge0$ put $k_e=\kappa+e+3$. Choose $p$ strictly increasing with $e$, above the construction minimum, and $m$ so that with $r=J(m)+k_e$,

$$
2^r<N_g(p),\qquad
2^r+\widehat F_h(s(p+c_1))<2^{m-1}.
$$

These are effective tests, with integer upper bounds as in §5.2. For existence, take arbitrarily large $m$ with $J(m)\le (C-\epsilon)B_a(m)$ for some fixed $\epsilon>0$, and the first admissible $p$ with $N_g(p)>2^r$. As $J(m)\to\infty$, equation (4) applied at $p$ and $p-1$ gives $p\log p\sim J(m)/\rho_g$. Set

$$
x_m=\left(\frac{\log m}{\rho_h\alpha\log\log m}\right)^{1/a}.
$$

Then $x_m\log x_m\sim C B_a(m)/\rho_g$. Hence $p\le(1-\delta)x_m$ eventually on this subsequence for some $\delta>0$. Since $\rho_h\alpha a x_m^a\log x_m\sim\log m$, we get

$$
\log\log \widehat F_h(s(p+c_1))\le (1-\delta')\log m
$$

for some $\delta'>0$. Also $r=o(m)$. These give the second inequality. A search over pairs suffices without a modulus for any asymptotic.

Maintain a clopen set $S$ of already refuted oracles, initially empty, and start at $i=1$. In each round choose $n\ge n_{\min}(p)$ also at least five and more than two above **every previously demanded length** for words produced by this strategy. This maximum is available because those demands were finite and computed. For $M=M_{p,i}$ let $G$ consist of oracles outside $S$ on which functional $e$ answers no to $(M,n)$. Use increasing stagewise clopen approximations $G_j$ by bounded simulations.

* Once $\mu(G_j)\ge2^{-r}$, enumerate $(p,i,n)$ and obtain $z$. If it passes, adjoin $G_j$ to $S$ and advance $i$. Otherwise retain $i$. Start another round.
* While the measure is smaller, let $X_j$ consist of reals whose $I$-bits are in $G_j$, using terminating expansions at dyadics. If the current approximation to $\Omega$ lies in $X_j$, request an increase to the right endpoint of its half-open component and wait until that endpoint is reached. Other strategies proceed independently.

Success fixes the only passing word ever admitted for that index, so every newly excluded oracle is refuted. There are at most $2^r$ successes. A failure misses a profile with shortest representative length between $n-1$ and $\max D(z)$. The intervals are disjoint by the new choice of $n$. Thus failures number at most $\widehat F_h(s(p+c_1))$. Including a possible last unfinished round gives at most $2^{m-1}$ rounds.

For completeness, take any finite collection of requested increases in a round. Their intervals are disjoint and contained in the last corresponding $X_j$. In each dyadic cell of length $2^{-m}$ the proportion of $X_j$ is at most $2^{J(m)}\mu(G_j)<2^{-k_e}$ by conditioning on the fixed sampled bits. If the span of the intervals has length $L$, the sum of increases is at most $2^{-k_e}(L+2^{1-m})$. The spans over rounds have total length at most one. Multiplying by $2^\kappa$ gives at most $2^{\kappa+1-k_e}=2^{-e-2}$ in requests. This estimate applies up to and including a hypothetical first rejected request. The sum over $e$ is below one.

Every wait therefore ends. If functional $e$ decided the set from $\Omega_I$, the last round would have no passing word for its index, hence a correct negative answer with $\Omega_I$ outside $S$. Some fixed clopen stage then contains $\Omega_I$, and its preimage contains a neighborhood of the nondyadic $\Omega$. A late increase must cross the right edge of a smaller such neighborhood, contradicting convergence from below. This proves nonreducibility.

Finally the even positions satisfy the upper hypothesis and give an incomplete oracle by §2.3. Positions $2^{2^j}$ for positive integers $j$ satisfy the lower hypothesis, which excludes decidability. $\square$

## Endpoints and quantifiers

For $g\ge2$, existence alone remains c.e.-complete by Lemma 3 applied to all integers at least five if a given program halts, and to the empty set otherwise. For the fixed resulting budget, sufficiently large catalogue words cover every profile. Exact selected length is decidable by bounded search. With $g\ge2$ and $h=1$ the run question is c.e.-complete for any computable $s$ by the singleton fixed point of §4.3 with the representative bound evaluated at $s(q)$. With $g=1$ and $s(q)\ge q$, Proposition 2 applies because passing implies own-length coverage at budget $q$ and a factor-dense language contains a word covering all profiles at any fixed budget. This gives decidability for finite demands. We make no corresponding assertion for $g=1$ and smaller budgets.

If instead every positive length is demanded, for $h\ge2$ and computable $s(q)\to\infty$ the run question has degree $\mathbf 0'$ for every $g$. As in §6, the halting oracle first identifies the realizable profiles and then decides existence. Conversely, pad an all-accepting machine until its observer budget covers the two tests of Lemma 4 for a given program. Selection exists by concatenation. Its run bounds the program's halting time if finite, by applying those tests to the padded halting record at twice its length. Even an infinite subset of positive instances suffices, since the machine sizes there are unbounded. In particular, no computable finite list rule above, however fast its maximum grows, reaches this degree for $g,h\ge2$ and the power budgets of the theorem.
