# Shared inputs and exact adaptive costs

Suppose a tuple $z$ of integers is hidden. A legal predicate restricts $z$. Each question tests a predicate of that same tuple and costs a fixed nonnegative integer. Every possible output has its own acceptance predicate. The output must be valid on every legal input consistent with the observed replies.

## An example with a tenfold saving

Write $x\ge0$ for the hidden integer. One question costs 1 and tests the sign of $(-1)^x$. Another costs 9 and asks if $x$ is an attainable Frobenius depth for the equation over $\mathbb F_2[t]$
$$
 X^5+tY^5+(1+t)Z^5=0
$$
with the primitive nonconstant convention of [the polynomial theorem](Polynomial.md). Return yes if either the sign is positive or the depth is attainable.

Here the attainable depths are exactly the multiples of four. At each descent the two positive multiplicities are replaced by the least positive representative of their half modulo five. They cycle through $1,3,4,2$. Only multiplicity one passes the degree bound, with solution $(1,1,1)$ at the reduced level. The second bit therefore implies the first. The reachable reply pairs in order of increasing question cost are $(0,0),(1,0),(1,1)$. The exact cost is 1 since both answers occur. The full independent two-bit cube would also allow $(0,1)$, forcing cost 10 on the all-negative branch.

~~~python
from test_sequences import shared
import engine, hidden

problem = shared()
proof = engine.solve(problem)
assert engine.verify(problem, proof)
result = proof["evidence"]["test"]
assert result["reachable"] == 3 and result["price"] == 1
assert hidden.play(result["tree"], lambda q: q == "parity") == "yes"
~~~

## The exact reduction

Let $f(z)$ be the full Boolean response word, including presently unavailable tests. Keep a word $w$ precisely when the formula $\exists z\, [L(z)\land f(z)=w]$ is true. On each retained word allow output $a$ precisely when
$$
 \neg\exists z\, [L(z)\land f(z)=w\land\neg G_a(z)].
$$
Empty fibers disappear. An output must work throughout a nonempty fiber. For instance, if a single word covers inputs that require opposite answers then neither answer survives on that word.

Every decision tree has exactly the same price on the reduced game. It follows identical branches on $z$ and $f(z)$, and its leaf answer is valid for every legal $z$ exactly when it is allowed on every retained word. This proves equivalence for **each** budget and each choice of available questions, including after fixing any observation history. It preserves every inclusion-minimal repair by adding unavailable questions. The argument works for an arbitrary admissible domain and output relation. See the Lean theorem `EnginePeriodic.fiberBudget`.

For one natural index, when all bits and acceptance predicates are periodic from $B$ with period $P>0$, we may instead keep $n<B$ and replace larger indices by $B+((n-B)\bmod P)$. Keep only representatives attained by some legal input. The representative need not itself satisfy the legal predicate. The Lean theorem `EnginePeriodic.periodicBudget` formalizes this exact equivalence. For example if only $n=100$ is legal and $B=0,P=3$, the representative is 1. Testing legality again at 1 would incorrectly remove the input.

For $q$ questions and $a$ answers the first reduction needs at most $(1+a)2^q$ existential decisions. At a set of surviving words, stop if an output is common. Otherwise any useful first question splits it into two nonempty parts. Minimize price plus the larger child cost. If no split leads to acceptable leaves, partition by all available bits. A failing class supplies one rejecting word per answer. Enumerating subsets of unavailable questions in increasing cardinality and skipping supersets of successful subsets gives every minimal repair.

The implementation replays each existential certificate, checks the proposed tree, then tries to beat its price by one with a separate budget recursion. At a negative budget failure is immediate. With a nonnegative budget and no common answer, every split must have a losing child for the budget to fail. The induction decreases the number of surviving words. In the absence of a feasible tree the verifier recomputes the obstruction and minimal repairs. A conflict lists words that each have a rejecting legal preimage. Different answers can have different rejecting preimages of the same word.

## Language

For `kind` equal to `hidden` provide exactly `variables` (distinct names), `legal`, `questions`, `accept` and `budget`. Questions are named objects with `test` and `cost`. A null cost makes a question unavailable. Up to 12 tests are supported. The nonempty `accept` dictionary maps names to formulas. The inner budget is a nonnegative integer. The Boolean answer reports whether a plan meets it. For an empty legal domain any constant works. Setting all available prices to zero still tests coverage. A portfolio's price for invoking this entire solver counts separately.

For `kind` equal to `sequences` use `prefix` and `formula`. A prefix lists `["forall", name]` or `["exists", name]` from outside in, ranging over all integers. An empty prefix is allowed. Formulas admit Boolean constants, `["not", F]`, `["and", ...]` and `["or", ...]`. A linear atom `[op, A, b]` compares the dot product given by the coefficient dictionary `A` with integer `b` using `< <= = != >= >`. Use `["mod", A, b, m]` or `["nmod", A, b, m]` for congruence or its complement with fixed positive modulus. Missing coefficients are zero.

The following atoms can occur in these sentences, in the hidden game and, through `hidden.compile_strategy`, in the original simultaneous strategy language. An index `I` is `[offset, A]` or recursively `["abs", terms, I]`. Each term `[b, [c0, c1, ...]]` contributes $b^n(c_0+c_1 n+\cdots)$. The nested index applies the absolute value of their sum. An atom requiring a natural index is false when its innermost affine index is negative.

| Atom | Test |
| --- | --- |
| `["sign", I, terms, keep]` | The sign at the index belongs to a specified list of values from $-1,0,1$. |
| `["orbit", I, c, v, m, r]` | The recurrence value is $r$ modulo $m>0$. |
| `["zeros", I, c, v, p, t, scan]` | The recurrence is zero. Recognition requires the full certificate from [Theorem 2](Sequences.md). |
| `["depth", I, equation]` | At least one solution at this exact depth. Use a `polynomial` object without `ask`. |
| `["unit_sum", A, B, C]` | A signed [rational unit equation](Rational.md). |
| `["power_sum", a, b, terms]` | The [single-base exponential sum](Rational.md) vanishes. Here terms are pairs of integer coefficient and affine exponent. |

In the recurrence tests, `v` is the initial list in chronological order. At each step drop the first value and append the dot product of `c` with the **reversed** list. The lists must have equal positive length. The zero test inspects at most `scan` initial positions per residue for the required witnesses. If the prime, matrix period or quotas fail, that test is unsupported. A failed search cannot certify absence. A modular orbit test needs no prime.

~~~python
import sequences
index = [0, {"x":1}]
zero = ["zeros", index, [3,-5], [0,1], 3, 2, 1]
q = {"kind":"sequences", "prefix":[["exists","x"]],
     "formula":["and", zero, [">",{"x":1},0]]}
assert sequences.solve(q)["answer"] is False
~~~

Each translation is pointwise on integer assignments and introduces no new variables. Boolean operations, arbitrary quantifier order and winning moves at each history therefore transfer. `sequences.move` accepts the original history. Translating the legal predicate, signals and payoff table before the original simultaneous strategy procedure preserves the entire family of winning response tables. The arithmetic replay verifies the translated sentence. Translation itself is shared by the solver and verifier. Resource costs for that work, including the polynomial search, are additional to the arithmetic transcript.

## The wider mathematical consequence

Using the general Skolem zero-set theorem identified in [the source guide](Sequences.md), take any Boolean combination of recurrence-zero tests at arbitrarily nested squared recurrence indices, beginning at integer affine forms. Add any fixed-base rational exponential equations from [the effective subspace reduction](Rational.md) and any admissible polynomial depth predicates. Every resulting input test is effectively Presburger. Apply the inverse-image construction at each nesting level, encode singletons and progressions by linear equalities, inequalities and congruences, and then apply the two existential tests above. Thus even with arbitrarily many integer parameters, arbitrary additional integer quantifiers inside the tests and finitely many observations, the exact feasible budgets, minimal observation extensions and optimal trees are computable. Bound names may be renamed apart and each existential test put in prenex form.

This last consequence invokes two external theorems. The executable grammar above is a smaller, independently justified language. It uses quantifier-free tests in games and a common prefix in sentences. It makes no assumption that an unknown recurrence has an available zero certificate.
