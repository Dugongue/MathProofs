# Simultaneous complexity classification by length restrictions

For $d\ge1$ put $D=(\mathbb N\cup\{\infty\})^d$ in coordinate order, starting at zero. For a language on pairs $(q,y)$, $q\in\mathbb N^d$, the cut at $a\in D$ rejects off $q\le a$ and agrees with the language inside. Infinity requires one algorithm across all finite values. Use binary integers, unambiguous tuples and polynomial-time parsing.

## Single-source equivalence

Fix any PSPACE-complete language $A$ under polynomial-time many-one reductions. The following are equivalent.

1. $\mathsf P\ne\mathsf{PSPACE}$.
2. Every uniformly $\Pi^0_2$ family of upward subsets $F_e$ of $D$ occurs exactly as the cuts where $L_e$ fails to belong to P, with
$$
 L_e(q,k,x)=G(e,q,k,1^{|x|})\land A(x)
$$
for a single polynomial-time predicate $G$ for that family. On each P cut the restricted language is finite. On each failed cut every polynomial-time machine disagrees at infinitely many distinct headers $(q,k)$. For each fixed header only finitely many lengths pass.
3. Item 2 holds even just for the diagram consisting of the top cut alone.

The upper bound on possible diagrams holds without separation. For uniformly decidable languages indexed by $e$, P membership at a cut says some polynomially clocked machine agrees on every input, a $\Sigma^0_2$ condition. P is closed under further cuts. Thus failure is upward and $\Pi^0_2$. The implications from 2 to 3 and 3 to 1 are immediate. We prove the substantive implication more generally.

## A finite array of tests

Let $\mathcal C_1,\ldots,\mathcal C_s$ contain P and be closed under finite changes, polynomial-time many-one preimages, intersection with polynomial-time conditions and combination on finitely many disjoint polynomial-time tags. Each class has an effective list of total deciders exhausting it and containing only its members. Let $A_1,\ldots,A_t$ be decidable sources. Take as given the finite table
$$
 M_i=\{j:A_i\notin\mathcal C_j\}.
$$
For each source prescribe a uniformly $\Pi^0_2$ upward family $F_{i,e}$.

**Theorem.** There is a polynomial-time gate depending on $e,q,i,k,1^{|x|}$ such that the language $L_e(q,i,k,x)$ accepting precisely when the gate passes and $x\in A_i$ satisfies
$$
 \{j:L_e|_a\notin\mathcal C_j\}
   =\bigcup_{i:a\in F_{i,e}} M_i .
$$
Every source with $a\notin F_{i,e}$ contributes only finitely many accepted inputs there. Every source with $j\in M_i$ and $a\in F_{i,e}$ witnesses infinitely many distinct header disagreements against each machine of class $j$. Each header permits either no lengths or one finite interval containing $[N,2^N]$ for some $N\ge k+1$.

### Proof

Enumerate the cuts $a_0,a_1,\ldots$ by increasing largest finite coordinate (zero if absent), ordering each finite shell effectively. Each finite coordinate of $a_\ell$ is at most $\ell$ since every shell is nonempty. Write membership in $F_{i,e}$ as $\forall u\,\exists v\,R(i,e,a,u,v)$ with recursive matrix. For a header $(q,i,k)$ use the following computation.

* Require all coordinates of $q$ to be at most $k$. Otherwise never open. For every $\ell<k$ with $q\le a_\ell$ and every $u\le k$, search for a witness $v$ to $R(i,e,a_\ell,u,v)$.
* After all searches finish open at step $N$, delaying if needed until $N\ge k+1$. Wait through step $2^N$. For every $j\in M_i$ and every one of the first $k+1$ machines in its list, find a string $x$ of length at least $N$ on which the machine run on $(q,i,k,x)$ differs from $A_i(x)$. Close permanently after all searches have succeeded. Ensure the closing step strictly exceeds all reported lengths by writing out all found strings before closing.

Time refers to virtual steps of a fixed computation. The simulator counts the steps through the opening, and can implement the wait with an $N+1$ bit counter. The gate on length $n$ simulates only $n$ steps and reads the open flag. Even if a search never terminates the gate runs in polynomial time because the virtual computation uses ordinary Turing steps with at most polynomial bookkeeping per step. Invalid encodings are rejected.

Every disagreement search succeeds. Otherwise taking the preimage under fixed header insertion and changing finitely many answers would put $A_i$ in $\mathcal C_j$. Hence every opened interval ends, and each disagreement used to close it occurs at a passing length.

If $a=a_\ell\notin F_{i,e}$, choose a failed universal index $u$. For every $q\le a$ and $k\ge\max(\ell+1,u)$ the first phase cannot finish. Only finitely many smaller headers can open since $q$ is bounded by $k$, proving finiteness.

If $a\in F_{i,e}$ replace each infinity coordinate by $k$ to form $q(k)$. For sufficiently large $k$ this lies below $a$ with all coordinates at most $k$. Every tested cut above $q(k)$ lies above $a$, since no finite coordinate tested can reach $k$. All witness searches succeed by upward closure. Thus these headers open for all sufficiently large $k$, defeating every listed machine of each indicated class at infinitely many headers inside the cut. A test class missed by the displayed union contains every active source, and inactive sources contribute just finite sets there. The closure assumptions give membership.

For the single-source equivalence omit the redundant tag and use polynomially clocked machines as the sole test, always running the disagreement phase against them. This is an unconditional transformation. If P equals PSPACE the disagreement phase may run forever but the bounded gate remains polynomial-time and the source belongs to P. Thus the actual non-P cuts are exactly the prescribed ones under separation and empty under equality.

## Consequences

**Strict chains.** For a strict chain $\mathcal C_0\subsetneq\cdots\subsetneq\mathcal C_h$ satisfying the hypotheses choose $A_i\in\mathcal C_i\setminus\mathcal C_{i-1}$ for $1\le i\le h$. Every nested sequence of uniformly $\Pi^0_2$ upward failure families $B_0\supseteq\cdots\supseteq B_{h-1}$ occurs simultaneously in one language in $\mathcal C_h$. Use $F_i=B_{i-1}$ since $M_i$ consists of exactly the indices below $i$. Conversely all such diagrams necessarily have this form by effective enumeration and cut closure. Unconditional examples of arbitrary finite height start at P and successively allow towers of exponentials of increasing fixed height on polynomial arguments, by the deterministic time hierarchy. Clocked machines with the corresponding tower bounds give the required effective lists.

**Finite caps versus unbounded parameters.** Take one coordinate, all finite cuts successful, and infinity failed precisely when the machine with index $e$ halts on every input. This is upward and uniformly $\Pi^0_2$. With an EXPTIME-complete source this gives a $\Pi^0_2$-complete global failure test even under the promise that every finite cut is a finite language. Indeed any $\forall u\exists v$ predicate reduces to totality by searching for $v$ on input $u$. With a PSPACE-complete source the same completeness conclusion is equivalent to P differing from PSPACE. No hard cut here is claimed to be complete for its source class.

**Background.** For the classical method of diagonalizing while preserving complexity properties see U. Schöning, [A uniform approach to obtain diagonal sets in complexity classes](https://doi.org/10.1016/0304-3975(82)90114-1), Theoretical Computer Science 18 (1982), 95–103. The construction above combines delayed diagonalization with simultaneous control of all overlapping cuts, including infinity coordinates.
