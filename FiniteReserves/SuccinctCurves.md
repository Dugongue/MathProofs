# Circuit outputs as lengths and degrees with compressed marks

The [finite tradeoff construction](Curves.md) can be made uniform even when a list of alternatives is given by a circuit with exponentially many possible outputs. We specify the representation because expanding the coordinates of a rational point can change the complexity substantially.

**Theorem.** There are a fixed smooth hypersurface $H/\mathbf Q$ as in [the geometric theorem](Curves.md), a fixed rational anchor $o$ and a fixed embedding $\iota:E^5\hookrightarrow H$ with the following property. Let a Boolean circuit output two unsigned $k$-bit integers from input $(x,z)$ of prescribed lengths. For every demand $x$ let $A_x$ be the set of outputs as the free bits $z$ vary. There are integers $B,L$, a common translation $T\in\mathbf N^2$, and integers $N_x$ such that

$$
p_x=\iota(BP,LP,N_xP,O,O)
$$

has feasible length and total-degree budgets from $o$ exactly $T+A_x+\mathbf N^2$ over every extension of $\mathbf Q$. The integers $B,L,T$ are computable in polynomial time from the circuit description, and $N_x$ in polynomial time from that description and $x$. They are supplied in binary. The convention is that all input and output wires are explicit. The time bound concerns this description by integer multiples on a fixed elliptic curve. There is no polynomial bound here for writing out the resulting rational coordinates.

## 1. Producing two counters

Set $h=3\cdot 2^k$, $S=(2h,5h)$ and $B=8\cdot 2^k+2$. For a circuit output $(a_1,a_2)$ use

$$
u=h+3a_1-a_2,\qquad v=h+a_2-2a_1 .
$$

These are nonnegative, $u+v<B-1$, and $(u+v,2u+3v)=S+(a_1,a_2)$.

Fix a nondeterministic single-tape machine. From the circuit and $x$ it guesses $z$, evaluates the gates in order and writes $u,v$ as two delimited binary strings, most significant digit first. It then waits in a final state with the tape unchanged. One can use a topologically ordered circuit table with one column for gate values. For each gate scan the table for its predecessors and copy the bits using scratch space. Shifts, additions and subtractions for the counters take polynomially many scans. Thus there is a fixed polynomial bound on time and tape width on all branches. Use a fixed encoding with one head carrying the control state, end markers, and blank padding. Choose a positive number $t$ of steps and width $w$ from polynomial upper bounds, the same for all $x$ of the prescribed length. Leave enough padding to avoid the ends, and require the output strings to occupy a designated delimited part of the final tape. The head marker can be ignored when reading those strings.

We describe a fixed finite automaton reading a sequence of pairs of configurations

$$
(C_1,D_1),\ldots,(C_m,D_m).
$$

Each pair is read in parallel, one symbol from each tape per letter, followed by a delimiter. The delimiter indicates whether another pair follows. The automaton guesses at the start of each pair whether it is the last and checks the prediction. Each pair must be one legal machine step, and the final right tape must be in the waiting state with the stated output format. This is a finite-state test. For each machine instruction the two tapes coincide outside a window of at most two adjacent cells containing the old and new heads. There are finitely many legal windows. The automaton checks that all other paired symbols are identical, without heads, and checks end markers. It can also recognize the first pair. No length test or consistency between successive pairs has yet been imposed.

## 2. Enforcing consistency by elliptic addition

Use three registers $X,Y,Z$ initialized at $O$. Fix a base $M$ greater than the size of the tape alphabet augmented by a separator. Give these symbols distinct digits in $\{1,\ldots,M-1\}$. To append a digit $j$ use the morphism $r\mapsto Mr+jP$. Appending a string to the empty register gives its base-$M$ integer times $P$. Since the digits are positive and $P$ has infinite order, equality detects exact equality of strings, including length and the empty string, over every extension.

* Append the first left tape $C_1$ to $X$.
* Append every right tape except the last to $Y$, each followed by the separator.
* Append every left tape except the first to $Z$, each followed by the separator.

These updates are simultaneous, one symbol per active register per letter. In two additional registers $U,V$ initially at $O$ accumulate the two output strings on the last right tape by $r\mapsto2r+\epsilon P$ at binary digit $\epsilon$. Use the actual binary value here. Define $N_x$ to be the base-$M$ encoding of the full initial tape of width $w$ with circuit and input $x$, and set $L=t(w+1)$.

For a forward run of $L$ letters with $X=N_xP$ and $Y=Z$, the first tape is prescribed, and equality of the separated strings forces $D_i=C_{i+1}$ for every $i<m$. Each pair has equal width on its two sides, so all tapes have width $w$. Thus $m=t$. The possible final values of $(U,V)$ are exactly the pairs $(uP,vP)$ above. Every choice of free bits supplies such a run by padding the machine computation with waiting steps. The integers $L,N_x$ have polynomial bit length and can be computed directly.

## 3. Passing to an undirected graph

Use the same graph convention and geometric construction as in [Sections 1–3 of the finite tradeoff proof](Curves.md). Automaton states carry seven registers $(b,c,X,Y,Z,U,V)$. Reading one letter increments $c$ by $P$, keeps $b$ and performs the updates above. Give every transition its own intermediate type with the old seven registers and an extra elliptic coordinate $q$, exactly as in that proof. Entry at $q=O$, translation by $P$, and exit at $q=b$ all use conics. Join the single anchor to the initial state with arbitrary $b$ and all other registers zero by one conic.

Add a separate terminal type $E^5$. From accepting states on the diagonal $Y=Z$, join by one conic to the vertex $(b,c,X,U,V)$ there. This is an allowed family since the diagonal is a power of $E$ and the source inclusion is closed. Only on the terminal type allow the two translations decrementing $U$ by $P$ at cost $(1,2)$ and $V$ by $P$ at cost $(1,3)$. The embedding of this vertex type gives $\iota$. None of the families depends on the circuit.

After the last visit to the anchor, $b=BP$ is fixed. Collapse excursions in a private intermediate type that return to the same side. Each complete crossing uses at least $B+2$ conics. The clock $c$ forces $L$ more forward than backward crossings. Every walk must also use the initial conic and at least one conic to enter the terminal type. Thus any backward crossing spends at least $2(B+2)$ extra conics above this baseline, dominating all possible discharge costs.

With no backward crossing the first entry to the terminal type ends the reading, since the accepting state after the last delimiter has no outgoing reading transitions. Any subsequent exit into an accepting state may change the forgotten registers $Y,Z$, but without a backward crossing it can only return to the very same projected vertex. It cannot change $c,X,U,V$. Hence the first entry must have $c=LP$ and $X=N_xP$, and must satisfy the diagonal test. The two translations then have net counts $u,v$ from a genuine run. Conversely the forward computations give rational chains attaining the stated costs. The common translation is therefore

$$
T=S+\big(2+L(B+2)\big)(1,2).
$$

This proves the theorem. In particular arbitrary explicit finite lists are covered as well, by a lookup circuit repeating an allowed answer on unused choice strings and a common preliminary translation if signs require it.

## 4. A complexity consequence on one hypersurface

In the scalar construction of [the inverse theorem for reserves](Costs.md), take the polynomial list of demand indices as $x$. Use free bits for the signs, witness, fallback and orientation choices. A single polynomial-size circuit produces exactly the two-coordinate alternatives for each index. Use the displayed encoding of terminal marks and add $T$ to the common budget. A reserve transition asks precisely whether a chain fits that budget plus the current offset minus the next one. The theorem consequently preserves the entire set of feasible reserves.

It follows that the test for a reserve of size at most a binary threshold is $\Pi_2^P$-hard for these lists of compressed marks on a fixed hypersurface. The reduction retains single-demand periods two. The exponential gap in the same construction gives, for each $d\ge1$, two lists of $2d$ marks with respective minimum reserve sizes $2^d$ and $4^d$. Take a single circuit with an extra demand bit choosing the list, so both lists use exactly the same translation. Corresponding marks agree on the optimum for **every** nonnegative linear price. All these assertions hold over every extension of the ground field. The [general complexity theorem](Complexity.md) strengthens the hardness to NEXP by changing the input circuit family.
