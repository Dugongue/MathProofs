# Three successive extensions by complete invariants

[Fortnow and Grochow, Question 5.11](https://arxiv.org/pdf/0907.4775#page=16) asks for an oracle with $\mathrm{CF}\ne\mathrm{Ker}=\mathrm{PEq}$. We extend the [two-round construction](../FurtherGrochowProblems/OracleExtensions.md) by a further unrestricted round. This requires preserving labels under simultaneous changes of many oracle bits. We show how to do this for the first table and how to protect the answers at the endpoints of a walk for the second.

**Theorem.** There exist bit oracles $A,B,C,D$ such that for $U=(A,B,C,D)$,

$$
\begin{aligned}
\mathrm{PEq}(A)&\subseteq\mathrm{Ker}(A,B),\\
\mathrm{PEq}(A,B)&\subseteq\mathrm{Ker}(A,B,C),\\
\mathrm{PEq}(A,B,C)&\subseteq\mathrm{Ker}(U),\\
\mathrm{Ker}(A)&\not\subseteq\mathrm{CF}(U).
\end{aligned}
$$

There is a unary language in $\mathrm{NP}^A\setminus\mathrm P^U$. No length balance is assumed. Here $\mathrm{PEq}$ means polynomial-time decidable equivalence relations, $\mathrm{Ker}$ means kernels of polynomial-time functions, and $\mathrm{CF}$ additionally requires the function value to belong to the input class. The unrestricted equality at $U$ in Question 5.11 remains open in this argument.

## 1. A stability lemma with marked coordinates

Let $I$ be a finite set of switches. For every $Z\subseteq I$ there is an equivalence relation $E_Z$ on a finite set $V$, each pair test given by a decision tree of depth at most $q\ge1$ on the indicator bits of $Z$. A state $s$ specifies a vertex $v_s$ and a required set $P_s\subseteq I$ of at most one element. Use any finite list of states.

There are sets $F_s\subseteq I\setminus P_s$ of size polynomial in $q$ with the following property. A state is present when $P_s\subseteq Z$ and $F_s\cap Z=\varnothing$. For any two present states,

$$
E_Z(v_s,v_t)=E_{P_s\cup P_t}(v_s,v_t).
\tag{1}
$$

To prove this put a constraint between $s,t$ for each witness $W$ disjoint from $P_s\cup P_t$ of size at most $q$ such that adjoining $W$ changes the answer from its value at $P_s\cup P_t$. Any change has such a witness, by retaining just the extra positive answers on the changed test's query record. Write $H=P_s\cup P_t\cup W$. Require

$$
\sum_{i\in H\setminus P_s}p_{s,i}
+\sum_{i\in H\setminus P_t}p_{t,i}\ge1,\qquad
p_{s,i}\ge0,\qquad \sum_i p_{s,i}\le K.
$$

Here $\ell=q+1$ and $K=100\ell^2(q+2)$. If feasible take $F_s$ to contain the eligible coordinates with $p_{s,i}\ge1/(2q+4)$. Otherwise linear programming duality gives nonnegative vertex weights $w_s$ and constraint weights $a_e$ with

$$
\sum_{e\ni s,\ i\in H_e\setminus P_s}a_e\le w_s,\qquad
\sum_e a_e>K\sum_s w_s.
$$

Prune vertices of weighted degree at most $K w_s$, preserving strict excess. In the remainder take a stationary walk of length $\ell$ with transition probabilities proportional to edge weight. It is reversible. Conditional on a current vertex $s$, any specified coordinate outside $P_s$ appears on the next edge with probability at most $1/K$.

For each edge record $H_e$ and all queries on both test transcripts, using a fixed orientation of the comparison. The record has size at most $3q+2$. With positive probability, for every pair of steps $a<b$, no coordinate of the record at $a$ appears in $H_b$ outside the required set of the vertex just before step $b$. This holds also in reverse, simultaneously. Indeed use the conditional bound and sum over ordered pairs, with total failure probability at most $\ell(\ell-1)(3q+2)/K$.

In such a walk each witness $W$ is disjoint from every other edge's $H$. For instance its coordinates are absent at the exiting vertex, and their first later appearance would violate the record condition. The reverse argument handles earlier steps. Further, a queried coordinate absent from the current $H$ cannot be introduced by another edge, by the same first-appearance argument. Turn on all required sets and choose separately for each edge whether to include its witness so as to make the test true. All these transcripts persist. Switching the choice for any one edge makes just that comparison false. By transitivity the endpoint answer changes, so its test must read at least one bit from each of $\ell$ disjoint witnesses on the all-true setting. This contradicts the depth bound and proves (1).

## 2. Giving names to the states

Use one state for each class of $E_\varnothing$ and one for each class of each $E_{\{i\}}$, taking a representative as its vertex and the corresponding setting as its required set. Call these base and marked states respectively. Two states are compatible if they can be present together. On compatible pairs call the value in (1) the comparison. Any pairwise compatible collection can be present together, by taking the union of its required sets. Thus comparisons are transitive on each such collection.

We can enlarge each forbidden set by polynomially many coordinates, without forbidding its own required set, and give the states names so that on all remaining compatible pairs equality of names agrees with the comparison. In particular all states in any one setting of size at most one have different names.

Give distinct names to base states. A marked state compatible and equivalent to a base state inherits that name and adds the base state's forbidden set to its own. Such a base state is unique by transitivity. On every still compatible pair involving an inheriting state the rule now works, since its base state can join the pair. In particular a compatible equivalent marked partner must have inherited the same name. The other marked states will receive new names.

For these remaining states let $d\ge1$ bound the forbidden set sizes so far. Call the single required coordinate the color. For each state $s$ consider its compatible equivalent neighbors of different colors. If fewer than $M=1000(d+1)$ colors occur, forbid all these colors at $s$ and give it its own name. Otherwise fix a list $L_s$ of $M$ such neighbors of distinct colors, using the graph **before** these last changes. Add to $F_s$ each color forbidden by at least $M/20$ members of $L_s$, using the old forbidden sets. This adds at most $20d$ colors and cannot add its own.

For two states with lists, draw one member uniformly from each list independently. Say the lists agree if the probability of an originally compatible equivalent pair exceeds $1/2$. Here original refers to the graph used to choose the lists. Any two draws are incompatible with probability at most $2d/M$, including draws from the same list. Within a list all compatible members are equivalent since they can join the center state.

In fact agreement implies probability at least $1-42d/M$. Call a draw good if at most one tenth of each of the two lists is incompatible with it. By Markov's inequality the chance that either draw is bad is at most $40d/M$. Two compatible good draws can be joined to an agreeing pair since at most $4/10$ of the product is excluded. Transitivity within each list and across the chosen pair then gives their equivalence. Subtract the additional $2d/M$ for incompatible draws to obtain the bound.

Agreement is an equivalence relation. Reflexivity and symmetry follow directly. For transitivity draw independently from three lists. If consecutive lists agree, both consecutive pairs are equivalent and all three compatible with probability at least $1-86d/M>1/2$, proving agreement of the outer lists.

Finally if two center states are still compatible, the two draws and the two centers are originally pairwise compatible with probability at least $1-2/20-4d/M$. Indeed either center's color is forbidden by less than a twentieth of the opposite list, and its own original forbidden set eliminates at most $d$ members there. On this event the comparison of the draws is exactly the comparison of the centers. Thus giving the centers names by agreement of their lists has the required property.

Use the name of the representative for every word at its base or singleton setting. Give that word its own copy of the representative's forbidden set. Enlarge just this copy by the negative queries made in comparing the word with its representative at that setting. Each word now has a name and a forbidden set for each of these settings. Whenever the required bits are on and the forbidden bits off, it must receive this name. These requirements agree exactly with the partition on all simultaneously present words by (1). At the empty setting and each singleton setting the requirements associated with that setting apply to every word, and every class has a distinct name within that setting. The number of forbidden bits per requirement is bounded by a fixed polynomial in $q$.

## 3. Installation and switch settings

Use one tape per oracle. At successive stages freeze longer finite prefixes by query length on all tapes. Enumerate all polynomially clocked pair tests using $A$, using $A,B$, or using $A,B,C$. Each has a task installing an invariant table on the next tape if its test is an equivalence in every completion of the current prefix respecting earlier tables. Otherwise extend the prefix to record a finite violation of reflexivity, symmetry or transitivity in such a completion. This case distinction need not be effective.

For a word of length $m$ in a table, encode its label by bit addresses of length $r(m)=(m+c)^a$, with label capacity $b(m)=\sqrt{r(m)}$. Choose an even $a\ge40$ and $c$ large enough for a prefix code for this table longer than the frozen length, a self-delimited word, a bit position and padding. Include a length field in the row in addition to the $b(m)$ data bits. Choose them also so that $b(m)\ge 8(m+3)$ and comparisons of two words take time strictly less than the tenth root of the larger row length. Each installed table is readable in polynomial time for its fixed test. Non-table addresses are free.

A prefix is consistent when labels agree exactly with equivalence on the rows it contains in each installed table, using the now determined comparison values. Every consistent extension of the current prefix extends further to full tables. Indeed fill tapes in order, using any prescribed free bits. On each tape preserve the initial labels and extend by increasing minimum class length, reusing labels on classes already named and choosing unused ones otherwise. The number of words of length at most $m$ is less than $2^{m+1}$. The tests see only earlier tapes, whose unrestricted completions respecting their own constraints already guarantee equivalence. More explicitly, when a table was installed, any choice of its earlier tapes extending their then frozen prefixes and respecting their installed constraints could be completed to the later tapes by this same argument inductively. Later installations and freezing only narrow those choices. Comparisons inside any given prefix use strictly shorter queries, so the same procedure applies up to a finite cutoff.

Interleave diagonal tasks for all deterministic polynomially clocked oracle machines $M$ against the language

$$
L_A=\{0^n\mid\text{some string of length }n\text{ lies in }A\}.
$$

At one task choose $n$ sufficiently large beyond the frozen prefix. Fix $T=n^k$, with $k$ constant at this task, exceeding $n^4$ and the clock on $0^n$. All newly available free bits through $T$ are zero except for $2^n$ switches on $A$ at length $n$. Call rows of length at most $n^4$ short. Their comparisons only use lengths below $n$. Fill them identically across the settings in tape order. There are $2^{o(n)}$ such rows since the number of installed tables is fixed and $a\ge40$. Long rows have capacity greater than $n^2$.

## 4. Capacity even under simultaneous activations

In each $B$ table take all words through cutoff $T$ and apply Sections 1–2 with $q=T$. Remove from consideration all switches forbidden by base requirements for short words. This costs $2^{o(n)}$ switches. All short words are now always present at base, so their names can be encoded by their already fixed distinct class labels within each table. A name is *forced* at a word $x$ in setting $Z$ if some present word with that name is equivalent to $x$. At most one name can be forced there. For every forcing event there is a certificate of width $w=\operatorname{poly}(T)$ consisting of the required and forbidden bits of the present word and the query record of the comparison with $x$. Every extension of the certificate forces the same name. Use one common upper bound $w\ge T$.

We thin the switch set further while retaining exponentially many switches. For each $x$ the partial function sending a setting to its forced name, when defined, has a decision tree of depth polynomial in $T$ agreeing with it on its domain. Encode all names of a table by $O(T+n)$ bits, since they come from at most $(2^n+1)2^{T+1}$ states. For one bit, repeatedly take a still possible certificate for output zero and query all its positions, returning zero on a match. If no zero certificate is possible return one. After $w$ unsuccessful rounds, every surviving certificate for one has been fully read. Indeed each round reads a fresh place of disagreement with each such certificate, by incompatibility of opposite certificates. Return one if such a certificate survives and zero otherwise. This proves the depth bound bit by bit, without making any assertion about forced values off the domain.

Retain each remaining switch independently with probability $2^{-n/2}$, fixing the rest to zero. With positive probability at least $2^{n/3}$ survive and every word of length $m$ has fewer than

$$
h_m=\lceil 12(1+m/n)\rceil
$$

positive answers along every reachable path of its name tree. Indeed avoid repeated queries on a path. If the common depth bound is $D=\operatorname{poly}(T)$, the positions of the first $h_m$ positive answers determine the query record up to that point. Thus the failure probability per word is at most $(D2^{-n/2})^{h_m}$. Summing over at most $2^m$ words per length and the fixed tables gives $o(1)$. The size assertion follows from the mean and variance of the retained count.

Hence each word has at most $(D+1)^{h_m}$ possible forced names, by counting transcripts. For large $n$ this is at most $2^{m+n}$ uniformly in $m$. For each name ever forced but not already coded on short words use the smallest length $m$ at which it can be forced. At most $2^{2m+n}$ names have this minimum in a table. Assign distinct binary labels of length $2m+n+4$ avoiding short labels. These fit since the corresponding rows are long and $b(m)\ge 8(m+3)$. Names never forced may be ignored.

In every setting on the retained switches we can now respect all forced labels and fill the remaining classes. Reserve all codes of names across all settings. At length $b(m)$ only a small fraction of the $2^{b(m)}$ strings are reserved, by the count at the single possible minimum giving this length and the $2^{o(n)}$ short labels. Assign unused labels by increasing minimum word length. We can also reserve $2^{o(n)}$ additional labels of length $n^2$ avoiding all codes, for later use. At the empty and one-switch settings every word has a required name, so the $B$ tapes through $T$ are fixed there. In particular their labels are precisely the base and marked labels in Section 2.

## 5. Protecting a test across neighboring settings

Fix a set $Z$ of retained switches and consider the center $Z$ and all deletions $Z\setminus\{i\}$ for $i\in Z$. We claim that for any one deterministic test of at most $T$ probes to $A,B$, we can complete the tables at the center and at all but $\operatorname{poly}(T)$ deletions so that the test gives the same answer. The bound is independent of $|Z|$. All forced labels must be respected.

Work first at the center in one $B$ table, choosing a representative $x$ of every center class. Consider the names forced at this fixed word in the deletion settings. Witnesses to two different names at different deletions must conflict. In particular one of the two certificates must query the other's deleted coordinate. Further, if $x,y$ represent distinct classes and the **same** name is forced at $x$ and $y$ at deletions $i,j$ respectively, then either $i$ or $j$ is read in the center comparison of $x,y$, or one certificate reads the other's deleted coordinate. Otherwise at the joint deletion both certificates hold and the center inequivalence persists, a contradiction. This reasoning also excludes the same deletion for both words when it avoids the center comparison.

Call a name frequent at $x$ if forced at more than $10w$ deletions. If forced at the center, its certificate preserves it at all but $w$ deletions, ruling out any other frequent name. If no name is frequent, at most $12w+1$ deletions force anything there. Indeed among $r$ forcing deletions, at least $r(r-10w)/2$ pairs have different names and at most $rw$ pairs can have the required cross-query. With a frequent name there are at most $2w$ deletions forcing a different name, by applying the same cross-query count between the two sets. In particular a frequent name is unique.

No two distinct representatives can have the same frequent name. Remove deletions queried by their center comparison, leaving more than $9w$ each, and apply the joint-deletion observation. The two sets must be disjoint and their product cannot be bounded by $w$ times the sum of their sizes. Nor can a frequent name at one representative be forced at a different representative at the center, by avoiding the latter certificate and the comparison. Consequently use the forced center names first, assign the frequent names to still unnamed representatives and leave other classes for assignment on demand. Choose representatives of minimum length. A frequent code fits by Section 4, and every class containing a short word already has a forced name.

Run the test, giving each newly probed unnamed class a distinct reserved fresh label of length $n^2$. The center assignment can be completed as in Section 4. For every probed row keep its label and record its comparison at the center with the chosen representative. Record also all pair comparisons among the probed representatives in each table. Exclude deletions read in these comparisons or directly by the test on $A$. For each probed representative exclude the $O(w)$ deletions forcing a name inconsistent with the assigned label, using the center certificate if the name was forced at the center. This costs only $\operatorname{poly}(T)$ deletions.

One final issue is that a probed label might be forced **elsewhere** at a deletion or might no longer fit a class gaining a shorter word. To eliminate both possibilities we use joint deletions once more.

For a probed representative $x$ given a frequent name $\alpha$ without a center requirement, keep one forcing certificate for each deletion in its frequency set $J$. Drop also those indices $i$ read by at least half of these certificates, at most $2w$ indices. At every remaining deletion $i$ we can consistently prescribe $\alpha$ at $x$.

Indeed suppose $\alpha$ is forced at another word $y$ at this deletion and $y$ is inequivalent to $x$ there. Choose $j\in J$ whose certificate avoids $i$, with $j\ne i$ and avoiding both the certificate at $y$ and the comparison at deletion $i$. This is possible since $|J|/2>5w$. At the joint deletion both words are forced to have name $\alpha$ but remain inequivalent, impossible. If instead $y$ is any word equivalent to $x$ at deletion $i$, choose $j$ in the same way avoiding its comparison. At the joint deletion the name is forced at $y$, so the code fits its capacity. For a name forced at the center these properties follow immediately from persistence of its certificate. A fresh label always fits, since no class containing a short word can lack a forced name.

Thus all probed labels can be kept simultaneously at every remaining deletion, since the pair comparisons were preserved. Fill unassigned classes as in Section 4, avoiding the reserved fresh labels. This proves the claim. For definiteness $H=1000(T+1)^3(w+1)$ bounds the number of exceptional deletions by the preceding counts.

## 6. The second layer

Consider any $C$ table through the cutoff and take one representative of each base class. On these representatives put an edge of color $i$ between two different vertices whenever they are equivalent in the one-switch setting $\{i\}$. The $B$ tables are fixed at these settings. Give each edge the record of its color, all direct switch queries of its test at the base and its one-switch setting, and all forbidden coordinates for the probed $B$ words in the corresponding settings from Section 2. Each record has size bounded by $R=\operatorname{poly}(T)$.

Each representative can be assigned polynomially many exceptional colors so that each edge has its color exceptional at an endpoint. Indeed apply the duality and pruning argument of Section 1 with an edge constraint $p_{s,i}+p_{t,i}\ge1$, walk length $\ell=H+1$ and $K=10\ell^2(R+1)$. If infeasible, reversibility and the same union bound give a walk with no step color in another step's record. The colors are distinct. Activate the set $Z$ of these colors. Every comparison on the walk is true in **every** permitted $B$ completion, by the one-switch records. At a deletion just the corresponding edge is false by its base record, while all others remain true. Thus the endpoints must be equivalent at the center and inequivalent at every deletion. Section 5 applied to the endpoint test contradicts this. Thresholding feasible weights at one half proves the assertion.

For each word add to its own copy of the representative's exceptional colors all direct switch queries and all forbidden coordinates for $B$ rows on the base comparison with its representative. Outside these polynomially many exceptions it remains with that representative. Therefore for each color, the base partition agrees with the one-switch partition on the words not exceptional for it. This argument only guarantees stability at single switches for $C$. It uses the simultaneous activation result one layer below.

Remove colors exceptional for short $C$ words, leaving exponentially many. Assign labels on $C$ for the base and these single switches. Each base class gives its label to the class of its nonexceptional members in each one-switch setting when there are any. This is consistent by the partition agreement. Classes meeting short words already have their common fixed labels. For each other base class take the smallest length $m$ among all members of all classes receiving that label, including at the base. There are at most $(2^n+1)2^{m+1}$ labels with that minimum. Give them different codes of length $n+m+5$ avoiding short labels. Assign any remaining classes independently by increasing minimum length avoiding all codes, as in Section 4. The result is a full $C$ choice at the base and each remaining one-switch setting with only polynomially many changes per row. This property also holds for $B$ by the base requirements.

## 7. The last table and the diagonalization

Run $M$ at the base. On the first probe to each long $D$ row, compare its word with all short and previously probed words in that table, keeping the transcripts. Supply the common existing label if the class is known, and otherwise a fresh label of length $n^2$ avoiding short labels. All comparisons use only $A,B,C$, and the test is guaranteed to give an equivalence. The choices extend to the whole table since every unpinned class meeting a pin has room for that label unless it contains a short word, in which case the comparison has already supplied its prescribed label. Other classes are filled in increasing minimum length, avoiding earlier labels.

The run and all comparisons use $2^{o(n)}$ probes in total. Discard every directly queried switch and the polynomially many exceptional switches for each $B,C$ row read. Some switch remains. If $M$ accepts use the base. If it rejects turn on that switch. In both cases all transcripts are preserved, so the same $D$ labels can be kept and extended. Freeze through $T$. The machine errs on $0^n$. The union through all tasks gives the three inclusions, and guessing and testing a witness gives $L_A\in\mathrm{NP}^A$.

Finally use the padding argument of [Invariants versus Canonical Forms, §3](https://hexagonmath.org/pdf/2612.00981v2#page=9). For each positive $n,d$ use a self-delimiting unary header for the pair. Group one tagged anchor with this header and $(n+2)^d$ padding bits together with all differently tagged records of that header containing an $n$-bit witness in $A$. All other strings are singletons. The common header with a class tag is a complete invariant on valid anchors and records, using the original word with a different tag otherwise. The padding length check uses arithmetic capped just above the input length. This gives a kernel with $A$.

For a putative canonizer with $U$, fix $d$ above its polynomial clock exponent. On a witness record of length $O(n+d)$ it cannot output the anchor for large $n$. Thus the anchor canonizes to a witness record exactly when one exists, for sufficiently large $n$. Running the canonizer on that anchor decides $L_A$ in polynomial time, incorporating finitely many small answers as constants. This contradiction completes the separation.
