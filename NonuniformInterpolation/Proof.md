# Countable interpolation and uncountable gaps in nonuniform degrees

Consider all binary languages, including undecidable ones. Write $F\le G$ if a nonuniform family of polynomial-size Boolean circuits with $G$ gates computes $F$. Count input nodes and wires as well as gates. Use binary AND and OR, negation and constants. A $q$-wire oracle gate returns membership of its ordered input in $G$. No depth restriction is imposed unless specified. Mutual reduction defines degrees. Tagged union, using the first bit to select the language on the remaining bits, realizes finite joins. The bottom is P/poly.

We prove three statements.

* In the polynomial-size order, **every finitely satisfiable countable set of comparisons and negated comparisons with one unknown degree has a simultaneous solution**. Unless a finite fragment forces a unique degree, the solutions include an entire nontrivial interval.
* A continuous copy of the bounded-difference order inside every strict interval admits a continuous projection back to profiles, inducing an order retraction. The same holds with either of two depth restrictions.
* In every strict interval the least size of a finitely satisfiable but unsatisfiable system of these comparisons is exactly $\aleph_1$ for polynomial size. An uncountable gap can be chosen with two well-ordered sides, one ordered in reverse.

Classical work on [lattice embeddings](https://doi.org/10.1137/S0097539701385958) and [exact pairs](https://doi.org/10.1002/malq.19990450306) concerns related orders. Here the parameters can be arbitrary languages and the nonuniform circuits can be chosen independently at every length. The retraction argument addresses an issue with embeddings alone. An order can have gaps that disappear when more possible interpolants are admitted.

## 1. A countable system of requirements

**Theorem 1.** Let $L_i,U_j,X_a,Y_b$ be four at most countable lists of arbitrary degrees. Suppose every finite subsystem of

$$
L_i\le Z,\qquad Z\le U_j,\qquad X_a\not\le Z,\qquad Z\not\le Y_b
$$

is satisfiable. Then there is a solution. If each finite subsystem admits at least two distinct solutions, there exist $C<D$ such that all degrees in $[C,D]$ solve the entire system.

**Proof.** If some finite subsystem has a unique solution, adjoining each other requirement separately shows that it already satisfies the entire system. Assume henceforth the two-solution condition. Pad the list of lower bounds with the bottom if necessary. Choose language representatives throughout. Write $J_s$ for the join of the first $s$ lower bounds, using a fixed-length binary tag within this finite join. At stage $s$ take those constraints with indices at most $s$, indexing from one.

We will build two oracles $C,D$. Their common part contains one padded copy of every $L_i$ with an initial segment suppressed. Further common slices force $C\not\le Y_b$. The only extra slices of $D$ force $D\not\le C$. Long gaps before any new data ensure that no $X_a$ reduces to $D$.

### Encoding and upper bounds

For species $u\in\{0,1,2\}$ and index $i\ge1$ put a column for payloads of length $n$ at length

$$
M(u,i,n)=2^{3i+u}(2(n+2)^{p_{u,i}}+1)
$$

where each exponent is a fixed positive integer. The length determines the column and $n$. Read the first $n$ bits, ignoring all others. For nonuniform reductions the identity of a column at a given length may be hardwired. Inactive lengths carry the constant zero.

Species zero, column $i$, carries $L_i$ at all payload lengths above a chosen finite cutoff. These cutoffs will be chosen sequentially. Every $L_i$ reduces to $C$ since $i$ and its exponent are fixed and the omitted slices are finite. Species one and two, column $s$, will each carry at most one slice of a language below the first $s$ upper bounds. Species one belongs to both oracles, species two only to $D$.

Each source in column $i$ reduces to every $U_j$ with $j\le i$. For $L_i$ this follows from finite satisfiability. Choose $p_{u,i}$ at least as large as all the finitely many exponents needed to compute that source from these $U_j$ with size at most $(n+2)^{p_{u,i}}$. Then for each fixed $j$ the circuits for all columns $i\ge j$ have size linear in the padded length including the extra inputs. For $i<j$ the two single-slice species contribute only finitely many exceptional lengths, and the finitely many species-zero columns each reduce to $U_j$ with some fixed polynomial bound. Thus $D\le U_j$.

We have $C\le D$ by blanking the extra columns. It remains to choose their contents and the cutoffs.

### Diagonal requirements

At every stage keep a finite bound $T$ on protected query lengths. No newly introduced column will carry data at a length at most $T$. An already introduced species-zero column is fixed forever, including its entire infinite tail. At stage $s$, activate the next such column, choosing its cutoff above the current $T$.

With only the first $s$ permanent columns and finitely many isolated slices active, either oracle reduces to $J_s$ with a fixed polynomial bound. At each query length its answer is constant, a fixed finite table, or obtainable by a single query on a tagged prefix. Consequently any language not below $J_s$ fails against that provisional oracle at arbitrarily large input lengths for every fixed polynomial size budget. Otherwise finitely many exceptions could be hardwired.

1. **Excluding $X_a$.** For each $a\le s$ present, $X_a\not\le J_s$ by finite satisfiability. Choose an input length $n$ on which no circuit of size $(n+2)^s$ or smaller computes $X_a$ with the current provisional $D$. Raise $T$ to at least $(n+2)^s$. All accessible answers are now fixed.

2. **Escaping $Y_b$.** Schedule each present $b$ infinitely often, at most one per stage and only for $s\ge b$. By finite satisfiability choose a language $F$ below the first $s$ upper bounds but not below $Y_b$. Fix the species-one exponent using these upper bounds. There exists $n$ with $M=M(1,s,n)>T$ such that $F_n$ cannot be computed with $Y_b$ gates in size $(M+2)^s$. This is a fixed polynomial in $n$ at this stage. Install that slice and protect through $M$. If a circuit of size $(M+2)^s$ computed $C$ there, fixing padding bits would give the excluded circuit. One can turn the corresponding input nodes into constant nodes without increasing size.

3. **Forcing a strict interval.** Some solution $F$ to the first $s$ constraints of each list is not below $J_s$. Otherwise all those solutions would equal $J_s$. Choose its species-two exponent as before. Since provisional $C\le J_s$, choose $n$ with $M=M(2,s,n)>T$ so $F_n$ requires more than $(M+2)^s$ size relative to provisional $C$. Install this slice in $D$ only and protect through $(M+2)^s$. The same restriction argument defeats any such reduction of $D$ to final $C$ at that length.

Use increasing fresh witness lengths throughout. The repetitions defeat every fixed budget. We obtain $X_a\not\le D$ and $C\not\le Y_b$ for all the negative constraints, so the entire interval works. $\square$

**Consequences.** A countable family can have a supremum only if a finite subfamily already has the same supremum. Indeed, if the proposed supremum $X$ exceeds every finite join, require $Z$ above the family and $X\not\le Z$. Dually, if $Y$ is a greatest lower bound of a countable family, some finite subfamily already has greatest lower bound $Y$. Otherwise one could impose all the upper bounds and $Z\not\le Y$. In particular a strictly increasing infinite sequence has no supremum and a strictly decreasing one has no infimum. These statements concern the full degree order.

## 2. Recovering a profile from any interpolant

In addition to polynomial size we can now treat two other orders separately.

* For bounded-round NC¹ also require depth at most $k\lceil\log_2(n+2)\rceil$ and at most $k$ oracle gates per path.
* For TC⁰ allow unbounded AND, OR and majority and require depth at most $k$.

In every model a budget $k\ge1$ includes size at most $(n+2)^k$. Oracle gates cost one in depth. For languages $F,H$ define $b_n(F,H)$ as the least integer budget for computing the $n$-bit slice of $F$ with oracle $H$. For bounded-round NC¹ in the definition of $b_n$, use **weighted depth** at most $k\lceil\log_2(n+2)\rceil$, charging $\lceil\log_2(q+2)\rceil$ for an oracle gate of arity $q$ and one for ordinary gates. Keep the limit of $k$ oracle gates per path. This leaves the order unchanged since a fixed original budget pays at most a fixed multiple of $\log(n+2)$ in these charges. In all cases $b_n$ is finite by a truth table and depends continuously on $H$ in the product topology, since at each fixed budget only finitely many oracle bits matter.

If $H\le H'$ then

$$
b_n(F,H')\le c\, b_n(F,H)
$$

for one constant independent of $F,n$. A budget-$u$ circuit has at most $(n+2)^u$ gates and queries of length at most $(n+2)^u$. Replacing each oracle by a fixed budget-$v$ family costs size at most $(n+2)^{O_v(u)}$. In bounded-round NC¹ the replacement costs at most a constant times the charge at each substituted gate. The nesting bound multiplies by a constant too. In TC⁰ depth increases by at most a fixed factor.

Let $P=\prod_{r\ge1}\{0,\ldots,r\}$, with $a\preceq b$ when $\sup_r(a_r-b_r)<\infty$. Quotient by bounded absolute difference.

**Theorem 2.** For any $B<A$ there are continuous maps $E$ from profiles to languages in $[B,A]$ and $R$ from all languages to profiles, inducing order-preserving maps on the two quotients, with $R(E(a))=a$ even before taking quotients. Hence every pair of families of profiles has an interpolant if and only if its image does, even if the latter is sought among arbitrary language degrees.

**Proof.** Fix $Q=1024$. Choose $n_r\ge16$ with $b_{n_r}(A,B)>Q^{3r+3}$ and $n_{r+1}>2^{t_r^2}$ where $t_r=n_r^{Q^r}$. This is possible since $A\not\le B$ means failure of every fixed budget at arbitrarily large lengths. Put

$$
E(a)= B\oplus H_a,\qquad p_r=Q^{r-a_r}.
$$

At length $n_r^{p_r}$ let $H_a$ be $A$ on the first $n_r$ bits and let it vanish elsewhere. This continuous encoding is below $A$ by a length-dependent choice of a prefix and above $B$ by tagging. If $a\preceq b$ then $E(a)\le E(b)$ by adjusting padding, since the query length needed at each active payload is at most a fixed power of the input length.

For $n=n_r$ and $p=p_r$ we have

$$
p/4\le b_n(A,E(a))\le 8p.
$$

The upper bound uses one tagged query with zero padding, including in weighted depth. If the budget $u$ were less than $p/4$, query lengths at most $(n+2)^u$ could not reach the current payload or any future one. Earlier payload lengths are at most $\log_2 n$. Replace each gate by a tag selector, a $B$ query on the suffix and a table or zero for the other branch. This needs at most $100u$ budget. Indeed each small table is a disjunction of at most $n$ equality tests of at most $\log_2 n$ bits, with at most $(n+2)^4$ nodes and wires including the selector, and depth at most $6\lceil\log_2(n+2)\rceil$ in binary gates or six with unbounded fan-in. The surviving $B$ charge does not increase, and there are at most $u$ replacements per path when depth is constrained. This contradicts the choice of $n$.

Define $R(H)_r$ by rounding $r-\log_Q b_{n_r}(A,H)$ to the nearest integer and clipping to $[0,r]$, breaking ties downwards. It is continuous, and the two-sided bound gives exact recovery. The multiplicative comparison of budgets gives $R(H)\preceq R(H')$ whenever $H\le H'$. An interpolant in either order can therefore be carried to the other. $\square$

## 3. The first size of a gap

**Theorem 3.** In each of the three orders every strict interval contains an increasing family of type $\omega_1$ below a decreasing family of reverse type $\omega_1$, with no degree anywhere between them. In the unrestricted polynomial-size model the least cardinality of an unsatisfiable but finitely satisfiable system as in Theorem 1 inside any strict interval is exactly $\aleph_1$.

**Proof.** Send $S\subseteq\mathbb N_{>0}$ to the profile $a_r=r\,1_S(r)$. This represents inclusion modulo finite sets. For arbitrary families of these profiles, any intermediate profile $z$ yields the separating set

$$
\{r:z_r>r/2\}.
$$

Indeed $a_S\preceq z$ puts almost every element of $S$ in the set and $z\preceq a_T$ puts the set almost inside $T$. This argument makes no uniformity assumption about the bounds attached to different members of the two families. Apply Theorem 2 and the classical [Hausdorff gap theorem](https://arxiv.org/abs/math/9311205), which supplies such an unseparated pair of towers modulo finite sets in ZFC. Every finite subsystem admits an interpolant by taking the largest of the finitely many lower bounds, or the interval bottom if necessary. Adding the interval endpoints as constraints in Theorem 1 excludes any countable example in the polynomial-size model. $\square$

In particular the interpolation threshold concerns the entire degree order. It is not inferred merely from an isomorphic suborder.
