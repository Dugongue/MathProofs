# Uniform finite strategies across all algebraically closed fields

Fix integer polynomial tests in a hidden field tuple, with field-valued parameters chosen separately at queries and replies. Permit an arbitrary global design tuple. How many binary measurements are necessary? The answer can depend on characteristic. For example, to recover a root of $X^2=1$ by equality queries requires one question except in characteristic two, where no question is needed.

**Theorem.** With finitely many query and reply types and nonnegative integer prices by query type, finite solvability at any fixed budget is uniformly constructible in the design. So is finite solvability with no budget bound. In each problem there is a **computable common depth bound** for every successful design over every algebraically closed field. One can compute the optimal price over designs in characteristic zero and the complete finite list of exceptional prime characteristics with their prices, including impossibility.

A type has a tuple of local parameters with a constructible domain depending on the design. Legality of the world, permissibility of the design, observation bits and reply correctness are Boolean combinations of polynomial equations. Require an allowed design and nonempty legal worlds. Trees are finite, their price the maximum total price on a branch. A query or reply at a node can use any parameters in its domain. The theorem includes uncountable menus and freely repeatable zero-cost questions.

## Encoding limits by finitely many points

Work for now in one algebraically closed field $K$ with one fixed design. Write $F(x)$ for the list of all distinct world monomials appearing in the tests, including 1. Put $d=|F|$ and $D$ equal to the maximum degree, increased to 1 if necessary. Record the truth of **every** equation $uF(x)=0$ for $u\in K^d$ in a product of discrete bit spaces.

At a limit of such records the coefficients marked true form a linear subspace $L$. Indeed each particular linear dependence respects the truth values at actual points and involves only finitely many coordinates. Let
$$
X_L=\{x\mid F(x)\in L^\perp\}.
$$
Here the pairing is between row and column vectors, with no conjugation. A basis of $L$ imposes at most $d$ equations on $x$. All of them can be imposed simultaneously while avoiding any finite list of equations with coefficients outside $L$, by the definition of closure. In particular $X_L$ is nonempty and $F(X_L)$ spans $L^\perp$, since otherwise one further linear equation outside $L$ would hold everywhere on it.

Thus one may choose $d$ points $a_1,\ldots,a_d$ of $X_L$, allowing repetitions, whose feature columns span $L^\perp$. For these anchors declare $u$ true precisely if $uF(a_i)=0$ for all $i$. This describes $L$ without quantifying over arbitrary subspaces.

## Testing that an anchor list is genuine

For any candidate anchors define $X$ by requiring $F(x)$ to belong to their column span. This is first-order by introducing scalar multipliers. It is also an affine algebraic set cut out by at most $d$ equations of degree at most $D$, using the annihilator of the span. It has at most $B=D^d$ irreducible components. Indeed affine degree summed across components is submultiplicative under intersection by the [affine Bézout inequality, Theorem 6.3.7 and Proposition 6.3.8](https://www.research-collection.ethz.ch/server/api/core/bitstreams/82c83574-615b-4df8-8569-900c5d8f9566/content#page=88). Each nontrivial hypersurface contributes at most its defining degree and every component contributes at least one. Identically zero equations can be dropped.

Test whether for every list of $B$ rows $u_j$, each nonzero on at least one anchor column, there exists $x\in X$ with every $u_jF(x)\ne0$. Necessity was proved above. For sufficiency, if a finite list of such equations covered $X$ by their zero sets, each irreducible component would lie in one member of that finite cover. At most $B$ equations would then suffice, padded by repetitions if necessary. This contradicts the test. Consequently every finite set of requested true and false coordinates is realizable, exactly the required closure property. This argument is independent of characteristic.

For affine features the inverse image of the span is a nonempty affine subspace, hence irreducible. Each proposed false equation fails somewhere on it, so the simultaneous avoidance test is automatic. For a single variable an even smaller description suffices. Either the limit makes a nonzero polynomial vanish and is an actual point, by finiteness of its roots, or it declares only the zero polynomial to vanish. The latter generic record is realizable on any finite list since $K$ is infinite. The implementation uses these shortcuts.

## From records to trees

Evaluate legality and all query and reply bits at a genuine list by the indicated rule on each polynomial equation. For fixed parameters the rule uses finitely many record coordinates. Legal limit records therefore give precisely the closure of the joint query and validity words of legal worlds, by continuity and compactness. In particular a finite tree that works at all ordinary legal points works at all legal records.

Use the [compact free-query criterion](../FreeRealStrategies/README.md). At each legal record $v$ require that some paid tree within budget work on all legal records $w$ agreeing with $v$ on every allowed free query. This is necessary by pruning. For sufficiency, a fixed tree succeeds on a clopen set of joint records. The projection of its compact failure set onto the free coordinates is closed. A tree correct on one fiber is therefore correct throughout some finite free neighborhood. A finite subcover gives a finite preliminary scan and a choice of paid tree for each realized scan outcome.

Agreement is a first-order universal test over free parameters. Paid-tree existence is first-order by induction on budget. Choose either a reply valid on every remaining record, or one affordable positive-price query such that both subclasses have solutions with the remaining budget. In the unpriced question make every probe free. The only paid-tree case then needed is a common reply. This gives a single field formula $S(z)$ for either question. [Closed-field elimination](../CharacteristicProfiles/ClosedFields.md) makes it constructible uniformly over all characteristics.

## Why a uniform depth bound follows

For each $h$ write $S_h(z)$ for the ordinary bounded-height problem. This has a direct first-order recursion on actual worlds, decreasing the height even at free probes. Suppose no common bound existed. Take the axioms of algebraically closed fields, add constants for the design, and assert $S(z)$ and $\neg S_h(z)$ for all natural $h$. Every finite subset has a model by the assumption and monotonicity. By [first-order compactness](https://plato.stanford.edu/entries/modeltheory-fo/) there is an algebraically closed field satisfying all of them at once. The preceding finite-strategy criterion applies over that field itself, giving a finite tree of some ordinary height. This is a contradiction.

Test $h=0,1,\ldots$ for the absence in **all** characteristics of a design with $S(z)\land\neg S_h(z)$. Elimination decides each test and the argument proves termination. For the unpriced problem, multiply its common height bound by the largest query price, taking zero for an empty menu. Every feasible instance has an optimal price in the resulting finite range. For each budget in the range eliminate the design existentially. The resulting sentence has constant truth away from a computable finite set of primes. Taking the first successful budget gives the asserted price profile, using infinity if no budget succeeds.

## Examples and cost of computation

Over an unrestricted hidden scalar, no finite tree exactly recovers it. By contrast, to return any different scalar, test equality with zero and return one on equality and zero otherwise. One query is necessary because no constant reply works. If it costs zero this problem has price zero and optimal height one.

The [program](Source.md) includes these tests, a family $X^2=z$, an affine plane test, and an example feasible precisely in characteristics five and seven. This is a mathematical proof. The executable is intended for small instances. Even univariate elimination with several consecutive adaptive parameters can grow rapidly. The general nonlinear anchor test has $D^d$ coefficient rows and can be impractical.
