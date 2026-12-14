# From rational exponential sums to linear integer arithmetic

A signed sum can vanish for infinitely many exponent tuples. The useful finite object is a list of linear conditions on **differences** of valuations. Common factors disappear, even when different groups of summands have different free factors.

**Scope.** The general reduction is a written consequence of the effective subspace statement in project 11 of Levent Alpöge, an anonymous collaborator and Claude. A sharper three-term estimate uses the rational abc development in the same project. The executable three-term compiler for the primes 2 and 3 and the single-base rule below have elementary proofs. These reductions have not been formalized here. No claim of priority is made.

## Arbitrary arity and arbitrary fixed rational bases

**Theorem.** Fix finitely many positive rational bases. Write
$$
 t_i(z)=c_i\prod_j b_j^{L_{ij}(z)},\qquad z\in\mathbb Z^d,
$$
where the coefficients are rational constants and each exponent is an integer affine form. An effective finite union of systems of integer linear equalities defines exactly the zeros of $\sum_i t_i(z)$. Thus these tests can be mixed with Presburger predicates, Boolean operations and integer quantifiers in any order. Negative nonzero bases are also allowed if congruences are included, by splitting exponent parities. All bases and coefficients are fixed before the integer play begins.

**Proof.** Delete zero terms. The empty equation holds everywhere and one remaining term never vanishes. Two terms cancel precisely when the signs oppose and their valuations match at every prime occurring in their coefficients or bases. Each valuation is an affine form, including for negative exponents. Equating a ratio of two terms to a fixed nonzero rational works by the same finite test, including primes of the target.

Suppose $m=r+1$ terms remain with $r\ge2$. Put $x=(t_1,\ldots,t_r)$ and let $S$ contain every prime occurring in the bases and coefficients. Use $|p|_p=1/p$ and the usual real absolute value. Set
$$
 M_v=\max_{i\le r}|t_i|_v,\qquad H=\prod_v M_v.
$$
Scaling to a primitive integer vector leaves $H$ unchanged by the product formula. In that representation $H$ is the maximum absolute coordinate, since at each finite place some coordinate is a unit. This is the exponential of the project's normalized logarithmic height over $\mathbb Q$.

Consider a solution. Use the $r$ coordinate forms and the form $-\sum_i X_i$. Their values are precisely the $m$ terms. At each place in $S\cup\{\infty\}$ omit one form of largest absolute value $D_v$ and keep the rest. Every such frame is independent, since replacing one coordinate by the negative sum has determinant of magnitude one. The product of all $m$ absolute values over these places is one, as the individual terms are nonzero rational $S$-units. Outside the listed places every $M_v=1$. Consequently the normalized frame product is
$$
 \prod_{v\in S\cup\{\infty\}}\prod_{\text{kept }i}
 \frac{|t_i|_v}{M_v}
 =\frac{H^{-r}}{\prod_{v\in S\cup\{\infty\}}D_v}
 \le H^{-(r+1)}.
$$
The frame may depend on the solution. The bound below is uniform over all frames.

Use the published effective subspace statement with field $\mathbb Q$, dimension $r$, $R=r+1$ forms and parameter $n=0$. Each form has height zero after adjoining the coordinate one. The absolute discriminant is one. In the source notation set
$$
 B=\mathrm{singleBound}(r,r+1,1,0)
   =2^{(16(2r+2))^{3r+70}\,2^{14}},
 \qquad A=4^r(r+1)^2.
$$
Here the last factor in the exponent uses $\lfloor\log_2 2\rfloor+1=2$. The frame inequality supplies exactly the exponent required. If $\log H>B(1+\sum_{p\in S}\log p)$, a nonzero rational $y$ satisfies $y\cdot x=0$ and has projective logarithmic height at most $A$.

Generate both families of branches using integers only.

**Small height.** Enumerate integer vectors $u$ of length $r$ with every coordinate nonzero and of absolute value at most $2^{2B(1+\sum_{p\in S}p)}$. This box contains the primitive representative since $\log p\le p$ and $e<4$. Require $t_i/t_1=u_i/u_1$ for $2\le i\le r$ and $t_m/t_1=-(\sum_i u_i)/u_1$. Discard a zero last target. These linear tests force the original sum to vanish.

**Large height.** Enumerate all nonzero integer vectors $y$ of length $r$ with absolute coordinates at most $2^{2A}$. The same height argument includes the promised primitive normal. Choose any $k$ with $y_k\ne0$. Recursively impose **both**
$$
 \sum_{i=1}^r y_i t_i=0,\qquad
 y_k t_m+\sum_{\substack{i\le r\\ i\ne k}}(y_k-y_i)t_i=0 .
$$
Adding the equations recovers $y_k\sum_i t_i=0$. Conversely any solution with this normal satisfies both. Each new sum has at most $r$ terms. Update the prime support for its changed coefficients.

Take the union over vectors and distribute intersections. The construction terminates by decreasing arity. It covers cancellations of proper subsums without a nondegeneracy hypothesis. Neither family needs a height test on the eventual integer play, because **every** accepted branch implies the original equation. This proves the theorem.

The boxes certify effectiveness and are impractical even in small dimension. The reduction adds no quantified variables. In a game whose signals and payoffs use these tests, the number of observation strings and the finite action tables stay unchanged. Translation preserves truth at every play. Hence the same strategies win, the same observation additions suffice and every counterexample play retains its original coordinates. For a single quantified sentence the winning next integers at each history are unchanged as well.

## A three-term route and the rational abc proof

For three nonzero terms the only possible sign pattern for a zero sum places two like signs against the third. Divide all magnitudes by the rational factor whose valuation at each prime is the minimum of the three valuations. This gives positive integers with joint gcd one. On a solution they are pairwise coprime by $a+b=c$. Put $P=\prod_{p\in S}p$. For $j=2$ the intermediate estimate below implies either $\log c<2^{2^{89}}$ or $c<\operatorname{rad}(abc)^2\le P^2$. Thus the primitive table can use
$$
 c<\max\{2^{2\cdot 2^{2^{89}}},P^2\}.
$$
For each ordered primitive triple compare the two ratios to the singleton by linear valuation differences. Distinct primitive triples give disjoint branches by uniqueness of normalization. This yields one universal table per prime support, reusable across signs, coefficients and affine maps.

### Source map

The [MIT source archive](https://math.mit.edu/~drew/alpoge-anon-claude/source/index.html) and [Andrew Sutherland's verification report](https://math.mit.edu/~drew/alpoge-anon-claude/) give the original projects and independent check status. The following locations are relative to the source directory of project 11. This account is based on reading the given source. Upstream kernel checking is attributed to Sutherland.

* **Effective subspace bound.** In `Statements/EffectiveSubspace.lean`, lines 20–40 define the height and frame product, lines 50–51 give the numerical bound and lines 61–68 state the hyperplane conclusion. `Statements/EffectiveSubspaceProved.lean` identifies the definitions and applies the theorem of `P/M50883.lean`, lines 16–35.
* **Rational abc.** `Statements/AbcInequalityRationalsProved.lean` identifies the rational statement by definitional equality. `P/M51623.lean`, lines 25–37, assembles two bounds. `P/M95433.lean`, lines 17–27, and `P/M12451.lean`, lines 19–38, expose their common intermediate estimate. For every integer $j\ge2$ there is $B_j\le 2^{2^{12j+65}}$ such that $\log c\ge B_j$ forces $(1-1/j)\log c<\log\operatorname{rad}(abc)$ for primitive positive triples. See `P/M41697.lean`, lines 104–108, and `P/M09223.lean`, lines 24–31 and 49–58. The final statement sets $j=n+2$ and absorbs the small cases into a tower of three powers of two starting at $12n+90$.
* **How the contradiction works.** The factor representation in `P/M41697.lean`, lines 87–89, writes each positive $x$ as $w\prod_{e=1}^r u_e^e$ with pairwise coprime $u_e$. The sum $\sum(e-1)\log u_e$ captures at least $(1-2/r)\log x-\log\operatorname{rad}(x)$. Lines 18–45 and 94–102 convert an assumed radical deficit into three polynomial relations and two rounds of weighted constraints. Here $r=600j$ and the common scale is $J=4\log c$.
* **Why two rounds matter.** In `P/M56484.lean`, lines 78–101, each round enlarges a vanishing space by taking a bounded, weighted intersection of spaces generated using the relations, the previous round and one prescribed power for each factor. The prime-selection conclusion gives one prime avoiding a chosen nonzero integer and annihilating the whole resulting space under evaluation. The first round uses the factor coordinates. The second uses $b$ and $a+b$ after ordering $a\le b$. The membership asserted at `P/M41697.lean`, lines 79–85, places the lifted power of $X_1(X_0+X_1)$ in the second space. In `P/M03901.lean`, lines 40–83, the avoided integer is $bc$. Evaluation would kill $(b^{p^m}c^{p^m})^{2\kappa+1}$ in characteristic $p$, impossible since $p\nmid bc$. This explains the final deduction. The construction of the prime and the auxiliary polynomial are substantive inputs to it.

## A seven-row compiler with elementary verification

For prime support contained in $\{2,3\}$ the primitive triples up to interchanging the summands are
$$
 (1,1,2),\ (1,2,3),\ (1,3,4),\ (1,8,9).
$$
Indeed the entries are pairwise coprime, so one is one. If two are one the first row follows. Otherwise the other two entries are powers of distinct primes differing by one. In $2^a=3^b+1$, reduction modulo four forces $a=1$ when $b$ is even, which is impossible for positive $b$. For odd $b$, reduction modulo eight gives $2^a\equiv4$, hence $a=2$ and $b=1$. In $3^b=2^a+1$, the case $a=1$ gives $b=1$. For $a\ge2$ reduction modulo four makes $b$ even. The factors $3^{b/2}-1$ and $3^{b/2}+1$ are positive powers of two differing by two, necessarily two and four. This gives $b=2,a=3$.

The compiler tests all seven ordered rows. Each compares two valuation differences at each of two primes. A row suffices because equal valuations at all support primes identify positive rational ratios. One row must hold on a solution by the classification above. The compiler never evaluates a power of a variable exponent.

Use `kind` equal to `rational` with the integer `prefix` and `formula` syntax. Inside Boolean combinations, `["unit_sum", A, B, C]` means $A+B=C$. A term `[s, u, v]` means $s\,2^u3^v$, with $s$ equal to $1$ or $-1$. Each exponent is an integer or a pair consisting of an integer offset and a dictionary of integer coefficients. For example $2^x+1=9$ has the unique solution $x=3$.

~~~json
{"kind":"rational","prefix":[["exists","x"]],
 "formula":["unit_sum",[1,[0,{"x":1}],0],[1,0,0],[1,0,2]]}
~~~

`compile_atom` also accepts free variables. `compile_problem` checks all names and returns the translated arithmetic problem. `solve` and `move` apply the arithmetic routines, and `verify` recompiles before replaying the arithmetic certificate. Its input digest binds the translated sentence. The same compiler is used on both paths. The reported work counts the arithmetic computation after translation. The attribute `linear_tests_upper_bound` charges up to 28 new comparisons per unit equation before simplification. The tests compare 19,208 constant instances against exact rational arithmetic and exercise quantified play and rejection of altered certificates.

## A practical reduction for one base at any arity

The helper `compile_power_sum(a, b, terms)` takes coprime integers $a>b>0$ and pairs `[coefficient, exponent]`. It returns a formula of linear integer equalities for $\sum c_i(a/b)^{L_i}=0$, ready for insertion in an arithmetic sentence. The $c_i$ are integers and the $L_i$ have the affine syntax above. Clear rational coefficient denominators first. A base between zero and one can be inverted by negating its exponents.

**Gap lemma.** Drop zero terms, divide the coefficients by their gcd and let $C=\sum|c_i|$. In a vanishing sum, if the evaluated exponents have a gap $g$ with $a^g>C$, each side of the gap vanishes separately.

To see this, shift the minimum exponent to zero. Write $h$ for the largest exponent below the gap and $L$ for the largest overall. Multiply through by $b^L$. Every upper term is divisible by $a^{h+g}$, so the lower sum is also divisible. Cancel $b^{L-h}$ from that sum by coprimality. The resulting integer is
$$
 \sum_{e_i\le h} c_i a^{e_i}b^{h-e_i}
$$
of magnitude at most $Ca^h<a^{h+g}$. It is zero, proving the lemma.

Consequently the first surviving term must have some other exponent within $\lfloor\log_a C\rfloor$ of its exponent. Otherwise the gaps on either side, when present, isolate a vanishing singleton. For each possible neighbor $i$ and signed difference $d$ in that range, impose $L_i-L_1=d$. Under this equality combine the two terms with coefficient $c_1+c_i(a/b)^d$, clear denominators and recurse. Every retained branch implies the starting equation by substitution, and the gap lemma guarantees coverage. Each recursion removes at least one term. An empty sum is true and a nonempty sum of one sign is false. Recompute $C$ with the new coefficients at each step. The branching cost can still be large, but it is independent of the magnitudes of the unknown exponents.

~~~python
from rational import compile_power_sum, move
f = compile_power_sum(3, 2, [[2, [0, {"y": 1}]], [-3, [0, {"x": 1}]]])
p = {"kind": "rational", "prefix": [["forall", "x"], ["exists", "y"]],
     "formula": f}
assert move(p, [-10**30]) == -10**30 + 1
~~~

The test suite includes a further 1,029 exact four-term comparisons for the bases $2,3/2,5/3$. This helper runs before the arithmetic sentence is submitted. The general multiple-base construction for arbitrary arity remains a mathematical algorithm.
