# A finite decision rule for quantified linear integer arithmetic

**Theorem.** Every finite object accepted by `recognizes` describes a closed sentence with a unique truth value. With unrestricted time, memory and integer precision, `solve` terminates, returns that truth value and produces a replayable certificate. Acceptance by `verify` implies the claimed truth value. At every proper integer history of the quantifier game, `move` computes a winning next integer if one exists.

This is a sufficient syntactic criterion. It covers arbitrary quantifier alternation over the unbounded integers, arbitrary Boolean connectives expressed with conjunction, disjunction and negation, and fixed positive moduli. Products of variables and variable moduli lie outside the language. No efficiency claim follows from recognition.

## Objects and examples

An object has exactly three fields. Its `kind` is `"arithmetic"`. Its `prefix` is a list of pairs `["exists", name]` or `["forall", name]`, outermost first. The names are distinct nonempty strings. All variables range over $\mathbb Z$. Its `formula` follows the grammar below.

| Form | Meaning |
| --- | --- |
| `true` or `false` | Boolean constant |
| `["and", F, ...]` or `["or", F, ...]` | Any number of children. Empty conjunction is true and empty disjunction false. |
| `["not", F]` | Negation |
| `[op, A, b]` | $A\cdot z$ compared with $b$ using `<`, `<=`, `=`, `!=`, `>=` or `>` |
| `["mod", A, b, m]` or `["nmod", A, b, m]` | $A\cdot z\equiv b\bmod m$ or its negation |

Here $A$ is a dictionary from prefix names to integer coefficients. Missing coefficients are zero. The right side $b$ is an integer and $m$ a positive integer. Boolean and floating-point values cannot serve as integers. Empty prefixes and unused bound variables are allowed. Use JSON objects and arrays represented by Python dictionaries and lists. The module needs Python 3.9 or later and its standard library.

```json
{
  "kind": "arithmetic",
  "prefix": [["forall", "x"], ["exists", "y"]],
  "formula": ["and", ["<=", {"y": 7, "x": -1}, 0],
                     ["<", {"x": 1, "y": -7}, 7]]
}
```

This sentence asserts that every integer $x$ admits $7y\le x<7y+7$. For this object $p$, `solve(p)["answer"]` is true and `move(p, [-1])` returns $-1$. Replacing the matrix with `["=", {"y": 2, "x": -1}, 0]` gives a false sentence. The universal player wins with any odd $x$. Obtain such a move by calling `move(p, [])` on the modified object.

## Proof by projection

Put the matrix or its negation into disjunctive normal form by distribution. Rewrite strict comparisons by a unit shift, split disequalities into two strict inequalities and complement a modular test by switching its sign of assertion. Treat a universal block by $\forall x\,F=\neg\exists x\,\neg F$. Keep the negative form through consecutive universal projections and complement only at block changes or when decoding the final constant. Existential projection distributes over disjunction.

Fix a conjunction and eliminate $x$, leaving parameters $y$. Retain every literal independent of $x$. Write the others as
$$
 a_i x \ \mathrel{\diamond_i}\ R_i(y),\qquad R_i=b_i-v_i\cdot y,\quad a_i\ne0
$$
where $\diamond_i$ denotes $\le$, equality, congruence or noncongruence. At normalization divide a linear form by its coefficient gcd, including the modulus in the gcd for modular tests. Round inequality right sides down after division. For equality and modular tests, incompatible divisibility makes the positive test false and its negation true. Evaluate constant rows directly. Retain the tightest parallel bound and replace touching opposite bounds by equality. Each operation preserves truth pointwise.

**Skip and pivot.** With no active rows any integer works. An equality fixes $x=R_i/a_i$. Require $|a_i|\mid R_i$, substitute and multiply by $|a_i|$. Multiplying the modulus by the same factor preserves both modular predicates. This also projects any branch where a specified inequality has fixed slack $e$ by using $x=(R_i-e)/a_i$ and checking the original rows.

Assume henceforth there is no active equality. For modular rows put $g_i=\gcd(a_i,m_i)$, $q_i=m_i/g_i$ and $P=\operatorname{lcm}_i q_i$, with empty lcm one. Every modular truth value is invariant under $x\mapsto x+P$.

**One-sided bounds.** When lower or upper bounds are absent, any compatible modular witness can move by multiples of $P$ far enough to satisfy every bound. A complete rule tests the modular rows at $0,\ldots,P-1$.

If all active modular rows are positive, avoid enumeration. Require $g_i\mid R_i$ and, for every pair, impose
$$
 g_i g_j\gcd(q_i,q_j)\mid a_jR_i-a_iR_j .
$$
Indeed each row fixes $x$ modulo $q_i$ after division by $g_i$ and inversion of the reduced coefficient. Comparing residues modulo $\gcd(q_i,q_j)$ gives the displayed identity. Pairwise consistency suffices since for each prime the largest prime power occurring fixes a compatible residue for all smaller powers. Combine these coprime prime powers by Bézout's identity. The solver uses the equivalent divisor $\gcd(m_im_j,m_i a_j,m_j a_i)$. After dividing out $g_i g_j$, coprimality of each reduced coefficient with its own reduced modulus gives the same prime exponents as $\gcd(q_i,q_j)$.

**Two-sided bounds.** Choose either all lower or all upper rows. From any witness step in multiples of $P$ toward that side until the next step fails. This happens after finitely many steps because that side is bounded. The opposite side remains satisfied. A violated row $i$ on the chosen side had slack $0\le e<|a_i|P$ before the failed step. Enumerating these rows and slacks with the pivot construction is complete. Each successful branch yields an integer witness by substitution. Alternatively, for opposite bounds $v\cdot z\le b$ and $-v\cdot z\le c$ involving $x$, the first slack lies in $[0,b+c]$. Enumerating this strip suffices even if the period is much larger.

**Unary interval shortcut.** If all active rows involve only $x$, intersect their inequality bounds. Keep at most one period of this interval next to a finite endpoint, or $[0,P-1]$ if neither endpoint exists. Periodicity preserves existence. Primitive unary modular tests specify one required or forbidden residue apiece. Merge required tests, and use inclusion–exclusion over subsets of forbidden classes. Each intersection is empty or a single class $r\bmod d$ by the same compatibility argument. Its count on $[L,H]$ for $L\le H$ is
$$
 \left\lfloor(H-r)/d\right\rfloor-\left\lfloor(L-1-r)/d\right\rfloor .
$$
An empty interval counts zero. Retain the fixed rows exactly when the resulting count is positive.

All branches are finite and produce the same literal language on fewer variables. Induction on the prefix length proves termination and correctness, including the empty prefix. For a proper history, eliminate the suffix after the next variable, orient the residual formula toward truth on existential turns and falsity on universal turns, then substitute the history. Solve the resulting unary clauses by equality, period enumeration or bisection using the interval count. Each returned move meets its objective against optimal subsequent play by the projection invariant. Failure of every clause means the player has no winning move.

## Replay and cost

`solve(p)` returns `None` on unsupported input. Otherwise it returns `answer`, `certificate` and `work`. The certificate records an input digest and a stage per projected variable. Each stage contains one rule per ordered input clause and a digest of the normalized output. A rule records its name, row indices, period, charge and optional unary count. Large rule integers use hexadecimal strings. `verify(p, result)` rejects malformed data and replays the rules. It separately compiles the Boolean matrix, checks rule coverage and costs, projects by integer cross-products and checks interval counts by propagating a signed sum of residue classes. It shares parsing, normalization, Boolean operations on clause sets and the rule-selection policy with the solver. The checker recomputes the final constant and every transition. Digests detect mismatches and serve no logical role in the proof.

`work` starts with one unit per matrix node and adds the following charges per projected clause.

| Rule | Charge |
| --- | --- |
| Skip or pivot | $1$ |
| Compatibility with $d$ active modular tests | $1+d(d+1)/2$ |
| Residue enumeration | $P$ |
| Boundary on side $S$ | $P\sum_{i\in S}\lvert a_i\rvert$ |
| Strip | $b+c+1$ |
| Interval with $k$ forbidden tests | $2^k$ |

This is a reproducible logical count. It omits Boolean distribution, normalization, bit costs and memory. Large periods and intermediate disjunctions can exhaust practical resources. Replay can be as expensive as solving. `move` accepts a list of integers assigning a proper initial segment of the prefix, returns `None` if there is no winning move and raises `ValueError` for a malformed or complete history. `examples()` provides seven sentence and truth-value pairs.
