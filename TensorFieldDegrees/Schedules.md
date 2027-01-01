# Ordinary tensor isomorphism with a varying field

Every instance below asks only whether two explicit tensors are isomorphic under independent general linear changes in their three ordered modes. No weights, marked slices or additional witness conditions are used.

## Unconditional classification

There exists one computable family of field schedules indexed by integers $a\ge0$. At each length $n\ge2$, problem $L_a$ takes **all pairs** of $n\times 2\times 2$ tensors over its designated finite field and asks ordinary tensor isomorphism. In the arithmetic model specified below the following hold.

* The indices $a$ for which $L_a$ reduces in polynomial time to ordinary graph isomorphism form a $\Sigma^0_2$-complete set.
* The relation of polynomial-time adaptive oracle reduction between $L_a$ and $L_b$ is a universal $\Sigma^0_2$ preorder under computable embeddings. Every positive comparison uses at most one same-length query. Every negative one excludes even bounded-error randomized nonuniform polynomial-time reductions with additional arbitrary Boolean oracles.

The same completeness statements hold for deterministic uniform, deterministic nonuniform and bounded-error randomized polynomial-time algorithms. In particular an explicit schedule gives ordinary tensor isomorphism outside polynomial time with a graph isomorphism oracle in this model. This is an algebraic separation. The cost convention for the field matters.

### Arithmetic access

Use a common algebraic closure of $\mathbb F_3$ for field registers. Inside it write

$$
K_n=\mathbb F_{3^{2^n}},\qquad K_*=\mathbb F_3.
$$

The designated field at length $n$ is either $K_n$ or $K_*$. Its designation is computable from $a,n$ in polynomial time in $n$ for fixed $a$. Only the label is needed, so the integer $3^{2^n}$ need never be written out. Length $n$ is measured by the number of entries up to a constant factor.

Allow addition, subtraction, multiplication, guarded division, equality, fixed field constants and ordinary discrete computation. A Boolean oracle, including graph isomorphism, receives only explicit discrete data. There is no direct conversion of a field element to a bit string. A target query of length $r$ writes all $8r$ entries and costs at least $r$. It returns false if any entry is outside the designated field at $r$. We can likewise totalize each input problem on the common register field by rejecting entries outside its designated field. The lower bounds use only valid inputs. There is no unit-cost large exponentiation or subfield membership primitive.

The hierarchy comes from field access. It does not assert separation over a single fixed finite field, or in the bit model where reading the coordinates of an element of $K_n$ may already cost $2^n$.

### Two elementary facts

**Bounded fields.** For fixed finite $K$, arbitrary pairs of these tensors can be decided in polynomial time. Check membership in $K$ by $x^{|K|}=x$. The slices of one tensor form a list of $n$ vectors in the space of two-by-two matrices. The first general linear group identifies precisely lists with the same span. Indeed two surjective maps onto that span differ by a domain basis change, by lifting a common basis and adjoining bases of their kernels. Enumerate the two remaining invertible matrices over $K$ and test equality of transformed spans. This costs $\operatorname{poly}(n,|K|)$ given a list of field elements as constants.

**Large fields.** Over any odd finite field $K$, use the slices

$$
I_2,\qquad B(x)=\begin{pmatrix}0&x\\1&0\end{pmatrix},\qquad 0,\ldots,0,
$$

with $x\ne0$, and compare with the tensor for $x=1$. Equivalence holds precisely for squares. If $x$ is a square the two distinct eigenvalues give a basis in which the span is the full diagonal space. Otherwise the determinant $s^2-xt^2$ never vanishes for $(s,t)\ne(0,0)$, whereas the target span contains nonzero singular matrices.

On this line any deterministic arithmetic decision procedure with at most $h$ arithmetic and equality steps and arbitrary Boolean oracles gives a constant answer off at most $O((h+1)2^h)$ values. Follow the generic execution in $K'(X)$ for the ambient coefficient field $K'$. Every register has numerator and denominator of degree at most $2^h$ by induction. Remove roots of the nonzero denominators, tested nonzero differences after clearing fractions, and nonzero divisors on this single path. All remaining points follow it, because every discrete oracle receives identical data. If the running-time bound is promised only on legal inputs, truncate first at that bound. The same estimate holds for each coin fixing and arbitrary field constants. Since exactly half of $K^\times$ are squares, average success under the uniform nonzero input is at most

$$
\frac12+O\left(\frac{(h+1)2^h}{|K|-1}\right).
$$

Thus bounded error requires $\Omega(\log |K|)$ arithmetic and equality steps, even with unrestricted Boolean assistance. For $K_n$ this is exponential in $n$.

### Scheduling

Use a uniformly computable sequence of finite sets $A_k$ with membership test polynomial in $k+1$ for a fixed index. Write $S_a=\{k:a\in A_k\}$. We give the required construction below. Take

$$
m_0=2,\qquad m_{k+1}=3^{2^{m_k}}.
$$

At $n=m_k$ with $k\in S_a$ designate $K_n$ for $L_a$, otherwise $K_*$. Capped integer powering recognizes these special lengths in polynomial time in $n$.

If $S_a$ is finite, the bounded-field algorithm applies with finitely many exceptional lists hardwired. A decision algorithm gives a many-one reduction to graph isomorphism by outputting fixed yes or no instances. If $S_a$ is infinite, the large-field bound excludes even randomized polynomial-time computation with arbitrary Boolean oracles.

If $S_a\subseteq^* S_b$, meaning inclusion up to finitely many exceptions, at each common active length use the identity query. At inactive source lengths solve directly over $K_*$ even if the target is active. Hardwire direct computation at the finitely many remaining lengths.

If $S_a\setminus S_b$ is infinite, take arbitrarily large $n=m_k$ in that difference. At every polynomially accessible query length, the target field is either $K_*$ or a field from an earlier special length $m_j$ with $|K_{m_j}|=m_{j+1}\le n$. The next special length exceeds every polynomial bound. All possible earlier fields can be listed using polynomially many nonuniform constants, with the target designations tabulated up to the query-length bound. Simulate every target answer by the bounded-field algorithm, including the membership checks. This would give polynomial arithmetic cost at the separating lengths, contradicting the large-field estimate. Thus comparison is exactly almost inclusion.

### Finite cuts

Here are details giving one family for all preorders. A $\Sigma^0_2$ predicate can be presented as the existence of a natural witness with no finite refutation. Build a universal $\Sigma^0_2$ preorder $U$ by taking a column for each program testing a predicate $P(i,j,u,v)$. Declare an arrow $i\to j$ within that column when some $u$ has no input $v$ on which the program halts and returns false. Take reflexive transitive closure within each column. This is still $\Sigma^0_2$, since a finite path with one witness per edge can be checked for absence of finite refutations. A total predicate representing a preorder by $\exists u\,\forall v$ gives that exact preorder on its column.

Add a least element and new elements $w_j$ below everything if $j$ belongs to a fixed $\Sigma^0_2$-complete set, and below only themselves otherwise. Such a set is given by the same unrefuted-witness program test with one integer input and no transitive closure, by universality of programs. Put no original element below any new one. Recode the domain by natural numbers. The lower cone of the least element is now complete.

At each stage $s$ process every budget $d\le s$. On vertices $0,\ldots,d$ put provisional arrows whenever some witness of code at most $d$ for $U$ has survived checks through stage $s$. For each ordered pair at this budget, the first time no directed path exists from the first to the second, emit the set reachable from the first, including itself. Replace any emission containing the least element by the empty set. Also emit one empty set at every stage.

A true comparison has a permanent arrow at every sufficiently large budget, so all but finitely many emissions containing the first vertex contain the second. For a false comparison, at each sufficiently large budget all spurious arrows eventually disappear by finiteness. Transitivity then precludes a path. At the first failure the emitted set cannot contain the least element, whose arrow to the second vertex is permanent at all sufficiently large budgets. This gives infinitely many separating emissions.

Serialize the computation with at most one output completed per elementary step. Let $A_k$ be the output completed at step $k$, empty if none. Simulating $k$ steps gives the promised time bound, and inserting empty sets leaves almost inclusion unchanged. Thus $a\,U\,b$ iff $S_a\subseteq^* S_b$. The least element has empty support so finiteness is complete as well. This proves both claims without any arithmetic circuit lower bound.

## Full cubes strictly above graph isomorphism

In the same arithmetic model there is also a universal $\Sigma^0_2$ preorder **entirely above graph isomorphism**, using unrestricted pairs of $n\times n\times n$ tensors at every length. In this version every member admits a deterministic polynomial-time many-one reduction from graph isomorphism, and no member admits even a bounded-error randomized nonuniform polynomial-time reduction to any Boolean oracle.

Use the same cut sets $S_a$. Start the special lengths at $m_0=3$, retaining $m_{j+1}=3^{2^{m_j}}$. All special lengths are odd. For index $a$ use $K_n$ when $n=m_{2k}$ for any $k$, or when $n=m_{2k+1}$ with $k\in S_a$. Otherwise use $K_*$. In particular every even side length uses the prime field.

**Padding.** A tensor can be padded by zero coordinates on any modes without changing the equivalence test if both tensors receive the same padding. Indeed, in each mode the span of all contractions by covectors on the other two modes is intrinsic. These three spans support the tensor, as is seen in bases extending bases of the spans. Equivalence in larger spaces identifies the corresponding spans. The restricted maps can then be extended to invertible maps in the original spaces by complementing bases. Conversely original maps extend over the padding.

**The lower endpoint.** For two simple graphs of the same order append two disjoint edges as separate components to each. This preserves and reflects isomorphism by cancellation of component multiplicities. For each resulting graph of order $N$ take slices

$$
E_{11},\ldots,E_{NN},A
$$

over $K_*$, where $A$ is its adjacency matrix. Pad to a common even cube of side at least $N+1$. Graph isomorphism induces equivalence. Conversely the only rank-one lines in the slice span are the coordinate diagonal lines. Indeed a diagonal matrix plus $cA$ has a minor $c^2$ obtained by choosing one oriented row-column pair from each appended edge. The indices are all distinct and both cross entries vanish. Hence an equivalence of spans by left and right multiplication permutes the diagonal lines. Both changes of basis are monomial with the same permutation in the convention $M\mapsto PMQ^\top$. Modulo the diagonal space they carry $A$ to a nonzero scalar multiple of the other adjacency matrix. The off-diagonal support recovers the graph, proving the many-one reduction. Different graph orders can be sent to a fixed no instance.

Every index has infinitely many common active lengths. At those lengths the square test in the two-by-two slices embeds into the cube by padding, so the large-field bound excludes reduction to any Boolean oracle.

**Comparison.** For $S_a\subseteq^*S_b$ use the identity query at common active lengths and solve the finitely many exceptional active lengths by hardwired finite computation. At an inactive source length, check entries in $K_*$ and pad to the next even side length for one target query. This gives a uniform deterministic many-one reduction, sending any independently decided cases to fixed yes or no instances.

Conversely at a separating length $n=m_{2k+1}$ the earlier fields have size at most $n$ exactly as before. The bounded-field enumeration of the two small modes is no longer needed. For a hypothetical reduction, simulate each accessible target query by first identifying its entries in a listed field of size at most $n$ using equality tests, rejecting entries outside the list. Supply a Boolean oracle with the field operation tables and the arrays of indices. This discrete oracle decides tensor equivalence by exhaustive finite search. The tables and lists at all accessible field sizes fit into polynomial nonuniform advice. Consequently the whole simulation would have polynomial arithmetic cost and Boolean assistance, contradicting the large-field bound on padded two-by-two slices. Comparison of cube problems is therefore exactly almost inclusion, with the same completeness and embedding properties.

The strict ordering here uses explicit discrete graphs and opaque field registers with field sizes varying by length. No fixed-field or binary-coordinate strictness follows.
