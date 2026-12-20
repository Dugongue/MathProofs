# Minimal generators, removal and the size of a universality diagram

## One commutative operation and three Boolean tests

Consider a finite algebra with two distinguished elements $0,1$, both available as constants. Some primitives are permanent, and each remaining primitive requires one permission from a stock $S\subseteq[n]$. Stock can be reused. A binary Boolean function is **realized** if a term in two variables has exactly its four specified outputs on the distinguished bits. In particular the output is again an input bit. Denote the realization predicates of AND, OR and XOR by $a(S),b(S),c(S)$.

**Theorem.** The possible triples are exactly the monotone Boolean triples satisfying
$$
                c\land a\ \Longrightarrow\ b,\qquad
                c\land b\ \Longrightarrow\ a.
$$
There is a realization with just **one permanent commutative binary operation**, five permanent constants including the two bits, and one optional constant per permission. The same algebra has the following succinct evaluation complexity at every stock.

| Realized among the three | Complexity |
|---|---|
| None | In P |
| AND alone | coNP-complete |
| OR alone | NP-complete |
| XOR alone | $\oplus\mathrm P$-complete |
| Any other admitted combination | PSPACE-complete |

The input for evaluation is an address circuit describing a binary tree of depth bounded by a number supplied in unary. The circuit reads an address independently of subtree values and says whether the node is internal or which available constant is there. The question is whether the root equals $1$. Require leaves at the depth limit by convention. Each complexity claim fixes the algebra and stock. The realization predicates themselves do not depend on complexity-class separation assumptions.

**Size claim.** For families with growing $n$, polynomial total size of explicit algebra tables realizing a triple is equivalent to polynomial monotone circuit size of the triple, even if the algebra on the first side can initially have many operations. Explicit size charges the domain, operation table entries, argument lists and permissions. A fan-in-two monotone circuit with $s$ nodes including all input and constant nodes gives $O(s)$ states and $O(s^2)$ table entries in the one-operation realization. Both translations are polynomial in explicit description size.

## 1. The semantic deletion formula

Take a finite list of test inputs, each assigning values to formal variables, and an allowed set $T$ of output columns. For two bits use the four rows $00,01,10,11$ and take the column of the chosen gate as a singleton target. If the universe is $D$ and there are $h$ rows, work in $D^h$. Each primitive acts coordinatewise, including nullary operations. Write $\mathcal B$ for the sets of columns that contain the variable columns, are closed under every permanent primitive and avoid $T$.

For $B\in\mathcal B$ let $\partial B$ consist of permissions with some primitive taking a tuple in $B$ outside $B$. A nullary primitive violates closure precisely if its column lies outside. Allow several primitives on one permission. For nonnegative prices $w_i$ the least cost of removals from $S$ destroying the target is
$$
                  \min_{B\in\mathcal B}\ \sum_{i\in S\cap\partial B} w_i ,
                  \tag{1}
$$
where an empty minimum is infinite. The minimal removals under inclusion are exactly the minimal sets among $S\cap\partial B$. The minimal stocks realizing the target are the minimal sets intersecting every $\partial B$.

Indeed induction on terms shows that deleting $S\cap\partial B$ confines all columns to $B$. Conversely after any successful deletion the set of all remaining term columns itself supplies such a $B$, and all its installed violations must have been deleted. This proves the assertions. Several targets can be killed together by taking their union.

There is a compact description even when both antichains are huge. Give each column a wire initially true just for variable columns. In each round keep all old wires and turn on a result wire for every application whose argument wires and permission are on. Permanent permissions are true and nullary applications have no arguments. After $|D|^h$ rounds the result stabilizes, since every strict round adds a column. This is exactly the term closure by induction on depth. Take the disjunction over $T$. For arity $r$ the number of column tuples inspected per round is $(|D|^r)^h$, the $h$th power of the table size. Thus for fixed $h$ one obtains a polynomial-size monotone circuit. Applying this to the three Boolean columns proves the converse size bound.

This uses elementary finite-algebra separation by invariant relations. Its forward propagation is related to the monotone circuit description of constraint decompositions in [Bessiere, Katsirelos, Narodytska and Walsh](https://ijcai.org/proceedings/2009/76). Equation (1) prices violations of semantic invariants directly, without enumerating successful programs.

## 2. Constructing the table

Monotonicity follows by keeping old terms. AND together with XOR gives OR by $x\oplus y\oplus(x\land y)$, and OR together with XOR gives AND by the dual formula. For sufficiency write the prescribed triple as one monotone circuit, using disjunctions of minimal recipes if necessary. Use binary AND and OR gates and constant inputs. All state names below are distinct unless specified. Unassigned unordered pairs have product the bit zero. Write $*$ for the table.

**Labels.** In addition to bits supply permanent constants $d_0,d_1,m_1$. To obtain $M$ marker states use
$$
                   m_i*d_\epsilon=m_{2i+\epsilon}
                   \quad(2i+\epsilon\le M,\ \epsilon=0,1).
$$
Every marker has a term by reading the binary expansion after its leading one. Allocate fresh markers for the uses below. Optional constant $i$ is the state of input node $i$. Give each remaining circuit node its own control state. A true constant node is produced by multiplying two fresh markers, and a false one has no producing rule.

**Control.** For an OR node with predecessors $u,v$ and output $w$, make $u*m_i=w$ and $v*m_j=w$ using fresh markers. For an AND node use $u*m_i=u'$, $v*m_j=v'$ and $u'*v'=w$, with fresh intermediate states. A final rule multiplying each designated output by a fresh marker produces a corresponding trigger $t_g$ for $g$ among AND, OR and XOR. Use different markers even when output nodes coincide. There are no other productions of control states or triggers.

The control rules are acyclic. A trigger can be prepared exactly when the corresponding circuit output is true at $S$. This follows by induction through the circuit, since each production is unique to its purpose except for the intended alternatives at OR. There are linearly many states and markers.

**Data.** Give each trigger two additional states $u_{g,0},u_{g,1}$. The payload $\beta$ of a bit is itself, that of $u_{g,i}$ is $i$, and that of every other state is zero. For any nontrigger $z$ set
$$
             t_g*z=u_{g,\beta(z)},\qquad
             u_{g,i}*u_{g,j}=g(i,j).
$$
Two triggers multiply to zero. The rules are disjoint and unordered. When $t_g$ can be prepared, the term $(t_g*x)*(t_g*y)$ implements $g$ on bits.

Identify the two bits as one ordinary tag and each pair $u_{g,0},u_{g,1}$ as one tag for $g$. All control tags remain separate. Tags evolve independently of payloads. Thus in a term evaluated on bit variables every node has a fixed tag across all four inputs. At the payload level a node computes a constant, a projection or an enabled $g$. No unprepared trigger can contribute its operation, even inside a malformed term.

With no triggers only constants and projections are possible. With AND alone the functions are conjunctions of subsets of variables or constants. With OR alone they are disjunctions or constants. With XOR alone they are affine over the binary field. With AND and OR all functions are monotone, excluding XOR. With all three gates the requested list is full. These exhaust the admissible cases and prove equality of the predicates.

## 3. Why arbitrary evaluation has the advertised upper bounds

The tree can be exponentially larger than its address description. Nevertheless the payload operation at any node can be read in polynomial time. For every control state, including markers and triggers, membership as the value of a subtree can be tested by looking only a bounded distance below that node. In fact each production of a control state depends solely on earlier control states, with leaves as the initial case. The bound depends only on the fixed acyclic production list. The presence of a tag $u_{g,\cdot}$ then requires one trigger child and one nontrigger child. After determining all these possibilities the ordinary bit tag is the remaining case. Thus the tag and payload instruction are locally readable, regardless of the depth of the data computation. At the root a nonordinary tag is immediately rejected.

With no gate available one follows projections to a constant. With OR alone a path to a contributing one certifies acceptance. With AND alone a path to a contributing zero certifies rejection on an ordinary root. With XOR alone branch into two paths at each XOR and follow projections deterministically. The parity of accepting paths gives the payload. All paths have polynomial length. In general a depth-first traversal uses polynomial space, evaluating children one at a time.

For the converse bounds take a Boolean circuit testing a polynomial-length string. A complete binary tree over its input bits, with the test value at the addressed leaves, evaluates existential truth, universal truth or parity of accepted strings by folding with OR, AND or XOR. These are the standard complete tests by the witness characterizations of the three classes. With both AND and OR, alternate the folds according to a quantified Boolean formula to obtain PSPACE-hardness by the classical TQBF theorem. A fixed term for each fold replaces that node by a constant-depth template. An address circuit for the resulting tree just parses the address through the templates, recording one logical child choice whenever it reaches an input of a template. Repeated occurrences of the same argument record the same choice. At a logical leaf evaluate the original circuit on the recorded string. This parsing takes polynomial time and unrolls to a polynomial-size address circuit. Hardness uses polynomial-time many-one reductions.

The truth-table construction is uniform in the supplied monotone circuit. These evaluation arguments fix its output table first. The size of a tree for preparing a trigger may be exponential in the size of a varying circuit. There is no assertion of a uniform polynomial tree expansion in that parameter. A directed acyclic term with sharing can prepare all reachable controls in linear size by choosing one successful production per reachable state.

## 4. Consequences for removal and compression

**Any monotone activation boundary with a sharp two-sided classification.** Given any monotone circuit $f$, set $a=b=f$ and $c=0$. Where $f$ fails neither aggregation exists and all legal trees are evaluable in polynomial time. Where $f$ holds evaluation is PSPACE-complete. Conversely any family of polynomial-size explicit tables with simultaneous AND and OR availability exactly at $f$ yields polynomial-size monotone circuits for $f$ by the four-row construction and a final conjunction. The converse concerns actual gate availability. Coincidental equality of two evaluation complexity labels would not establish the requisite gates.

For example use the predicate that at least $k$ permissions are present, with $1\le k\le n$. The recurrence for having at least $j$ among the first $i$ takes the OR of the previous $j$ test and the conjunction of permission $i$ with the previous $j-1$ test. Use a true zero threshold and initially false positive thresholds. The resulting algebra has $O(nk)$ states, whereas minimal enabling stocks and minimal disabling sets from full stock number respectively
$$
                        \binom nk,\qquad \binom n{n-k+1}.
$$
Both are exponential near the middle. Thus huge lists of essential combinations need not require large local tables.

**A converse obstruction despite tractable recognition.** Take permissions indexed by potential edges of a graph and require availability of both gates exactly when the installed graph has a perfect matching. This is a polynomial-time test of the stock. Yet the converse size bound and Razborov's classical superpolynomial monotone circuit lower bound for matching, recalled in [Tardos](https://www.cs.cornell.edu/~eva/Gap.Between.Monotone.NonMonotone.Circuit.Complexity.is.Exponential.pdf#page=1), imply that no polynomial-size family of explicit algebras realizes the predicate in this way. The distinction lies between externally recognizing a property and internally generating a fixed reusable truth table using only the presence of resources.

**The optimization problem.** With a varying explicit algebra, the question whether at most $k$ optional constants can be removed to destroy simultaneous availability of AND and OR is NP-complete, even for the displayed commutative binary construction. Membership follows from the four-row closure after a proposed deletion. For hardness take an arbitrary finite simple graph on the permission indices and set
$$
                    a=b=\bigvee_{ij\in E}(s_i\land s_j),\qquad c=0 .
$$
Starting at full stock, a deletion succeeds exactly for a vertex cover. This is a polynomial reduction from vertex cover, and the same correspondence preserves arbitrary nonnegative vertex costs. Every successful deletion comes with a polynomial-time evaluation theorem for its fixed residual table, every unsuccessful deletion with a PSPACE-completeness theorem. The optimization measures destruction of the actual internal generators, so even a collapse of complexity classes would leave the reduction valid.

These results concern reusable terms over explicit finite tables with Boolean test rows. They neither price the number of times a permission is consumed nor identify all possible mechanisms for hardness in unrestricted algebras.

