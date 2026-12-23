# A finite local criterion for parity factorizations

Consider simple bipartite graphs with named sides, or selected bipartite outputs of a fixed ordinary MSO transduction on a host class. The two sides index rows and columns. We allow finite copying and monadic parameters. Universality means transducing every nonempty finite simple graph and implies undecidability by finite satisfiability.

A parity factorization assigns each row and each column a set of at most $k$ labels, with an entry one if and only if the intersection has odd size. Distinct labels may have identical supports. Fix positive integers $k,t$ and put $q=4k^2t+1$. Suppose the following hold in the factorization.

* Every two distinct labels occur together on at most $t$ rows.
* Call a label active if it occurs on at least $q$ rows. From every choice of $t'+1$ distinct columns carrying one active label, one can select $2k+1$ of those columns such that no other label occurring on more than $2kt$ rows occurs on two of the selected columns. Here $t'$ is fixed.

**Theorem.** There exists a computable bound $m=m(k,t,t')$ with the following property. Suppose the bipartite graphs have unbounded clique-width and every submatrix on at most $m$ points in total admits a factorization satisfying these conditions. Then the host class is universal. Different samples need not have compatible factorizations. In particular a bound of $t$ on pair co-occurrence on both sides suffices, taking $t'=2k(1+(k-1)t)$. Indeed, on choosing a column containing a particular label one excludes at most $1+(k-1)t$ columns by that choice and the other labels it carries.

This permits arbitrarily large complete bipartite blocks linked in a branching pattern, subject to the conditions on overlaps. For instance, start with any bipartite tree of arbitrary degrees on points and block indices. Divide its point sort arbitrarily into rows and columns. Join a row to a column when they have a common block index. If each point belongs to at most $k$ blocks, the labels given by block indices satisfy the two-sided pair bound with $t=1$, also after restricting the points. In this example the degrees of block indices are unrestricted.

## Recovering a dictionary

First work in an arbitrary finite or infinite factored matrix. For label $\ell$ let $s_\ell$ denote the set of columns carrying it. Define a dictionary of nonempty sets of columns by the following test. Use $q$ distinct rows such that each column has either at most $kt$ or at least $q-kt$ neighbors among those rows. The set specified is the set of columns in the second case. Keep only nonempty sets and identify duplicates. All tests on dictionary elements translate into first-order formulas on the matrix by representing each element by a tuple of $q$ rows and testing equality extensionally.

Every nonempty $s_\ell$ for an active label belongs to the dictionary. Take $q$ rows carrying it. A column missing it can meet these rows only through at most $k$ other labels, each occurring with $\ell$ at most $t$ times. A column carrying it can miss on at most $(k-1)t$ rows by the same reasoning.

Conversely take a column in a specified set. Some label $\ell$ in this column occurs on at least $(q-kt)/k>2kt$ of the listed rows. Every column containing $\ell$ has more than $kt$ neighbors on the list, hence belongs to the set. Every column missing $\ell$ fails to be adjacent to more than $kt$ listed rows, since it can meet at most $kt$ of the rows carrying $\ell$. Thus the specified set equals $s_\ell$, even if $\ell$ is not active. In particular the dictionary has point multiplicity at most $k$.

For a dictionary member $D$, say a sample is a list of $2k+1$ distinct columns in $D$ such that no other dictionary member contains two of them.

Call a dictionary member large when its size exceeds $t'$ and it admits a sample. Every support of an active label of size greater than $t'$ is large, by the second hypothesis and the converse just proved.

For every dictionary member $D$, let $f_D(r)$ be the parity of the active labels carried by row $r$ having support exactly $D$. Each row has at most $k$ one bits. At each column $a$ the sum over **all** dictionary members containing it agrees with the true entry except on at most $d=k(q-1)$ rows, since only inactive labels can cause an error.

Assign to each large $D$ an arbitrary sample and let $g_D(r)$ be the majority of the entries of $r$ on that sample. Then $g_D$ and $f_D$ disagree on at most $e=(2k+1)d$ rows. Indeed, exclude the at most $d$ exceptional rows for each sampled column. Each remaining row has at most $k$ other active bits and each can affect only one sample position. The majority therefore agrees with $f_D$.

## Finite tests that transfer

Three consequences can be tested by fixed first-order sentences on the original matrix, with no hidden labels.

1. The dictionary has point multiplicity at most $k$.
2. The incidence between rows and large members given by $g_D(r)=1$ excludes a fixed complete bipartite graph. Indeed its edges are contained in the union of a relation of row degree at most $k$ and a relation of member degree at most $e$. A square of side $k+e+1$ is impossible by counting.
3. Subtract from each entry $(r,a)$ the binary sum of $g_D(r)$ over large $D$ containing $a$. The ones of this residual matrix exclude a square of side $kt'+d+ke+1$. Indeed the small supports of active labels contribute at most $kt'$ entries per row, inactive labels at most $d$ per column, and majority errors at most $ke$ per column.

For the second and third tests, quantify universally over the samples for just the finitely many members involved in a proposed square. For the third, each selected column has at most $k$ dictionary members. Guess their exhaustive lists by first-order quantification, testing by a universal formula that no member is missing and requiring identical samples for identical large members. In a factored model arbitrary sample choices on these lists admit the same estimates. No quantification over a global sampling function is used.

There is a computable $m$ forcing these three consequences. To see this, use an additional sort of labels, two incidence relations to the label sort and first-order axioms expressing the factorization and the two hypotheses. All size and parity tests there use bounded thresholds. Any matrix whose finite submatrices all admit such expansions itself admits an expansion by compactness. Name every row and column by a constant, require their full atomic diagram, and use the factorization axioms. Every finite fragment is satisfiable. On restriction to the named points, occurrence counts only decrease, so the row bound and the sample condition persist. Indeed any label that is active or above the lower threshold on the restriction was already so before restricting. Thus all three first-order consequences hold on the original matrix. The empty-side cases are trivial.

Now take the universal sentences forbidding each finite matrix with no admissible factorization. These are effectively enumerable since a finite factorization uses at most $k$ times the total number of points in nonempty labels. By the preceding argument these sentences imply the three tests on all matrices. Enumerating first-order proofs gives a finite sublist proving the tests by completeness. The largest size used, enlarged to at least one, suffices for $m$.

## Reconstruction in the ambient logic

Suppose the host is nonuniversal. On the selected instances use the [bounded overlap naming lemma](../SeeseOneSided/Covers.md) on dictionary sets, which have bounded multiplicity by test 1. The same reference shows that their intersection graph has bounded degeneracy under nonuniversality by sampling pairs. Choose a bounded proper coloring on the names. Within each color the members are disjoint, so one unary set per color and sample position on the column domain specifies all samples simultaneously. Thus membership, majority incidence and the residual matrix are all definable using fixed finite copying and unary advice. In particular the parity of a sum over at most $k$ large members is expressible by enumeration.

The membership relation between members and columns is weakly sparse by the incidence bound. The two other relations are weakly sparse by tests 2 and 3. Each, as an undirected graph on the common tagged domain with other points isolated, has bounded clique-width by the [weakly sparse case](../SeeseAncestorTrees/Sampling.md) under nonuniversality. By the [joint bounded-width theorem](../SeeseOneSided/Covers.md), any fixed MSO interpretation of their combination with unary colors has bounded clique-width under that same assumption. Yet the original matrix is recovered by adding the majority contributions back to the residual. This contradicts unbounded clique-width and proves the theorem.

This is a criterion on the local factorizations. Bounded rank-width of small samples alone has not been shown to provide the required incidence and pair bounds.
