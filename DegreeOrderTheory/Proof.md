# Simultaneous interpolation and the two-quantifier theory of nonuniform degrees

Work with degrees of arbitrary binary languages. A reduction uses nonuniform polynomial-size circuits with gates for the target language. Count inputs, gates and wires. An oracle gate tests the word on its ordered wires. We consider three models.

* Unrestricted polynomial size uses binary AND and OR, constants and negation.
* Bounded-round NC¹ also imposes logarithmic depth and a constant bound on oracle gates along each path.
* TC⁰ uses unbounded AND, OR and majority with constants and negation at constant depth.

Gates cost one in depth. At length $n$ an integer budget $k\ge1$ bounds size by $(n+2)^k$, depth when restricted by $k\lceil\log_2(n+2)\rceil$ or $k$ respectively, and the NC¹ oracle count per path by $k$. The budget is fixed across lengths. Substitution proves transitivity. In the logarithmic model each path meets only boundedly many substituted circuits. Use $\le$ for reducibility, identify mutually reducible languages, write $0$ for the degree of the empty language and $\vee$ for join, realized by tagging words by their source. Empty joins equal $0$.

**Theorem 1.** In the unrestricted model, every countable finitely satisfiable family of quantifier-free order formulas with countably many unknown degrees and arbitrary fixed degree parameters has a simultaneous solution. Boolean combinations and equality are allowed. Finite joins of parameters may be named. More generally the conjunction criterion below also handles negative comparisons with finite joins of unknowns on the right.

**Theorem 2.** The three degree orders agree on every sentence of the form $\forall \bar a\,\exists\bar x\,\varphi$ with $\varphi$ quantifier-free in order, equality and bottom. Even joins of universally quantified variables are allowed as terms. There is a common finite lattice criterion for truth. In particular their two-quantifier order theories are decidable.

For a classical uniform comparison see [The p-T-degrees of the recursive sets](https://www.sciencedirect.com/science/article/pii/030439759290078T). The proofs below concern unrestricted languages, including nonrecursive parameters. Theorem 2 uses the finite case of the companion proof *Lattice universality from agreement on random tables*, specifically the simultaneous realization of finite lattices with bottom and ambient binary meets and joins. We use no circuit lower bound conjecture.

## 1. A criterion with fixed parameters

Take names for parameters, including bottom, and unknowns. Allow positive requirements $u\le v$ and negative ones
$$
x\not\le \bigvee_{y\in Y}y
$$
for nonempty finite lists $Y$ of names. Write $u\to v$ for reflexive transitive reachability along positive requirements, all true comparisons of parameters, and edges from bottom to every name. Let $U(x)$ consist of the parameters reachable from $x$, and $L(Y)$ of the parameters reaching at least one member of $Y$.

**Cut criterion.** For finite systems in all three models and countable systems in the unrestricted model the following conditions are necessary and sufficient.

1. Every parameter comparison given by reachability holds.
2. For each negative requirement, $x$ reaches no member of $Y$. For every finite $U\subseteq U(x)$ and $L\subseteq L(Y)$ there is a degree $F$ with
$$
F\le u\quad(u\in U),\qquad F\not\le\bigvee L.
$$

Necessity uses $F=x$ under a satisfying assignment. We prove sufficiency by a single construction. Fix representatives for parameters. A reduction witnessing a comparison between finitely many specified representatives can always use a fixed budget, including a bound for its constants.

### Columns

Index the parameters by positive integers, using only as many as needed. A column with index $i$ and species $u\in\{0,1\}$ carries a source language at selected payload lengths $n$. At such a length its physical length is
$$
M=2^{2i+u}(2(n+2)^p+1),
$$
with a positive integer $p$ fixed per column. The value is the source on the first $n$ bits. At other lengths use zero. Different columns have disjoint physical lengths by the exponent of two, and within each column the lengths increase strictly. At one length the circuit can hardwire all relevant choices. Only unknowns are built from columns.

At stage $s\ge1$, introduce the permanent column $(s,0)$ of parameter number $s$ if present. Put the same column in each unknown reachable from that parameter. Use all payload lengths after a finite cutoff, to be specified. Also schedule every negative requirement infinitely often, at most one per stage. In a finite system use a periodic schedule when there are any negatives.

For a scheduled requirement take $U,L$ from condition 2 restricted to the first $s$ parameters, adding $x$ to $U$ if it is a parameter and all parameter members of $Y$ to $L$. In a finite system take the entire sets instead. Write $J=\bigvee L$. If $x$ is a parameter take $F=x$, which works by condition 1 and the existence of a witness below $x$. Otherwise choose $F$ by condition 2. For finite systems fix one choice per negative requirement. When $x$ is an unknown we shall install just one slice of $F$ in column $(s,1)$ of every unknown reachable from $x$. None of $Y$ gets this column. For a parameter $x$ there is no new column.

In the unrestricted countable construction choose each exponent $p$ at least as large as the budgets reducing the source to all of the first $s$ parameters reachable from its originating name. For a permanent column this is the source parameter. For a single slice the originating name is $x$. These reductions exist by conditions 1 and 2. Choose $p=1$ in the finite construction.

### Protecting failures

Maintain a bound $T$ on protected physical lengths, initially zero. Give each new permanent column a cutoff so all its data lie beyond $T$, fixing its entire tail immediately. At a scheduled requirement, before its possible single slice is installed, each provisional unknown in $Y$ is below $J$. Its finitely many permanent columns come from parameters in $L$, and only finitely many isolated slices occur. Each parameter in $Y$ is also below $J$. Write $V$ for the provisional tagged join of $Y$. Thus $F\not\le V$.

If $x$ is a parameter, choose an arbitrarily large $n$ where the fixed representative of $x$ cannot be computed with $V$ at budget $s$. Such lengths exist because finitely many exceptional lengths can be hardwired with a larger fixed budget. Increase $T$ to at least $(n+2)^s$.

If $x$ is unknown, let $M(n)$ be the physical length for the proposed column $(s,1)$. Choose an arbitrarily large $n$ with $M(n)>T$ where no circuit through $V$ subject to the budget-$s$ bounds **at length $M(n)$** computes $F$ on $n$ bits. These enlarged bounds fit a fixed budget on $n$ bits since $M(n)$ is polynomial in $n$ at this stage, including for logarithmic depth. Failure at unboundedly many $n$ follows as before. Install the slice and increase $T$ to at least $(M(n)+2)^s$. A circuit for the resulting $x$ there could be restricted by fixing the padding, contradicting the choice of $n$ if it used the provisional $V$ within budget $s$.

In either case no future change affects any accessible answer from the tagged join of $Y$. Query lengths are bounded by wire count, and removing tags never increases length. The new single slice does not enter $V$. Repetition at unbounded budgets proves all negative requirements.

### Positive requirements

An unknown reduces to any reachable unknown by retaining precisely its own active lengths. A parameter reduces to a reachable unknown by its permanent column with only finitely many exceptions. For a reachable parameter $a_j$ above an unknown, every active source in a column of index $s\ge j$ has a reduction to $a_j$ fitting linear size in physical length in the unrestricted construction, by the chosen exponent. Adding unused inputs costs at most another physical length. Earlier isolated slices are finite and earlier permanent columns have fixed polynomial bounds by condition 1. This gives one polynomial for the comparison.

In the finite construction there are only finitely many source languages and target parameters, with a fixed reduction for each needed combination. At a given physical length apply the appropriate reduction to the prefix or use zero. The maximum of the finitely many budgets works up to a constant adjustment in each model. This proves the criterion.

## 2. Countable compactness

In a conjunction of signed order comparisons, any failure of the criterion already uses finitely many positive paths, finitely many parameters and at most one negative requirement. Hence finite satisfiability implies the criterion. For arbitrary quantifier-free order formulas choose a simultaneous truth assignment to atomic comparisons that satisfies all formulas and has every finite signed subdiagram realizable. Along solutions to successively longer finite initial systems, assign unused unknowns arbitrarily and pass to a subsequence stabilizing each atomic truth value by diagonal extraction. Replace equality by comparisons in both directions. The resulting signed diagram has a solution by the criterion. This proves Theorem 1.

## 3. The finite criterion for sentences

For a tuple of $a$ universal variables, name all their joins, including bottom. Use $t=2^a$ names, allowing coincident values. In evaluating a disjunctive normal form of the matrix, the criterion for a conjunction depends only on the order of the names and the truth values of the cuts
$$
\exists f\quad (\forall u\in U,\ f\le u)\quad\text{and}\quad f\not\le\bigvee L
$$
for subsets of these names. With $U$ empty this test always succeeds in the degree orders. Above any fixed language there is a strictly larger degree, for example by Theorem 1 of the lattice realization cited above applied to a two-element lattice.

Use the following finite test. Consider each lattice with bottom of size at most
$$
2^{t+4^t}
$$
and each assignment of the universal variables in it. Evaluate the joins there. For $U$ nonempty, use the cut value $\bigwedge U\not\le\bigvee L$. For $U$ empty always use true, even if the named join happens to be the lattice top. Require some disjunct to pass Section 1 for every such assignment. The existential variables themselves are tested by the cut criterion, without requiring their witnesses to lie in this finite lattice.

To see why this suffices, take any actual tuple of degrees. Form a finite subposet from its named joins and one witnessing degree for each successful cut with nonempty $U$. This uses at most $t+4^t$ elements. Complete by taking intersections of principal downsets, including the whole poset. The principal downset map preserves all existing joins, including bottom, because the closure of a union is the intersection of all principal downsets containing the union. For every failed cut with nonempty $U$ the intersection of the corresponding downsets is contained in the downset of $\bigvee L$. Every successful such cut still has its witness. Thus this bounded finite lattice duplicates the data exactly.

Conversely every finite lattice in the test embeds with bottom and ambient binary meets and joins by the quoted lattice realization with empty base. The actual degree tuple therefore has precisely the prescribed data, including the convention for empty $U$. This proves both directions of the test and Theorem 2. Negation gives agreement and decidability also for the reversed quantifier prefix in the pure order language.

The countable statement permits several unknowns to be related in both directions throughout an infinite diagram. Its proof does not give a countable result at constant depth, since padding does not absorb unbounded depth costs. The finite statement avoids this issue by fixing the sources once and for all.
