# Finite factors that survive sparse additions and the splitting patterns of their sums

Let $U$ be the binary words. A p-equipollence between languages is a bijection computable in polynomial time in both directions on the indicated sets. A p-isomorphism is such a permutation of $U$ taking one language onto the other. Write $[A]$ for the p-equipollence class of $A$ and add classes by disjoint tagged union. Write $L(A)$ if some $B\ge_m^p A$ has a p-equipollent partner to which it is not p-isomorphic.

[Grochow's Conjecture 4.9](https://arxiv.org/pdf/2301.07123#page=12), denoted by $\Gamma$, asks for infinitely many p-isomorphism classes within one p-cardinality above each language. [Question 4.38](https://arxiv.org/pdf/2301.07123#page=21) asks about cancelling finite factors. We relate splitting to cancellation that remains impossible even in the presence of arbitrary sparse summands. Sparse means that the total count through length $n$ has a polynomial bound. The added languages may be undecidable, with no common bound on the polynomial degrees.

## 1. Statements

Fix any $d\ge2$. Consider families $(A_i,B_i)_{i\in\mathbb N}$ of uniformly decidable languages, each in deterministic time $2^{O(n)}$. For finitely supported nonnegative integer vectors put
$$
 X(a,b)=\sum_i(a_i[A_i]+b_i[B_i]).
$$
Call the family **independent modulo sparse additions** at $d$ if

* $d[A_i]=d[B_i]$ for each $i$,
* for any sparse $S,T$, the equality $X(a,b)+[S]=X(a',b')+[T]$ forces
$$
 a_i+b_i=a_i'+b_i',\qquad a_i\equiv a_i'\pmod d
 \quad\text{for each }i.                                      \tag{1}
$$

Thus (1) is necessary and sufficient for equality with any common sparse summand, in particular with no added words.

**Theorem.** Such families exist exactly when $\mathsf P\ne\mathsf{PSPACE}$. When they exist, the possible families of finite sets
$$
 \mathcal K=\left\{J\subseteq_{\rm fin}\mathbb N:
 L\Big(\bigoplus_{i\in J}A_i\Big)\right\}
$$
are as follows.

* If $\Gamma$ holds, only the family of all finite sets occurs.
* If $\Gamma$ fails, exactly the hereditary $\Sigma^0_3$ families containing the empty set occur.

In the realizing examples, every finite tagged sum using either or both languages at each index, with arbitrary positive multiplicities on its support, has $L$ exactly when the support belongs to $\mathcal K$.

**Binary criterion.** For any one fixed $d\ge2$, $\Gamma$ is equivalent to the conjunction of these two assertions.

1. An independent family as above exists.
2. In every such family, for distinct $i,j$, $L(A_i)$ and $L(A_j)$ imply $L(A_i\oplus A_j)$.

Indeed we will show $\Gamma\Rightarrow\mathsf P\ne\mathsf{PSPACE}$. In the other direction the first assertion gives the separation, and then failure of $\Gamma$ allows the pattern forbidding just the sets containing both 0 and 1. This gives a test for the conjecture even within families on which finite-factor cancellation fails at every coordinate despite arbitrary sparse additions. It leaves the truth of $\Gamma$ open.

The proof combines ideas from *Local splitting of polynomial-time cardinalities and the exact patterns on finite joins*, *Division by a finite p-cardinal is equivalent to P = PSPACE* and *Independent finite-factor relations on decidable languages*. We give the arguments in full. The extra steps are to control escapes to arbitrary sparse summands by taking a plurality over many disjoint copies, and to synchronize the length intervals used to control splitting with the unbounded search for failures of proposed bijections.

## 2. Splitting via labels

A copy in $Y$ means a p-equipollence of $U$ to a subset of $Y$. All routines on restricted domains can be given total polynomial clocks with defaults. In particular the image of a copy is in P by testing the reverse and forward round trip. Any P set containing a copy is p-equipollent to $U$. Pad inputs to the copy injectively by a decodable polynomial length large enough to force strict length increase by the reverse length bound. Embed the P set back by prefixing a bit. Both images are in P. In the bipartite graph of the injections, predecessors decrease length strictly, so one can trace to the start of each ray and match alternate edges from there in polynomial time. This is the argument of [Grochow, Theorem 4.10](https://arxiv.org/pdf/2301.07123#page=12).

Call a total polynomial-time map $r$ consistent for $A$ when $r(A)$ and $r(\overline A)$ are disjoint. We claim
$$
 L(A)\iff \exists\text{ consistent }r\text{ such that }r(\overline A)
 \text{ contains no copy}.                                    \tag{2}
$$
For the forward direction, take a reduction $s$ to $B$ and mutually reciprocal routines $g,h$ on $B,B'$ witnessing the split. The routines are also reciprocal on the P sets
$$
 D=\{x:h(g(x))=x\},\qquad E=\{y:g(h(y))=y\}.
$$
If $D\setminus B$ contained a copy with image $R$, keep $g$ on $D\setminus R$ and match $(U\setminus D)\cup R$ to $(U\setminus E)\cup g(R)$ by the preceding paragraph. Both sets are P and contain copies, giving a forbidden p-isomorphism. Use $0s(x)$ as label if $s(x)\in D$, and a single negative label $1$ otherwise. A copy in the negative labels gives one in $D\setminus B$ by avoiding the sentinel on a fixed input subcone and stripping the initial bit.

Conversely put $Y=r(\overline A)$ and use languages with complements $00Y$ and $00Y\cup01U$. Both receive $A$ by $00r$. They agree on $00U$ and the remaining positive portions are P sets containing copies. Their complements differ on existence of a copy, so the languages cannot be p-isomorphic.

We will use two effective refinements. For a given $r$, write $w=r(x)$ and replace its label by
$$
 f(x)=
 \begin{cases}
 0w & |x|<2^{|w|},\\
 1\,0^{|x|}1w & |x|\ge 2^{|w|}.
 \end{cases}
$$
This preserves consistency and gives effectively computable finite fibers. For any $D_0\subseteq U$, if $r(D_0)$ has no copy, then neither does $f(D_0)$. Indeed there are only polynomially many possible second-type labels through any length, since $|w|\le\log_2|x|$ there. In a proposed copy in $f(D_0)$ consider inputs $xv$ with $|v|=|x|$. Trying polynomially many distinct variants finds a first-type output for every sufficiently long $x$, by the forward length bound and injectivity. Strip the first bit, and recover $x$ by restoring that bit and taking the first half of the reverse output. A fixed prefix handles the short inputs. This gives the forbidden copy.

For a uniformly decidable family of languages the property in (2) is therefore $\Sigma^0_3$. Guess $r$, require consistency by a universal test, and exclude a copy in $f(\overline A)$, a decidable set by finite fibers. The existence of a copy there is $\Sigma^0_2$ by guessing two clocked routines and checking membership and the round trip on every input. This proves the complexity upper bound on $\mathcal K$. Heredity follows from reductions between joins, and the empty join has $L$ by constant labels.

## 3. Global alternatives

Suppose some total polynomial-time injection has image containing no copy. Apply the finite-fiber refinement above, obtaining an injection $f$ whose image $V$ is decidable and still has no copy. We show $\Gamma$.

Construct P sets $M_i\subseteq10U$ by running a fixed deterministic machine in stages. The stage tasks, prepared before activation, enumerate $(i,j,H,K)$ with $i\ne j$ and two polynomially clocked maps. For each task take an interval of machine times labeled $i$, and put $10x\in M_i$ exactly when time $|x|$ lies in an interval with this label. Simulation up to that transition is polynomial time in the word length.

In an interval starting at $a$, test $10x$ in length-lexicographic order through a tail, with $|x|>a$ and $|10x|$ larger than the output bound of $K$ through length $a+2$. The machine can keep track of time by marking a tape at each transition. Stay active through time $|x|$ before testing. If $K(H(10x))\ne10x$, end the interval. Otherwise the image has length greater than $a+2$. For an image $10y$, stay active through time $|y|$ and end the interval. That output cannot belong to $M_j$. For other images, end the interval on an output outside $00V$, using decidability. If the interval never ended, restricting to inputs $10px$ with a long fixed prefix $p$ would give a copy in $V$, a contradiction.

For any $A$ let the complements of $B_i$ be $00f(\overline A)\cup M_i$. The reduction $00f$ works for all $i$. The languages agree on $00U$ and each remaining positive part is P and contains $11U$, so they are p-equipollent. Each attempted p-embedding of the complement of $B_i$ into that of $B_j$ for $i\ne j$ fails by the corresponding task. This proves $\Gamma$. Consequently
$$
 \neg\Gamma\ \Longrightarrow\
 \text{every total polynomial-time injection has a copy in its image}.
 \tag{3}
$$

Conversely, the property on the right rules out $\Gamma$. Enumerate all clocked maps $r_e$. On the disjoint cone $1^e0U$, if $r_e$ has a collision, put exactly one member of one colliding pair into $A$, and otherwise put no word of the cone into $A$. All other words are excluded. A consistent $r_e$ is injective on its entirely negative cone, which yields a copy among negative labels by the stated property. Thus (2) fails for $A$.

Under $\mathsf P=\mathsf{PSPACE}$ the property on the right of (3) holds. Given a total polynomial-time injection, at each $n$ take in length-lexicographic order the first $2^n$ images of words of length $n+2$ whose images have length at least $n+1$, sorting by image. There are enough by counting shorter words. Send words of length $n$ to these images by rank. Rank and selection use polynomial space by enumeration and recomputation. The ranges at different $n$ are disjoint, and for a given output the reverse search need consider only $n$ below its length. Output lengths in both directions are polynomially bounded. Computing the individual output bits and lengths under the class equality gives the copy. Thus $\Gamma$ implies $\mathsf P\ne\mathsf{PSPACE}$.

## 4. The finite graph test

Assume henceforth $\mathsf P\ne\mathsf{PSPACE}$ for the constructions. We recall a polynomial-space trit function $h$ for which no polynomial-time function to $\{0,1,2\}$ differs from $h$ on every input. To see this, fix a polynomial-space decider for a language outside P, with fixed polynomial configuration width $m$ on input $x$ and stationary halting configurations. A query $z$ gives $x$, times $u,v\le2^m$ in binary and three distinct equal-length strings. The value is the index of the correct prefix of the concatenation of the two configurations at $u,v$ if present, and zero otherwise, including malformed queries.

An avoiding routine would construct a list of at most two candidates for any such pair of configurations, containing the truth. Extend prefixes from the empty string by both bits, deleting a candidate named by the routine whenever three are available. Only a false prefix is deleted. For an interval with known start, get the list for its midpoint and end. If both midpoint possibilities are the same, recurse on the right half. If distinct, recurse on the left half to choose the correct entry. A single survivor already solves the interval. From time zero to $2^m$ only $m$ levels are needed, each with one recursive call, using a single machine step at unit intervals. This decides the language in P since no nonhalting configuration repeats. Even finitely many exceptions to avoidance could be hardwired. This is related to [Ogihara's membership comparability theorem](https://doi.org/10.1137/S0097539793258131).

### A graph at input $z$

Put $n=1+|z|$. Make $d$ left centers each with $d$ arms consisting of successive right-left vertex pairs. Each pair has $d-1$ parallel edges, with single edges between successive pairs, and one from each center to each first right vertex. Each arm has a finite program part and an infinite tail with unary positions. All vertices have degree $d$. The interior consists of the centers and finite parts, with left excess one per component. Tail names $(i,j)$ modulo $d$ are grouped into components by one of
$$
 \pi_0(i,j)=i,\qquad \pi_1(i,j)=j,\qquad
 \pi_2(i,j)=i+\mathbf 1_{\{j=0\}}\pmod d ,
 \tag{4}
$$
using the partition indexed by $h(z)$.

Here are the local details. Use a polynomial-space machine for $h$ with stationary halting states. Its successor $F$, totalized on malformed registers, is polynomial time. Using [Bennett's recursive simulation](https://doi.org/10.1137/0218053), a sequence adds $F^{2^k}(U_0)$ into a register by bitwise exclusive or while preserving the source register $U_0$ and restoring temporary zeros. For $k=0$ use one such operation. Otherwise compute the midpoint into a fresh zero register, use it as source for the second half and undo the first computation. This uses $3^k$ operations with only one extra register per recursive level. For polynomial $k$ large enough for halting, the operation and its inverse at a binary index can be found in polynomial time by descending the three equal blocks, allowing reversal.

Compute the final configuration, permute two arm registers initially $(r,j)$ at center $r$ to $(r,j)$, $(j,r)$ or $(r-\mathbf 1_{\{j=0\}},j)$ according to the trit, and undo the computation. Include one vertex pair per prefix of this entire sequence, including the empty and final prefixes, labeled by the index and all **current** registers. Only actual runs are used. They are disjoint at every prefix by reversibility. The restored computation registers and final arm name make the tail attachment local. The resulting arm names give exactly (4). Number parallel edges correspondingly on their two sides and use the remaining port for single edges, with the initial arm index at centers. Both directions of the port correspondence are polynomial time. The interior names have polynomial length in $n$ and the whole interior with component labels can be enumerated in time $2^{\operatorname{poly}(n)}$.

### The test for one copy

We first construct undecorated languages $P_i,Q_i$, formed by retaining whole components and taking their left and right names respectively. Test a proposed p-equipollence
$$
 \sum(a_i[P_i]+b_i[Q_i])+[S]
 =
 \sum(a'_i[P_i]+b'_i[Q_i])+[T]                              \tag{5}
$$
violating (1), with clocked maps in both directions. The two sparse slots have reserved tags. Choose an offending coordinate and suppress its subscript. All graph vertices under test are at this coordinate.

In a component test the $a,b$ copies of the left and right vertices on the source side and the $a',b'$ copies on the target side. Require each tested input to map to a valid vertex with the correct coordinate and an allowed tag on the opposite side of (5) in the **same component**, and to be returned by the opposite routine. A reply in the sparse slot counts as a failure of this local test. We will ensure a genuine failure of (5) in Section 5.

If $a+b\ne a'+b'$, use instead a component consisting of a left-right pair joined by $d$ parallel edges, testing all its copies. The test must fail. Otherwise put $s=a-a'$, not divisible by $d$. Use the graph (4) and test all interior vertices and all tail positions through a polynomial $b_*(n)$ bounding lengths of replies to interior inputs in either direction. Tail names have length at least their unary position. Thus every valid tail endpoint of a pair involving the interior lies within the tests.

For each tail compute the number of its tested target copies sent into the interior minus the number of its tested source copies sent into the interior. Call it $w_{ij}$. Count by a purely syntactic test for the appropriate interior tags and graph name. If all tests pass, within each component the sum is exactly $s$, because pairs internal to the interior cancel and the difference of source and target interior counts is $s$. Arbitrary tail-to-tail pairs do not affect these equations.

No integer array has these sums simultaneously for the three partitions. Ordinary and shifted row sums equal to $s$ force the first column constant, contradicting its required sum $s$ modulo $d$. Compute the first partition failing the sum test. This output uses only polynomially many tail computations, and differs from $h(z)$ whenever all local tests pass.

## 5. Defeating unknown sparse summands

A task specifies the coefficient vectors violating (1), the two clocked maps, and a positive integer $q$. Schedule every such task, using a fixed effective coding. Its graph names include the task identifier, coordinate, type of graph, $z$, and an $n$-bit copy identifier. Only the first $N=n^q$ copies will be tested, starting at lengths with $N\le2^n$. We describe the naming bounds explicitly since the degree of sparsity is arbitrary.

Use self-delimiting fields, side and type indicators and a common padding of length $n^L$ for a fixed large $L$ specified below. Use a polynomial bound on the total lengths of the identifying fields, including the task identifier, by starting with $n$ larger than the length of any fixed task data. Copy indices always have exactly $n$ bits, irrespective of $q$. Apart from tail positions, each name has length between $n$ and $(n+2)^D$ for an absolute constant $D$ after $L$ is chosen. The syntax can enforce this. The position field is appended separately. Changing to position one gives a canonical short name, also satisfying the upper bound by increasing $D$ if necessary. This test of name format requires no task execution.

For fixed vectors and clocks choose $b_*(n)$ using the above interior name bound including tags. There is an integer $K$ independent of $q$ such that all replies on tested inputs have length at most $n^K$ for all sufficiently large $n$. Indeed the first clock application bounds the tail cutoff and a second application to names through that cutoff bounds the replies. Increasing $q$ changes the threshold for $n$, without changing the polynomial exponent of the name bound.

At infinitely many lengths some $z$ gives at least $N/3$ different copies with local failures. This is immediate in the unequal-total case. Otherwise compute the plurality trit among the $N$ predictions in Section 4, breaking ties in a fixed way. This is polynomial time on $z$ for the fixed task, independently of which components will eventually be retained. If the plurality equals $h(z)$ then at least $N/3$ copies have failed tests. The nonavoidance of $h$ supplies infinitely many such lengths.

At a successful length take one failure per bad copy for such a $z$. All current components are still undecided. If there is a failing reply outside the sparse slot, take one such witness $v$ and its reply $u$. Normally retain only the component of $v$ at this length. A malformed reply, a wrong round trip or a reply to another component of the same length layer then defeats (5). Here a layer means the parameter $n$, independent of the raw vertex length. For a graph reply in a later layer reserve that layer for permanent exclusion. For a graph reply in an earlier layer use the normal choice unless $u$ is already retained with valid tags and returns to $v$. In this exception leave the entire current layer empty, so the reverse routine fails on $u$. Tag and graph validity in earlier layers are determined by their recorded choices. In every case the failure is permanent.

If all chosen failures reply to sparse slots, retain all their witnessing components and nothing else in the layer. In at least one direction at least $N/6$ distinct inputs now have replies to the sparse slot. For (5) to be realized those replies must be distinct members of the corresponding sparse language. This decision to retain components is made **without** knowing either sparse language.

To see why the tasks suffice, take any supposed equality (5) with fixed sparse languages and clocked witnesses. Both sparse counts through length $m$ are at most $(m+2)^r$ for some integer $r$. Choose the task for those vectors and clocks with $q>Kr+2$. Require in all tasks that the starting threshold be at least $2^q$ as well. For the fixed clocks one may take $q$ still larger so that throughout the tested range
$$
 n^q/6 > (n^K+2)^r .
$$
The clock estimates can use the same threshold independent of $q$ once the task data length bound holds, by the uniform bound on names. Hence the all-sparse alternative also defeats (5). It follows that the selected languages satisfy the independence assertion, provided all tasks are completed.

## 6. Synchronizing graph searches with intervals

Fix a hereditary $\Sigma^0_3$ family $\mathcal K$ containing the empty set, written
$$
 J\in\mathcal K\iff \exists u\ \forall v\ \exists t\ R(J,u,v,t)
$$
with $R$ computable. Use finite binary masks for sets. Number pairs $(J,u)$ by codes $p$. Call a pair true when it witnesses membership. Dovetail their searches, looking successively for the witnesses for $v=0,1,\ldots$ for each pair. Emit the code at each success. Thus true pairs emit infinitely often and false pairs only finitely often.

A deterministic machine alternates one graph task with a step of this dovetailing, serving any emission before resuming. Think of transition numbers as possible lengths. Keep time by marking a tape every step. An emitted code $p$ and its mask are prepared before starting an interval labeled by them. If the start time is $a$, stay active at least through $2^a$ and end in finite time. A counter using at least $a$ bits, copied from a frozen tally, suffices. Other work is suspended. The label at time $n$ is readable by polynomial-time simulation through transition $n$.

Likewise enter the graph phase of a task after preparing its data, with start time $a$. In this phase try successive layer parameters $n\ge a$ above the task thresholds and any finitely many prior reservations. At each attempt stay in the graph phase through at least time $n$. Try all $z$ of length $n-1$ and the required copies, checking the actual tests by finite enumeration. End the phase upon making the first successful choice of Section 5. The whole layer of any selected component therefore has parameter in a graph phase. All other layers default to empty. The existence of arbitrarily late successful lengths proves by induction that all graph phases terminate. All promised emissions are consequently served.

Here are time bounds for the decision procedures. We can enforce a budget of $2^{n^c}$ simulated steps for each layer attempt, aborting the attempt with no changes on timeout, for a fixed integer $c$. To choose $c$, observe that the exponential loops enumerate $z$, generate the program interiors and possibly repeat such generation to check replies. Their fixed polynomial exponents depend only on the chosen trit machine. The number of copies, the tail cutoffs and clocked simulations have polynomial bounds for each fixed task. For a reply in a previous layer, first compare the identifying fields with the finite stored records of retained components. For a match the graph for membership verification has parameter at most $n$. For future layers only a reservation is needed. Use ordinary explicit record lists, retaining only the successful choices and reservations. During a fixed task all earlier records are fixed. Thus for fixed task and fixed padding exponent $L$ the work per attempt is at most $2^{O(n^{c_0})}$ times a task-dependent polynomial, with $c_0$ independent of $L$ and the task. Choose $c>c_0+1$. Polynomial overhead for counters and simulation can be charged separately. Timeouts then have no effect at sufficiently large lengths for any fixed task. Layer counters are carried to the next attempt without retaining earlier failed searches.

Given a proposed graph word with parameter $n$, simulate through time $n$. Outside a graph phase its layer is empty. Inside a graph phase continue only until the phase ends or has finished considering parameters through $n$, including any skipped initial range. At time $n$ the entire machine history so far has size $O(n)$ in a standard tape model. From that point at most $n$ relevant attempts, each subject to the indicated budget, remain for this test. Threshold comparisons can be made with integers capped at $n+1$, preparing fixed task thresholds before activation. Thus even with polynomial overhead this takes $2^{O(n^c)}$ time. Actual membership in a retained component can be checked in the same bound with additional polynomial time for parsing a long tail. Choose $L>c$. Padding now gives deterministic time $2^{O(m)}$ in raw word length $m$ and uniform decidability in the coordinate. No layer choices are needed by the polynomial-time port operations on designated words. They preserve the input and all identifying fields and know the graph type from the syntax.

Every chosen component is retained in full. The port correspondence therefore gives $d[P_i]=d[Q_i]$, including for the finite components. This completes the independence proof for the undecorated family.

## 7. Assigning the splitting pattern

If $\Gamma$ holds the undecorated family suffices, since every language has $L$. Suppose $\Gamma$ fails. We add one common sparse summand $D_i$ to both languages at index $i$.

For each nonempty finite $F$ reserve disjoint cones indexed by $e$ ranging through polynomially clocked maps $r_e$. Use binary descriptions with unary polynomial exponents, malformed codes representing trivial maps. Take a polynomial-time pairing of the mask of $F$ and $e$ into $b\ge e$ with polynomial-time projections, and use
$$
 C_{F,e}=1^b0\,0^{2^{(b+10)^4}}U .
$$
On a length in an interval with code $p$ for $(J,u)$, suppress all words of this cone if $F\subseteq J$ and $e\ge p$. At all other lengths, or when this condition fails, words of the cone are eligible.

In each cone take the first collision of $r_e$ on different eligible words, ordered by maximum length and then lexicographically, if there is one. Mark one longest member with fixed tie breaking. Denote the set of all marks for $F$ by $D^F$. At a marked length in an interval for $(J,u)$ assign the mark to $D_i$ for the least $i\in F\setminus J$ if that difference is nonempty. In all other cases use the least $i\in F$. The assignment rule is defined also for unmarked words of the cone.

This gives sparse languages, since through length $m$ each cone contributing a mark uses a distinct $b<m$. Membership is uniformly decidable in deterministic time $2^{O(m)}$ for each index. Check only pairs through length $m$ in the input's cone, by the longest-member convention. There are at most $2^{2m+2}$ pairs. Eligibility and assignment are polynomial time by the schedule. The clock exponent is at most $e+2$ by coding, and the initial length threshold ensures the clock and fixed polynomial simulation overhead fit $2^{O(m)}$ uniformly. Use capped arithmetic when recognizing the cones.

Put
$$
 A_i=P_i\oplus D_i,\qquad B_i=Q_i\oplus D_i .
$$
All the asserted equalities are preserved by the common summands. Any proposed equality violating (1), even with extra sparse languages, would violate the independence of the undecorated family by collecting all sparse summands on each side into one. Reassociating fixed tagged sums costs only polynomial time.

### Forbidden supports

For $F\notin\mathcal K$ every fixed cone $C_{F,e}$ has all sufficiently long words eligible. Indeed among the finitely many codes $p\le e$ only pairs with $F\subseteq J$ can suppress this cone, and they are all false by heredity. Now $L(D^F)$ fails. If $r_e$ collides on eligible words of its cone, precisely one member of the selected collision is marked, contradicting consistency. Otherwise the cone has no mark and $r_e$ is injective on a full subcone. Prepending that prefix gives a total polynomial-time injection with image among negative labels. By (3) they contain a copy, again excluding the witness in (2).

Every tagged sum on support $F$ receives a many-one reduction from $D^F$. Within its block of cones send a word to itself in a chosen occurrence of the assigned sparse slot, and outside the block use a fixed negative word. Cone recognition and assignment are polynomial time. By downward closure the sum cannot have $L$.

### Allowed supports

Fix a true pair $(J,u)$ of code $p$ and a sum on support $J$. During intervals of this code a mark entering a sparse slot in $J$ must have $F\subseteq J$ and $e<p$. There are only finitely many such cones and each has at most one mark altogether. Hence on these intervals all the sparse slots in the sum have just finitely many exceptions to emptiness, which can be hardwired.

Construct consistent polynomial-time labels as follows, keeping all nonconstant tags disjoint.

* For sparse slots at payload lengths in the indicated intervals use constant labels according to membership. Elsewhere in these slots use individual labels, retaining the payload.
* For a graph slot discard malformed words to a fixed negative label. Also send inputs whose layer parameter $n$ is in an indicated interval to that negative label, since no such layer can contain a selected component. For other well-formed inputs use the full identifying data and vertex name as a label, except that a tail position is always replaced by one.
* Send malformed outer encodings to a fixed negative label.

For clarity, graph format tests include the name length bound after shortening and the appropriate side, slot and tail syntax. Shortening is consistent because within any specified graph an entire tail has one membership status, including when the graph itself is unselected. The rule requires no determination of that status.

Up to fixed tagging costs all nonconstant labels with parameter $n$ have length between $n$ and $(n+2)^D$, using payload length as parameter in a sparse slot. Thus for arbitrarily large interval starts $a$, every label either has length at most $(a+2)^D+O(1)$ or has length at least $2^a-O(1)$. A proposed copy in the label set would send all words of length $(a+2)^{D+1}$ below the latter bound for large $a$ by its polynomial running time. There are too few short labels for this injection. So even the entire label set has no copy. Equation (2) proves $L$ as required.

## 8. Necessity of the class separation

For completeness suppose $\mathsf P=\mathsf{PSPACE}$. We verify that $d[A]=d[B]$ then implies $[A]=[B]$, precluding even one coordinate of the required family. Regard a tagged bijection as a degree-$d$ bipartite port graph. On all side-tagged words retain only edges certified by both clocked port maps. The designated components stay unchanged and isolated from outside vertices.

Use size $2+|v|$ and cutoffs $t_0=2$, $t_{j+1}=t_j^k$, with integer $k\ge2$ large enough that adjacent sizes are bounded by the $k$th powers of one another. Edges do not skip a band. At cutoff $j$, in each component of the induced graph on designated vertices through that cutoff, leave precisely its absolute side excess unmatched, in a final segment of its larger side among the newly admitted vertices in length-lexicographic order.

Indeed, every previous component with left excess $a>0$ has at least $da$ edges from its left side to new right vertices, since internal edges use equal numbers of ports on both sides. Summing for these previous components within a single current component gives enough new right vertices for all the old unmatched left vertices, as each new vertex receives at most $d$ edges. Likewise with sides reversed. Pair each old unmatched list to an initial segment of the opposite new list in sorted order. Match the residual new lists in order until one is exhausted. This leaves the prescribed suffix, starting also from an empty previous graph.

Each word pairs in its own band or the next. Determine which by testing its suffix status at admission. Reconstruct that stage's matching using previous suffixes by component counts, without recomputing earlier matchings. The cutoffs used are polynomial in the starting size, at most its $k^2$-th power. In the mutually certified graphs through those cutoffs, connectivity uses polynomial space by enumerating possible intermediate vertices under recursive path halving to polynomial depth. Vertex names have polynomial size and their number is at most exponential. All counts and selections by rank use polynomial space by enumeration and recomputation, with defaults on inconsistent inputs. Thus both partner functions have polynomial output length and use polynomial space. Computing output lengths and individual bits under the class equality gives the desired p-equipollence. This completes the proof.
