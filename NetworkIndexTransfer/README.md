# One bit per block changes the zero-error region of a noiseless network

Informal proof. We give an explicit modification of [Peng and Wu, Zero-Error Capacity in Directed Network Coding, Table 1 and Sections 3–6](https://hexagonmath.org/pdf/2612.08517v1). Their example and field code are the starting point. We change capacities and helper placement. The new bit detects a rare set on which a different code can compress a pair of sources. A second payload lets that code spend the released capacity on the correct edge.

## Theorem

Fix $\delta=1/32$ (more generally any rational $0<\delta<1/27$). A finite directed acyclic network with independent sources, unrestricted noiseless links and arbitrary deterministic relays has the following closed rate regions, in bits per use. With source order $C,X,Y,K$ put
$$
b=(28,14,14,28),\quad B=[0,b],\quad F(r)=2r_C+2r_X+2r_Y+3r_K.
$$

* With the helper edge deleted the zero-error region is $B\cap\{F\le196-\delta\}$. The vanishing-average-error region is $B$.
* With **one binary symbol in total per block** on that edge the zero-error region is $B$. This is the minimum possible positive alphabet change. In particular any fixed positive helper rate suffices in the closure.
* The result admits an exact substitution of any weighted index-coding problem for $K$. In the same class of networks the nonlinear advantage over the best single-field vector linear code can grow as $N^{1-o(1)}$ in the number $N$ of key messages, even with the helper deleted.

A block of length $n$ permits at most $2^{nu}$ words on a link of capacity $u$. Rates refer to independent uniform messages, error to failure of any sink, with closure after asymptotic coding. All constructions tolerate a bounded number of extra uses for rounding. Scaling all ordinary capacities by a common denominator gives integral capacities and scales ordinary rates accordingly.

### Network

Each of the following words is formed at its own encoder and crosses a single link before it can be copied to the indicated sinks. Each source supplies its message separately to each encoder or sink needing it, through a link of its box capacity.

| Word | Accessible messages | Capacity |
|---|---|---|
| $A$ | $C,X$ | 30 |
| $B'$ | $C,Y$ | 28 |
| $U$ | $C,X,Y$ | 14 |
| $V$ | $X,Y$ | $26-\delta$ |
| $W$ | $C,X,Y,K$ | 28 |

The main sink takes $A,B'$ and demands $C,X,Y$. Three sinks take $W,K$ and two of $C,X,Y$ and demand the missing one. Three key sinks demand $K$ given respectively $(W,A,U),(W,B',U),(W,C,V)$. An observer receives $X,Y$ and has only the helper edge out, to a relay with no other inputs. The relay can copy its output separately to the five encoders and the sinks on ordinary capacity-one links. With the edge deleted all these copies are constant. No copy conveys additional source information. The bit reaches several sites via this relay, a different placement from the single-source relay in Peng–Wu.

The box follows even with the bit, up to vanishing rate losses. Fix the other sources and count possible correct values using the link from $X$ to $A$ or $Y$ to $B'$ at the main sink, allowing the extra bit. For $C,K$ use $W$ at the corresponding missing-message or key sink. Averaging gives $(1-\epsilon)N_i\le 2^{nb_i+1}$ for message sizes $N_i$. For a fixed positive helper rate one can keep the box bound exactly in the limit by placing one capacity-$b_i$ link before **all** fanout of each source, including to the observer. We include these links throughout. A relay after such a link can always forward a full box message.

## One binary decision

Use $n$ payload uses. Split each message into a first part of lengths $(24,12,12,24)n$ and a tail of lengths $(4,2,2,4)n$. All additions below are in characteristic two.

**Ordinary tail or ordinary first part.** For lengths $(2l,l,l,2l)$ write $C=(P,Q)$ in equal halves and set
$$
A=(X,P),\quad B'=(Y,Q),\quad U=P+X+Q+Y,\quad
V=(X,Y),\quad W=K+(P+X,Q+Y).
$$
The main sink sees all three messages. Given $K$, the two masked sums allow recovery of any missing source with the other two. Either of $A,B'$ gives one sum, and $U$ gives the other. The last key sink uses $C,V$.

**Usual branch.** Use the ordinary tail with $l=2n$. On the first part use the following Peng–Wu code. Over $\mathbb F_8$ take vectors of length $4n$ and $C=(\alpha,\beta)$. Put
$$
d=\alpha-X-Y,\quad e=\beta+XY,\quad
A=(X,\alpha X+\beta,H\alpha),\quad B'=(Y,\alpha Y+\beta),
$$
$$
U=d,\qquad W=K+(d,e).
$$
Products are coordinatewise and $H$ is a binary linear map from $12n$ to $2n$ bits. The word $V$ indexes the coordinatewise unordered pairs with repetition in $21n$ bits since $36^4<2^{21}$. The identity $z^2+dz+e=\alpha z+\beta$ at $X,Y$ gives both point-based key decoders. The third uses the unordered pairs to recover the sum and product. With $K$ the missing-source decoders use $d,e$. The main sink knows the slopes where $X,Y$ differ and uses the syndrome on the remaining coordinates.

Choose $H$ so the fraction of first-part pairs on which the restriction to the coincident positions fails injectivity is at most $2^{-n/27}$. Indeed for a fair binary matrix and $j$ coincidences the union bound gives failure probability at most
$$
\min(1,2^{3j-2n})\le(3/2)^{j-2n/3}.
$$
Averaging over the binomial count of coincidences gives $(17/16)^{4n}(2/3)^{2n/3}<2^{-n/27}$ as in Peng–Wu Lemma 3. Fix such a matrix and the set of bad pairs. The observer can test membership using only $X,Y$. Total word lengths in the usual branch are at most $(30,28,14,25,28)n$. Without the bit this already proves the vanishing-error assertion by using the branch everywhere. Restriction to smaller product alphabets preserves the average error for some choice by averaging uniform subsets.


**Flagged branch.** On a bad first-part pair use the ordinary first-part code with $l=12n$, except that $V$ is a dictionary index of the pair **among the bad pairs only**. This costs at most $(24-1/27)n$ bits in log cardinality. It also releases $2n$ bits on $A$ compared with the usual branch. Use these on the tail. Write $C=(Z,H_0)$ in equal halves and transmit
$$
A=(X,Z,H_0),\quad B'=(Y,Z),\quad J=H_0+X+Y,
\quad U=J,\quad V=X+Y,\quad W=K+(Z,J).
$$
The main sink has everything. With $K$ one reads $Z,J$ and solves for any missing message. Each point-based key sink has $Z,J$, and the last obtains $J$ from $C,V$. Tail lengths are $(6,4,2,2,4)n$. Thus the combined lengths are bounded by $(30,28,14,26-1/27,28)n$. The two branches reuse the same link alphabets since the observer sends the flag. All tuples now decode exactly. No entropy assumption about the conditional distribution on a branch is needed.

## Exact transfer for arbitrary independent keys

Use a finite nonempty loopless digraph $D$ with an independent key at each vertex. Each key has box bound 28. The encoder of $W$ and each missing-message sink have all keys in place of $K$. Replace each key sink by one per vertex $v$, demanding its own key and supplied additionally with every key other than its own and those at its out-neighbors. The graph thus records interference. All required copies are ordinary separate links.

For a key rate vector $s$ let $b_D(s)$ be the asymptotic minimum common broadcast cost with just this key side information. It is the limit of the log minimum number of broadcast words divided by $n$ at bit lengths $\lceil ns_v\rceil$. Concatenation gives subadditivity, restriction gives monotonicity and padding by uncoded bits gives continuity with Lipschitz constant one in the sum norm. Thus it is homogeneous by rational scaling and continuity. For general alphabets the same limit holds at convergent rates by rounding log sizes above and below.

**Transfer theorem.** In the source box replace $r_K$ everywhere by $b_D(s)$ and require $b_D(s)\le28$. The resulting formulas above are exact for all three regions. The deleted zero-error region for binary vector linear coding uses the same substitution with the binary linear broadcast cost. In fact this last formula holds over every fixed finite field using its own linear cost, measured in bits.

For achievability send the index broadcast through the single key port. All nodes needing the old key already know the key tuple, and every new key sink recovers the broadcast before decoding its own message. The constructions work for every broadcast value, regardless of distribution. In the usual branch the bad event depends only on the two independent source words. Approximate limiting broadcast lengths by padding the number of network uses with $o(n)$ extra uses at boundary points.

### Converse and an error bound

Let $M$ be the product of key alphabet sizes. In the confusion graph two key tuples are adjacent if some receiver sees identical known keys but requires different answers. Let $\alpha$ be its independence number and $R=M/\alpha$. This graph is vertex-transitive by independent permutations of alphabet letters. A greedy cover by images of a maximum independent set uses at most $\lceil R(1+\ln M)\rceil$ images, since a random image covers fraction $1/R$ in expectation of any remaining set. Taking first covering indices gives a broadcast and any broadcast needs at least $R$ words. Thus $\log_2 R/n$ has the same limit as the broadcast rate. Fixing $C,X,Y$ with at least average success gives $(1-\epsilon)R\le N_W$ where $N_E$ denotes the alphabet size of word $E$. This also holds with the helper because its value is fixed by $X,Y$.

With the helper deleted we claim the stronger finite-block inequality
$$
\eta^3 N_C^2N_X^2N_Y^2R^3\le N_A N_{B'}N_U^2N_VN_W^3,\qquad
\eta=\max(0,1-\epsilon(1+\min(N_X,N_Y))).
$$
Here $\epsilon$ is joint error. Suppose $N_Y\le N_X$. Discard every tuple for which the pair $(c,x)$ has **any** $y$ on which the main sink fails. Main decoding is independent of the keys and the discarded fraction is at most $\epsilon N_Y$. Also discard all other failing tuples. The other ordering exchanges the roles. Retained pairs can now be crossed within a fixed $c$ without losing main decoding, even if the new tuple fails at other sinks.

Fix a key tuple $k$ and word $w$. In the retained fibre let $m_k$ count triples and $a_k,b_k,c_k$ count distinct $A,B',C$ values. For each fixed $c$ the $t_c$ surviving pairs form a matching by the missing-message demands. Their $A$ and $B'$ projections each have size $t_c$ by main decoding on crosses. The completed rectangles are disjoint across $c$ for the same reason. Hence $\sum t_c^2\le a_k b_k$, so $m_k^2\le a_k b_k c_k$. The missing-$C$ demand gives $m_k\le N_XN_Y$.

At fixed $w,A,U$ the keys appearing are independent in the confusion graph by the key demands. Counting similarly at the other two sinks gives
$$
\sum_k a_k\le\alpha N_A N_U,\quad
\sum_k b_k\le\alpha N_{B'}N_U,\quad
\sum_k c_k\le\alpha N_C N_V.
$$
Multiply the two bounds on $m_k$, take cube roots and apply Hölder over $k$. Sum over $w$ and use the retained mass $\eta N_CN_XN_Y M$ as a lower bound. Cubing and cancelling proves the inequality. In particular a positive normalized violation $\Delta$ of the log inequality with $\eta$ omitted forces
$$
\epsilon\ge(1-2^{-n\Delta/3})/(1+\min(N_X,N_Y)).
$$
At zero error this gives the asserted cut bound. For linear codes at zero error the projected key sets at fixed observations are affine spaces when nonempty, with independent direction spaces. The largest independent linear subspace has codimension exactly the minimum linear broadcast length in symbols by kernels and quotient maps. Use its cardinality in place of $\alpha$ throughout, including the bound from fixing the three non-key messages.


### Attaining the deleted facet

It remains to attain the cut for a single key word. It is enough to achieve the four points obtained by decreasing just one coordinate of the box corner by $\delta/2$ for $C,X,Y$ or $\delta/3$ for $K$. The region is their downward convex hull: every feasible vector has weighted deficits summing to at least $\delta$, so a convex combination of these deficits fits below its deficits. Time sharing and restricting individual alphabets suffice.

Combine $\delta$ copies in rate units of the original Peng–Wu parameters $(26,24,12,21,24)$ with a code of parameters
$$
(2L+h,2L,L,2L-h,2L),\quad L=14-12\delta,\quad h=2-2\delta.
$$
These add to the required capacities. For the latter code at its full corner use the ordinary code on $L-h$ units of $X,Y$ and the flagged tail code on $h$ units. For the former use [Peng–Wu, Section 5, Table 3](https://hexagonmath.org/pdf/2612.08517v1#page=7). Specifically the four block lengths $2,2,2,3$ lose one symbol of the indicated source relative to their corner $(24,12,12,24)$ per use. Their formulas also work over arbitrary fields. The words $L_0=P+X_P$, $R_0=Q+Y_Q$, $J=H+X_H+Y_H$ recover missing terms by subtraction. The sum on $U$ is decoded with one summand known. In the reduced-key case the extra public symbol $Z_A+Z_B+J_1$ is decoded with two terms known. Padding and masking use addition at encoding and subtraction at decoding. Thus no characteristic restriction is needed. Rational scaling uses common multiples of block lengths. For a field of size $q$ implement the integral symbol blocks with the number of symbols per bit budget rounded down in whole blocks, rescaling by $\log_2 q$ and taking closure. This proves all achievability claims.

## A nearly linear loss against every single field

This construction uses complementary fitting matrices in the interference convention of [Ganz, One extra symbol in linear index coding, Section 8](https://hexagonmath.org/abs/2612.03015v1) and [Zhou, Sperner Capacity, Graph Orientations, and the Mycielski Construction, Sections 7–8](https://hexagonmath.org/pdf/2612.08462v1). Related context is the characteristic separation of Lubetzky and Stav, *Nonlinear index coding outperforming the linear optimum*. We include the argument to control arbitrary block lengths and the choice of field in the network.

Let $q$ be a power of two, $r=q^2-1$ and $m>r$. On the $r$-subsets of $[m]$ use a bidirected graph $G$ with arcs between distinct sets when their intersection size is **not** $q-1$ modulo $q$. Let $D$ be the disjoint union of $G$ and its loopless complement on separate copies. Write $v=\binom mr$ and $d=\sum_{j=0}^{q-1}\binom mj$.

A scalar fit is a matrix with diagonal ones and zeros at arcs. Over characteristic two,
$$
\binom{|S\cap T|}{q-1}\pmod2
$$
fits $G$ by Lucas's theorem, with rank at most $d$ by subset incidence factorization. For the complement the natural polynomial
$$
\prod_{j=1}^{q-1}(|S\cap T|-(r-jq)).
$$
has diagonal value $q^{q-1}(q-1)!$ which can vanish at odd primes. Accordingly one needs a different normalization. Use instead the polynomial
$$
P(x)=\binom{(x+1)/q-1}{q-1}.
$$
Here we require only coefficients in the binomial basis over $\mathbb Z[1/q]$. To see this, for every odd prime $l$ and integer $x$, the upper argument belongs to $\mathbb Z_l$. By continuity and density of nonnegative integers, its binomial coefficient lies in $\mathbb Z_l$. Thus every integer evaluation lies in $\mathbb Z[1/q]$, and the forward differences at zero do too. The expansion in $\binom{x}{j}$ consequently reduces at every odd prime. At $x=r$ the value is one, and at $x=r-jq$ for $1\le j<q$ it is zero. Each binomial matrix factors through $j$-subsets, giving rank at most $d$.

For any field one of the two graphs therefore has a scalar fit of rank at most $d$. Every width-$b$ fit of the other graph has rank at least $bv/d$. Indeed scaling its blocks entrywise by the scalar fit gives the block identity. A rank-one summand of the scalar matrix acts by row and column scalings, so the rank increases by a factor at most $d$. A linear broadcast gives a fit by composing with the individual decoding maps, since exact recovery of a linear demand from linear observations factors through their image. Conversely factoring a fit gives a broadcast. Thus every single-field vector linear broadcast on $D$ has normalized cost at least $v/d$, even if the field is chosen separately at each block length.

Unrestricted broadcasting costs at most $2d$ by using binary and ternary fits on the two parts and converting alphabets in long blocks. At the saturated non-key corner the available broadcast rate is $28-\delta/3$ at deletion. The ratio of the unrestricted equal key rate to the best single-field vector linear equal key rate is therefore at least $v/(2d^2)$. For fixed $q$ and growing $m$ the exponent relative to $N=2v$ tends to $1-2/(q+1)$. Choosing successively increasing powers of two and sufficiently large $m$ gives $N^{1-o(1)}$. The trivial uncoded bound limits the exponent to one.

By Zhou's Theorems 8.1 and 8.3 any fixed number of generalized Mycielski lifts preserves this exponent, since the upper cost grows by at most one per lift and the base remains induced. More precisely for a key digraph of broadcast rate $\beta$ the equal-key jump at saturated non-key rates is $\delta/(3\beta)$. For the $j$-level lift of the directed shift graph on pairs $(i,k)$, $1\le i<k\le p$, with arcs $(i,k)\to(k,l)$ and $p\ge3$, this is $\delta/(3(2+1/j))$ by Zhou's lift formula and the base rate two. The latter follows also from the arc lower bound and assigning distinct projective-line labels to the $p$ indices over a large finite field, with the encoding direction at $(i,k)$ labelled $i$ and decoding kernel labelled $k$.
