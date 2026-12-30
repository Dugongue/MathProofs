# A single graph sampling question for interpolation and circuit hardness

Write $I$ for separation of disjoint existential second-order classes on finite ordered structures by $\mathrm{FO}(\mathrm{LFP})$. Equivalently, every disjoint NP pair has a polynomial-time separator, by [the ordered structure translation](../ParitySymmetryAndInterpolation/Interpolation.md). Write $H$ for the existence of a language in $\mathsf E=\mathrm{DTIME}(2^{O(m)})$ with SAT-oracle circuit complexity at least $2^{\alpha m}$ for some $\alpha>0$ at every sufficiently large length $m$. Allow adaptive oracle gates and charge query wires.

Here is one equivalent assertion involving only ordinary finite graphs, polynomial time and a sampling inequality. A [second formulation](Tables.md) asks for one table in place of a sample.

## The sampling assertion

Use three named colors $0,1,2$, precolored vertices and ordered lists of Boolean vertices constrained to $0,1$ by an edge to a fixed vertex of color 2. A graph family constructible in polynomial time from $1^n$ has input vertices for $x\in\{0,1\}^n$, seed vertices for $r\in\{0,1\}^{m(n)}$ and output vertices for a string $y$. Pin the input and seed colors. Require that whenever proper extensions exist, **all** of them give the same $y$. Write $F_x(r)$ for this partial output.

A test $T$ is a second graph with Boolean inputs for $y$, a vertex order, a distinguished vertex, and any fixed precolors. It accepts if the lexicographically greatest proper extension, in color order $0<1<2$, gives the distinguished vertex color 1. If there is no extension the test rejects. Use an ordinary explicit graph description, including the distinguished data.

**Theorem.** $I\land H$ is equivalent to the following assertion. For every such family there is a deterministic polynomial-time algorithm which on $x,1^s$ outputs a nonempty list $y_1,\ldots,y_k$ of the output width, allowing repetitions. Simultaneously for every test of description length at most $s$,

$$
\frac{1}{k}\sum_{i=1}^k T(y_i)
\ \ge\
\Pr_{r}\big[F_x(r)\text{ is defined and }T(F_x(r))=1\big]-\frac{1}{4} .
$$

Here $r$ is uniform on all seeds. The list precedes the choice of test. Undefined seeds contribute no required mass, and no certificates need be output. In particular the right side uses unconditional probability even when very few seeds admit colorings.

## Expressive power of the graphs

Boolean circuits with existentially chosen auxiliary bits can be imposed by polynomial-size precolored graphs. Express the gates and required outputs by clauses of width at most three, repeating literals in shorter clauses. Give each Boolean variable a complementary vertex adjacent to it and also restricted to Boolean colors. For Boolean ports $u,v,z$ use fresh $a,b$ forming a triangle with $z$, with extra edges $au,bv$. This permits precisely $z\in\{u,v\}$ in terms of colors. Equal inputs force the common color at $z$, and distinct inputs allow either color. Apply the gadget twice to select one of three literals and pin the final selection to 1. Private internal vertices allow the clauses to be imposed simultaneously. Fresh copies connected by Boolean equality can be used for any repeated ports.

Tests and SAT-oracle circuits simulate one another with polynomial overhead, including the input length. For a test, ask for extendibility after each candidate color choice in descending order, keeping the greatest feasible one. Each question is SAT-encodable by a direct coloring formula.

In the other direction, order the oracle gates topologically and introduce Boolean guesses for their answers. Compute all queries using these guesses. A guessed 1 requires a valid satisfying assignment to the query, checked by an ordinary Boolean circuit. A guessed 0 has no obligation. Include a variable for the circuit output. For every input there is a feasible assignment since all answer guesses may be zero. Order the answer vertices first among unpinned choices, ahead of all witnesses, output values and gadget choices. Given a correct prefix, a 1 is feasible at the next gate precisely if the actual query is satisfiable, since later guesses can all be zero. Thus the lexicographically greatest extension has the exact adaptive transcript. Read its output variable at the distinguished vertex.

## From interpolation and hardness to the list

For every $(x,r,j)$ the two assertions that there exists an extension with output bit $j$ equal to 0 or to 1 are disjoint NP predicates. A single separator under $I$ computes a total polynomial-time string $g(x,r)$ agreeing with every defined $F_x(r)$, by evaluating it at successive bit indices.

We use the relativized hardness-to-randomness theorem of Impagliazzo–Wigderson and Klivans–van Melkebeek as stated in [Impagliazzo, Kabanets and Wigderson, Theorem 14](https://www2.cs.sfu.ca/~kabanets/papers/exp_journal.pdf#page=8). For a fixed positive hardness exponent $\eta$ there are constants $c,d$ and a polynomial-time transformation. Given a truth table on $c\log_2 N$ bits of SAT-oracle circuit complexity at least $N^{c\eta}$, it maps $d\log_2 N$ seed bits to $N$ bits, fooling size-$N$ SAT-oracle circuits to error at most $1/N$. Take powers of two for $N$. Polynomial differences in explicit circuit encodings can be absorbed by reducing the exponent and enlarging the size budget.

Choose $N$ polynomial in $|x|+s+2$, at least $8$ and at least the seed width $m(n)$, large enough for every composed circuit $r\mapsto T(g(x,r))$, with $x$ hardwired. Use $\eta<\alpha$ and increase a fixed minimum for $N$ to pass the eventual hardness cutoff. Under $H$ the required table is computable in polynomial time in $N$ by evaluating its language at every address. Enumerate all generator seeds, truncate each output to $m(n)$ bits and apply $g$. This gives the list. Its average acceptance differs from the average on uniform seeds through $g$ by at most $1/N$. On defined seeds $g$ agrees with $F_x$, proving the inequality.

## Recovering the two assertions

For a disjoint NP pair, use an input graph whose proper extensions witness membership on either side and output its side bit. The circuit construction above gives a uniform graph family, independent of the seed. On either side the correct bit test accepts all legal outputs and all seeds have extensions. The two constant-size tests for a bit and its complement therefore give at least a three-quarters majority for the correct answer. A fixed sufficiently large $s$ suffices. Taking the majority separates the pair, proving $I$.

For hardness, use the family that always copies $m=n$ seed bits to the output. On $x=0^m$ use budget $s=2^{\lfloor\delta m\rfloor}$. If the list algorithm takes time at most $(m+s+2)^a$ up to a constant, choose a positive rational $\delta$ with $a\delta<1/2$. Define $L$ on $m$-bit strings by membership in this list. Computing the list and scanning it takes $2^{O(m)}$ time, and its support has density $o(1)$.

A test for the complement of $L$ would accept a $1-o(1)$ fraction of uniform outputs and no listed output. The inequality forbids every such test of size at most $s$ at every sufficiently large $m$. By the polynomial simulation above, a SAT-oracle circuit for $L$ of size at most $2^{\beta m}$, complemented at its output, would give such a test for a sufficiently small constant $\beta>0$. This proves $H$ with the stated length quantifier.
