# When can a search keep only boundedly many candidates?

## 1. The question and the dichotomy

A partial witness $x$ can be useful to an unknown continuation $y$. Write $R(x,y)$ for successful completion. The information required of a candidate family $S$ is its answer to **every** continuation,
$$
 U(S)=\{y : \exists x\in S,\ R(x,y)\}.
$$
We ask for exact preservation, allowing the witness of success to depend on $y$. In a weighted problem we also ask for the minimum cost of a successful candidate at each $y$. The dual application retains the entire feasible set of simultaneous constraints by taking $R$ to be violation of one constraint.

Let $K$ be algebraically closed and $R$ constructible on $K^a\times K^b$, absorbing domain restrictions into the relation. Finite tags can be encoded as extra binary coordinates, counting the resulting coordinates and tests in (1). Define the triangular rank $\tau$ as the supremum of lengths of lists
$$
 R(x_i,y_i),\qquad \neg R(x_i,y_j)\quad(i<j).
$$
Write $\mu$ for the corresponding number requiring the negative test for **all** $i\ne j$. Empty lists have length zero. These definitions make sense for any relation.

**Theorem A.** Exactly one of the following holds.

1. There is a constant bound on the number of original candidates needed to preserve every answer. This holds even for arbitrary infinite $S$ and for finite minimum-cost problems. The optimal bounds are $\mu$ for unweighted families and $\tau$ for minimum costs. A one-pass procedure in nondecreasing cost order needs at most $\tau$ accepted candidates in total.
2. There is a positive-dimensional irreducible algebraic family of successful pairs such that a generic pair of members fails the crossed test. For each $n$ the worst case needs all $n$ original candidates. Even an arbitrary constructible decoder of their union needs at least $n$ field coordinates in its summary, allowing any finite tags and even a different decoder for each $n$. The encoder need not be definable.

If a Boolean description uses nonconstant polynomials of total degrees summing to $D$, in case 1
$$
 \tau\ \le\ (1+2D)^{a+b}. \tag{1}
$$
For every first-order family in the language of rings, the exact values of both bounds, including infinity, are effectively stratified by constructible conditions on the parameters, uniformly over algebraically closed fields of all characteristics. With integral data and no parameters this gives the characteristic-zero answer and the complete finite list of exceptional primes and their answers. The algorithm may be very expensive.

Thus the intermediate possibility of unbounded but sublinear worst-case information in field coordinates does not occur for these translations. A field coordinate is an exact scalar. The theorem is not a bit-complexity lower bound for arbitrary encodings of countable data.

**Background.** The chain condition is the equation condition on the complement, in the sense of [Martin-Pizarro and Ziegler](https://arxiv.org/abs/1702.05735), with the partition into variables fixed. The representative-set problem and weighted versions are classical, for example [Fomin, Lokshtanov, Panolan and Saurabh](https://arxiv.org/abs/1304.4626). Compare [Sudakov and Tomon](https://arxiv.org/abs/2103.05618) on Ramsey bounds for algebraic graphs. We give a direct degree argument, an information lower bound even for arbitrary encoders, and a composition test. No novelty assertion is needed for the underlying qualitative chain condition.

## 2. Greedy bounds and geometric proof

For a finite family discard redundant members until none remains. Each survivor then has a private continuation, giving an induced matching of size equal to the number of survivors. Conversely an induced matching forces all its members. For the weighted upper bound, process a list in nondecreasing order, keeping a candidate precisely if it covers a continuation not covered so far. The newly covered continuations certify a triangular list. At each continuation its first covering cost remains available. Conversely, strictly increasing costs on a triangular list force every candidate as a unique minimum for its corresponding continuation. For arbitrary $S$ and finite $\tau$, repeatedly choose any member gaining a continuation until none exists. The process stops in at most $\tau$ additions, after which the finite deletion argument gives the bound $\mu$. This existence statement does not require a given presentation of an infinite $S$.

Write $z=(x,y)$, $P(z)=R(x,y)$ and $F(z,z')=R(x,y')$. Call an irreducible positive-dimensional closed set $W$ an obstruction if $P$ holds generically on $W$ and $F$ fails generically on $W\times W$. Generic means on a dense Zariski open. For any finite $n$, in the irreducible $W^n$ impose the first open condition in every coordinate and the second on every ordered pair of distinct coordinates. A finite intersection of dense opens is dense open and has a $K$-point. This gives $\mu=\infty$.

Assume there is no obstruction. For an irreducible affine variety $V\subset K^{a+b}$ of dimension $t$ and degree $\Delta$ we bound the length of any triangular list with $z_i\in V$ by $\Delta(1+2D)^t$. The assertion for a point is clear. Use the sum over components for reducible sets. In cutting by a nonzero polynomial on $V$ of degree at most $D$, the dimension drops and the sum of the degrees of the components is at most $D\Delta$, by the projective Bézout inequality after closure. A nonzero constant gives the empty set.

If $P$ is generically false, the product of the diagonal test polynomials not identically zero on $V$ vanishes on every $z_i$. Indeed off that hypersurface the entire zero pattern is generic. This gives the bound by induction. In the other case $F$ must hold generically on $V\times V$. Let $H(z,z')$ be the product of its test polynomials not identically zero on that product. Thus $H\ne0$ there and $H(z_i,z_j)=0$ for $i<j$. Choose $v\in V$ such that $H(-,v)$ is not identically zero. All terms preceding the first $z_i$ with $H(z_i,-)$ not identically zero lie on $H(-,v)=0$. All terms following it lie on $H(z_i,-)=0$. If the first such term does not exist, only the first cut is needed. Subsequence order is retained in each cut. The total is bounded by
$$
 2D\Delta(1+2D)^{t-1}+1\le\Delta(1+2D)^t.
$$
This proves (1) and the dichotomy. The same proof starting on the closure of the admissible pair locus can give a much smaller bound.

For effectivity first perform [quantifier elimination for algebraically closed fields](https://www.mpi-inf.mpg.de/fileadmin/inf/rg1/Documents/2023-07-14-lnqe.pdf#page=103). Count degrees in the actual input variables with any parameter specialization still allowed. Test the first-order sentences expressing triangular and induced lists through (1) plus one. Exceeding the bound is equivalent to both ranks being infinite. Eliminate the list variables to obtain the parameter strata. For parameter-free integral data only integer zero tests remain. The uniform algorithm can also be implemented by enumerating formulas and first-order proofs of equivalence over the recursive axioms for algebraically closed fields, using quantifier elimination and completeness of the proof calculus.

## 3. Why coding the answer differently cannot evade the obstruction

Let $W$ be an obstruction of dimension $t$. On a nonempty open $W_0\subseteq W$ all diagonal tests succeed and
$$
 \dim\{z'\in W:F(z,z')\}\le t-c
$$
for some $c\ge1$ and every $z\in W_0$. Indeed the closure of the successful cross locus is proper in $W\times W$. Apply the generic fibre dimension theorem to the finitely many components dominating the first factor and discard the projections of the others after taking closure.

Suppose a summary of $n$ rows uses $m$ scalars and a finite tag, and a fixed constructible decoding predicate in that summary and the continuation. Restrict the continuations to the second coordinates of $z'\in W$. Every correct summary of an $n$-tuple from $W_0$ decodes to a subset of $W$ of dimension at most $t-c$ and contains the $n$ points of the tuple. The incidence relation saying that a summary is correct on the restricted continuations for a particular tuple is constructible by quantifier elimination. Its projection covers $W_0^n$ even when the actual encoding rule is arbitrary. If the decoder requires distinct rows, restrict to the dense open on which the crossed tests fail for every pair of distinct indices. This ensures distinct rows and leaves the dimension unchanged. A fibre over a summary lies in the $n$-fold power of its decoded set and has dimension at most $n(t-c)$. Hence
$$
 nt\le m+n(t-c),\qquad m\ge nc.
$$
This also works with a parameter variety of dimension $m$ in place of $m$ scalars. Equality of $a$-tuples realizes the endpoint $c=a$. More generally, whenever a constructible parameterization covers all answers, its dimension bounds how many independent choices can be retained. For background on the dimension arguments see the [Stacks Project on dimensions of fibres](https://stacks.math.columbia.edu/tag/05F6).

**A discrete counterpart.** Over the algebraic closure of a finite field, fix the coefficients and the obstruction over a finite field of definition. Enlarging it if necessary, the relevant opens and geometrically irreducible components are defined there. Write $q$ for the size of a growing extension field. There are $\gg q^t$ points of $W_0$ by Lang–Weil, and $O(q^{2t-c})$ successful ordered cross pairs there, by the fibre dimension bound and the point bound for a fixed variety of that dimension applied to the closure over $W_0$. Here $c$ may be taken from the closure construction above. Join distinct points by an undirected edge if either cross succeeds. A random ordering and keeping vertices preceding all their neighbors gives an independent set of size at least the sum of reciprocal closed degrees, hence $\gg q^c$ by Cauchy–Schwarz. All subsets give distinct unions. An exact summary even with unrestricted decoding therefore requires $\Omega(q^c)$ bits in the worst case, compared to $O(\log q)$ bits in the bounded case for a fixed format. The relation here is the **restriction of the constructible test** to rational inputs. Its eliminated formula is evaluated there. Quantified witnesses in a finite field itself need not give the same test. See [Lang–Weil](https://doi.org/10.2307/2372655).

## 4. A decidable test for composition

Consider finitely many sorts, each with its own candidate and continuation spaces and its own relation $R$. Fix a finite list of rules of bounded arity. A rule $G$ takes candidates $x_1,\ldots,x_h$ of input sorts and can yield **any** $z$ such that $G(x_1,\ldots,x_h,z)$. A rule may have extra free parameters fixed at a node. All domains, tests and rules are first-order over algebraically closed fields. On sets the output is the union over the Cartesian product of the input sets. We allow binary unions and definable sets as leaves, with a fixed finite menu of defining formulas and variable parameters. In particular an internal node may generate infinitely many candidates.

**Theorem B.** The following contract is decidable uniformly, with constructible strata in fixed parameters.

* Every sort admits a bounded exact summary for arbitrary candidate families, with a constructible decoder.
* At every rule, replacing any children by sets giving exactly the same answers preserves the answers at the parent, for all possible other inputs and rule parameters.

If this holds there is an effectively constructible evaluator using boundedly many field coordinates per node, including for infinite definable sets of a fixed input format. It can use canonical summaries, and for fixed characteristic its evaluation on a tree or acyclic circuit costs a linear number of field operations and tests in the number of nodes, allowing inverse Frobenius in positive characteristic. Constants depend on the entire specification. The statement concerns answers at the root. Producing an actual witness over the input field is an additional problem.

**Proof of the test.** First test Theorem A at each sort. For each rule and input position, freeze the other candidates at singletons, the parameters, and an output continuation $y$. Let
$$
 P(x)\ \Longleftrightarrow\ \exists z\,\big(G(\ldots,x,\ldots,z)\land R_{\rm out}(z,y)\big).
$$
Use the input relation $R$ at that position. The exact additional condition, universally quantified in these frozen data, is
$$
 \forall x\ \left[P(x)\ \Longrightarrow\
 \exists u\,\left(R(x,u)\land\forall x'\,(R(x',u)\Rightarrow P(x'))\right)\right]. \tag{2}
$$
That is, every rule-induced success can be certified by some old query whose entire positive fibre is successful for the new query. Thus $P$ is a union of fibres from the old query family. If (2) holds, existence of a $P$-witness in a set depends only on the old answers. Take unions over the other candidates and replace one child at a time. If (2) fails, some successful $x$ has every old continuation covered by unsuccessful candidates. The set of all unsuccessful candidates and that set with $x$ added have identical summaries in the sense of answers but give different results. Under Theorem A one can even take at most $\mu$ unsuccessful candidates, so failure has a finite certificate. Test (2) by quantifier elimination. This proves necessity and sufficiency for arbitrary sets. Admissible input restrictions can change necessity if only a few sets can actually occur.

**Canonical implementation.** Represent a union by a tagged tuple of at most $\mu$ rows. Equality of answers of two such tuples is first-order, by testing all continuations. By [elimination of imaginaries for algebraically closed fields, Theorem 7.1 in Marker's introduction](https://library.slmath.org/books/Book39/files/marker.pdf#page=19) this equivalence relation has a definable quotient in field coordinates. Finite tags can use distinct binary tuples. The construction is effective by enumerating formulas for the quotient map and testing functionality, totality and exact equality of its kernel by quantifier elimination. Uniformity across characteristics also follows by finding formulas in each characteristic and applying compactness to their first-order correctness conditions, then disjointifying a finite cover. Here the parameter tuple can be included along with the rows in the quotient, requiring equality of parameters for equivalent tuples.

At a node quantify over representatives of child codes. Define the parent code by requiring its answers to be exactly those of the rule applied to the represented child sets, using first-order quantifiers including the output continuation. Existence follows from bounded compression and uniqueness from (2) and canonical coding. Leaves are treated in the same way with the given defining formula. In evaluating this relation one never has to produce a geometric representative over the input field.

For clarity, a definable function in a fixed characteristic is piecewise rational with possible inverse Frobenius powers. Over the field generated by the input and constants, each unique output coordinate is fixed by all automorphisms of a sufficiently large algebraically closed extension fixing that field. A transcendental element can be moved by a change of transcendence basis, and a separably nontrivial algebraic element by changing its conjugate. Thus in characteristic zero the value is rational in the data, and in positive characteristic some prime-power Frobenius iterate is rational in the data. This reasoning applies over every extension model. Compactness gives finitely many such expressions covering the domain. Enumerate and verify finite covers by quantifier elimination, testing nonzero denominators explicitly. Apply the first valid expression at each node. This proves the operation count. Iterating squaring starting at two shows why a linear operation count alone gives no polynomial bit bound on exact outputs.

The construction can recover witnesses over the algebraic closure for an explicitly expanded tree. Starting from a successful query, choose a realizing rule tuple over the child representatives, then replace each member in turn by an actual child witness using its certificate in (2), freezing the other choices anew each time. At the end choose an actual output of the rule for that tuple. Each replacement descends recursively with the certified child query and returns the actual candidate before processing the next child. This is an existential search with algebraic choices. To avoid assuming the availability of field-valued choices, one may instead solve the finite tree of original constraints with the now-known feasibility. Shared subexpressions in a circuit denote independent set uses. If the same witness must recur, the equality constraint must be carried in the interface.

## 5. What can fail and what the bound measures

* With $R(x,y)$ the nonzero pairing of $r$ features on each side, $\tau\le r$ by triangular matrix rank. In the ordinary pairing model a basis of the row span suffices. When a new query is an equality of vectors, two different bases of the same span can disagree. Test (2) then fails. Bounded size of each list of representatives does not justify forgetting a constraint between two uses.
* For a positive example take subspaces of a fixed vector space given as spans of arbitrary candidate families. Test nonzero pairing with all covectors. Any fixed multilinear rule passes (2) because freezing the other arguments and composing with an output covector gives a covector again. The evaluator reduces to linear algebra. If one first identifies repeated variables in a multilinear rule, the map can become nonlinear and fail. For instance the vectors $e_1,e_2$ and those same two with $e_1+e_2$ added span the same plane, while the spans of their squares $v\otimes v$ differ.
* With $R$ equality, every individual row has a one-point answer. The lower bound in §3 still applies to unions. With $R$ disequality, two distinct candidates settle every query. Both tests preserve exact information about a singleton. Their behavior after branching is opposite.
* For a fixed future test family, Theorem A bounds the number of strict changes in a growing union. In recursive systems one can sometimes exploit this even when other parts have no bound at all. See [the feedback theorem](Uniform/Proof.md). For changes in the ambient number of coordinates the fixed-format hypothesis needs work. See [the tensor translation theorem](Tensors.md).

The criteria in this note address a specific way to simplify a problem, by discarding candidates before knowing the future. They are not criteria for the existence of an arbitrary fast algorithm.
