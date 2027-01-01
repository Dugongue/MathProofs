# A random sequence of halting probabilities through a well-order

[OpenAI, IV, Corollary 17.4](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf) gives a sequence whose finite subvectors are random but whose full tail fails a product randomness test. The targets there keep probabilities uniformly away from the endpoints. We give different targets for which the entire sequence passes, even through limit stages.

Use the [compact set](Calibration.md) and the [stages](Spectrum.md) of a computably presented nonempty well-order $L$. Write $A'$ for the halting set of $A$.

**Theorem.** One can choose a uniform sequence of power tests, one at each stage $a$, with conditional probabilities $x_a$ such that

1. $x_a$ is the halting probability of a universal prefix-free machine relative to $J_a$.
2. The whole point $x$ is Martin-Löf random for product Lebesgue measure relative to arithmetic truth $B$.
3. For every $a$, $B$ joined with the entire prefix strictly before $a$ has degree $J_a$. Including $a$ gives degree $J_a'$. The remaining sequence from $a$ onward is product random relative to $J_a$.

One can make the actual events independent. Alternatively one can realize the same list by nested cuts in the order of their **numerical probabilities**. Randomness of the list of probabilities and independence of events are different properties.

## Avoid one open set

In the product cube choose a $B$-effectively open set $U$ of measure at most $1/4$ covering every point that fails Martin-Löf randomness relative to $B$. To construct it, list all relative enumerations of sequences of open sets. For index $e\ge0$ use component $e+4$ and admit rational open cylinders only while their finite union has measure at most $2^{-e-3}$. A genuine test has component measure at most $2^{-e-4}$ and suffers no truncation. The sum of the budgets is $1/4$. Finite rational unions have exactly computable volume.

Assign stage $a$ the rational increment $\epsilon_a=2^{-a-4}$, using its natural number label. Put

$$
r_a=\tfrac14+\sum_{b<_L a}\epsilon_b,\qquad t_a=r_a+\epsilon_a .
$$

These numbers are uniformly computable since the omitted numerical tail is geometric. All are below $1/2$. At entry to $a$ maintain that the section of $U$ after fixing earlier coordinates has measure at most $r_a$ in the remaining coordinates. For a proposed value $v$ at $a$, let $f_a(v)$ be the section measure over the strictly later coordinates. Its integral is at most $r_a$. Hence the closed set

$$
D_a=\{v:f_a(v)\le t_a\}
$$

has length at least $1-r_a/t_a=\epsilon_a/t_a$. The strict upper level set of $f_a$ is effectively open relative to the earlier coordinates and $B$. Indeed finite lists of basic rectangles witnessing strict excess suffice. Certify their earlier-coordinate restrictions and intersect their current-coordinate intervals, checking the union volume in future coordinates. Open sets are exhausted by finite subunions.

At a limit cut, approximate $U$ by any finite union of its basic cylinders. Only finitely many of the fixed coordinates occur there. Its section measure is unchanged after the last such coordinate has been fixed, and hence bounded by the budget at the limit. Supremizing over finite unions proves the invariant, including at the final cut. This argument also covers cylinders involving no earlier coordinate. At the end a section on the empty product has measure zero or one. Its budget is below one, so the resulting point avoids $U$.

## Choosing a universal probability inside the closed set

Work at $a$ assuming the earlier coordinates are uniformly computable from $J_a$. Fix a universal oracle prefix-free machine $V$ and write $M_a$ for its halting probability with that oracle. Set $d_a=\epsilon_a/4$ and

$$
h_a(t)=|D_a\cap[0,t]|,\qquad
x_a=\min\{t:h_a(t)\ge d_a M_a\}.
$$

The function $h_a$ is continuous. Its terminal value is greater than $2d_a$, so the minimum exists, has equality and belongs to $D_a$. An interior point of a complementary interval could not be the first crossing. Moreover $1-x_a\ge d_a$ by the remaining length in $D_a$.

The rational strict lower cut of $x_a$ is enumerable in $J_a$. For $0\le q\le1$,

$$
q<x_a\quad\Longleftrightarrow\quad h_a(q)<d_aM_a.
$$

The left side of the inequality on the right is upper enumerable because $D_a$ is effectively closed in $J_a$. Also

$$
x_a=d_aM_a+|[0,x_a)\setminus D_a|.
$$

The second summand is left enumerable in $J_a$ by the lower cut just proved. Reserve one prefix of weight $d_a$ for $V$ and allocate dyadic increments of the second summand outside it by IV, Lemma 3.1. There is room since $x_a\le1-d_a$. This gives a universal machine of total weight $x_a$.

## Uniformity and the degrees

To compute an earlier $x_b$ from $J_a$, use the column $J_b'$ to decide its lower cut. The search defining that cut uses $J_b$ and invokes the same procedure for still earlier coordinates. A single recursive oracle procedure suffices. In a jump query the program being submitted calls that procedure with a smaller stage as parameter. Well-founded induction verifies the lower enumerations and their uniformity. In particular the [spectrum theorem](Spectrum.md) applies to one uniform family of tests.

For the reverse reduction the prefix reserved for $V$ is known uniformly. Given $J_b$ and $x_b$, enumerate the constructed machine until the missing weight is less than the weight of the reserved simulation of a specified program. If that program has not halted it never will. Taking $V$ with an explicit prefix for an interpreter of the ordinary oracle halting problem gives $J_b'$ uniformly. Thus from $B$ and the previous reals we compute any requested column recursively, answering calls to strictly earlier columns by the same method. Every such call terminates by induction. This proves the prefix degree identities. The final tail assertion follows by splitting the computable coordinate sets at $a$ and using IV, Lemma 3.4 on their interleaved binary expansions. Dyadic exceptions form an effective null set.

The column construction in the spectrum theorem now gives independent word laws whose success probabilities are exactly $x_a$. The cuts $F(u)<x_a$ give the nested version. Every finite sublist of the probabilities is algebraically independent over the $B$-computable reals by the polynomial null-set argument in IV, Corollary 17.4.
