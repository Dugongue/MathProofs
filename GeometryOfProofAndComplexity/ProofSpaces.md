# Which shapes can mathematical provability have?

Fix a consistent computably enumerable theory $T$ extending Peano arithmetic in the language of arithmetic. We use classical logic. Consistency suffices. We do not assume that every theorem of $T$ is true in the standard natural numbers.

For a uniform sequence of sentences $A_i$, a point $x$ in Cantor space $2^{\mathbb N}$ chooses $A_i$ when $x(i)=1$ and $\neg A_i$ when $x(i)=0$. Let $K_T(A)$ consist of choices consistent with $T$. For a finite partial assignment $\sigma$ write $[\sigma]$ for its cylinder and $D_\sigma(A)$ for the conjunction of the corresponding signed sentences, in increasing order of indices. Put $D_\varnothing=\top$.

An effectively closed set $K$ is specified by an enumeration of cylinders whose union is its complement. Write $U_t$ for the finite union printed through stage $t$, retaining all earlier cylinders. Use a fixed step convention so that bounded simulation is primitive recursive. Define the exclusion time
$$
h_K(\sigma)=\min\{t:[\sigma]\subseteq U_t\},
$$
with value infinity if there is no such stage. This number depends on the presentation. By compactness it is finite exactly when $[\sigma]\cap K$ is empty.

## 1. Realization with proof delays

**Theorem.** The spaces $K_T(A)$ for uniform sequences of true $\Pi^0_1$ sentences have the following exact classification.

* If $T$ is $\Sigma^0_1$-sound, they are all effectively closed sets containing the all-ones point.
* If $T$ proves a false $\Sigma^0_1$ sentence, they are all nonempty effectively closed sets.

The first list is realizable over **every** consistent $T$ as above, uniformly in the enumeration of the open complement. For the larger list supply also a specific false $\Sigma^0_1$ theorem. There is no claim of deciding which case holds. In each realization, for every finite pattern
$$
T\vdash\neg D_\sigma(A)\quad\Longleftrightarrow\quad
[\sigma]\cap K=\varnothing ,
$$
and every tagged proof $p$ of this exclusion satisfies
$$
|p|\ge h_K(\sigma).
$$

Here a tagged proof consists of the pattern and an ordinary finite derivation with that exact conclusion. For a computably enumerable theory, uses of enumerated axioms carry finite witnesses to their enumeration. Use a fixed finite alphabet and a primitive recursive checker. The delay statement concerns this specified proof encoding. The proof does not identify stage number with proof length.

**Necessity.** Inconsistency has a finite witness, so excluded cylinders are enumerable. There is at least one consistent choice, since at every finite stage at least one sign preserves consistency, and a contradiction uses only finitely many premises. If $T$ is $\Sigma^0_1$-sound it cannot refute a finite conjunction of true $\Pi^0_1$ sentences. The negation would be a false $\Sigma^0_1$ theorem. Thus all ones is present in that case.

### The first event

Fix a nonempty effectively closed $K$. In the version with the promise that it contains all ones, use no auxiliary event. In the version with a supplied false theorem, always use the auxiliary event, regardless of whether all ones belongs to $K$. For this second version take the supplied false sentence $\exists m\,R(m)$ proved by $T$, with a primitive recursive witness test represented in PA. Its auxiliary event at stage $t$ is that some $m\le t$ passes. This event never actually occurs, although in the second case $T$ proves that a stage with the event exists.

For a candidate one-variable formula with code $c$, use its numeral instances in $D_\sigma(c)$. At stage $t$ inspect the finite set of tagged strings of length exactly $t$. A **premature exclusion** is a verified $T$-proof of $\neg D_\sigma(c)$ with $[\sigma]\not\subseteq U_t$. Both the proof check and the cylinder test are primitive recursive. Coverage by a finite union is tested by refining to the finitely many coordinates mentioned.

An event means a premature exclusion or the auxiliary event. Define a binary sequence $x_{c,t}$ by the following finite choices.

1. If there is a premature exclusion, take the first in a fixed order. Choose an extension of its pattern outside $U_t$, using the lexicographically least assignment on the coordinates involved, then zeros elsewhere.
2. Otherwise take the largest $s\le t$ for which $U_s$ is not the whole space, and choose a point outside $U_s$ by the same finite convention. If there is no such $s$, use all ones.

The second clause handles even a stage at which arithmetic might regard the enumeration as covering the whole space. The only uniform property we need is provable in PA by finite Boolean reasoning. For each fixed $b$ with $U_b$ proper, PA proves
$$
t\ge b\quad\Longrightarrow\quad x_{c,t}\notin U_b .
$$
Indeed in the second clause the largest eligible stage is at least $b$, and the first clause avoids the even larger union $U_t$. The fact that this particular $U_b$ is proper has a finite witness. No proof of the nonemptiness of $K$ inside the theory is needed.

### The sentences

Write $\operatorname{First}(c,t)$ for the bounded test that stage $t$ has an event and all smaller stages lack one. By the parameterized diagonal lemma choose a single $\Pi^0_1$ formula $A(i)$ such that PA proves
$$
A(i)\ \longleftrightarrow\
\forall t\bigl(\operatorname{First}(\ulcorner A\urcorner,t)
\ \Rightarrow\ x_{\ulcorner A\urcorner,t}(i)=1\bigr).
$$
For clarity, use primitive recursive substitution to send a two-variable formula code $u$ to the code after substituting the numeral for $u$ into its first variable. Use that code in the displayed right side with free variables $u,i$, and then substitute this formula's own code for $u$. All stage predicates and bit selections are primitive recursive with PA-provable totality. The right side says that no finite trace witnesses a first event selecting bit zero, so the construction has a universal arithmetic presentation. The diagonal substitution preserves it. Use $A_i=A(\bar i)$.

**No premature exclusion occurs.** If one did, take the least actual event stage $t$. The auxiliary event is false in the natural numbers. A selected proof therefore refutes a pattern $\sigma$ extended by $x_{\ulcorner A\urcorner,t}$. PA verifies the concrete first event and its selected bits by finite checks and proves uniqueness of the first event. By the fixed point it proves all the signed instances in that pattern, including the negative ones when the bit is zero. This contradicts consistency of $T$. There is thus no actual event at all, making every $A_i$ true. This also gives the length bound for every exclusion proof.

**Every genuinely excluded pattern is refuted.** Fix $b$ such that $[\sigma]\subseteq U_b$. PA verifies absence of all events at stages below $b$ by finitely many checks. The union $U_b$ is proper since $K$ is nonempty. Any first event must therefore give a point outside $U_b$ and hence incompatible with $\sigma$. In PA the occurrence of a first event implies $\neg D_\sigma(A)$ by the fixed point. In the auxiliary case $T$ proves existence of a first event by least number reasoning. Without the auxiliary event, the remaining case of no event implies all the relevant $A_i$. This too excludes $\sigma$, since the all-ones point belongs to $K$. In both cases $T\vdash\neg D_\sigma(A)$.

Together the two arguments give the asserted equivalence for every cylinder. Finite character of proofs then gives equality of the full spaces.

## 2. One family of assumptions supporting every effectively open provability region

Enumerate all effectively open sets $V_e\subseteq 2^{\mathbb N}$ uniformly. On two interleaved sets of coordinates form
$$
K=\{(x,y):\ \forall e,\ x\in V_e\Rightarrow y(e)=1\}.
$$
This set is effectively closed, since a violation is a finite open witness together with a zero bit. It contains all ones. Apply the theorem once, writing the resulting true $\Pi^0_1$ sentences as $A_i$ for the input coordinates and $B_e$ for the outputs.

For any finite or infinite partial assignment $\pi$ to the input coordinates, let $T_\pi$ add the indicated signed instances of $A_i$. Write $[\pi]$ for the set of total extensions. Every $T_\pi$ is consistent since one can always take all outputs true. For disjoint finite sets $E,F$ of outputs,
$$
T_\pi+\{B_f:f\in F\}\ \vdash\ \bigvee_{e\in E} B_e
\quad\Longleftrightarrow\quad
[\pi]\subseteq\bigcup_{e\in E} V_e .
$$

Indeed a point outside the union permits zeros on $E$ and ones elsewhere. Conversely if the disjunction were unprovable, adjoining all its negated terms would be consistent, and one could complete the signs one at a time to obtain such a point. The same conclusion for the empty disjunction means consistency of the premises.

In particular, at a total assignment $x$ the outputs with $x\in V_e$ are provable and **all remaining outputs are jointly independent**, in the sense that every pattern of their signs is consistent with the premises. Even for a partial assignment no output is refutable, since all outputs may be one. Thus every effectively closed subset of Cantor space occurs as the independence region of a true universal sentence over the same fixed family of switches.

For finite $\pi$, tag the exclusion of the combined pattern setting $E$ to zero and $F$ to one. At stage $t$ use as bad cylinders the violations enumerated in the first $t$ simulation steps. That combined cylinder is covered exactly when $[\pi]$ is covered by the corresponding finite approximations to the $V_e$ for $e\in E$. For the reverse implication choose the other output bits to be one. The length bound therefore measures the first stage at which these alternatives jointly cover the allowed inputs.

### A finite geometry of implications

As another application let $\preceq$ be any computably enumerable preorder on the natural numbers. Require $x(i)=1$ to imply $x(j)=1$ whenever $i\preceq j$. The permitted assignments form an effectively closed set containing all ones. Its true universal sentences satisfy
$$
T\vdash A_i\to A_j\quad\Longleftrightarrow\quad i\preceq j .
$$
For the converse, if $i\not\preceq j$ the characteristic function of the upward closure of $i$ separates the two coordinates. No effective procedure for finding that point is assumed.

## 3. From exclusion times to area

For each finite pattern, launch the [fixed filling complex](README.md) on a program that guesses a tagged exclusion proof one symbol per guessing step, checks it and accepts just on success. Each guessed symbol costs at least one rule of positive weight. The minimum area identity now gives
$$
[\sigma]\cap K=\varnothing
\quad\Longleftrightarrow\quad
\text{a finite positive filling exists},
\qquad
\operatorname{area}_{\min}\ \ge\ h_K(\sigma).
$$
The inequality also holds over the reals. It uses an explicit proof as witness. It is not an assertion about the shortest possible decision by a different program.

For instance enumerate the cylinder $x(e)=0$ exactly when program $e$ halts on its own index. The resulting $K$ contains all ones. A tagged proof excluding that cylinder exists precisely in the halting case, with length at least its first exposure stage. No computable function of $e$ bounds all finite exclusion lengths, since a bounded search would decide halting. The same is true for the finite positive areas using this checker.

For background on independent universal statements and arithmetic possibilities, see [Hamkins, *The modal logic of arithmetic potentialism and the universal algorithm*](https://arxiv.org/abs/1801.04599). The first-event construction above gives the prescribed closed set and the presentation-sensitive delay simultaneously.
