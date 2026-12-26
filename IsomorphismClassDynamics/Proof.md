# The complexity of one fixed binary join for polynomial-time cardinal splitting

Let $U$ be the finite binary words. A p-equipollence is a bijection computable in polynomial time in both directions on the designated languages. A p-isomorphism is a polynomial-time permutation of $U$ with polynomial-time reverse, carrying one language onto the other. Write $L(D)$ if some language above $D$ by polynomial-time many-one reducibility has a p-equipollent partner that is not p-isomorphic to it. Write $\mathcal S=\{D:L(D)\}$. Our join $A\oplus B$ consists of $0x$ for $x\in A$ and $1x$ for $x\in B$.

[Grochow's Conjecture 4.9](https://arxiv.org/pdf/2301.07123#page=12) asks for infinitely many p-isomorphism classes in a single p-cardinality above every language. We give a dichotomy on the space of all languages with the product topology. It leaves the truth value of the conjecture open.

**Theorem.** Fix any nondecreasing unbounded $h : \mathbb N\to\mathbb N$ computable in polynomial time on unary inputs. There is a fixed $A\in\mathcal S$ decidable in deterministic time $2^{O(n)}$ with at most $h(n)$ words through length $n$ for which the following alternatives hold.

* If the conjecture holds, $\mathcal S$ and $\{B:L(A\oplus B)\}$ are the entire language space.
* If it fails, both sets are $\boldsymbol\Sigma^0_3$-complete under continuous reductions. Even inside a single compact family of languages $B$ disjoint from $A$ and all belonging to $\mathcal S$, the second test is $\boldsymbol\Sigma^0_3$-complete.

In fact the compact family has a continuous parametrization $X\mapsto B_X$ by binary arrays on $\mathbb N^2$. In the second alternative,
$$
 L(A\oplus B_X)\quad\Longleftrightarrow\quad
 (\exists p)(\exists^\infty t)\ X(p,t)=1.                 \tag{1}
$$
The right side always suffices. On inputs of length $n$ the definition of $B_X$ takes $2^{O(n)}$ time with at most $h(n)$ nonadaptive bit queries to $X$. Apart from a set of at most $h(n)$ exceptions through length $n$, a polynomial-time rule reading at most one array bit per word computes $B_X$. One fixed polynomial-time labelling certifies $L(B_X)$ for every array in the sense below.

In particular the conjecture is equivalent to the fixed section $\{B:L(A\oplus B)\}$ being a countable union of closed sets. We will also give an arithmetical consequence with effective time bounds.

## 1. Labels

An embedding of $V$ into $W$ is an injection on $V$ into $W$ computable there in polynomial time with polynomial-time reverse on its image. A copy in $W$ is an embedding of $U$ into $W$. Use clocks and defaults to make all routines total. A polynomial-time labelling $r:U\to U$ is consistent with $D$ if no label is shared across the membership boundary.

**Lemma.** $L(D)$ holds exactly when some consistent labelling has no copy in $r(U\setminus D)$.

Any copy has polynomial-time decidable image by a round trip. Any polynomial-time decidable set containing a copy is p-equipollent to $U$. Indeed pad the copy inputs injectively and decodably by a polynomial forcing strict length increase by the reverse length bound. Embed back by prefixing a bit. Both images are decidable in polynomial time. In the resulting two-sided injection graph trace predecessors to the start and pair alternate edges from there. Backward steps strictly decrease length. This is the increasing-length argument of [Grochow, Theorem 4.10](https://arxiv.org/pdf/2301.07123#page=12).

Given $L(D)$ via a reduction $s$ to $H$ and a p-equipollence between $H$ and $H'$ witnessed by $g,k$, write
$$
 V=\{y:k(g(y))=y\},\qquad W=\{z:g(k(z))=z\}.
$$
These polynomial-time sets contain the respective languages and $g,k$ are reciprocal between them. If $V\setminus H$ contains a copy with image $T$, keep $g$ on $V\setminus T$ and pair $(U\setminus V)\cup T$ with $(U\setminus W)\cup g(T)$ by the preceding observation. This would give a p-isomorphism. Thus label by $0s(x)$ if $s(x)\in V$, otherwise by $1$. It is consistent. A copy among the negative labels would give one in $V\setminus H$ by restricting the inputs to a prefix cone avoiding the one possible occurrence of $1$, then removing the tag.

Conversely let $Y=r(U\setminus D)$ contain no copy. The languages with complements $00Y$ and $00Y\cup01U$ both receive $D$ by $x\mapsto00r(x)$. They agree inside $00U$, and their restrictions outside are polynomial-time decidable and contain copies. Thus they are p-equipollent. Only the second complement contains a copy, so they are not p-isomorphic. This proves the lemma.

### The upper bound

For the lemma we may insist that every label have an effectively listable finite fibre. Replace $r(x)=w$ by $0w$ for $|x|<2^{|w|}$, and by $1\,0^{|x|}1w$ otherwise. Consistency is preserved. The second format has only polynomially many possible labels through each length, since $2^{|w|}\le |x|$. In a proposed copy among the new negative labels, test the inputs $uv$ with $|v|=|u|$ for each sufficiently long $u$. By injectivity and the forward time bound only polynomially many can have the second format. A polynomial number of trials gives a first-format image. Remove its tag. Restoring the tag, applying the reverse and taking the first half recovers $u$. Prefixing the inputs to ensure sufficient length gives a copy among the original negative labels.

For each such normalized map, consistency is closed. For a fixed pair of polynomial-time routines to give a copy in the negative labels is also closed. Indeed the round trips are independent of $D$ and each output's occurrence among negative labels depends on finitely many bits of $D$. Excluding every pair and imposing consistency is a countable intersection of open sets. Taking the countable union over maps gives the claimed Borel upper bound. Joining with fixed $A$ is continuous.

## 2. A consequence of failure of the conjecture

We include the amplification needed for the diagonal argument. Under failure of the conjecture the image of every polynomial-time injection $f:U\to U$ contains a copy.

Suppose instead that one such image has no copy. Apply the normalization above to the injection to obtain another polynomial-time injection $F$ with decidable image $V$ containing no copy. Construct polynomial-time sets $M_i\subseteq 10U$ with
$$
 M_i\ \text{not embeddable in}\ 00V\cup M_j
 \qquad(i\ne j).
$$
A deterministic machine labels some time intervals by indices, leaving other times idle. Put $10x\in M_i$ if time $|x|$ has label $i$. This is testable by bounded simulation.

Process every $i\ne j$ and every pair $H,K$ of polynomially clocked routines. Open an interval labelled $i$ at transition $a$. In length-lexicographic order test every $10x$ past a fixed length cutoff making $|x|>a$ and $|10x|$ larger than the output bound of $K$ on inputs through length $a+2$. Wait through time $|x|$ before testing. The start time can be recorded with a tape advanced once per transition.

Finish the interval if $K(H(10x))\ne10x$. Otherwise the output is longer than $a+2$. If it has form $10y$, stay active through time $|y|$ and finish since that time belongs to this interval. In all other cases finish if the output is outside $00V$, a decidable test. If an interval never finished, restricting to a sufficiently long prefix cone and stripping tags would give a copy in $V$. Hence all tasks finish.

For arbitrary $D$, use languages with complements $00F(U\setminus D)\cup M_i$. They are above $D$ by $00F$ and have pairwise nonembeddable complements. They agree on $00U\cup01U$, and outside it each restriction is polynomial-time decidable and contains $11U$. They therefore give the conjecture, proving the consequence.

## 3. Windows and two kinds of marks

We now construct $A$ and $B_X$. Think of a word $x$ as a payload with one designated side depending only on its length. Only that side can be positive. All comparisons below use the length-lexicographic ordering of payloads.

Put $q(n)=\lfloor\sqrt{h(n)}\rfloor$. Take length windows $[m_s,m_{s+1})$, $s\ge0$. Let $m_0$ be the first $n\ge4$ with $q(n)\ge 2$ and $m_{s+1}$ the first $n\ge2^{m_s}$ with $q(n)\ge s+3$. They are finite and computable through any unary bound $n$ in polynomial time by capping the arithmetic. Even windows are on side $A$. Odd windows are on side $B$ and indexed in order by pairs $(p,t)$ in diagonal enumeration of $\mathbb N^2$. Lengths below $m_0$ are on side $A$ with all words negative.

Enumerate total polynomially clocked maps $r_e$, using binary descriptions with unary exponents at most $e+2$ and defaults for malformed codes. For a payload $x$ on side $A$ put $d(x)=0x$, and on side $B$ put $d(x)=1x$. Assign $x$ to cone $e$ when
$$
 x\in 1^e0\,0^{2^{(e+10)^4}}U,\qquad
 |x|\ge m_0,\qquad q(|x|)\ge e+2.
$$
These cones are disjoint and each contains a full prefix cone. Within cone $e$ compare the labels $r_e(d(x))$. A collision means equality of labels on distinct payloads there.

**Fixed side.** Initially every $A$ payload is negative. In each cone and for each $B$ window, mark positive the first $A$ payload, if any, that collides with some earlier payload in that $B$ window. This rule does not inspect $X$. If in the cone there is any collision between two $A$ payloads, take the first later endpoint of one, breaking ties by the earlier endpoint. Override its value to be the opposite of the earlier endpoint's value. There is only one override per cone. These are the final memberships in $A$.

**Variable side.** In a $B$ window for $(p,t)$, give a payload in cone $e<p$ base value zero. Give every other $B$ payload there, including the unassigned ones, base value $X(p,t)$. Now in each cone look for the first base-zero $B$ payload colliding with either

* an earlier base-zero $B$ payload, or
* an earlier $A$ payload with final value zero.

If it exists, change just that later payload to positive. The resulting values define $B_X$.

The two rules suffice even though the fixed side does not know which $B$ windows are positive. Within a window the base value is constant on the whole cone on side $B$. Thus one mark per window and cone will handle all crossings in which $A$ comes later.

### Cost and sparsity

Through length $n\ge m_0$ there are at most $q(n)-1$ windows and at most $q(n)-1$ different assigned cone indices. Counting even the overrides as extra marks gives at most $q(n)(q(n)-1)$ positive words in $A$, and at most $q(n)-1$ changes to the base values of $B_X$.

To decide a word through length $n$ it suffices to prepare the table of all payloads through that length, since all decisions affecting it involve only earlier words. Query all the $B$ windows through that length in advance. Each label computation fits $2^{O(n)}$ time uniformly since clock exponents are at most $e+2$ and the assigned length exceeds $2^{(e+10)^4}$. The table and all pair comparisons thus fit $2^{O(n)}$. Arithmetic on the cone prefixes can be capped at $n+1$. Base values alone need only a polynomial-time test with a single query at most. This proves the resource claims. The map $X\mapsto B_X$ is continuous and injective since the unassigned payload $1^{m_s}$ in each odd window reads its bit exactly. Thus its image is a compact copy of Cantor space.

## 4. Evaluating the join

We repeatedly use a gap test for negative labels. Suppose there are arbitrarily late windows $[a,b)$ such that all negative labels are either of length at most $a+C$, or of length at least $b-C$, or from an exceptional set of polynomial growth through each length. Here $C$ and the polynomial are fixed across windows. A proposed copy would send $2^{2a}$ inputs of length $2a$ to words of length polynomial in $a$, hence below $b-C$ for large $a$. At most $2^{a+C+1}$ short words and polynomially many exceptions cannot accommodate these distinct outputs.

For $A$ use individual tagged labels on the $A$ windows and one constant label elsewhere. This works by the gaps on the $B$ windows. For $B_X$ use the opposite convention independently of $X$. This proves both side assertions.

Suppose row $p$ of $X$ has infinitely many ones. Label $A\oplus B_X$ by a constant negative label off the designated inputs $d(x)$. At such inputs use individual tagged labels retaining $x$, with the following change on $B$ payloads in the finitely many cones $e<p$. Label these by $e$ and the unary length $|x|$, except for the single possible changed payload per cone which gets its own label and can be hardwired. Use disjoint formats. This is consistent because base values are constant within a length and cone. The changed labelling contributes only polynomially many labels through each length. In the windows for $(p,t)$ with $X(p,t)=1$, all other $B$ payloads are positive. This gives the required gaps in the negative labels and proves the forward construction in (1).

Now suppose every row has finitely many ones, and the conjecture fails. Consider any $r_e$ consistent for the join. In its cone there are no collisions within side $A$ by the override rule. Nor could the variable side have made any change there. A change would give opposite memberships to the two colliding payloads because the earlier endpoint is negative. Thus base-zero $B$ payloads have distinct labels and none can collide with an earlier $A$ payload of either sign.

Could such a $B$ payload collide with a later $A$ payload? The entire portion of that $B$ window in the cone has base zero. The first $A$ payload making such a crossing from the window was marked positive. There are no overrides in this cone and all those $B$ payloads remain negative. This again contradicts consistency.

Only the finitely many rows $p\le e$ can supply a base-one window in this cone. Each gives only finitely many such windows. The only possible positive $A$ payloads in the cone are crossings from these windows, and there are finitely many as well. Thus on all sufficiently long payloads in the cone the designated inputs are negative and their labels pairwise distinct. Restricting to a full prefix cone, $x\mapsto r_e(d(ux))$ for its fixed prefix $u$ is a total polynomial-time injection into the negative labels. Section 2 supplies a copy there. This excludes every witness to $L(A\oplus B_X)$ and proves (1).

## 5. Completeness and an effective version

The row test in (1) is $\boldsymbol\Sigma^0_3$-complete. Indeed write an arbitrary such subset of Cantor space as $\bigcup_p\bigcap_j O_{pj}$ with the $O_{pj}$ open. Enumerate basic cylinders of each open set, allowing empty entries and repetitions. At stage $t$ count how many consecutive requirements starting with $j=0$, up to $t$ requirements, are certified by membership in one of the first $t$ cylinders for each. Put a one on row $p$ when the count strictly increases. Each bit depends on finitely many input bits. The count is unbounded exactly for a successful row. This proves completeness. The row test is not a countable union of closed sets, since fixing all rows but the first to zero leaves the set of sequences with infinitely many ones. That set is comeagre and contains no open set, so every closed subset is nowhere dense.

For the effective version let $E$ be any arithmetical $\Sigma^0_3$ subset of the natural numbers. Write $i\in E$ as $\exists p\,\forall j\,\exists s\,R(i,p,j,s)$ with computable $R$. On row $p$ at stage $t$ record an increase of the corresponding consecutive count, testing $j,s\le t$ with at most $t$ simulation steps per test. Unboundedness has the same meaning. For each fixed $i$ the resulting array $X_i$ is computable in polynomial time in $p+t+1$. The pair coordinates queried at length $n$ are bounded by $n$ by the diagonal ordering. Hence the $B_{X_i}$ are uniformly decidable, individually in time $2^{O(n)}$, and when the conjecture fails they satisfy
$$
 i\in E\iff L(A\oplus B_{X_i}).
$$
The same fixed sparse side and the same labellings of the individual sides work throughout.
