# Recovering two-sided unambiguity from deterministic oracle classes

Put $C=\mathsf{UP}\cap\mathsf{coUP}$. Let $\mathrm{REC}$ be the recursive languages and $\mathrm{FREC}$ the total recursive number-valued functions. In the assertions below an ordinary language stays fixed as the oracle varies.

**Theorem 1.** For every recursive $L$,

$$
L\in C
\quad\Longleftrightarrow\quad
\text{for every recursive }O,\quad
\mathsf P^O=C^O\ \Longrightarrow\ L\in\mathsf P^O.
$$

**Theorem 2.** There are two fixed oracles $U,V$ with

$$
\mathsf P^U\cap\mathsf P^V=C,\qquad
\mathsf P^O=C^O,\qquad \mathsf P^O\cap\mathrm{REC}=C
\quad (O=U,V).
$$

For each of these two oracles,

$$
\begin{aligned}
\mathsf{NP}^O\cap\mathrm{REC}&=\mathsf{NP},\\
\mathsf{UP}^O\cap\mathrm{REC}&=\mathsf{UP},\\
\#\mathsf P^O\cap\mathrm{FREC}&=\#\mathsf P .
\end{aligned}
$$

The corresponding intersections across the two oracles also recover exactly the three ordinary classes. One can take $U,V$ nonrecursive with no common nonrecursive Turing lower bound, and with $(U\oplus V)'\le_T0'$. Here $\oplus$ between oracles denotes their tagged union and the prime denotes the Turing jump.

Thus the very same two deterministic oracle classes test both [lattice parity](Pairing.md) and [the Sylow assertion](Decks.md). For the first, membership in $\mathsf{UP}$ of the parity-complete language already implies its membership in $C$. For the second, test ordinary GI. Theorem 1 also yields an equivalent universal criterion using only recursive oracles.

## Coding and simulation

Enumerate pairs of nondeterministic polynomial-time oracle machines with explicit common clocks $q_i(n)\ge n+2$. Interpret the first machine as yes and the second as no. A pair is valid for an oracle if on every input the two machines together have exactly one accepting computation.

Reserve a word for each $(i,x)$ of length $L$ polynomial in $|x|$ for fixed $i$, with $L\ge(2q_i(|x|))^4$. Use a self-delimiting index and input followed by padding. For example, use clocks $(n+i+2)^{k_i}$ with positive exponents and encode both machines and exponent directly in the index. With the exponent in unary, a parser can check the prescribed padded length in polynomial time in the word length by capping arithmetic at that length. Increase the length by the header size if needed. Reserve a separate tag of free words. Unused words are zero.

An activity bit at each code determines its answer. Inactive codes answer zero. An active code answers whether the yes machine accepts relative to the resulting oracle. All its queries are strictly shorter, so any setting of the activity and free bits defines an oracle by recursion on length, even for invalid pairs. Fixing control bits through a length fixes all oracle answers through that length.

At a finite stage we may have frozen a finite initial segment of controls and activated a finite set of pair indices on all remaining codes. The **temporary completion** turns all other unfrozen controls off. It is recursive. If all currently active pairs are valid for this completion, every deterministic polynomial-time computation relative to it has an ordinary polynomial-time verifier giving exactly one successful transcript with the correct output.

Indeed, hardwire the finitely many frozen answers. For a future active code guess the sign and an accepting path of that machine, recursively certifying each oracle answer. By induction the sign and successful expansion are unique. The active index set is finite, so local simulation has a common polynomial bound. At length $L$ there are at most $L^{1/4}$ child queries of length at most $L^{1/4}$. For a suitable $a$, a bound of the form

$$
T(L)\le O(L^a)+L^{1/4}T(\lfloor L^{1/4}\rfloor)
$$

is polynomial by induction. The same construction on a nondeterministic outer machine preserves its number of accepting paths exactly.

## Recursive oracle for a prescribed language

The forward implication of Theorem 1 follows by ignoring the oracle and using the assumed collapse. Suppose $L$ is recursive and outside $C$. At stage $i$ activate the next pair on future codes and consider the $i$th clocked deterministic oracle machine $M_i$. In the temporary completion dovetail the two searches below.

1. Find a violation of validity by a currently active pair on some input.
2. Find an input where $M_i$ disagrees with the given ordinary decider for $L$.

Both searches are effective by finite simulations. One must succeed. Otherwise the temporary simulation above would put $L$ in $C$. Freeze through all query lengths needed for the witness, including every branch in a validity test. For a violation, deactivate the offending pair forever on unfrozen codes and repeat the stage with the same $M_i$ and no new activation. There are only finitely many such retries. For a discrepancy, finish the stage. Increase the frozen length by at least one per completed stage.

The oracle is recursive since the construction passes each word length effectively. Every deactivated pair has a permanent violation. Every valid pair therefore has its yes language directly encoded except for finitely many inputs. This proves $\mathsf P^O=C^O$ while the discrepancies give $L\notin\mathsf P^O$.

## Two fixed oracles for all languages

Build two columns independently, with finite prefixes and finitely many permanent activations in each at every stage. A permissible extension respects these decisions. In each column the possible finite control extensions are effectively enumerable. Any halting computation or failure of validity is witnessed by a finite extension. Finite extensions can always be completed by turning off all remaining uncommitted controls.

Interleave the following countably many requirements, advancing both prefixes at each stage. All existence questions are computably enumerable with finite parameters, so $0'$ can decide them and a positive witness can then be found by search.

**Collapse.** For each pair in each column ask whether a permissible extension violates validity on any input. If so freeze a violation. Otherwise permanently activate that index on all still unfrozen codes. This is itself an allowed extension and the pair stays valid under every subsequent completion. Thus the collapse holds in the limit, and the temporary simulation always applies at the moment a requirement is considered.

**Recursive languages and functions.** For each ordinary partial computable target and each clocked oracle machine in a column, ask whether on some input where the target halts a permissible extension yields a different output. Use three separate types of comparisons, with deterministic bits, nondeterministic acceptance indicators and exact accepting path counts. Freeze a discrepancy whenever possible. Otherwise if the target is total, the temporary completion already realizes it. The simulation therefore puts it in $C$, $\mathsf{NP}$ or $\#\mathsf P$, respectively. The exact-count comparison on Boolean targets also handles $\mathsf{UP}$. The indicator comparison matters because a recursive language could in principle be accepted with a nonrecursive path count. The reverse containments follow by ignoring the oracle and, for $C$, using the collapse.

**Common computations.** For each pair of unrestricted oracle programs, one per column, ask if independent permissible extensions can make them halt with different outputs on a common input. Freeze a discrepancy if possible. Otherwise if the final programs compute the same total function, that function is recursive. On each input search for a finite first-column extension on which the first program halts. One exists by totality in the final column. Its output must agree with the actual second-column computation by independence. The finite parameters at this stage can be hardwired. This proves the intersection claims, since the acceptance and counting functions are computable from their respective oracles without a time bound.

**Degrees.** To make each column nonrecursive, against each ordinary partial Boolean program pick a fresh free word, use $0'$ to test convergence there and freeze the opposite bit if it converges. For each jump query about the join, ask whether some permissible extension gives convergence. If possible freeze it, and otherwise all further extensions preserve divergence. The construction using $0'$ thus also computes the jump of the join. Together with the common-computation requirement this proves the degree assertions.

## When one oracle suffices without restricting to recursive languages

There is a single $O$ with $\mathsf P^O=C^O=C$ if and only if $C$ has a polynomial-time Turing-complete language in $C$. Indeed $O$ itself would be complete. Conversely if $B$ is complete then $\mathsf P^B=C$, since signed unique transcripts remove queries to $B$. The very same simulation preserves a valid pair of outer machines, so $C^B=C$.

Equivalently one may ask for a many-one complete language. Given $B$ as above, the deterministic bounded-time $B$-oracle acceptance language, with a unary clock, belongs to $\mathsf P^B$ and is many-one complete there. The two-column theorem requires no assumption about existence of a complete language.
