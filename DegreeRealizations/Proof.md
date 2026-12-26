# Preserving both the values and the absence of meets in circuit degrees

There is a difference between prescribing which meets exist on a set of generators and specifying that their values are particular generators. We can do both, even for posets without a single binary operation defined everywhere. The method represents a partial diagram by partitions twice, before and after restriction to a distinguished class.

## 1. Results

Use degrees of arbitrary binary languages. At input length $m$, nonuniform oracle circuits have size at most $(m+2)^k$ counting nodes, inputs and wires for a fixed positive integer $k$. An oracle gate queries the word on its ordered wires. Allow constants, negation and binary AND and OR. Use unrestricted polynomial size, bounded-round NC¹ (depth at most $k\lceil\log_2(m+2)\rceil$, at most $k$ oracle gates per path), or TC⁰ (also unbounded AND, OR and majority, depth at most $k$). Each gate costs one in depth. Substitution after increasing the budget proves transitivity. Use mutual reducibility for equality of degrees and tagged union for finite nonempty joins.

Fix a language $B$ and choose $R$ by independent fair bits. Write $R_S$ for $R$ restricted to lengths in $S$, zero elsewhere. Consider
$$
[B\oplus R_S, B\oplus R_T],\qquad S\subseteq T,\quad T\setminus S\text{ infinite}.
$$

**Theorem 1.** Almost surely the following holds for all these intervals simultaneously. Every nonempty partially ordered set of cardinality at most $\aleph_1$ has an order embedding into the interval which

* preserves every existing nonempty finite join and meet in the full degree order,
* takes each nonempty finite family lacking a meet to a family whose common lower bounds have no countable cofinal subset, even relative to the interval,
* takes the least element, if present, to the lower endpoint.

The same languages work in all three models. No assertion about preserving absence of joins is possible since the target has all finite nonempty joins. Even an empty cone of lower bounds in the source becomes nonempty in the interval.

**Theorem 2.** The full orders and almost surely all the displayed intervals have the same decidable existential and universal theories in the following language. Use order, equality, bottom, binary join, and for each positive arity both a predicate for existence of a meet and the graph of the partial meet operation. In particular one can test simultaneous equations, inequations and failures of existence. There is no top constant in this assertion.

Compare [earlier work on polynomial-time degrees](https://www.sciencedirect.com/science/article/pii/030439759290078T). We use the two-mass consequence of *When do noisy observations have a greatest common circuit degree?* in the simultaneous interval form of Section 3 of *Prescribing exactly which finite meets of joins exist*. The new finite construction is independent of circuits.

## 2. A finite completion

Let $P$ be a finite nonempty poset. Keep a list of equations $\bigwedge A=c$ with $A$ nonempty in $P$ and $c$ really a greatest lower bound in $P$. The list need not contain all such equations. Call an upset closed if for each listed equation it contains $c$ whenever it contains $A$. The closed upsets form a finite lattice $K$ in **reverse** inclusion, with join intersection and meet closure of union. Write $\bar x=\uparrow x$. Each such principal upset is closed. The map $x\mapsto\bar x$ preserves order in both directions, every existing join, and the listed meets. In fact every closed upset containing $A$ must contain $\uparrow c$ for a listed equation, and that principal upset itself contains $A$.

The value of a meet of names in $K$ is the smallest closed upset containing the arguments. If this is principal, its generator is the greatest lower bound in $P$. More strongly, suppose $P$ is an induced subposet of a larger poset $Q$ and the listed equations hold in $Q$. For any lower bound $z$ of $A$ in $Q$ the trace of $\uparrow z$ on $P$ is closed and contains $A$. Thus a principal closure of $A$ gives its actual meet even in $Q$. This prevents an accidental meet in a finite approximation to a larger order.

## 3. Two representations at once

For each nonprincipal element $p$ of $K$, replace $p$ by two consecutive elements $p^-<p^+$, with comparisons between distinct original elements unchanged. Write $p^-=p^+$ on principal elements. This gives a lattice $D$. For incomparable originals the join uses the lower copy of their join and the meet uses the upper copy of their meet. Thus $f(p)=p^-$ preserves joins and bottom. For a nonempty list of principal elements of $K$ with meet $p$,
$$
\bigwedge_D f(\bar x)=p^+,
\qquad
f\left(\bigwedge_K\bar x\right)=p^- .
$$
Indeed for a nonprincipal result all operands are strictly higher.

Make a lattice $M$ out of disjoint lower and upper layers $K,D$, with $p\in K$ below $d\in D$ exactly when $f(p)\le d$. Both layers are sublattices. For the lower layer, preservation of joins follows from that of $f$. For the upper layer the meet dominates every lower-layer lower bound by definition. For a mixed pair the join is $f(p)\vee d$ upstairs and the meet is the largest $q\le p$ with $f(q)\le d$ downstairs. Such $q$ exist and are closed under joins. For $e$ the bottom of $D$ we have $p\vee e=f(p)$.

Apply the [finite partition representation theorem of Pudlák and Tůma](https://dml.cz/handle/10338.dmlcz/105785), dualizing so finer partitions are higher. Denote the equivalence for $y$ by $E_y$. Joins are intersections and meets are connectivity by the union of the equivalences. We may work separately inside each class $V$ of the bottom equivalence since all connections stay in that class.

In a given $V$ mark one class $H$ of $E_e$ heavy, and the remaining points light. Use all such choices as separate finite experiments. The observers for $x\in P$ read $E_{\bar x}$. For $A\subseteq P$ nonempty let $p$ be its meet value in $K$. On the whole representation the connectivity relation is $E_p$. Restricted afterwards to pairs lying in one heavy class, this is
$$
E_p\cap E_e= E_{p^-}.
$$
If we restrict the edges to each heavy class **first** and then take connectivity, the result taken over all classes is
$$
\bigwedge_{\text{partitions},\, x\in A}(E_{\bar x}\cap E_e)= E_{p^+}.
$$
Here all edges after intersection stay in their class. Thus deleting light letters changes connectivity on heavy pairs somewhere exactly for nonprincipal $p$. If $p=\bar c$, the full connectivity is precisely the observer for $c$. A failure $x\not\le y$ also has a witness in a bottom class, namely two points identified by $y$ and separated by $x$. Add experiments with all of $V$ heavy to retain these witnesses. If $P$ has bottom, its label is constant within every experiment.

## 4. Running the experiments

Here is the precise probability result we use from the papers in Section 1. Choose a parity $e'$ with infinitely many active $n$, meaning $2n+e'\in T\setminus S$. Use the first $n2^n$ bits of $R$ at each sufficiently large active raw length $2n+e'$ as $2^n$ consecutive independent words of length $n$ in lexicographic order. Each word gives a letter, with index from its first $\lfloor\log_2 n\rfloor$ bits, and light precisely when its next $\lfloor n/2\rfloor$ bits are all zero. An observer specifies a partition per level and tests a proposed $n$-bit label at an $n$-bit address. Use constant partitions elsewhere and adjoin the common base $B\oplus R_S$. These languages lie in the interval by parallel word extraction and polynomial table lookup.

Almost surely simultaneously for all masks and all finite lists of such sequences of partitions, the following holds. If deleting light letters from the union of the equivalences disconnects a previously connected heavy pair at infinitely many levels, the common lower bounds have no countable cofinal subset. Otherwise the meet is the common base with the component labels, using the **full** graph. In the latter case the bottleneck number of the cited criterion is at most one eventually, and no letters are deleted by its probability cutoff since even the light masses are superpolynomially larger than $2^{-n}$. In the former case both $2^n$ times the light mass and the heavy-to-light ratio are superpolynomial on the witnessing levels.

Any one finite experiment fits at a sufficiently late level. Map the heavy letters onto $H$ and light letters onto $V\setminus H$, using arbitrary images in $H$ for light letters if that complement is empty. Pull back the equivalences. Surjectivity on the full and heavy sets ensures the same connectivity comparisons, since every path lifts and all points with the same image are equivalent for every observer. Pullback commutes with intersections. Joint labels are interchangeable with tagged joins by parallel label tests and polynomial tables.

A separation of two heavy letters for $x$ identified by $y$ at infinitely many levels implies $X_x\not\le X_y$ almost surely, uniformly in the selections. For fixed descriptions, condition on all other raw lengths and hide the distinction between these two letters at every address of the active level. A circuit using $X_y$ sees none of these distinctions, whereas $X_x$ recovers them by testing a particular label. Averaging over how often the pair occurs bounds success on that whole table by $(1-p_H)^{2^n}$, with $p_H$ the mass of one heavy letter, at least $1/(2n)$. At fixed polynomial budget, accessible partition tables, circuits, label and mask prefixes have polynomial description length. Fix them before conditioning and take a union bound. The errors are summable, so intersecting over budgets gives the assertion. Adjoining the lower endpoint to any escaping common lower bound preserves escape, giving the relative statement.

## 5. Arbitrary size through the first uncountable cardinal

Let $Q$ be the given nonempty poset. Expand its language by relations for the graphs of each finite nonempty join and meet, a predicate of each positive arity saying the meet is missing, and a constant for bottom if present. Use relations even for single-valued operations.

List the true existential sentences with quantifier-free matrix in this countable language. For stage $i$ take a finite induced substructure $P_i$ containing witnesses for the first $i$ sentences, the constant if any, and at least one point. Each recorded operation remains correct as an order assertion on its arguments. An inherited missing-meet predicate need not mean missing inside the smaller poset. Use just the inherited meet equations as the list in Section 2. By the trace argument every inherited missing meet has nonprincipal closure.

Assign to each $x\in Q$ a sequence $x(i)\in P_i$ so each fixed finite relational diagram holds eventually. Enumerate $Q$ in order type at most $\omega_1$. Maintain eventual truth of every true existential formula with quantifier-free matrix on previously assigned parameters. This holds initially by the witnesses. At a successor step the true requirements involving the new parameter form a countable list since only countably many points precede it. Every finite initial conjunction is feasible eventually by existentially quantifying the new point and invoking the invariant. Choose at stage $i$ a value satisfying the longest feasible initial segment of length at most $i$. Every individual requirement then holds eventually. At a limit stage each fixed finite parameter list was already assigned together.

Use successive blocks of active levels for the stages, with one sufficiently late fresh level for **every** experiment of $P_i$ in block $i$. Unused levels have constant observations. The representative $X_x$ reads the partitions for $x(i)$ throughout block $i$. Finitely many exceptional blocks do not change its degree. Eventual order and join assertions give reductions and joins by recoding labels. Each failed comparison has heavy witnesses in every sufficiently late block. Each recorded meet eventually has full component label equal to the prescribed label up to recoding and no change in heavy connectivity. Every missing meet eventually has a disconnection in at least one experiment per block. Section 4 proves Theorem 1, including the least element assertion since the partition for a named bottom is constant.

## 6. Decision procedure

Test an existential sentence by naming every subterm, the variables and bottom. For each occurrence involving the meet of a tuple, guess either absence or a value, allowing one additional name per occurrence. Enumerate all possible identifications and partial orders on the names with the designated bottom least. Check every join subterm against the actual least upper bound in this finite order. Require each guessed meet value to be a greatest lower bound there and list that equation. For each guessed absence require **nonprincipal closure** in Section 2 with exactly the listed equations. Evaluate the quantifier-free matrix using these guesses, including equality to the guessed value when testing a meet graph. Accept if some such table passes and the matrix holds.

Actual witnesses give a passing table by taking the induced order on the finitely many named elements including actual meet values. The trace argument applies to every genuine absence. Conversely a passing table is realized by repeating the finite experiments of Sections 2–4 infinitely often. These experiments guarantee precisely the requested operations and absences, even if the finite order happened to have a greatest lower bound at one of the guessed absences. They preserve the designated bottom. Every relative meet in a degree interval is also a full meet since any full lower bound can be joined with the lower endpoint. For the full orders use the same construction with empty base and empty lower mask. Negation gives the universal claim. This proves Theorem 2. $\square$
