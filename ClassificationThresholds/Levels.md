# Which families admit a uniform classifier?

A single complete structural test suffices to realize arbitrary upward failure diagrams of the correct logical complexity, even when a coordinate may be switched from any fixed finite bound to no bound at all. This includes failure of uniformity where *every finite restriction* has an elementary classifier. Deciding a specified cut costs two additional arithmetic levels. Recovering the finite list of all minimal failures costs three.

## 1. Classification on boxes

Fix $n\ge 1$. Let $A$ be a $\Sigma^0_n$ predicate complete under primitive recursive many-one reductions. Complementing the base predicate will also be allowed. Think of $A$ as the test for the presence of one distinguished operation. A presentation is an ordinary primitive recursive map

$$
g_e(q,x),\qquad q\in\mathbb N^d,\quad x\in\mathbb N.
$$

The output describes the system to be tested. Use a syntactic numbering of primitive recursive definitions with total computable evaluation and primitive recursive substitution of numerals. Natural numbers start at zero. The dimension $d\ge 1$ is fixed. Write

$$
D=(\mathbb N\cup\{\infty\})^d,\qquad
B(a)=\{(q,x):q\in\mathbb N^d,\ q\le a,\ x\in\mathbb N\}
$$

in coordinate order. A success at $a\in D$ means that **one ordinary algorithm** decides $A(g_e(q,x))$ throughout $B(a)$. Equivalently the set of yes answers restricted to the box is recursive, with no answers off the box. An infinite coordinate requires uniformity over all finite values there. An algorithm for one box need not be effectively obtainable from its index. Let $F_e$ be the set of failures.

**Theorem 1 (simultaneous representation).** The families $(F_e)$ obtainable by a primitive recursive choice of presentation from a parameter $e$ are exactly the uniformly $\Pi^0_{n+2}$ families of upward subsets of $D$. Moreover, one can realize any such family with both of the following guarantees, simultaneously at every cut.

* On a successful box all but finitely many answers are yes.
* On a failed box the yes set has the full Turing degree of $A$. There is a common procedure computing $A$ with that set as oracle, given the cut.

For a $\Pi^0_n$-complete base under the same reductions, interchange yes and no on the successful boxes. The upward sets may include minimal points at infinity even if the family of all finite cuts is held fixed.

The natural comparison is with classical $\Sigma^0_3$ completeness of the index sets of cofinite and recursive computably enumerable sets. The issue here is simultaneous control on overlapping boxes. Giving each box a separate test can introduce infinitely many exceptions under a larger successful box. The proof arranges that a witness of success at any one cut eventually clears *all* such exceptions there.

## 2. Proof

We use the ordinary arithmetical hierarchy, standard effective tuple coding, and Post's theorem in the following form. With $O=\emptyset^{(n-1)}$, predicates enumerable relative to $O$ are exactly $\Sigma^0_n$, uniformly in their indices. The levels $\Sigma^0_{n+2}$ admit a normal form $\exists w\,\forall u\,\exists v\,R$ with $R$ decidable relative to $O$. See [Marks, *Computability theory*](https://math.berkeley.edu/~marks/notes/computability_notes_v1.pdf) and [Miller, *Lecture notes in computability theory*, section 40](https://people.math.wisc.edu/~awmille1/old/m773-07/cmpthy.pdf) for background and classical movable-marker arguments.

Success is preserved under restriction to smaller boxes. It has a $\Sigma^0_{n+2}$ test. Guess an index of an ordinary total binary decider, require totality, and require equality of its accepting set with the specified $\Sigma^0_n$ yes set. Totality with binary output is $\Pi^0_2$. Inequality of the sets is witnessed by an input in one but not the other, a $\Sigma^0_{n+1}$ condition. This proves necessity.

Conversely, let $F$ be the prescribed upward failure set, suppressing its parameter. Effectively enumerate the cuts without repetition as $a_0,a_1,\ldots$. Write

$$
a_j\notin F \iff \exists w\,\forall u\,\exists v\,R(j,w,u,v).
$$

At stage $s$ let $\ell_s(j,w)$ be the largest $k\le s$ for which every $u<k$ has a witness $v\le s$. These lengths are nondecreasing, computable with $O$, and unbounded exactly for true witnesses $w$.

We construct a single $\Sigma^0_n$ set $V$ of triples $(q,r,y)$ by enumeration relative to $O$. Use $x=\langle r,y\rangle$. Take the auxiliary test $C(0)=0$ and $C(y+1)=A(y)$. Enumerate by dovetailing all entries satisfying

$$
y>r\quad\text{or}\quad C(y)=1.
$$

We will fill additional rows $(q,r,\cdot)$ completely. Every row left unfilled will therefore give the first $r$ bits of $A$ and a recognizable negative answer at $y=0$.

For each $i\le t$ keep one marker labelled $(i,t)$, introduced at stage $t$. Its current row has a fresh number $r\ge t$ and is placed at the finite vector

$$
q(i,r)_k=\begin{cases}
(a_i)_k & (a_i)_k<\infty,\\
r & (a_i)_k=\infty.
\end{cases}
$$

Use globally distinct row numbers, taking each new number larger than the current stage and all previously used numbers. When placing a marker fill every row with its number except the assigned one. At the end of stage $s$ fill all rows with number at most $s$ never assigned. Instructions to enumerate infinitely many triples are dovetailed.

At each subsequent stage move a marker if any of the following finitely many monitored lengths increased since the preceding stage,

$$
\ell_s(j,w),\qquad j\le i,\quad a_i\le a_j,\quad w\le t.
$$

Moving fills its old row and assigns a fresh one by the same rule. Only finitely many markers and tests are handled at each stage. Thus the only partially filled rows remaining in the limit belong to markers that eventually stop moving.

**At a failed cut $a_i$.** All upper bounds $a_j\ge a_i$ fail as well. For each fixed $t\ge i$ all its monitored lengths are bounded. The marker $(i,t)$ eventually stops. Its row lies in the cut and has $r\ge t$. To compute $A(z)$ search with the restricted oracle for a row inside the box with $r\ge z+1$ and negative answer at $y=0$. Read the answer at $y=z+1$. This procedure always terminates. The reverse reduction follows from completeness of $A$ and the decidable cut condition.

**At a successful cut $a_j$.** Fix a true witness $w$ there. Markers with $a_i\not\le a_j$ can contribute only finitely many rows to the box. Indeed a finite coordinate violation persists, and an infinite coordinate violation forces $r$ at most one of the finitely many finite coordinate bounds of $a_j$. Row numbers are globally distinct. For $a_i\le a_j$ with $i\ge j$ and $t\ge w$, the length for $(j,w)$ moves the marker infinitely often. There are only finitely many labels with $t<w$. Finally for each of the finitely many $i<j$ with $a_i\le a_j$, downward closure gives a true witness at $a_i$ itself. Monitoring that witness clears all sufficiently large $t$ for this $i$. Thus only finitely many partial rows occur in the cut and each omits finitely many entries.

The construction is uniform in the original parameter. The whole set of quadruples $(e,q,r,y)$ just constructed belongs to $\Sigma^0_n$. Apply one primitive recursive reduction to $A$ and substitute $e$ to get the requested presentation. The oracle in the enumeration is used to establish definability. The resulting description map requires no oracle. This proves Theorem 1.

## 3. The exact cost of obtaining the diagram

Let $P(A)$ denote the predicate that a presentation succeeds at a specified cut, and let $U(A)$ denote the predicate that it succeeds at every **finite** cut. Their inputs are respectively $(e,a)$ and $e$.

**Theorem 2.** For either polarity of the complete predicate $A$,

1. $P(A)$ is $\Sigma^0_{n+2}$-complete even with the queried cut fixed.
2. $U(A)$ is $\Pi^0_{n+3}$-complete even in dimension one.
3. The function listing all minimal failures in $D$ has exactly the Turing degree of $\emptyset^{(n+3)}$, even in dimension one. This remains true for the list of minimal finite failures alone.

The completeness results use primitive recursive many-one reductions. All lower bounds hold already for the two alternatives of Theorem 1.

**Proof.** The upper bounds for the predicates follow by the success test and one universal number quantifier. To obtain the first lower bound prescribe failure everywhere or nowhere according to an arbitrary $\Pi^0_{n+2}$ predicate. For the second, take an arbitrary $\Sigma^0_{n+3}$ predicate $\exists k\,Q(e,k)$ with $Q$ in $\Pi^0_{n+2}$. Prescribe

$$
a\in F_e\quad\iff\quad
a_1=\infty\ \lor\ \bigl(a_1<\infty\ \land\ \exists k\le a_1\ Q(e,k)\bigr).
$$

Bounded quantification preserves the level. There is a finite failure exactly for the given existential predicate. Reading the minimal failures decides this too.

For the upper bound, every infinite sequence in $D$ has an infinite nondecreasing subsequence, by passing to such a subsequence one coordinate at a time. In a single coordinate either a value recurs infinitely or the finite values admit a strictly increasing subsequence. In particular no infinite antichain or infinite strict descent exists. Each upward set therefore has a finite basis. For a proposed finite list of incomparable points, require failure at each and absence of any failure outside its upward closure. Existence of such an outside failure is $\Sigma^0_{n+3}$. Search all candidates with the stated jump oracle. The argument works with or without points at infinity. This proves the theorem.

An important distinction is that $P(A)$ at the all-infinite cut asks for **one** algorithm covering all finite inputs. $U(A)$ allows a different algorithm for every finite box. The stronger requirement on the algorithm gives the *lower* index complexity in this comparison.

## 4. Iteration, deletion and examples

**Corollary 3.** Apply any nonempty finite word of the two classification operations, rebuilding the presentation space over the preceding predicate at each step. With $p$ occurrences of $P$ and $u$ of $U$, the resulting test is complete at level

$$
n+2p+3u.
$$

The final polarity is existential for a last step $P$, universal for a last step $U$. This follows by induction since the reductions of Theorem 2 preserve the completeness hypothesis. Each intermediate step admits the entire geometric representation of Theorem 1.

For example, take $d=3$ and require that the only minimal failures be

$$
(\infty,\infty,0),\qquad (0,5,\infty).
$$

All finite boxes admit finite exception lists. At the top, capping just the second coordinate at 4 restores uniform decidability. When the second coordinate is infinite both the first and third must be finite, and any such pair of finite caps can be increased. The full successful region is given exactly by

$$
(a_1<\infty\ \lor\ a_2<\infty)
\ \land\
(a_2<5\ \lor\ a_3<\infty).
$$

In general, if a deletion sets chosen coordinates of the current cut to zero, all minimal successful deletions are the minimal hitting sets of the supports of the minimal failures below the cut. Indeed an active obstruction disappears exactly when a positive coordinate of it is deleted. An obstruction at the zero vector rules out all such repairs. A finite failure basis thus gives an exact Boolean test even when the successful region has no cofinal finite list of maximal points.

## 5. Transfer across mathematical descriptions

**Corollary 4.** A primitive recursive many-one reduction from $A$ to $A'$ transports the entire diagram by postcomposition of the maps $g_e$. A reduction reversing the answer works equally well. If both predicates are complete at the same level under these reductions, up to complementation, the transport works in both directions. In each direction it preserves every box, its finite exception behavior up to polarity, and every minimal removal. Indeed the answer on each individual input pair is preserved up to a single fixed choice of polarity.

Three concrete instances illustrate the scope.

* For [stack schedules](Activation.md), fix the alternating schedule language $(ij)^*$ and take the test of reaching a designated state. All finite words on these two names are admissible as subsequences. Halting reduces by a finite two-stack tape simulation, and finite runs are enumerable. Here $n=1$.
* For [Boolean relation libraries](Determination.md), take the two fixed parsers giving a computably enumerable complete test of failure of all six satisfiability preservation conditions. Encoding an input as an initial configuration in a finite test is primitive recursive. This again gives $n=1$. The predicate concerns the structural branch of the dichotomy, independently of any separation conjecture.
* For a direct test about polynomial time, fix an EXPTIME-complete language $H$. Given a machine $M$, consider the total problem on $(1^t,z)$ that answers yes exactly when $M$ halts on blank input within $t$ steps and $z\in H$. If $M$ never halts the problem is empty. Otherwise fixing one sufficient $t$ gives EXPTIME-hardness, and the obvious algorithm is in EXPTIME. By the deterministic time hierarchy theorem, testing membership in P on these descriptions is precisely the complement of halting. This uses the usual separation $\mathrm P\subsetneq\mathrm{EXPTIME}$ and gives the reversed polarity for $n=1$.

In each case deciding the existence of a uniform classifier at a given cut is $\Sigma^0_3$-complete. Deciding the existence of a classifier separately at each finite cut is $\Pi^0_4$-complete. These statements concern primitive recursively parametrized descriptions, with the parameters supplied as inputs. They do not assert that a single fixed device realizes those levels by changing its physical resources, nor that the underlying domains admit efficient translations.
