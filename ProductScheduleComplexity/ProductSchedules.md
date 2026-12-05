# Complexity cutoffs for schedules that implement matrix multiplication

How hard is it to find a legal implementation of a specified matrix product? There is an implementation restriction with exact cutoffs at one and two. The restriction counts how many outer-product contributions must be supplied through a prescribed schedule. The operands, their dimension, the arithmetic, and the meaning of a correct answer can all be held fixed.

## The decision problem

For integer $d\times d$ matrices write $U_j(A,B)=A_{:j}B_{j:}$, the outer product of column $j$ of $A$ with row $j$ of $B$. Then
$$
AB=\sum_{j=1}^{d}U_j(A,B).
$$
The input template $G$ is an explicitly listed finite directed graph with an entry and an exit. An edge can add a signed integer $a$ copies of one term, test whether the current multiplicity of one term is zero, or do nothing. Weights are signed binary integers. An execution chooses one finite entry-to-exit walk. Loops, branch choices and exact integer arithmetic are allowed.

Fix the numerical parameter $k$, with $0\le k\le d$. The first $k$ terms must be supplied entirely by the template. Their multiplicities start at zero, every update must leave them nonnegative, and a zero test on such a term must succeed to take its edge. For the other terms use the ordinary multiplication routine, which contributes each once. Template operations and tests on these ordinary terms project to no-ops. Thus $k$ counts the summands for which the implementer loses the freedom to use the ordinary routine. It does not count input entries, gates in an arbitrary circuit, or the length of the proposed execution.

Ask whether **one finite legal walk gives $AB$ for every operand pair**. The chosen walk is shared by all terms and operands. At its endpoint the implementation returns
$$
C=A\,\operatorname{diag}(c_1,\ldots,c_d)\,B,
$$
where $c_j$ is the scheduled multiplicity for $j\le k$ and $c_j=1$ for $j>k$. A template may add a contribution and retract it later. All these operations affect actual summands of the product.

**Coefficient criterion.** The implementation is correct for all operands if and only if $c_j=1$ for every $j$. Substituting $A=B=I_d$ recovers each coefficient on the diagonal. Conversely, substituting $\operatorname{diag}(c)=I_d$ gives $AB$. The same criterion holds on any single fixed pair of invertible rational matrices whenever the arithmetic and coefficients are exact. In particular all three complexity classes below hold on the single integer example
$$
A=B=\begin{pmatrix}1&1\\1&2\end{pmatrix},
\qquad AB=\begin{pmatrix}2&3\\3&5\end{pmatrix}.
$$
The determinant is one, so multiplication by the inverses recovers the diagonal matrix of multiplicities.

## Exact cutoffs

For $d=2$, with binary updates, zero tests, and no bound on walk length, the three fixed slices are as follows. NL is nondeterministic logarithmic space, contained in polynomial time. Halting-complete means complete for the computably enumerable sets under computable many-one reductions. NL-completeness uses logspace reductions and NP-completeness uses polynomial-time reductions.

| Required scheduled terms $k$ | Complexity | Decisive mechanism |
|---:|---|---|
| 0 | NL-complete | Only entry-to-exit graph reachability remains. |
| 1 | NP-complete | Choices along one walk can encode a binary subset sum. |
| 2 | Halting-complete | Two nonnegative multiplicities with empty tests can simulate a two-counter machine. |

**Proof.** Project every label to the first $k$ coordinates. By the update rules and the coefficient criterion this gives exactly reachability from $(s,\mathbf 0)$ to $(t,\mathbf 1)$ in a finite control graph with $k$ nonnegative counters. Conversely any such graph supplies the same template edge for edge. This correspondence preserves the selected walk, its length, and the binary encoding of every update.

At $k=0$ every walk computes the correct product. Every directed reachability instance is a template of no-op edges. On the promise that the graph has an entry-to-exit path the answer is always yes.

At $k=1$, for a SUBSET SUM instance with positive integers $a_1,\ldots,a_m$ and target $T$, give stage $i$ a choice between adding $a_i$ and skipping it. At the end subtract $T$, then add one. An undershoot disables the subtraction and an overshoot yields a final multiplicity greater than one. Thus the product is correct exactly when a subset sums to $T$. This reduction is acyclic and uses no zero tests. For example, with weights $2,5,9$ and target $7$, the accepting path takes $2$ and $5$, skips $9$, and finishes with one copy. For the upper bound use the NP reachability theorem for a succinct one-counter automaton with zero tests. A final decrement followed by a zero test converts a target value of one to a target value of zero if desired. The theorem permits compressed certificates even when a shortest literal walk is exponentially long. [Haase, Kreutzer, Ouaknine and Worrell, *Reachability in Succinct and Parametric One-Counter Automata*](https://www.cs.ox.ac.uk/people/stephan.kreutzer/Publications/09-concur.pdf)

At $k=2$, use one multiplicity per machine counter. Increment is $+1$. For a conditional decrement, one edge tests zero and the other subtracts one. Exactly one is enabled. Load the machine's initial counters using two additions. Only the simulated halt state enters a cleanup routine that decrements each counter repeatedly until its zero test permits departure, then adds one to each and exits. This construction gives a correct template execution if and only if the source machine halts. Conversely every finite walk is checkable, so enumerating walks semidecides success. The many-one reduction from Turing-machine halting to precisely such counter machines is explicit in Lemma 3 of Dudenhefner's paper. The same hardness holds with unit updates by expanding initialization into finitely many increments. [Dudenhefner, *Constructive Many-one Reduction from the Halting Problem to Semi-unification*](https://www.ps.uni-saarland.de/Publications/documents/Dudenhefner_2022_SemiUnification.pdf)

For every fixed $d\ge2$ and $2\le k\le d$ the last classification persists. Initialize every additional required term to one on a compulsory edge and leave it alone thereafter. The product remains computable by ordinary multiplication in every slice. The labels NL-complete and NP-complete do not assert an unconditional separation of P and NP.

## Two and three implementation parameters

Keep the same inputs and binary weights. A second parameter permits or forbids testing an intermediate multiplicity for zero. A third parameter limits the number of graph edges in a run. In the finite column, the bound $H$ is given in unary as part of the input. Every cell is a classification for a fixed $k$.

| $k$ | No zero tests, unary $H$ | Zero tests, unary $H$ | No zero tests, unlimited length | Zero tests, unlimited length |
|---:|---|---|---|---|
| 0 | NL-complete | NL-complete | NL-complete | NL-complete |
| 1 | NP-complete | NP-complete | NP-complete | NP-complete |
| 2 | NP-complete | NP-complete | PSPACE-complete | Halting-complete |

With unary $H$, guess at most $H$ edges. The absolute multiplicities are bounded by $H$ times the largest weight magnitude, so their binary encodings and the verification time are polynomial. The acyclic subset-sum construction proves NP-hardness with a linear edge budget. For two required terms add a compulsory unit of the second term. At $k=0$, a graph with $|V|$ vertices needs at most $|V|-1$ edges whenever its exit is reachable, giving NL-hardness for the bounded variant. Logspace suffices to guess a walk and count its edges.

For two terms without intermediate zero tests, the projected graph is exactly a binary two-dimensional vector addition system with states. Its reachability problem is PSPACE-complete. To transfer arbitrary start and target vectors $u,v$ to the fixed endpoints, load $u$ on a compulsory prefix and subtract $v$ on a compulsory suffix before adding $(1,1)$. Nonnegativity and the final coefficient criterion force the original endpoint to equal $v$. A simultaneous vector update on one edge is simulated by two single-coordinate updates through a private intermediate state, which preserves reachability since the two coordinate changes are independent. [Blondin, Finkel, Göller, Haase and McKenzie, *Reachability in Two-Dimensional Vector Addition Systems with States is PSPACE-complete*](https://arxiv.org/abs/1412.4259)

Three consequences locate which restrictions do mathematical work.

1. **Update magnitude matters at the first cutoff.** With one required term and unit updates, unbounded-length reachability is NL-complete even with zero tests. A one-counter path between fixed endpoint values has a polynomial-length witness in the unit model. Guessing such a path uses logarithmic space. NL-hardness follows by appending a final increment to any no-op graph. Unary weights expand into unit steps in polynomial size and logspace. If the second term is also required, unit updates still suffice for Halting-completeness. [Chistikov, Czerwiński, Hofman, Pilipczuk and Wehar, *Shortest paths in one-counter systems*](https://lmcs.episciences.org/5251)
2. **Retraction matters.** If only nonnegative updates are permitted, every multiplicity on a successful run lies in $\{0,1\}$. For fixed $k$, graph reachability on at most $2^k|V|$ states gives NL membership even with zero tests and unlimited length. A chain that supplies one unit per term after the exit gives NL-hardness. Insisting on a schedule alone therefore does not produce the high-complexity phases.
3. **Finite cutoffs and unbounded search differ.** Any computable finite length bound on a finite graph gives a decision algorithm by enumeration. A globally fixed constant length gives polynomial time even with binary updates. At $k=2$ with zero tests there is no total computable function of template size bounding the length of a shortest successful run on every yes-instance. Such a function would decide halting by bounded enumeration.

## A threshold for individual templates

For a fixed $G$, every successful walk at $k+1$ remains successful after dropping the constraints on the last term and supplying it by the ordinary routine. Consequently the feasible $k$'s form an initial segment. Define $\tau(G)$ to be its maximum, or $-1$ for an empty segment. For $d=2$ the three questions $\tau(G)\ge0,\ \tau(G)\ge1,\ \tau(G)\ge2$ have exactly the three complexities above. Every cutoff value occurs. A disconnected exit gives $-1$, a single no-op edge gives $0$, a single increment on term one gives $1$, and an increment on each term in sequence gives $2$.

This distinguishes an individual threshold from a complexity boundary for a family of inputs. Nestedness alone proves only the former. Here the matching algorithms and reductions establish the latter. In particular an algorithm that always reports the maximum number of terms a template can take responsibility for would decide halting. The ordinary output matrix in the displayed numerical example is identical for all these templates.

## Scope and transfer

The same proof applies to any operation presented as a sum of contributions $F(x)=\sum_j U_j(x)$ in an abelian group if its target multiplicities are identifiable. An exact sufficient condition is that for every $c\in\mathbb N^d$, equality $\sum_j c_j U_j(x)=F(x)$ for every $x$ forces $c=\mathbf 1$. Under the update, test, and fallback rules above, the projection proof then gives the same classification. Linear independence over the integers of the contribution functions suffices. Concrete examples include coordinatewise vector multiplication, and the scalar dot product on integer vectors when correctness is required on every pair. For the dot product, testing both operands on the same coordinate basis vector recovers the corresponding multiplicity. Thus the induced complexity measures the implementation discipline across more than one algebraic operation.

A different numerical restriction answers the classical question about the number of scalar multiplications. Over a fixed finite field, a bilinear algorithm using at most $r$ multiplications exists exactly when the multiplication tensor has rank at most $r$. Each multiplication contributes one product of an input linear form on each side times an output coefficient vector. Conversely those triples implement any such rank decomposition. There are finitely many coefficient lists for each fixed size and $r$, so exhaustive comparison gives a decision procedure. The feasibility threshold in that formulation is tensor rank. The preceding Halting-completeness theorem concerns existence of a schedule in an explicitly supplied template and gives no bound on the matrix multiplication exponent. [Ye and Lim, *Fast Structured Matrix Computations*](https://www.stat.uchicago.edu/~lekheng/work/struct.pdf)

The complexity classifications here transfer published reachability theorems through the explicit outer-product implementation. The schedule reductions, phase table, and transfer theorem have written mathematical proofs. The entry formula and universal matrix coefficient criterion are formalized in Lean. [Lean proof](FormalProof.md)
