# NEXP-completeness of exact cellular coarse-graining with a fixed eight-state target

## 1. Problem and theorem

For a one-dimensional nearest-neighbour cellular automaton $A$ on a finite alphabet $S$, write $A_N(u,v,w)$ for the middle $N$ cells obtained by running $A$ for $N$ steps on three consecutive length-$N$ words. Its light cone is contained in those words. An exact coarse-graining to a rule $B$ on $T$ is a nonconstant map $P:S^N\to T$ satisfying
$$
P(A_N(u,v,w))=B(P(u),P(v),P(w))
$$
for every triple of words.

**Theorem.** There is a fixed eight-state nearest-neighbour rule $B$ for which the decision problem above, given the explicit local table of $A$ and unary $N$, is NEXP-complete under deterministic polynomial-time many-one reductions. The same holds with surjectivity required. In the reduction every nonconstant map is onto.

Song and Grochow raise the complexity question in [Sections I.A and V](https://arxiv.org/abs/2012.12153), presenting the problem for elementary automata and noting the generalization to arbitrary automata. The theorem concerns this generalization with a variable finite source alphabet. It does not assert hardness with binary rules.

Membership follows by guessing all values of $P$ and checking the equation over $|S|^{3N}$ triples with polynomial work per local simulation. Even scanning the guessed table for each lookup stays within exponential time.

## 2. Exponentially many vertices with a small adjacency test

We use graphs on $\{0,1\}^m$ where $m$ is given in unary and a deterministic finite automaton recognizes adjacent pairs by reading their bits in parallel. Three-colourability is NEXP-hard even with a guaranteed triangle. Here are details to specify how little computation the adjacency test needs.

Fix a nondeterministic exponential-time machine for any language in NEXP. On input of length $n$, take a square computation tableau of side $2^q$ with $q$ polynomial in $n$ and large enough for the time and space bounds. Use a one-tape machine, allowing polynomial simulation overhead, and reserve a left end. On acceptance the head returns to the left end in an accepting state that persists. Allow the corresponding extra time. Require that accepting marker in the final row at the left end.

Use a fixed alphabet of cell labels. A head label includes a legal choice of the next transition. The next label at a site is determined by the three neighbouring labels in the current row, except for a new legal choice when it contains the next head. Forbid exits at the boundaries, using fixed outside symbols there. Starting from the specified first row with one head, these checks give exactly the possible runs by induction. Encode labels with Boolean indicators, enforce exactly one per cell, and forbid each invalid bounded pattern by a disjunction of negated indicators. Initial and final requirements have the same bounded format. Replace clauses longer than three by a chain with fresh local variables, splitting $u\vee v\vee D$ into $(u\vee v\vee y)$ and $(\neg y\vee D)$. Pad short clauses by repetition.

For completeness use a triangle $T,F,B$ and a triangle $x,\bar x,B$ for each variable. For each three-literal clause add a private triangle $d_1,d_2,d_3$ and vertices $a_i$ joined to $T$, the corresponding literal and $d_i$. When all literals are false, each $a_i$ must have colour $B$, impossible for the triangle to avoid. Otherwise give one true literal's $a_i$ colour $F$, the other two colour $B$, and give that one's $d_i$ colour $B$, the others $T,F$. This is the clause construction in [Mančinska and Roberson, Figure 2](https://arxiv.org/abs/1801.03542). The graph is three-colourable exactly on accepted inputs.

Index a vertex by a fixed-length role code followed by two $q$-bit coordinates, least significant bit first within each coordinate. All roles belong to fixed finite local templates, including the clause-chain positions, with global vertices at one designated address. Unused codes and absent template vertices are isolated. To decide adjacency, check template availability and a finite list of coordinate tests. The tests are equality, bounded offsets, boundary values, and initial-row input symbols. Offsets need only a bounded carry and rejection of overflow. For initial-row input symbols, a trie of the $n$ prescribed addresses with the default blank case takes $O(1+nq)$ states. Products of a fixed number of these tests still have polynomial size. Thus the required deterministic automaton and $m$ are constructible in polynomial time. We can assume $m\ge1$.

## 3. A product detecting three-colourings

Take a seven-element set $H$ comprising $0,1$, three colours, and two symbols $d_0,d_1$ of a common type $D$. Define $*$ by the following rules, with every unlisted product equal to $0$. Here $c,c'$ are colours and $d$ has type $D$.
$$
\begin{aligned}
0*0&=1,& 1*1&=0,& 0*1&=d_0,& 1*0&=d_1,\\
1*c&=1,& d*0&=d_0,& c*d&=d_0,\\
c*c'&=\begin{cases}d_0&c=c',\\ d_1&c\ne c'.\end{cases}
\end{aligned}
$$
Add one symbol $\bot$ and use the fixed target
$$
B(x,y,z)=
\begin{cases}
\bot&\text{if any input is }\bot,\\
x*y&\text{otherwise}.
\end{cases}
$$

For a graph as in Section 2 define a large product table $L$ implicitly. Replace the colours by the vertices, of type $V$, and replace the two symbols of type $D$ by all length-$m$ strings of triples of bits. Name the all-zero and all-one strings $d_0,d_1$. Use the same product rules with vertex for colour except for pairs of vertices $u,v$. Their product is $d_0$ for equality, $d_1$ for adjacency, and otherwise the string of triples $(1,u_i,v_i)$. Since $u\ne v$, this last code is neither named string and recovers the ordered pair.

A homomorphism $L\to H$ is equivalent to a proper three-colouring with arbitrary choices of images $d_0,d_1$ for the unused type-$D$ strings. Indeed $t(x)=x*(x*x)$ always has type $D$, and $t(x)*t(x)$ always equals $0$ in both tables. Hence a homomorphism fixes $0$, then $1,d_0,d_1$ by their products. The equation $1*x=1$ forces vertices to colours, and $x*0=d_0$ forces type $D$ to type $D$. Adjacent vertices must have distinct colours. Conversely send each code of a distinct nonadjacent pair to the comparator result on its colours. The rules hold since the type-$D$ elements have identical behaviour as inputs. The guaranteed triangle makes every homomorphism onto.

The four types $0,1,V,D$ have deterministic output type under multiplication, independent of payloads. Under diagonal multiplication the types $0,1$ alternate, $V$ goes to $D$, and $D$ goes to $0$.

## 4. A nearest-neighbour simulation with two moving boundaries

Set $N=16(m+1)$ and $h=N/2$. A legal length-$N$ code word for $L$ has position labels $0,\ldots,N-1$ in order, time phase zero and a constant type. Types $0,1$ have no payload. Type $V$ carries its bits at positions $h+j$, $0\le j<m$. Type $D$ carries its triples at positions $j$, $0\le j<m$. All unused fields are blank except for the type copy specified below. Denote the word by $[x]$.

We construct the source so that
$$
A_N([x],[y],[z])=[x*y].
$$
A separate spreading error letter $\#$ is produced whenever any neighbour or the centre is $\#$, or any check described below fails. An error anywhere in a block therefore fills the block within $N$ steps.

Every ordinary site has a fixed position label $i$ modulo $N$ and a time phase $\tau$ modulo $N$ advancing by one at each step. Neighbours must agree in phase and advance by one in position from left to right. At every phase there are two tag fields.

* A stationary tag stores the type of the initial block and stays constant until reset. It must agree across every adjacent pair except at a boundary where the right site has position $0$.
* A moving tag starts equal to the stationary tag and moves right by one site per step until reset. It must agree across every adjacent pair except where the right site has position $\tau$.

At phase zero check equality of the tags, the blank auxiliary fields and the payload format at each position. The local rule checks single-site conditions at **all three** input sites and pair conditions on both input pairs. Outside phase zero only the clock, position and tag tests are needed. This specifies what is checked even on arbitrary initial words. The two permitted boundaries track the stationary and translated type fields during a legal simulation.

Here is a schedule for the auxiliary registers.

1. During the first $h$ steps send copies of each vertex bit both ways at unit speed on independent tracks, starting from blank data for nonvertices. At time $h$, position $j$ has bit $j$ of the left vertex from position $-N+h+j$ and bit $j$ of the centre vertex from $h+j$, if those vertices are present. Store the pairs at these positions.
2. Scan positions $0,\ldots,m-1$ from left to right with the adjacency automaton and an equality flag. Start at time $h$ in position $0$, consuming one pair per step. The result is available by time $h+m$ in position $m$. Send it back across the payload positions, retaining it and the original pairs until reset. Blanks in this calculation may be read as zeros. The result is used only for vertex pairs. The scan and return finish before $N-1$.
3. On the step from phase $N-1$ to zero, the moving tag received from the left is the type from exactly $N$ sites to the left. Combine it with the stationary tag at the current site to obtain the new type. Write that type into both tags. A product is never a vertex. Write type-$D$ payloads in their prescribed slots, using the two types for the generic rules and the saved test and bit pairs for a vertex pair. Blank all other fields except the positions, new tags and new clock.

Each transfer uses just the centre or one neighbour, and the phase and position labels determine when and where to move or freeze the registers. Unexpected auxiliary data may be processed by total default rules, with no effect on the specified legal computation. There are a constant number of fields, each of polynomial range including the automaton state, so the full local table can be generated in polynomial time. The schedule proves the block identity by running on any concatenation of legal words. The middle output depends only on the three indicated words by radius one.

## 5. Characterizing all projections

Given a homomorphism $L\to H$, use it on code words and map all other blocks to $\bot$. For a triple with a noncode block we must show that the output is a noncode block. Any error letter, failed single-site check, or failed pair check within the three blocks at time zero sends an error into the middle block by time $N$. Indeed even at the far end of a neighbouring block the first step detects a defect at the site one closer to the middle, leaving at most $N-1$ steps. If there is no such failure, phase and position at the start of each block agree across the three words. A nonzero starting phase or nonzero starting position persists at the middle output after $N$ steps unless an error occurs there. If both are zero, the initial checks make all three words code words. This proves the coarse-graining equation in every case.

Conversely let $P$ be nonconstant. Call a word active if its image lies in $H$. The all-error word maps to $\bot$ since this is the only fixed point of the target diagonal. No word containing an error is active, by applying the equation to three copies and using error spread. There is an active word, and the middle output of any triple of active words is active because $H$ is closed under the target operation.

Fix an active word $w$. Repeating it periodically and evolving by $N$ steps at a time gives periodic configurations with active period words throughout. Hence no error can occur at any intermediate time, since errors persist. The initial phase is constant and the positions advance correctly around the period. Let $s$ be the phase and $i$ the position at the start of the word. Both are preserved at these observation times.

At the first phase zero, align positions at $0$ to see a periodic repetition of a single code word, by the checks at that phase. From then on, at each phase zero, the simulated product is diagonal multiplication in $L$. Eventually its type alternates between $0$ and $1$. At time $s$ steps into each such computation, both tags still have the initial type everywhere, since the blocks are identical. These are observation times. Thus we have two active words starting at the same position $i$ and phase $s$, one with both tags constantly $0$, the other with both constantly $1$.

Concatenate those two words at a block boundary of an active triple. No check can fail at the join, since that would put an error in the middle output. Stationary tag disagreement requires $i=0$ and moving tag disagreement requires $i=s$. Hence $i=s=0$. This applies to the original $w$, whose phase-zero checks therefore make it a code word.

Finally every code word is active. If $[x]$ is active, then $[x*x]$ is active. For any $z\in L$,
$$
P([x*x])=B(P([x]),P([x]),P([z])).
$$
Absorption forces $[z]$ active. The whole restriction of $P$ to code words is consequently a homomorphism $L\to H$, and we have already proved it is onto $H$. Together with the error image this proves surjectivity and completes the reduction.

The same proof counts projections. If $s_0$ is the number of ordered pairs of distinct nonadjacent vertices, then every proper colouring with named colours has exactly
$$
2^{8^m-2-s_0}
$$
extensions. All freedom is on unused strings of type $D$. The number $s_0$ itself can be obtained by a length-$m$ path count in the adjacency automaton and subtraction from $2^m(2^m-1)$.
