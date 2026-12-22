# Prescribing the relative power of all Boolean restrictions

Let $I$ be a proper ideal of the Boolean algebra of finite formulas on countably many letters modulo tautological equivalence. It contains false, is downward closed under implication, is closed under finite disjunction and excludes true. Assume
$$
 f\in I\iff\exists u\ \forall v\ R(f,u,v)
$$
with $R$ computable on codes.

**Theorem.** Let $(A_j,B_j)$ be any nonempty uniformly decidable sequence with $A_j\notin{\rm P}^{B_j}$ for each $j$. One pair suffices. There are valuations $v_n$ depending only on length, uniformly computable in logarithmic space given the word and binary letter index, with the following property. Put $A_j[f]=\{x\in A_j:v_{|x|}(f)=1\}$. For every $j,f$ and every fixed finite list $g_i$, possibly empty, the following are equivalent.

1. $A_j[f]$ is computable in deterministic polynomial time from oracle $B_j$ and the pieces $A_j[g_i]$.
2. $h=f\land\neg\bigvee_i g_i$ belongs to $I$.
3. At all sufficiently large lengths satisfying $f$, some $g_i$ holds.

The positive simulation uses at most one piece query on the input itself and no background queries. The construction is effective from the presentations, though a table of exceptional inputs need not be uniformly available.

Conversely, for computable masks and decidable pairs the relation in item 1 is $\Sigma^0_2$ by existential quantification over clocked oracle machines and universal verification on inputs. For polynomial-time masks its empty-list section is an ideal by restriction and union, proper when the source is hard. Thus the realization attains the entire range of such ideals and forces all finite comparisons to follow the same rule.

## Tests

At level $k\ge1$ run a task for every triple $h,j,M$ among the first $k$ choices in each effective list of formulas, pair indices and polynomially clocked deterministic machines with two oracles. Search over stages $s$ for a valuation satisfying $h$ and falsifying every one of the first $k$ formulas $q$ for which
$$
 \exists u\le k\ \forall v\le s\ R(q,u,v).
$$
Use finite truth tables and set unused letters to zero. Dovetail all tasks, each emitting once upon success, and serialize the outputs including valuation and triple.

Each $q\in I$ is false in all but finitely many outputs because its index and a true witness eventually fit. For $h\notin I$ every corresponding task succeeds. At fixed $k$ all spurious witnesses for formulas outside $I$ eventually disappear. The remaining disjunction lies in $I$, so $h$ cannot imply it. Infinitely many outputs exist since true is outside $I$.

## Stretching the tests

Use tick $t=\lfloor\sqrt{\lfloor\log_2(n+1)\rfloor}\rfloor$ at length $n$. Initially all letters are false. Install outputs successively, retaining each valuation until its search below finishes and the next output is ready. Changes take effect at tick boundaries.

Suppose installation for $h,j,M$ starts at tick $t_0$, hence length $a=2^{t_0^2}-1$. Run $M$ with background $B_j$ and second oracle equal to the already assigned piece $A_j[\neg h]$ below length $a$, identically zero thereafter. Search for an input of length at least $a$ on which the answer differs from $A_j$. These tests are decidable using the finite history. Without such a witness, replacing the second oracle by a finite table and hardwiring shorter answers would put $A_j$ in $\mathrm P^{B_j}$. Before releasing the valuation wait until the current upper length $2^{(t+1)^2}-2$ covers the witness and every second-oracle query on its computation. Since the valuation satisfies $h$, all answers remain correct for the final second oracle, and the target there is $A_j[h]$. This defeats $M$ permanently even for adaptive paths.

Implement one elementary step of the enumerator or current search per tick, pausing enumeration at each output. Store installation times in binary and finite valuations by pointers into the history. Bookkeeping can append a timestamp, mark an installation and compare the upper endpoint with a completed maximum-length record. All scans in the unbounded searches themselves are charged as steps, including access to the frozen history. In $t$ ticks, work tapes, output records and timestamps require at most $O((t+1)^2)$ bits (even copying one length-$O(t+1)$ record per tick). The endpoint comparison fits this bound. Simulate from scratch using a length counter, reading a missing letter as zero. This gives logarithmic space and polynomial time. Every installation lasts finitely many lengths.

Thus 2 implies 3, which gives 1 by testing masks, answering zero outside $f$, and hardwiring exceptions. If $h\notin I$, every computation of $A_j[h]$ from $B_j$ and $A_j[\neg h]$ is defeated. A reduction as in 1 would give exactly such a computation by restricting its output to $h$ and answering each piece query by restricting the complementary piece to the corresponding $g_i$.

## Consequences

Take a countable join semilattice with named distinct bottom and top, computable join on codes and $\Sigma^0_2$ order. Introduce a letter per code. Generate the ideal of violations of bottom, top and join equations and true order implications. An equation contributes its exclusive-or and an implication its antecedent conjoined with the negated consequent. Membership means implication into a finite union of violations, a $\Sigma^0_2$ test. If $a\not\le b$, the valuation $x\mapsto[x\not\le b]$ preserves bottom, top and joins and witnesses the failure. Thus the ideal is proper and reflects the order exactly. Every nontrivial polynomial Turing degree interval between decidable $B$ and $A\oplus B$ contains this join diagram with endpoints fixed, represented by $B\oplus A[f]$. Here $\oplus$ denotes tagged union. Disjunction represents join since each restriction is recoverable by masking and either applicable oracle gives the union answer. No greatest lower bound against outside degrees is asserted.

For the zero ideal the first $k$ bits partition each original problem into $2^k$ cells. Even given all other cells and the background, no cell is polynomial-time computable. The same partitions work for every pair simultaneously.

With empty background and an EXPTIME-complete source this holds unconditionally by the time hierarchy. With a PSPACE-complete source even a two-cell split with both cells outside P by polynomial-time masks is equivalent to $\mathsf P\ne\mathsf{PSPACE}$. The full ideal realization follows from that same hypothesis. If PSPACE equals P all these pieces are easy.

## Context

See [Ladner on polynomial reducibility](https://doi.org/10.1145/321864.321877), [Ianovski, Miller, Ng and Nies on complete preorders and effectively inseparable Boolean algebras](https://www.cs.auckland.ac.nz/~nies/papersnew/Ianovski_et_al_complexity_equrels.pdf) and [Nies on effectively dense Boolean algebras](https://www.cs.auckland.ac.nz/~nies/papers_till_09/NiesEffectivelyDenseBA.pdf). The features proved together here are prescribed Boolean restrictions of given sources, shared lengths across different backgrounds, and the equivalence of finite coverage with adaptive computation.
