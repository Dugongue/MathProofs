# One joint bit versus a linear amount of interactive communication

Informal proof. We sharpen [the one-bit network theorem](../NetworkIndexTransfer/README.md) on the five-encoder topology of [Peng and Wu, Table 1](https://hexagonmath.org/pdf/2612.08517v1). We change ordinary capacities. The new helper needs no external observer, common control channel or new relay.

## Theorem

A noiseless directed acyclic network with 21 vertices and 41 ordinary edges has the following property. Add just one edge between two existing encoders carrying **one binary symbol per block**, with no new edges to any decoder. The closed zero-error region increases strictly to the entire vanishing-error region. At its full corner the helper bit can be independent of each individual source, with exponentially small probability of being one.

If the helper must instead be produced by two separate sites holding $X$ and $Y$, the minimum asymptotic interactive communication for that corner is exactly $\delta$ bits **per use**, even with expected length and free delivery of the transcript to the assisted encoder. Here $0<\delta<1/27$ is any fixed rational, for example $1/32$.

Take independent uniform sources in order $C,X,Y,K$, box limits $b=(28,14,14,28)$ and $F=2r_C+2r_X+2r_Y+3r_K$. At interactive budget $h\ge0$ the exact closed zero-error region is
$$
[0,b]\cap\{F\le196-\delta+\min(h,\delta)\}.
$$
The same formula holds with a rectangular transcript of entropy rate at most $h$. At deletion use $h=0$. Both the vanishing-error region at deletion and the zero-error region with the single joint bit are $[0,b]$.

### Wiring and conventions

Each row gives an encoder, its inputs and its outgoing bottleneck to a copy vertex.

| Word | Inputs | Capacity |
|---|---|---|
| $A$ | $C,X$ | 30 |
| $B$ | $C,Y$ | 28 |
| $U$ | $C,X,Y$ | 14 |
| $V$ | $X,Y$ | $26-\delta$ |
| $W$ | $C,X,Y,K$ | 28 |

The main decoder demands $C,X,Y$ from $A,B$. Three decoders each receive $W,K$ and two of $C,X,Y$ and demand the missing one. Three more demand $K$ from $(W,A,U)$, $(W,B,U)$ and $(W,C,V)$ respectively. Each source occurrence has its own link of the source box capacity. Each bottleneck occurrence after copying has its own link of the bottleneck capacity. This gives four sources, ten intermediate vertices and seven sinks, with thirteen source-to-encoder, five bottleneck, thirteen copy-to-sink and ten direct edges.

Add the edge from the encoder producing $V$ to the encoder producing $A$. The latter has no other access to $Y$. In particular **the encoder producing $B$ never learns the bit**. With $n$ uses a capacity $u$ permits at most $2^{nu}$ words. Take closure of asymptotic rates as in Peng–Wu. The box upper bound for the single bit follows by fixing all other sources and counting correctly decoded $X$ or $Y$ at the main sink using the corresponding point-encoder input and at most one extra bit. For $C,K$ use the missing-$C$ and key sinks with $W$. Averaging suffices at vanishing error.

For the comparison model the parties receive the same source words as at the $X,Y$ inputs to the $V$ encoder, each through its own rate-14 link. Only the $A$ encoder gains their transcript. Use word copies from the same source output for the $X$ inputs to $A$ and the protocol, and likewise for $Y$ at $B$, **or** impose the same source box as an explicit rate constraint. This prevents an uncharged extra source link from changing the box. Within that box the converse even allows the parties to see the entire respective messages. Achievability uses literal message copies. The cost is internal communication between the two parties, with free transcript delivery, and no other changes to the ordinary links.


## A branch switch invisible to one encoder

Split the $n$-use payload into lengths $(24,12,12,24)n$ and tail $(4,2,2,4)n$. Use the usual branch of the [previous construction](../NetworkIndexTransfer/README.md). On the first part take $4n$ coordinates over $\mathbb F_8$, $C=(\alpha,\beta)$ and
$$
A=(X,\alpha X+\beta,H\alpha),\quad B=(Y,\alpha Y+\beta),
\quad d=\alpha-X-Y,\quad e=\beta+XY,
$$
$$
U=d,\qquad W=K+(d,e).
$$
Use coordinatewise multiplication. The word $V$ indexes unordered coordinate pairs including repetitions in $21n$ bits by $36^4<2^{21}$. Given either point and $d$, evaluate the identity $\alpha z+\beta=z^2+dz+e$ at that point to recover $e$. The other key decoder knows $C$ and the unordered pairs. Given $K$ one gets $d,e$ and solves for any missing source.

At the main sink distinct abscissae give the slopes. Let the flag be one if the binary syndrome matrix $H$ with $2n$ rows fails injectivity on the remaining slope coordinates. As in Peng–Wu Lemma 3, for a fair matrix and $j$ coincident positions failure has probability at most $\min(1,2^{3j-2n})\le(3/2)^{j-2n/3}$. Averaging over the binomial count gives $(17/16)^{4n}(2/3)^{2n/3}<2^{-n/27}$. Fix such a matrix. The flag depends only on the difference $X-Y$, hence is independent of either individual uniform source and also of $C,K$. The zero branch gives exact decoding since known slopes are subtracted before syndrome inversion.

On the usual tail write $C=(P,Q)$ in equal halves. Use
$$
A=(X,P),\quad B=(Y,Q),\quad U=P+X+Q+Y,
\quad V=(X,Y),\quad W=K+(P+X,Q+Y).
$$
Each point-based key decoder has one sum and recovers the other. All other demands follow by subtraction. Combined costs are at most $(30,28,14,25,28)n$ before headers. Using this branch everywhere gives vanishing error at deletion. Average error on some product restriction to smaller message sets is no larger by averaging uniformly chosen subsets.

### Flag one

The obstacle is to leave $B$ unchanged. On the first part define the cyclic shift $(SY)_i=Y_{i+1}$ with wraparound, and put
$$
P_0=\alpha+X,\qquad Q_0=\alpha Y+\beta+SY.
$$
Send
$$
A=(X,\alpha),\quad B=(Y,\alpha Y+\beta),\quad
U=P_0+Q_0,\quad W=K+(P_0,Q_0).
$$
Append just the single field element $Y_1$ to $W$. Let $V$ index the first-part pair among flagged pairs only, costing at most $(24-1/27)n$ bits in log cardinality.

The main sink obtains $\beta$ by subtraction. The two point-based key sinks know respectively $P_0$ and $Q_0$, and the third knows the pair through the dictionary. Given $K$, the missing-$X$ sink reads $P_0$ with $\alpha$ known. The missing-$C$ sink first gets $\alpha$ and then $\beta$. The missing-$Y$ sink starts from $Y_1$ and uses
$$
Y_{i+1}=(Q_0)_i-\alpha_iY_i-\beta_i.
$$
No division is needed, even on the exceptional slopes. This bounded seed is the only extra payload for retaining the old $B$.

On the flagged tail send
$$
A=(X,Q,P),\quad B=(Y,Q),\quad J_0=P+X+Y,\quad
U=J_0,\quad V=X+Y,\quad W=K+(Q,J_0).
$$
Each point-based key sink has $Q,J_0$, and the other demands follow directly. Tail costs are $(6,4,2,2,4)n$. Thus total flagged costs before headers are at most $(30,28,14,26-1/27,28)n$.

The $V$ encoder sends the bit to $A$. The $U,W$ encoders compute it locally. The $B$ word is identical on both branches. Append the bit to $A,W$ so every sink learns it. With the three seed bits on $W$ a single extra use suffices for all headers. The construction works pointwise and restricts to the entire box. The independence and entropy assertions concern the full uniform payload.


## Sharp interactive converse

Allow also a family of independent key messages with any finite list of key receivers, each demanding one key with a subset of the other keys known. Replace each of the three key sinks by a copy of this list with the corresponding ordinary observations. Give all keys to the $W$ encoder and the three missing-source sinks. For the confusion graph on key tuples let $\alpha_0$ be the independence number, and $R=|\mathcal K|/\alpha_0$ where $\mathcal K$ is the key product. Two tuples are adjacent when a receiver knows identical data but needs different answers. Write $K$ for the key tuple.

Let $J=J(X,Y)$ have rectangular fibres, meaning each nonempty fibre is a Cartesian product. A deterministic interactive protocol has this property by successive restriction of the speaking party's set. The bound below charges the full transcript, even if only a function of it is delivered. Put $M=(C,X,Y)$ and $D=(W,K)$.

Conditional on $C,J,D$, either $A$ or $B$ determines $M$. Indeed at fixed $C,J$ equal $A$ values for different $X$ in the rectangle would contradict main decoding after crossing with a common $Y$. Thus $A$ determines $X$, then the missing-$Y$ decoder gives $Y$. The opposite direction uses the same argument.

Resample $A',B'$ independently conditional on $C,J,D$ from their respective conditional laws. Their pair still determines $C,J$ since the crossed pair of inputs is legal in that rectangle and the main sink returns the triple. The crossed triple need not produce the original $W$. Consequently
$$
H(A\mid D)+H(B\mid D)\ge H(A',B'\mid D)
=2H(M\mid D)-H(C,J\mid D).
$$
Use $H(M\mid D)=H(M)-H(W\mid K)$, and for $P=A,B,C$ use
$$
H(P\mid D)=H(P)+H(W\mid P,K)-H(W\mid K).
$$
Since $H(W\mid K)\ge H(W\mid X,Y,K)=H(C)$ by the missing-$C$ decoder, substitution gives
$$
2H(M)\le H(A)+H(B)+\sum_{P=A,B,C}H(W\mid P,K)+H(J).
$$
For $(P,Z)=(A,U),(B,U),(C,V)$ the conditional key support given $W,P,Z$ is independent in the confusion graph. By independence of $(P,Z)$ and $K$,
$$
\log_2 R\le I(K;W\mid P,Z)\le H(W)-H(W\mid P,K)+H(Z).
$$
The last step uses $H(W\mid P,K)\le H(Z)+H(W\mid P,Z,K)$. Thus
$$
2H(M)+3\log_2 R\le n(196-\delta)+H(J).
$$
For a single key $\log_2 R=H(K)$. Prefix-free binary transcripts satisfy $H(J)\le\mathbb E|J|$. Independent random tapes do not improve the expected-length lower bound at zero error, since almost every fixing works on every input and the inequalities can be averaged.

For general keys the normalized log ratio equals the limiting weighted broadcast cost $b_D(s)$ in the rate limit, here using the subscript for the key instance. Indeed translations of a maximum independent set cover the graph greedily in at most $\lceil R(1+\ln|\mathcal K|)\rceil$ steps by vertex transitivity. The matching lower bound is $R$. Padding gives continuity. Fixing the other three sources also gives $\log_2 R\le28n$. The same bound in the limit holds for vanishing error by fixing the other sources with at least average success and counting the successful keys per word. This proves the weighted converse with $r_K$ replaced by $b_D(s)\le28$.

### Exact price

Take $0\le h\le\delta$ and set $t=\delta-h$. Use $h$ units of a one-way sketch code: per unit send $Y$ to the assisted encoder, and on payload lengths $(2,1,1,2)$ use $C=(P,Q)$ and
$$
A=(X,P+Y),\quad B=(Y,Q),\quad U=P+X+Y+Q,
\quad V=X+Y,\quad W=K+(P+X+Y,Q).
$$
The main sink knows $Y$. Each point-based key sink knows one of the two masked sums, and the last uses $C,V$. The missing-source demands follow by subtraction. This costs $(2,2,1,1,2)$.

Add $t$ rate units of Peng–Wu's Section 5 codes with edge budgets $(26,24,12,21,24)$ and source corner $(24,12,12,24)$ reduced at a single coordinate by $1/2,1/2,1/2$ or $1/3$ respectively. Use remaining payload parameter $L=14-h-12t$ and surplus $s_0=2-2t$. Use the ordinary tail code on $L-s_0$ units and the flagged tail code on $s_0$ units, with no branching. These have combined budgets $(2L+s_0,2L,L,2L-s_0,2L)$. All five capacities now add to the stated values. The four single-coordinate deficits are $t/2,t/2,t/2,t/3$. Time sharing and downward restriction give exactly the cut region, since every feasible deficit dominates a convex combination of these four. For zero deficit the full corner suffices. Rational approximation and closure handle real parameters.

For general keys feed a nearly optimal index broadcast through the key port as in the [weighted transfer proof](../NetworkIndexTransfer/README.md). All encoders and decoders needing that port value can compute it or recover it pointwise. This applies also to the joint-bit code. Thus the weighted formulas are exact. In particular computing **any** successful deterministic joint helper for the full single-key corner by separated sites costs at least $\delta n-o(n)$ expected bits. This is a bound on internal interactive communication, not on the length of its final output.
