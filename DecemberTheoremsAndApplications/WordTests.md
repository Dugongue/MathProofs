# Exact values and strict comparisons on context-free inputs

**Status.** This is an informal synthesis of two separate inputs. Use the [torus calculation for integer exponents](Exponents.md) from [OpenAI, effective Zilber–Pink, Theorem 1.2 and §6.3](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf), and the [open convex lattice test](Algorithms.md) from [OpenAI, Schanuel, Theorem 1.1 and Corollary 1.4](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Schanuels-conjecture-December-11-2026/paper.pdf). We keep the fixed torus and its supplementary data. There is no independent verification of the manuscripts or priority claim.

## Word constraints with cancellation

Take a context-free grammar and a finite list of weighted finite automata over its terminal alphabet. Each transition reads one letter. The value on a word is the sum over accepting paths of the product of the initial, edge and final weights. A path using a zero weight is omitted. Assume each automaton has a supplied finite bound on its number of accepting paths on any one word. No bound on word length or on the number of grammar derivations is needed.

For the exact tests, fix upper bounds $b$ on the sum of the path bounds and $k$ on the number of nonzero algebraic generators $\alpha_1,\ldots,\alpha_k$ used in the weights. The generators themselves are inputs. Put
$$
 T=(e,\log p_1,\ldots,\log p_r)
$$
for any finite list of distinct primes. Edge weights have the form $\alpha^a T^v$ in multi-index notation with integral exponents, and initial and final weights can be rational functions of $T$ with algebraic coefficients. Algebraic matrices of weights are included by taking their nonzero entries as generators when the bound allows it.

**Theorem.** Impose any Boolean combination of polynomial equalities on the automata values with coefficients in $\overline{\mathbb Q}(T)$. Arbitrary Presburger constraints on letter counts and extra integer parameters are allowed. One can compute a Presburger formula for all attainable tuples of letter counts and parameters. In particular one can decide existence, universality relative to the grammar for fixed parameters, and infinitude of the accepted word set. One can compute its ultimately periodic set of lengths.

**Proof.** For each possible tuple of numbers of accepting paths, annotate the word by listing those paths in parallel. The annotation records edge identities, so parallel edges cause no ambiguity. Fix the initial and final states of the listed paths by a finite case split. A finite automaton verifies each path and pairwise distinctness by remembering which pairs have differed. Reject also words with more paths than listed. The latter property is regular since one can guess one more than the specified number of distinct accepting paths on the unannotated word, then determinize. Thus paths have been listed exhaustively, including cases with none. For the empty word just evaluate the finitely many length-zero paths directly.

The annotated language is context-free. In the grammar one may replace a terminal by all its allowable annotations and intersect with the finite state checks by keeping start and end states on each nonterminal. By [Esparza, Ganty, Kiefer and Luttenberger, Theorem 1.1 and §3](https://arxiv.org/pdf/1006.3825), one effectively obtains its semilinear set of count vectors $u$. Both the original letter counts and the edge multiplicities for every listed path are linear functions of $u$.

The entries of $T$ are algebraically independent. Indeed the numbers $1,\log p_1,\ldots,\log p_r$ are rationally independent by unique factorization and transcendence of $e$. Schanuel gives the assertion since the prime exponentials are algebraic. This also makes all coefficient and denominator checks effective by formal polynomial arithmetic.

Introduce one algebraic coordinate $x_j=\alpha^{L_j(u)}$ per path, where $L_j$ collects its edge exponents. Its contribution is $c_j(T)T^{V_j(u)}x_j$, with $V_j$ integral linear and $c_j$ determined by the endpoints. Substitute these expressions into one exact test, clear the coefficient denominators and expand. This gives an identity
$$
 \sum_{\nu=1}^{N} d_\nu x^{a_\nu} T^{W_\nu(u)}=0
$$
with algebraic $d_\nu$ and integral affine vector functions $W_\nu$. Branch over partitions of the terms according to equality of the $W_\nu(u)$. Equality within blocks and inequality between blocks are Presburger conditions. In each block the sum of the $d_\nu x^{a_\nu}$ must vanish, and these conditions suffice, by algebraic independence even for Laurent monomials. The torus calculation now applies in dimension at most $b+k$, regardless of the degree of the original polynomial, the number of primes or the size of the grammar. It returns Presburger formulas for these conditions. With purely algebraic data this part needs no Schanuel input.

Combine the formulas as specified and project the annotated counts. For universality apply the same construction to the negated test **before** projection, since different words can have identical counts. Projecting onto total length gives an effectively ultimately periodic set by Presburger elimination. Over a finite alphabet unbounded length is equivalent to infinitude. A witness for a feasible fixed parameter can be recovered by word enumeration and exact testing. $\square$

## Joint comparisons

**Theorem.** In the same existential word problem one can simultaneously require any finite list of strict inequalities $A(w)<B(w)$ on additional automata. Here $A$ has bounded ambiguity, $B$ is unambiguous and their nonzero weights are positive reals uniquely defined by given parameter-free real exponential formulas. Their paths need no algebraic generator bound. A feasible word can still be produced. The same holds for weak inequalities if the automata in them also meet the exact-test hypotheses within the fixed bounds.

**Proof.** Include these paths in the annotation. A missing right path makes a strict comparison impossible. A missing left side and present right path satisfies it automatically. Otherwise divide by the unique positive right path weight. Each strict comparison becomes
$$
 \sum_j \exp(\ell_j(u))<1,
$$
where each $\ell_j$ is real affine with definable coefficients, obtained by adding logarithms of factors with their multiplicities. Solve all exact tests first. The remaining integer possibilities after projection onto annotated counts form an effective finite union of linear sets $u=u_0+\sum_i n_i v_i$ with $n_i\in\mathbb N$. Substitute this parametrization and impose $n_i>-1$ on integer $n_i$. The strict tests define an open convex set in the real $n_i$, so the lattice test decides feasibility on every branch. Recover an annotated word by enumeration for a feasible count vector. A weak inequality splits into strict comparison or exact equality. This proves the assertion without a claim of semilinearity for strict tests. $\square$

For example the same word may have to satisfy $A_1(w)A_2(w)=A_3(w)^2$, a congruence on the number of return letters, and a strict threshold on a sum of positive path weights. The exact test allows cancellation even among complex paths. The comparison direction extends the counterexample search for containment in [Daviaud et al., Theorem 17 and §6.1](https://arxiv.org/pdf/1804.09077). The use of path products also connects to the unit equations in [Puch and Smertnig, §§5, 9](https://arxiv.org/pdf/2410.03444). Their structural questions about representations are distinct from the simultaneous value tests here.

## A boundary from Manin’s systems

Even the exact problem with a single quadratic test becomes undecidable when linear ambiguity is allowed. Use the scalar multiplication case of [Manin, §7](https://arxiv.org/pdf/2007.10632), allowing a finite system of bilinear equations with integral constants. Represent each integer variable by the difference of the counts of two distinct letters over the full regular language. A unit-weight automaton counts one chosen letter by guessing one occurrence and accepting just when that guess is made exactly once. Its ambiguity is at most the word length. Substituting these outputs gives a system of quadratic equations, with every integer assignment realized by a word.

To combine $s$ residuals $f_j$ into one test, use $\sum_{j=0}^{s-1} e^j f_j=0$. Since the residual values are integers and $e$ is transcendental, this is equivalent to the entire system. This negative result uses only classical transcendence of $e$. If the number of automata must also stay fixed, start with a fixed universal Diophantine polynomial for a computably enumerable complete set, with the single input parameter specialized to a numeral. Replace each arithmetic gate by a linear or quadratic equation, giving a fixed number of letter counters. The same argument applies, and only the coefficients of the test vary.
