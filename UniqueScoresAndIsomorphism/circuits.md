# Predicting a witness bit by a nonnegative count

## 1. The question

Fix an NP verifier $V(x,w)$ with polynomially bounded, polynomial-time computable witness length $p(x)$. Use fixed-length binary witnesses with unique padding. Write
$$
 E_V=\{(x,z)\mid z\text{ is a prefix of some accepted witness on }x\}.
$$
Call a prefix live if it belongs to this extension language and dead otherwise. Overlong or malformed queries are rejected.

A #P function counts accepting paths. GapP consists of differences of two such functions and SPP consists of languages with GapP characteristic functions. See [Fenner, Fortnow and Kurtz](https://www.sciencedirect.com/science/article/pii/S0022000005800248). UP and FewP bound accepting multiplicity by one and by a polynomial, respectively. Use the following notation for language classes.

* $\mathcal M$ has an NP verifier with polynomial-time computable scores in $\{0,\ldots,K(|x|)\}$ for a polynomial $K$. Each positive input has a unique highest-scoring accepting witness.
* $\mathcal B$ has an NP verifier and one #P count $m(x,z)$ on all proper witness prefixes. If only child one is live, $m=1$. If only child zero is live, $m=0$. Otherwise the count is unrestricted.
* $\mathcal D$ has #P counts $a,b$ with $a-b=1$ on positive inputs and $a=b=0$ on negative inputs.
* $\mathcal E$ has an NP verifier $V$ with $E_V\in\mathrm{SPP}$.

The notation is local. For related unique optimization in logspace see [Pavan, Tewari and Vinodchandran](https://arxiv.org/abs/1001.2034). No priority claim is made.

If testing $m>0$ were required to be in P, the corresponding class would equal P. Follow child one on a positive test, child zero otherwise, and verify the final witness. A live prefix stays live. Conversely a P language needs only one possible witness.

## 2. Exactly what vanishing on dead prefixes buys

**Theorem 1.** The following requirements are equivalent.

1. The language belongs to $\mathcal M$.
2. It has a $\mathcal B$ representation with $m(x,z)=0$ whenever child one is dead.
3. It has a $\mathcal B$ representation with $m(x,z)=0$ whenever $z$ is dead.
4. It has a $\mathcal B$ representation with $m(x,0^j)=0$ on dead proper prefixes consisting entirely of zeros, including the empty prefix.

**From scores to counts.** Pad the original witness length $p$ to at least one. Begin in phase $r=0$. Guess a witness of score exactly $r$ one bit at a time. Immediately after **each** bit, including the last, read a flag.

* A zero discards the entire guess and starts phase $r+1$, rejecting if this exceeds $K$.
* A one continues, or after the last bit checks acceptance and exact score $r$, then requires zero padding.

Use total length $2p(K+1)$. A restart has an accepting continuation precisely when a higher score occurs among accepted witnesses. Every higher phase can be reached by repeated immediate restarts. Thus the language is unchanged.

Before guessing a bit with current guess $u$, count the original accepting witnesses of score $r$ extending $u1$. Before reading a flag with current guess $v$ including the last guessed bit, count those of score $r$ extending $v$. On failed or padding prefixes count zero. This is one #P function by deterministic parsing. A positive count always gives an accepting continuation through child one with no further restarts.

If a higher score occurs, both bit children are live via the next flag. At a flag, child zero is then live. The only possible forced value is zero when child one is dead, already guaranteed. Otherwise no restart can succeed and there is at most one accepted witness of score $r$. The two counts are then exactly the indicators of liveness of child one. This proves 2. Clearly 2 implies 3 and 3 implies 4.

**From zero prefixes to scores.** Under 4 offer a single special witness of score $p+1$ if $0^p$ is accepted. Also offer one witness of score $j$ for each accepting path counted by $m(x,0^j)$, $0\le j<p$. Encode the alternative, index and path uniquely. On negative inputs every count vanishes. If the special witness is present it is the unique maximum. Otherwise on a positive input take the largest $j$ with $0^j$ live. Only child one is live there, so the count is one. All larger indices give zero. This proves 1. $\square$

Consequently $\mathrm{FewP}\subseteq\mathcal M\subseteq\mathcal B$. For FewP guess a nonempty sorted tuple of distinct accepted witnesses within the polynomial bound and score by its length. The tuple of all witnesses is the unique maximum.

The apparent repair of multiplying $m$ by the number of completions through child one kills spurious counts but may destroy a required one. A verifier accepting all strings beginning with one has only one live child at the root and can have exponentially many accepted completions.

## 3. Extension queries and exact signed counts

**Theorem 2.** For every $\mathcal B$ representation $(V,m)$ the entire language $E_V$ belongs to $\mathcal B\cap\mathcal D$. In particular
$$
 \mathcal B\subseteq\mathcal D\cap\mathcal E
 \subseteq\mathrm{NP}\cap\mathrm{SPP}.
$$

**Proof.** On input $(x,z)$ guess the remaining suffix and use $m(x,zu)$ at a suffix prefix $u$. This proves membership in $\mathcal B$ and preserves conditions 2 and 3 of Theorem 1.

At each proper prefix $u$ give the zero and one edges weights $1-m(x,u)$ and $m(x,u)$ respectively. Starting at $z$, sum the products of edge weights over all accepting continuations. The sum is exactly $[(x,z)\in E_V]$. At a leaf this follows by the empty product convention. Two dead children contribute zero, two live children contribute one since weights sum to one, and a sole live child has weight one.

Guess an accepted completion. For each one edge choose a positive path counted by $m$. For each zero edge choose either a distinguished positive term or a negative path counted by $m$. Multiply the signs. All path choices together have polynomial length. Counts of positive and negative terms give the required #P functions. On a dead prefix both vanish because no completion can be guessed. Taking the empty prefix gives $\mathcal D$ for the original language. Every $\mathcal D$ language is in NP by positivity of its first count and in SPP by subtraction. $\square$

Allowing **GapP** in place of #P for $m$ gives exactly $\mathcal E$. The same expansion works with signed terms. Conversely the GapP indicator of $(x,z1)\in E_V$ supplies the desired count. Thus $E_V\in\mathcal D$ whenever $E_V\in\mathrm{SPP}$.

For $\mathcal M$ one can choose a verifier with $E_V\in\mathcal M$ using Theorem 1 before taking suffixes. The choice matters. A verifier can always accept a special witness beginning with zero at score one and allow arbitrary NP witnesses beginning with one at score zero. The language is trivial, yet the prefix one asks the chosen NP question.

**One-bit comparison.** Suppose a #P function on pairs of formulas gives one when only the right is satisfiable, zero when only the left is, with no other conditions. Then every NP verifier has a $\mathcal B$ count. Encode completion through the two child prefixes by Boolean formulas for the verifier computations. Conversely, a $\mathcal B$ count for the ordinary ordered assignment verifier gives such a comparison by introducing a first bit that selects the formula to satisfy. This fixed-verifier requirement differs from asking for some $\mathcal B$ verifier for SAT. The latter suffices for $\mathcal B=\mathrm{NP}$ by composing with polynomial-time many-one reductions, but could use an entirely different witness representation.

## 4. One oracle separating both endpoints

**Theorem 3.** There is an oracle $A$ with
$$
 \mathrm P^A\subsetneq\mathrm{UP}^A\subsetneq\mathrm{FewP}^A
 \subsetneq\mathcal M^A\subseteq\mathcal B^A
 \subseteq\mathcal D^A\cap\mathcal E^A\subsetneq\mathrm{NP}^A .
$$
Moreover one language in $\mathcal M^A$ resists bounded-error randomized polynomial time even with direct access to $A$ and any one fixed $\mathrm{FewP}^A$ language.

**Proof.** Use four disjoint fixed-length tags. Each tag gives a unary language accepting $1^n$ when at least one of the $N=2^n$ tagged strings of length $n$ after the tag is marked in $A$. Call the tagged positions a slice. Interleave the following tasks over all machine descriptions with explicit polynomial clocks and purported polynomial ambiguity bounds. Choose $n$ large enough that the slice is fresh. Hold other unsettled entries empty and freeze everything through the maximum query length after the stage, including the slice itself. For nested computations include every possible subquery within the clocks. Thus the failures persist. Unused slices stay empty.

**First tag.** Allow at most one mark, giving a UP language. A deterministic candidate accepting on the empty slice fails there. Otherwise insert a mark it never queries.

**Second tag.** Allow two marks, giving a FewP language. If an unambiguous candidate answers correctly on empty and all singletons, select an accepting path for each singleton. Each probes its own mark since empty rejects. Some two marks do not probe each other through their selected paths, as at most $Nt$ ordered pairs are probed for a polynomial clock $t$, fewer than the unordered pairs. Marking both preserves two distinct accepting paths.

**Third tag.** Divide positions into $R=2^{\lfloor n/2\rfloor}$ equal blocks by initial bits. Permit empty, a singleton, or one mark in every block. Score a marked string by the number of leading zeros. In a full placement the unique maximum is in the all-zero prefix block, proving membership in $\mathcal M^A$.

Fix a randomized machine with direct access to $A$ and a second oracle giving existential answers of a candidate FewP machine. Let $t,b$ polynomially bound the latter's time and claimed ambiguity over all relevant query lengths. If any legal placement breaks the bound on any such query, fix that placement. Otherwise fix a query. If accepted on empty, it remains accepted on a random singleton except with probability at most $t/N$. If rejected on empty, let $\delta$ be the fraction of singletons accepted. Choose an accepting path for each accepted singleton. Sample a full placement independently uniformly within blocks. The expected number of selected marks with chosen paths is $R\delta$. Conditional on selection, any such path is spoiled by another mark with probability at most $tR/N$. Surviving paths are distinct since each queries its own unique positive position in the slice. Thus
$$
 b\ge R\delta-RtR/N,\qquad \delta\le b/R+tR/N.
$$
Fix the outer random bits. Any first change from inserting a uniform singleton occurs on the empty-slice transcript. A union bound over polynomially many queries, including direct probes with change probability $1/N$, bounds the chance of change by $o(1)$. Averaging over coins, acceptance on empty and on a uniform singleton differs by $o(1)$, incompatible with error at most $1/3$ on every placement. Settle a failing placement. This also excludes FewP membership since access to the language itself would suffice.

**Fourth tag.** Permit arbitrary subsets. With other entries fixed, the parity of accepting paths of a machine running in time $t$ is a polynomial of degree at most $t$ over the binary field in the slice bits. Each accepting transcript contributes a product of the queried bits or their complements for its prescribed answers. Reduce powers by the Boolean identities. Nonemptiness has multilinear polynomial $1+\prod_{i=1}^N(1+X_i)$ of degree $N$. Uniqueness follows by taking both restrictions of each variable successively. Thus for large $n$ some placement defeats each parity machine. Since a GapP difference modulo two equals the sum modulo two, SPP is contained in parity polynomial time. All previous inclusions relativize. $\square$

The oracle leaves open whether the freedom on dead prefixes can be removed by changing the verifier. The all-zero prefixes of Theorem 1 give a necessary and sufficient target for such a transformation.
