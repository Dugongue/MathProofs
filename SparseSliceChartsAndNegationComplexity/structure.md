# Saving one NOT gate, inductive separators and P versus NP

In a Boolean circuit over AND, OR, NOT and constants count each NOT gate once, regardless of fan-out. Inputs are positive variables. We study a **single output**. Write
$$
 F(n)=\lceil\log_2(n+1)\rceil,\qquad r=F(n)-1,\qquad M=2^r.
$$
Assume $n\ge2$. The general bound of Fischer uses $F(n)$ negations. We ask for a circuit with at most $r$, when such a circuit exists at all.

Our starting point is [Kardeş, *Nearly Optimal Negation Bounds for Monotone Boolean Functions*, Lemma 5.1 and Theorem 6.3](https://arxiv.org/pdf/2612.00464#page=10). That paper proves a polynomial-size consequence at this budget under $\mathsf{NP}\subseteq\mathsf{P/poly}$. We give an exact separator criterion, a reverse reduction for succinct directed graphs and a synthesis problem. In the synthesis problem the target can have a depth-three unbounded-fan-in formula and the input may include two polynomial-size candidates, at least one promised correct. Predicting just the value of the **first NOT gate on one fixed input** of some correct implementation is equivalent, for polynomial-time solvability, to P versus NP.

The synthesis equivalence is about one algorithm acting on descriptions. It does not say that some fixed easy function unconditionally requires large circuits.

## 1. The exact cut criterion

For $n=2M-1$, call a word $x$ active if $f(x)=[\,|x|\text{ is even}\,]$. Form the graph of active words, with an edge from $x$ to $y$ if $y$ changes exactly one zero of $x$ to one. A cut is a Boolean function $H$ on the cube satisfying three conditions.

1. The bottom word, if active, has value one.
2. The top word, if active, has value zero.
3. On every active edge $x\to y$ one has $H(x)\le H(y)$.

Thus the one side is closed under successors, a condition sometimes called an inductive invariant. No constraint is imposed at inactive words. A cut exists exactly when there is no active path from bottom to top. For sufficiency use the set reachable from an active bottom, taking the empty set if the bottom is inactive.

**Theorem 1.** At $n=2M-1$ the following transformations are deterministic and take polynomial time in their explicit input lengths, charging the $n$ input positions.

* Any circuit for $f$ with at most $r$ NOT gates yields an ordinary cut circuit of size $O(s+\operatorname{poly}(n))$, where $s$ is the given size.
* Any ordinary circuit for $f$ together with an ordinary cut circuit yields an equivalent circuit with at most $r$ NOT gates of size at most $\operatorname{poly}(n)(1+s_f+s_H)$.

For $n<2M-1$ the second transformation needs no cut and works for every $f$. Thus the exceptional lengths are exactly where a cut can be needed. Feasibility there is equivalent to the absence of a fully alternating maximal chain. This qualitative criterion also follows from Markov's inversion theorem. The transformations account for circuit size.

**Extracting the cut.** List the negation outputs in topological order, padding at the end with constant bits if necessary. Read them as an unsigned integer $Z(x)$, first bit most significant. For $x\le y$ this integer cannot increase. At the first differing NOT output all earlier ones agree, so the input of that NOT is a monotone function of the original inputs with those earlier values fixed. If $f$ decreases then some NOT output must differ by the same reasoning at the output. Thus $R'(x)=M-1-Z(x)$ is nondecreasing and increases strictly on each decrease of $f$. Put
$$
 j(x)=\left\lfloor (|x|+1-f(x))/2\right\rfloor .
$$
On an active edge $j$ increases by one on a decrease of $f$ and by zero otherwise. Therefore $H=[R'\ge j]$ is successor closed on the active graph. At active bottom and top the respective $j$ values are $0$ and $M$, giving both endpoint conditions.

**Building the rank from the cut.** At the exceptional length use
$$
 R(x)=j(x)-[\,x\text{ active and }H(x)=0\,].
$$
Else use $R=j$. This replaces a search for the maximum number of previous decreases. The values lie in $[0,M-1]$ by the endpoint conditions. In particular $j=0$ at an active word only at the bottom. At lengths $n\le2M-2$ one always has $j\le M-1$.

For any cube edge the increment of $j$ is at least $[f(x)>f(y)]$. The subtraction can violate this only on entry to a subtracted vertex. If both endpoints are active, closure makes the predecessor subtracted as well. If the predecessor is inactive and the successor active, the two function values agree and $j$ increases by one, leaving enough slack. This proves monotonicity of $R$ and strict increase on all decreases, also on longer comparable pairs by following a chain.

**Compiling the rank.** We recall the thin-layer argument of Kardeş, including the size issue. Put
$$
 T_i=[R\ge i],\qquad G_i=T_{i+1}\vee(T_i\wedge f)
 \quad(0\le i<M),\qquad T_M=0.
$$
Both $T_i,G_i$ are monotone, because $f$ is monotone on each rank level. They have ordinary circuits of size $O(s_f+s_H+\operatorname{poly}(n))$. Since $j-1\le R\le j$, $R=i$ implies $2i-1\le |x|\le 2i+3$. Both predicates are zero below this interval and one above it, with the constant thresholds handled separately.

A monotone predicate with an ordinary size-$s$ circuit, zero below weight $a$ and one above weight $b$, has a monotone circuit of size $n^{O(b-a+1)}(s+1)$, constructible by that much work for bounded width. Push negations to the inputs by keeping both polarities of gates. Replace each negative literal $\neg x_\ell$ by
$$
 h_\ell(y)=f_0(y)\vee[|y|\ge b],
$$
where here $f_0,f_1$ are the restrictions of the predicate to $x_\ell=0,1$, and $y$ omits that bit. We have $f_0\le h_\ell\le f_1$. On positive inputs the replacement retains every one at a negative literal, and on negative inputs introduces no new one at a previously zero literal. The new predicate $h_\ell$ has interval $[a,b-1]$, using a threshold alone at width one. Restrict the original ordinary circuit at each step and share each substitution. Thresholds have polynomial-size monotone circuits by the usual counting recursion. This proves the bound and applies at width at most five here.

Finally compute the binary digits of $M-1-R$ using one negation per digit, in decreasing significance. To compute a digit of $R$ from thresholds and already known complemented digits of $R$, OR over all possible more significant prefixes $p$. For each such $p$ require the complemented bits at every zero position of $p$ and the threshold with binary expansion $p1$ followed by zeros to length $r$. A larger prefix than the true one fails the threshold. A smaller prefix fails the complemented-bit test at the first difference. Negate the resulting digit. Each $[R<i]$ is now a monotone comparison of this complemented representation with the constant $M-i$. Output
$$
 \bigvee_{i=0}^{M-1}(G_i\wedge [R<i+1]).
$$
Only the term for the actual rank can contribute. There are $O(n)$ levels, so the total size is as stated. All steps are explicit. $\square$

## 2. Predicting one gate on one input

A circuit is supplied with an explicit topological order. Fix $n=2M-1$ with $M$ a power of two at least eight. Use the designated input
$$
 p_n=1^M0^{M-1}.
$$
The following promise problem takes an ordinary circuit $D$ on $n$ bits, together with two candidates $C_0,C_1$ using at most $r$ negations each. At least one candidate computes $D$. The inversion complexity of $D$ is promised to equal $r$, so no correct implementation within budget can omit all negations. The required output is any bit occurring at $p_n$ as the first NOT output of **some** correct circuit with at most $r$ negations. The circuit witnessing validity need not be one of the supplied candidates or satisfy a size bound.

**Theorem 2.** The following are equivalent.

1. $\mathsf P=\mathsf{NP}$.
2. A polynomial-time algorithm solves this one-bit problem, even restricted to the depth-three target formulas constructed below.
3. Given any ordinary single-output circuit for which the $F(n)-1$ budget is feasible, a polynomial-time algorithm produces an equivalent circuit meeting the budget.

The corresponding equivalence holds between $\mathsf{NP}\subseteq\mathsf{P/poly}$ and polynomial-size nonuniform procedures on descriptions in 2 and 3. In the search version the output encoding is padded to a polynomial bound. The algorithms or circuits need only be correct on promised inputs. The polynomial clocks apply on all inputs, or are imposed by truncation.

**The two checkpoints.** Let $A,B$ be two width-three CNFs. Pad their assignment lengths to an equal even $b\ge2$ by ignoring unused bits. Choose the least power of two $M\ge 2b+4$. The first $M$ coordinates are the left block and the final $M-1$ the right. Each block begins with $b$ pairs. A valid schedule fills the left block and then the right. Within each block first fill one position of each pair, in pair order, with either choice encoding an assignment bit. Then fill the remaining positions in pair order and finally all the spare positions in order.

Give the target $f$ value one at exactly the valid even-weight stages of the schedule, with the following two tests imposed **only at the indicated stages**.

* At weight $b$ the left word must satisfy $A$.
* At weight $M+b$ the right word must satisfy $B$.

At odd weights the function is zero. At each even stage validity is a conjunction of fixed literals and exactly-one constraints on pairs, and the extra test uses the indicated pair coordinates as Boolean literals. Thus $f$ is an OR of conjunctions of clauses of width at most three. The formula has polynomial size and depth at most three over literals with unbounded fan-in. An odd state of the cube is always active, even when it does not follow the schedule.

There is an active bottom-to-top path exactly when both formulas are satisfiable. Necessity follows from the two even checkpoints and sufficiency by a valid schedule. If $A$ is satisfiable there is an active path from the bottom to $p_n$, and if $B$ is satisfiable there is one from $p_n$ to the top. In any budget-respecting circuit, a bottom path forces $Z(p_n)\le M/2-1$ by its $M/2$ decreases. A top path forces $Z(p_n)\ge M/2$ by its $M/2$ decreases. Hence a satisfiable left side forces first NOT output zero, and a satisfiable right side forces one.

On every ordinary schedule at most two of the $M$ even-to-odd decreases are lost. Since $M-2>M/2-1$, fewer than $r$ NOT gates cannot suffice. Whenever at least one formula is unsatisfiable the budget is feasible. The candidates are explicit. Delete the left checkpoint's entire accepting term in the first formula variant, or delete the right term in the second. Each variant has a whole inactive layer at its deleted checkpoint $t$. The cut $H=[|x|<t]$ works, so Theorem 1 compiles both in polynomial time. The variant for an unsatisfiable side equals the original target. This construction requires no satisfiability decision.

**From the bit to SAT.** Given a width-three CNF, restrict its next variable to zero or to one, making the left and right formulas respectively. Use the proposed bit procedure and follow its chosen branch. If exactly one branch is satisfiable, the instance is promised and the forced bit is correct. If both are satisfiable, **either answer works**, even though the negation budget is infeasible. If neither is satisfiable, no continuation can pass the final check. Repeat until all variables are fixed and verify the assignment. This decides SAT and finds a witness on positive instances in polynomial time, with no unique-solution assumption. Empty clauses can be represented by contradictory units. The selection argument is the familiar self-reduction for SAT. The new point here is how the first negation supplies the selection on exactly the required inputs.

**From SAT to synthesis.** Given $D$ and a vertex, reachability by an active path from the bottom is in NP. Guess the order of the at most $n$ added coordinates and check each stage. Under $\mathsf P=\mathsf{NP}$ this predicate has an explicit uniform polynomial-time decision procedure. Hardwire $D$ into its standard polynomial-size circuit to get a cut when the target is feasible. Theorem 1 compiles it. Synthesis implies the one-bit result by evaluation.

For nonuniform procedures the same search reduction can be unrolled. Polynomially many possible description lengths up to a polynomial bound need only polynomial total advice. Conversely hardwire circuits for the NP reachability predicate with the description fields left as formal inputs, then specialize those fields to the target description in the synthesis procedure. Theorem 1 is an explicit polynomial-time transformation on circuit strings, so this also yields polynomial-size synthesis circuits. This proves Theorem 2. $\square$

Two useful refinements follow.

* Deciding feasibility at these lengths is coNP-complete even on the displayed depth-three formulas. A complete active chain witnesses infeasibility, and the construction with one tautological side reduces unsatisfiability to feasibility.
* Replacing deterministic polynomial time in the bit problem by bounded-error randomized polynomial time gives equivalence to $\mathsf{NP}=\mathsf{RP}$. Amplify the bit algorithm to inverse-polynomial error at each promised call. The search makes polynomially many adaptive calls with fresh randomness, and the final verification gives one-sided error. Conversely under this collapse test by an RP procedure whether the first candidate disagrees somewhere with the target, an NP question. On finding disagreement take the second candidate and otherwise take the first. Amplification gives the desired success probability. The same disagreement argument works for deterministic selection under $\mathsf P=\mathsf{NP}$.

## 3. A reverse reduction for succinct layered graphs

Let a graph have layers $0,\ldots,\ell$, $\ell\ge1$, with edges only to the next layer, labels of $b$ bits per vertex, a distinguished source in the first and sink in the last, and polynomial-size adjacency circuits. Charge $\ell$ in unary. Irrelevant first and last layer vertices can be discarded for reachability. A separator is a circuit on the layer and vertex label that accepts the source, rejects the sink and is closed under all edges. When we discard other first and last layer vertices, the cut extends by assigning the discarded initial vertices zero and the discarded final vertices one.

**Theorem 3.** There is a polynomial-time construction of a depth-three unbounded-fan-in formula of the type in Section 2 at a length $2M-1$ with the following properties.

* The negation budget $F(n)-1$ is feasible exactly when the sink is unreachable.
* A separator of size $s$ yields a budget-respecting circuit of size at most $(s+1)$ times a polynomial in the graph description length. A budget-respecting circuit yields a separator with only polynomial additive overhead.

Conversely the active graph of any single-output circuit at a critical length is a succinct layered graph for this purpose. If a required endpoint is inactive a constant cut works. Thus the equivalence applies both to individual constructions and to families, with polynomial changes in length.

**Proof.** First replace each transition by two through an intermediate layer whose labels are a purported tail, head and complete evaluation of the adjacency circuit. Require the predicate to accept, enforce every gate by width-three clauses and check consistency with the visible endpoint on each half. Invalid labels are isolated. Any separator extends to an intermediate label by the value at its encoded tail, and restricts back because each original edge has a valid intermediate label. These operations have polynomial overhead. Pad to a common even label length $b\ge2$ and require any padding zero on genuine transitions. We now have width-three tests between successive labels.

Give each layer a block of $b$ pairs of bits. An exposed label is encoded by one selected coordinate per pair. A canonical word for vertex $v$ at layer $i$ has all earlier blocks full, its block exposing $v$, and all later blocks empty. It has even weight $(2i+1)b$. Only the designated source and sink are allowed at the two end canonical stages.

Start by filling the source pairs in order to expose the source. A transition from layer $i$ to layer $i+1$ works as follows.

1. With the old label exposed, expose the new label by filling one coordinate per pair in order. At the stage with both labels fully exposed require the edge test.
2. Keep the new label and fill the second coordinates of the old block in order. This reaches the new canonical word.

At the end fill the remaining coordinates of the sink block in order. Pad by an ordered list of extra bits after this schedule to reach the least critical length large enough. For intermediate stages in which an endpoint label is fully visible, enforce its designated value. Use the prescribed endpoint bits also during initial exposure and final filling. Define $f$ to accept precisely the valid even stages. Every stage is a conjunction of width-three clauses, with the edge tests only at the double exposures. All odd words are active as before.

A full active chain visits the canonical words and all double exposures at their specified even weights. During the first half of a transition the old label cannot change between canonical and double exposure, since both have exactly one selected coordinate per old pair and are comparable. The new label is fixed in the same way between double exposure and the next canonical stage. Consequently the chain projects to a graph path. Conversely every graph path expands to a full active chain. The same expansion of any **one** edge connects its two canonical words by an active segment, so a cut restricts to the desired separator.

To extend a given graph separator, label valid even words in the first half of a transition by the old separator value, and from double exposure onwards by the new one. Use one in the initial part and zero in the final part, including padding. On comparable active even words two levels apart this assignment is nondecreasing. Within one phase the relevant exposed label is unchanged, and at the double exposure the edge condition supplies the inequality. Because all boundary weights are even, a two-level step cannot skip a boundary. At a nonterminal odd word assign the OR of the values on active immediate predecessors. At the odd top use zero, which is consistent because the last even stage has value zero. Assign arbitrary bits to inactive words. This is a cut of polynomial overhead, since at most $n$ predecessors need examination. Theorem 1 completes the transformation. $\square$

## 4. Fixed targets from disjoint NP pairs

A disjoint NP pair consists of two disjoint languages $L_0,L_1$ with polynomially verifiable witnesses. A separator accepts $L_0$ and rejects $L_1$, with no condition outside the union. See [Pudlák, *On reducibility and symmetry of disjoint NP-pairs*](https://eccc.weizmann.ac.il/report/2001/044/). Let $S_m$ be the minimum ordinary circuit size for such a separator on $m$-bit words.

**Theorem 4.** For every such pair, there is a polynomial-time constructible sequence of single-output ORs of width-three CNFs $f_m$ on $n_m=2M_m-1=\operatorname{poly}(m)$ inputs, where $M_m$ is a power of two, with feasible negation budget $r_m=\log_2 M_m$. If $B_m$ denotes minimum circuit size at that budget, then
$$
 S_m\le B_m+\operatorname{poly}(m),\qquad
 B_m\le\operatorname{poly}(m)(1+S_m).
$$
In fact the first NOT output, complemented and evaluated on a simple encoding of the pair input, suffices for the first inequality. There is also a uniform equivalence between polynomial-time separability of the pair and polynomial-time generation of polynomial-size circuits at the stated budget for this sequence. The index is supplied in unary.

**Proof.** Use five layers
$$
 s,\quad (x,w_0),\quad x,\quad(x,w_1),\quad t.
$$
Connect the source to valid left certificates, every left record to its input, every input to all right records for it, and valid right certificates to the sink. There is no source-to-sink path. A cut restricts on the middle layer to a separator of the pair. Conversely assign one at the source, zero at the sink and the separator value on the input at all three internal layers. This is closed under the edges. Use fixed encodings with syntactic padding and ignore unused vertices.

Apply Section 3 including its subdivision of every edge layer. The central vertex for each $x$ is at the same even stage of the schedule. Choose $M_m$ a power of two larger than the original schedule length plus four. Prepend an even number of ordered dummy coordinates so the central stage has weight exactly $M_m$, and append ordered dummy coordinates to reach $2M_m-1$. This preserves the proof, with all prescribed endpoints active. The transformations give the upper bound.

Let $u(x)$ be the canonical word at the central stage. It uses only constants, input bits and their complements. For $x\in L_0$ there is an active path from bottom to $u(x)$. For $x\in L_1$ there is an active path from $u(x)$ to top. As in Section 2 these force opposite values of the first NOT output. If a circuit has no NOT gate, use the convention of padding by zero outputs from Section 1. The complemented first bit gives the separator. The procedure is uniform for any uniformly generated circuit sequence. $\square$

The first NOT **input** is a monotone circuit in the original cube coordinates. At the middle layer a bit of the pair instance is supplied together with its complement, so this gives an ordinary separator of the pair. A lower bound only for monotone separators on the original pair inputs cannot be substituted for an ordinary separator lower bound here.

**One language across lengths.** If desired, replace the indexed sequence by a single polynomial-time Boolean family with one function per length. For each power of two $b$, combine the pairs on all lengths $b/2<m\le b$ into one pair using a length tag followed by the input and zero padding to a common length. Use the same construction on these tagged pairs. Separators restrict by fixing the tags, and at most $b$ separators can be combined by selecting on the tag, preserving polynomial size and uniformity. The proof uses schedules of polynomial length in $b$. Choose the central power $M=2^c b^a$ with fixed positive integers $a,c$ large enough to dominate those lengths plus four. The resulting critical lengths are strictly increasing and polynomially related to $b$. At all other lengths use the constant zero function. The tags, powers and schedules can be constructed in polynomial time on unary lengths. The polynomial-size and uniform equivalences therefore persist without any separate family index. The empty input may be handled by a constant.

**Relation to the tensor formulation.** Apply the [sparse chart construction](algebra.md) to Boolean verifiers for the two languages in any disjoint NP pair, imposing Boolean equations on the input and witness bits. The circuit auxiliaries have unique extensions, and a parameter bit is a designated scalar-line coordinate. On fixing the parameter bits, the resulting two fibers cannot both have a point. Over every field each individual fiber has exactly one rational point per accepting assignment, since the only scalar idempotents in a field are zero and one. Thus the same separator equivalence holds for this pair of projected chart families. Conversely any two disjoint polynomially specified projections of such chart points over a fixed finite field are a disjoint NP pair by guessing the normalized bases. This concerns existence of points. The EXPSPACE coordinate test of the algebraic note uses a different quantifier over rings.

## 5. Which step remains?

There are two different quantifiers behind the one-gate problem.

* A single algorithm acting on descriptions of the promised targets would solve SAT by Theorem 2, even when at least one explicitly supplied small circuit already works. This is a search and selection problem. A lower bound against all such polynomial-time algorithms would prove $\mathsf P\ne\mathsf{NP}$.
* For a fixed disjoint NP pair the construction in Theorem 4 gives feasible targets for **every** index. Ruling out polynomial-size circuits for these targets at the budget would require a corresponding separator lower bound. More generally Theorem 3 permits an arbitrary polynomial-length succinct computation graph, but requires closure of the separator on all its edges.

In the language of finite feasibility, the first reduction asks for an answer common to the correct implementations at one observation whenever the bit is forced. Testing only the value of the original formula at that observation cannot do this. All the checkpoint formulas have $f(p_n)=1$. The forced bit comes from an entire chain. The explicit solutions in the synthesis reduction also show why individual circuit existence does not yield uniform choice. Neither a lower bound for the one-bit procedure nor a polynomial-time procedure for it is proved here.
