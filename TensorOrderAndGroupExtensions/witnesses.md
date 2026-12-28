# Four oracle outcomes for abelian groupy witnesses

## Statement

Write $\mathcal A$ for the languages with abelian groupy witnesses in [Fortnow and Grochow, Definition 4.7 and Open Question 4.11](https://arxiv.org/pdf/0907.4775#page=9). A polynomial-time verifier accepts a set of strings of one polynomially bounded length. On positive inputs this set must be a subgroup, possibly with its identity deleted, of an abelian group with polynomial-time domain test, generators and operation $(x,y)\mapsto xy^{-1}$. On negative inputs no group promise is made. Let $\mathcal E$ denote the special case of the full binary vector space with its standard basis, with witnesses precisely the nonzero vectors of a subspace. A verifier with at most one accepting witness can prefix that witness with a one. Thus
$$
  \mathrm{P}\subseteq\mathrm{UP}\subseteq\mathcal E
  \subseteq\mathcal A\subseteq\mathrm{NP}.
$$

**Theorem.** Each row of the table holds relative to some oracle. In every row $\mathrm P\ne\mathrm{NP}$. The first question asks for an NP-complete language in $\mathcal A$. The second asks for a language in $\mathcal A$ outside UP.

| First | Second | Properties of the oracle |
| --- | --- | --- |
| Yes | Yes | $\mathcal E=\mathrm{NP}$ and $\mathrm{NP}\not\subseteq\mathrm{FewP}$ |
| Yes | No | $\mathrm P\ne\mathrm{UP}=\mathrm{NP}$ |
| No | Yes | $\mathrm P=\mathrm{FewP}\subsetneq\mathcal E$ and $\mathrm{NP}\not\subseteq\oplus\mathrm P$ |
| No | No | $\mathrm P=\oplus\mathrm P\ne\mathrm{NP}$ |

The answers hold even if both questions use $\mathcal E$. Positive completeness statements use polynomial-time many-one reductions. Negative ones exclude polynomial-time Turing completeness. For each oracle the bounded acceptance problem for polynomially clocked nondeterministic oracle machines, with unary clock, supplies the usual NP-complete language.

These are relativized conclusions. Even the additional equality $\mathrm{P}=\mathrm{FewP}$ together with $\mathrm{P}\ne\mathrm{NP}$ allows either answer to the second question. In particular no argument valid verbatim relative to all oracles resolves either unrelativized question from $\mathrm P\ne\mathrm{NP}$ alone.

The two rows with a negative answer to the second question use classical collapse patterns. See [Rackoff](https://doi.org/10.1145/322290.322306), [Fortnow and Rogers](https://lance.fortnow.com/papers/files/sep.pdf) and [Beigel, Buhrman and Fortnow](https://cis.temple.edu/~beigel/papers/bbf-oracle-tr.html). We include constructions to isolate what changes when an oracle column can hold an entire subspace.

## 1. A signed test for the negative completeness statements

Here is the abelian specialization of signed subgroup selection. We give the details so that the upper bound used for the table requires no assertion about arbitrary matrix or solvable groups.

A signed test sums polynomial-time weights in $\{-1,0,1\}$ over polynomial-length guesses and returns the exact integer bit. Such tests are closed under complement by subtracting from one. They support products of polynomially many independent factors and deterministic adaptive procedures using a fixed family of tests. For the latter guess a complete answer transcript and multiply the indicated bits or complements. The first wrong answer kills that transcript even if it leads to off-promise queries. Use unique padding and polynomial caps throughout. A fixed number of levels of these constructions still has polynomial witness length.

On correct group data choose the identity by the operation on any supplied generator, or, for an empty generating list, guess the unique valid group element. Build a fixed cyclic series by adjoining the generators in order. At each stage guess the relative order $h$ of the next generator $g$ and its sorted prime factorization, verified by primality and multiplication. Check that $g^h$ belongs to the previous subgroup and $g^{h/p}$ does not for each prime $p\mid h$. With correct previous orders, membership is the number of exponent words giving the target, using the previous generators with exponents in the half-open intervals from zero to their relative orders. This is a bit by uniqueness of successive cyclic coordinates. The first wrong order therefore gives zero signed weight. Orders have at most one more bit than the element encoding length. Split each cyclic step into prime steps by adjoining successive powers of $g$ of increasing relative order using the sorted prime factors.

In the resulting ordered prime series, read coordinates from the top quotient down. An element's coordinates are uniquely guessed by verifying the product. The first nonzero coordinate of any nonidentity element is called its leading position. At each possible leading position of a subgroup choose an element with digit one there and zeros at all later such positions. It exists by normalization and clearing in increasing position order. It is unique since the first difference of two such choices would give an element leading at a forbidden position. The chosen elements generate by successive clearing. Verify any proposed list by its leading positions, its cleared digits and the requirement that raising each element to its pivot prime gives a product of later elements, tested by clearing. This suffices since the group is abelian and ordered products reduce to the indicated exponent ranges. Every nonzero reduced product leads at one of the listed positions. Thus each subgroup has one verifiable code and inclusion is tested on the listed generators.

Adjoin the identity to the witness set, obtaining a subgroup $H$. Sum over all strictly ascending chains
$$
 S_0<S_1<\cdots<S_j\le H
$$
with sign $(-1)^j$ and require $S_0$ nontrivial. The inclusion in $H$ uses the verifier on generators. The chain length is at most the encoding length. For fixed $S_0<H$, appending or deleting $H$ cancels every term. The sum tests $H\ne 1$. Take the Boolean disjunction with acceptance of the identity. This gives a signed test $D(V)$ of nonemptiness, correct for valid group data.

Keep the ambient data fixed and use $D(V)-D(0)$, accessing the verifier only by evaluation. On positive inputs the subtracted value is zero. On negative inputs the evaluations are identical, even for malformed group data. If the common witness length is unknown, sum these differences over the polynomially many possible lengths, using the verifier restricted to the chosen length. Only a length with an actual witness contributes. This proves the relativizing inclusion $\mathcal A\subseteq\mathrm{SPP}$. A polynomial-time Turing reduction to an $\mathcal A$ language still gives a signed test by the transcript argument. Reducing modulo two gives a parity test. In particular $\mathrm{NP}\not\subseteq\oplus\mathrm P$ rules out the first question's completeness property.

## 2. Coding conventions

Oracles are built by fixing successively longer finite prefixes, where a prefix includes all addresses up to a length bound. Use disjoint tags for root slices, free slices and coding columns. A root slice at parameter $n$ consists of the addresses $R(n,v)$ with $v\in\mathbb F_2^n$, encoded by a fixed tag followed by $v$. Its positive addresses are the nonzero vectors of a subspace, possibly zero-dimensional. Thus
$$
 L_R=\{1^n\mid\text{the root slice at }n\text{ is nonempty}\}
$$
belongs to $\mathcal E$. A free slice has the same format with no restriction. Its nonemptiness language belongs to NP.

Enumerate clocked oracle machines with explicit increasing polynomial clocks. A coding column for a machine $N_i$ and input $x$ has all addresses of the same length $s$, polynomial in $|x|$ for fixed $i$. Choose $s$ large enough that the computation takes at most $\sqrt{s}$ steps, and that the header with the machine index and $x$ fits in the first half. The vector index has $m=\lfloor s/2\rfloor$ bits. One may use even $s$ four times the square of the sum of header length, clock and a constant, with a self-delimiting padded header. A single-bit column instead uses a single padded address. A copy parameter in the header can put the entire row of a machine above any already frozen prefix. Nonaddresses are zero.

All rules below read only shorter addresses. A consistent prefix extends by assigning slices and then the required columns in increasing length order. Fixing all addresses through a machine's clock preserves all paths on the input in question. At a diagonal stage choose $n$ above the prefix, fill intervening lengths, and consider addresses through $q(n)$, a fixed polynomial dominating the diagonal clock and root length. Dependencies of coding columns at these lengths have only a constant number of steps before length falls below the root, by repeated square roots. This constant can depend on the diagonal machine.

## 3. Coding all of NP by subspaces

At every column $(i,x)$ of a nondeterministic machine, require the zero subspace if the machine rejects, and **any** positive-dimensional subspace if it accepts. Only nonzero vectors are marked. This guarantees $\mathcal E=\mathrm{NP}$ in every completion. We diagonalize $L_R$ against every proposed FewP machine with its polynomial ambiguity bound $b(n)$. We will use one baseline, several smaller positive worlds and one common larger positive world.

Take $n$ as above. Use identical data below the root length. In the unfrozen range take all other root slices empty. The baseline $B$ has empty root at $n$. Each of $k=b(n)+1$ worlds $Y_i$ has a line at that root. World $Z$ has a subspace of dimension $\lfloor n/2\rfloor$ there. Choose a uniform such subspace and conditionally independent uniform lines inside it. All choices in this proof concern finite probability spaces.

Process the remaining coding columns in increasing length order. At each, draw an independent line $U$ uniform in the column space, a uniform subspace $W$ of dimension $\lfloor m/2\rfloor$ independent of $U$, and conditionally independent uniform lines $U_i$ in $W$. These are fresh choices for this column. Its activity in each world means acceptance in that world as determined by shorter addresses. Inactive columns are zero. For active columns use the following rule.

| Activity in $B$ | $B$ if active | $Y_i$ if active | $Z$ if active |
| --- | --- | --- | --- |
| Active | $U$ | $U$ | $U$ |
| Inactive | — | $U_i$ | $W$ |

We need two estimates. In each, the probability for any fixed address through $q(n)$ is at most $2^{-\Omega(n)}$, uniformly over the indicated conditioning of positive probability.

1. Conditional on $B,Y_i$, a bit of $Y_j$ for $j\ne i$ differs from $B$ with at most this probability.
2. Conditional on $Y_i$, a bit of $Z$ differs from $Y_i$ with at most this probability.

For the first estimate the root claim follows by sampling a line inside a large subspace containing the given line. At a baseline-inactive column the chance that a specified vector belongs to $U_j$ is at most $1/(2^{\lfloor m/2\rfloor}-1)$ even if $W$ is known. At a baseline-active column, choose a fixed accepting path in $B$. If all its queried bits are preserved, the column stays active and its data agree exactly. A union bound over these queries proves the inductive step.

For the second estimate one can further condition on the baseline's activity and the previous data at the column under consideration. In a $Y_i$-inactive column the unused random line or subspace in $Z$ gives a specified nonzero bit with probability at most $2^{-\Omega(m)}$. In a $Y_i$-active column, if $Z$ remains active, its subspace is identical or a uniform larger subspace containing the visible line. For a specified vector outside that line the inclusion probability in the latter case is
$$
 \frac{2^{\lfloor m/2\rfloor}-2}{2^m-2}.
$$
The same estimate holds at the root with $m=n$. Loss of activity is bounded separately under the original conditioning on $Y_i$ by preserving an accepting path in $Y_i$ and applying the inductive bound to its queries.

For clarity, conditioning on the entire visible world in the second estimate does not disclose unused choices at earlier columns. Given all earlier data, the next visible column, if active, is a uniform line whether or not the baseline is active. Its activity depends only on the visible past. Thus the conditional law of the future visible columns depends only on their visible past. Likewise the pair $(B,Y_i)$ is generated from its own past and fresh independent choices without any $Y_j$ data. This justifies the local conditioning in both estimates. The errors at each dependency level are at most a polynomial factor times the preceding error plus $2^{-\Omega(n)}$, since all varying columns have $m\ge n/2-O(1)$. The constant depth makes the two estimates exponential.

If the diagonal machine accepts on $B$, rejects on any $Y_i$, or exceeds its ambiguity bound in any of these worlds, we can freeze a failure. Otherwise suppose it is correct and within bound in every possible world of the coupling. Choose the first accepting path in each $Y_i$ using fixed branch order. By estimate 2 all these paths persist with positive probability jointly in $Z$, in fact with probability tending to one. They are also distinct with probability tending to one. Each chosen path must query a bit differing from $B$, since $B$ rejects. Conditional on $B,Y_i$, estimate 1 bounds the chance that $Y_j$ gives the same changed answer there. A union bound over all pairs and all path queries suffices. Distinct persistent transcripts are distinct accepting paths in $Z$, because a fixed nondeterministic choice sequence determines a unique transcript in a fixed oracle. This exceeds $b(n)$. Freeze a failing world and proceed. This proves the first row.

For the second row restrict every active column and nonempty root to a line. This forces $\mathrm{UP}=\mathrm{NP}$. Use the baseline and one positive world with a uniform root line, sharing the same independently sampled line whenever a column is active in both. Conditional on the baseline a newly active column uses an unseen uniform line. A lost column requires changing a query on a fixed baseline accepting path. As above, each address changes with exponentially small probability. A deterministic diagonal machine therefore has the same transcript in two worlds with different root answers for some choice of the data. This proves $\mathrm P\ne\mathrm{UP}$.

## 4. Collapsing FewP while keeping the root language hard

For the third row use root slices and unrestricted free slices. Use only single-bit coding columns. A machine row is activated for a clocked nondeterministic machine with a claimed polynomial ambiguity bound if all completions of the current prefix satisfying earlier rules obey its bound on every input. If there is a violation, freeze one finite witness to it, including all the queries on enough distinct accepting paths. Otherwise activate a fresh copy of the row beyond the prefix and encode the acceptance bit on every input. Before activation all unused addresses for such copies are freely assignable. Upon activation the set of allowed completions shrinks, and every previously activated bound remains valid. Arbitrary choices of the remaining unrestricted addresses continue to extend by the shorter-query property. The resulting oracle has $\mathrm P=\mathrm{FewP}$ by enumeration. In the following diagonal stages set the unused addresses to zero within the range under construction.

Interleave these activations with diagonal stages against deterministic machines deciding $L_R$. At a stage only finitely many rows are active. Fix all free data and other slices, and vary just the root subspace $H\le\mathbb F_2^n$. Denote the resulting bit at address $a$ by $F_a(H)$. The step below protects even the acceptance columns, which might have no accepting path at the baseline.

**Stability lemma.** For each fixed dependency depth $d$ there are constants $c_d,\eta_d>0$ such that whenever $H\subseteq H'$ are a fixed subspace and a uniformly random superspace of prescribed dimension $\dim H'\le c_dn$, for every address $a$ of depth at most $d$,
$$
 \Pr[F_a(H)\ne F_a(H')]\le 2^{-\eta_dn}.
$$
Depth zero includes the root bits and fixed bits. In the range through $q(n)$, each varying coding bit has depth one plus the maximum depth of the shorter addresses available to its machine. The bound holds for all sufficiently large $n$ at this stage.

At depth zero take $c_0=1/4$ and $\eta_0=1/2$ by the probability of containing a fixed vector outside $H$. Suppose the claim holds at depth $d$ and set $c_{d+1}=c_d/4$. If a machine accepts on $H$, a fixed accepting path persists with failure probability at most $q(n)2^{-\eta_dn}$. Suppose it rejects on $H$, and let $r=\dim H'-\dim H>0$.

Take a random superspace $K$ of $H$ with dimension $\lfloor c_dn\rfloor$. Inside $K$ take $M=\lfloor2^{\alpha n}\rfloor$ conditionally independent random superspaces $J_i$ of $H$ of dimension $\dim H'$. Here $\alpha>0$ will be a sufficiently small constant. Each $J_i$ has the law of $H'$. Given $J_i$, the space $K$ is a uniform superspace at its dimension. If the machine accepts on $J_i$, choose its first accepting path. The probability of its loss in $K$ is at most $q(n)2^{-\eta_dn}$ by induction.

Conditional on $J_i$, the chance that $J_j\cap J_i$ properly contains $H$ for $j\ne i$ is at most
$$
 \frac{(2^r-1)^2}{2^{\dim K-\dim H}-1}=2^{-\Omega(n)}.
$$
Indeed this bounds the expected number of nonzero intersection vectors in the quotient by $H$. Off that event $J_j$ has the uniform ambient superspace law conditioned on minimal intersection with $J_i$, by symmetry. Minimal intersection has probability at least $1/2$ for the ambient law by the same estimate with $n$ in place of $\dim K$. An accepting path on $J_i$ queries some bit differing from the value on $H$. Thus, conditional on $J_i$, the chance of the same accepting transcript on $J_j$ is bounded by the displayed error plus $2\cdot 2^{-\eta_dn}$, by induction on that address. The conditioning on $J_i$ fixes the path and the address.

Write $p$ for the acceptance probability on $H'$ and $B(n)$ for a polynomial bounding all the active ambiguity bounds on inputs at these lengths. Such a polynomial exists because this stage has a fixed finite set of rows. Count the chosen paths surviving in $K$, subtracting one for each colliding pair. The number left cannot exceed $B(n)$. Taking expectations gives
$$
 Mp\le B(n)+M q(n)2^{-\eta_dn}
                   +M^2\,2^{-\Omega(n)}.
$$
The exponent in the last error is independent of $\alpha$. Choosing $\alpha$ sufficiently small and dividing by $M$ proves the next bound for some $\eta_{d+1}>0$. This proves the lemma.

From $H=0$ take $H'$ a random line. The lemma and the constant depth through $q(n)$ preserve all queries of a deterministic run on the zero root with positive probability. Freeze whichever root gives an incorrect answer. This separates $\mathcal E$ from $\mathrm P=\mathrm{FewP}$.

## 5. Preventing parity collapse of NP

At further interleaved stages diagonalize the free-slice nonemptiness language against clocked parity machines. Fix all free data except the $2^n$ bits of one fresh slice, and vary them arbitrarily. Every oracle address through the diagonal clock has a polynomial over $\mathbb F_2$ of degree polynomial in $n$ in these bits.

Indeed a fixed path transcript of a clocked machine gives a product of queried bits and their complements. Sum over accepting transcripts for the parity bit. For an active FewP column with ambiguity bound $b$, sum products of indicators over strictly ordered lists of distinct accepting transcripts of lengths one through $b$. If the actual number of accepting paths is $h\le b$, the result is
$$
 \sum_{j=1}^b\binom hj=2^h-1
 \quad\text{modulo two}.
$$
This is exactly the acceptance bit. Every assignment is an allowed completion, so the ambiguity bound holds everywhere. Each dependency level multiplies degree by at most the clock times the ambiguity bound, polynomial at this stage. Constant depth proves the claim, including one final parity computation. There is no size restriction on the formal polynomials in this degree argument.

By uniqueness of the multilinear representation on the Boolean cube, the disjunction of the slice bits has degree $2^n$, from $1+\prod_j(1+X_j)$. Multilinearization cannot increase degree. Freeze a disagreement. This completes the third row.

For the fourth row use only the free slices and single-bit columns giving the parity of every clocked nondeterministic oracle computation, permanently imposed from the outset. This forces $\mathrm P=\oplus\mathrm P$. One may also diagonalize the free-slice language against parity machines as just proved. Although now all rows are present, only clocks bounded by the square root of the address length occur, and there is no ambiguity factor in the parity polynomial. Thus $\mathrm{NP}\not\subseteq\oplus\mathrm P$ still holds. The signed bound in Section 1 gives $\mathcal A=\mathrm P$. Also $\mathrm{FewP}\subseteq\oplus\mathrm P$ by guessing and checking the sorted lists in the binomial identity, so $\mathrm{P}=\mathrm{FewP}$ here too. This proves the last row and the theorem.

## 6. A simultaneous obstruction to complete invariants

In both rows with a positive answer to the second question, the same oracle can require
$$
 L_R\notin\mathrm{BQP},\qquad
 \mathrm{Ker}_{=}\ne\mathrm{PEq}_{=}.
$$
Here $\mathrm{PEq}_{=}$ denotes polynomial-time equivalence relations relating strings only within the same length, and $\mathrm{Ker}_{=}$ requires a polynomial-time complete invariant. In particular, in the third row even the collapse of FewP to P does not suffice for equality of these two classes by a relativizing argument.

Interleave diagonal stages for uniform polynomial-time quantum machines over a fixed standard finite gate set. Use a zero root and a random line as the two cases. In Section 3, conditional on $B$, every address changes with probability at most $\epsilon=2^{-\Omega(n)}$ going from $B$ to $Y_1$, by averaging estimate 1 with two smaller worlds. In Section 4 use the stability lemma. For a fixed query state of norm one in the zero-root run, the expected squared norm of the difference between applying the two bit-query unitaries is at most $4\epsilon$. Indeed the addresses form orthogonal subspaces and the expected squared mass on changed addresses is at most $\epsilon$. By the triangle inequality and unitarity, replacing calls one at a time starting with the last gives expected final state distance at most $2q(n)\sqrt\epsilon$. Using unitary computations with a final measurement, the acceptance probability difference is at most twice that distance. Hence there is a pair with difference less than $1/3$. Freeze an error. These stages use the same extension property as before.

Now use the root relation $x\sim y$ when $|x|=|y|=n$ and either $x=y$ or $R(n,x+y)$ is marked. A polynomial-time complete invariant would identify the cosets of the root subspace $H$ exactly. On a uniform quantum superposition of $n$-bit strings evaluate the invariant reversibly, then measure the invariant register. The first register is uniform in amplitude on a coset. A binary Hadamard transform gives a uniform sample from $H^\perp$, by summing the signs on that coset. For $H\ne0$ the samples never span the full space. For $H=0$, after $n+2$ independent samples the probability of failure to span is less than $1/4$ by a union bound over nonzero annihilating vectors. This would decide $L_R$ in BQP. This is the subspace version of the hidden-subgroup implication in [Fortnow and Grochow, Corollaries 4.8–4.9](https://arxiv.org/pdf/0907.4775#page=9).

## 7. What the separation uses

The hidden witness sets in both positive answers to the second question use only linear subspaces, with known ambient order and explicit basis. The joint extension to a larger subspace allows many potential accepting paths to be tested together. A single prescribed nonzero vector in every nonempty column would instead immediately give unambiguous witnesses. In the third row, even access to every bounded-ambiguity language as a polynomial-time subroutine leaves the subspace nonemptiness problem unresolved by deterministic polynomial time in that oracle. The proof leaves open the two existence questions without oracles.
