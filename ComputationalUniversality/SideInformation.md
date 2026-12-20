# Communicating a retraction with side information

One fixed geometric problem has three distinct message costs. Two messages suffice with arbitrarily small worst-case error. Three are necessary and sufficient for zero error almost surely on each input. Deterministic Borel protocols need countably infinitely many. For every block length $n$, the smallest alphabet giving arbitrarily small error is exactly $2^n$, and the smallest giving zero error almost surely is exactly $2^n+1$.

## The communication problem

Use the retraction space $\mathcal R$, observations $P,Q$ with continuous sections, and stream space $B=\mathbb N^{\mathbb N}$ from [the accompanying uniformization theorem](Topology.md). Fix a public parameter $r\in\mathcal R$. The sender sees a retraction $f$ and the receiver sees two retractions $h_0,h_1$. Write $x=Q(f)$ and $v_j=Q(h_j)$. For a public simple graph $G$ on $B$, the promise is

$$
x\in\{v_0,v_1\},\qquad v_0=v_1\ \text{or}\ v_0\,G\,v_1.
$$

After one message the receiver must produce an actual retraction $g$ with

$$
P(g)=P(r),\qquad Q(g)=x .
$$

In a block, the promise and the output test apply separately in each coordinate. Encoders and decoders are total Borel maps, with correctness required only on promised inputs. Alphabet sizes here are finite or countable. Public randomness means a common seed drawn from a standard Borel probability space, with maps jointly Borel in inputs and seed. Almost sure correctness is required for each fixed input separately. Small error means that for every $\epsilon>0$ a protocol of the specified size has failure probability at most $\epsilon$ on every input.

### Exact deterministic law

For a positive block length $n$, a deterministic protocol with $m$ messages exists if and only if both conditions hold.

1. The closed relation $F_{P(r)}$ of the accompanying theorem has a full Borel selector.
2. The strong power $G^{\boxtimes n}$ has a Borel coloring by $m$ colors. Distinct tuples are adjacent when in each coordinate they are equal or adjacent.

The same equivalence holds with continuous maps everywhere and discrete colors. This combines the classical [Witsenhausen side-information coloring principle](https://scl.ece.ucsb.edu/sites/default/files/publications/d03_3_0.pdf) with a separate requirement on the output witnesses.

**Proof.** Use a continuous section of $Q$ for all inputs. On diagonal side information $(x,x)$ feed the same stream in every coordinate and read the first output. This yields a rule for the parameter, equivalent to a selector by the accompanying theorem. The encoder on the section is a coloring, since adjacent tuples can give the receiver identical side information but require different output observations. Conversely send the color. Among at most $2^n$ candidate tuples choose the first of matching color, with a fixed default index. The choice uses finitely many comparisons in a discrete alphabet, so it is continuous for a continuous coloring even when candidates coincide. Apply the witness rule to each chosen stream lifted through the section of $Q$. This proves both assertions.

In particular, for the empty graph and varying $r$, existence even with countably many messages is $\boldsymbol\Sigma^1_2$-complete and equivalent to existence with one. We now fix $P(r)$ to be the all-ones stream, so there is a continuous witness rule. All hardness below persists with just this one parameter.

## Sharp separation on the shift graph

Let $X$ be the closed space of strictly increasing streams and $S$ the deletion of the first entry. Join $x\in X$ to $Sx$, leaving other streams isolated. The first entry gives a continuous countable coloring. There is no finite Borel coloring by the Galvin–Prikry theorem, since a homogeneous infinite set would contain both a sequence and its tail in one color. See also [Todorčević and Vidnyánszky, Theorem 1.3](https://arxiv.org/pdf/1710.05079#page=3). In fact, with the graph restricted to a variable closed subset of $X$ and all remaining points isolated, existence of a finite deterministic Borel protocol is $\boldsymbol\Sigma^1_2$-complete by that theorem. For each fixed $n$ the same holds by embedding one coordinate and taking products of colorings. Even bounded interaction with finite alphabets cannot yield a deterministic Borel solution for the full shift graph. The sender could send its finite table of responses at every possible history, after which the receiver could simulate the interaction.

### Arbitrarily small error

Give each natural number an independent uniform label in $[0,1]$. On a stream send the parity of the position of the smallest label among the first $L$ entries, breaking ties by earliest position. Along a shift edge the two positions have opposite parity whenever the minimum among the combined $L+1$ labels lies in the overlap. The collision probability is therefore at most $2/(L+1)$. The receiver chooses a matching candidate and applies the continuous rule. Sending one bit per coordinate yields error at most $2n/(L+1)$ by the union bound. For a fixed seed the parity test on streams is continuous.

Conversely fix the same shift edge as the side information in every coordinate. The $2^n$ candidate tuples require disjoint sets of outputs. For each seed at most $m$ of them can succeed with $m$ messages. Averaging gives worst-case error at least $1-m/2^n$. This proves the exact small-error threshold.

The random source matters. With any finitely supported seed and any finite alphabet, the combined encoder table is a finite Borel coloring and has a monochromatic edge. At common side information the two success probabilities sum to at most one. For countably supported seeds truncate to a finite set of mass at least $1-\delta$. Worst-case error is at least $(1-\delta)/2$ for every $\delta>0$. This argument also applies in blocks by fixing the other coordinates.

### Zero error almost surely

**Odd cycles give the matching upper bound.** Put $q=2^n+1$. We construct a random Borel map $\phi$ to the cyclic group of order $q$ such that, for each shift edge, the values differ by $\pm1$ almost surely. Give the natural numbers independent fair bits and read them along the stream. Mark each occurrence of a one followed by $q$ zeros at its starting position. For any fixed increasing stream there are infinitely many marks almost surely by independence on disjoint blocks. Successive marks have distance at least $q+1$.

Let $d$ be the strictly positive distance to the next mark, and $b$ the gap from that mark to the following one. If these do not exist use a default value. For $d\ge q$ put $\phi=d\bmod 2$, viewed in the cyclic group. For $1\le d<q$ use vertex $d$ of a fixed walk of length $q$ in the cycle from vertex $b\bmod 2$ at time zero to vertex one at time $q$. Such walks exist. From one go once around the cycle, and from zero take the edge to one followed by backtracking pairs. This definition is jointly Borel. Under one shift the distance decreases by one until the mark is reached. At the mark the new strictly positive distance is $b$, so the assigned value is precisely the time-zero endpoint. Thus every step goes to a neighbor, including the transition at $d=q$.

Send the single residue
$$
\sum_{j=0}^{n-1}2^j\phi(x_j)\pmod q .
$$
At fixed side information the finitely many relevant edge conditions hold simultaneously almost surely. Distinct candidate tuples differ in residue by a signed sum of distinct powers of two. The largest term dominates all smaller ones, and the absolute value is at most $2^n-1<q$. The residue therefore identifies the tuple uniquely. The continuous witness rule completes decoding.

**Why $2^n$ fails.** Suppose it sufficed with zero error almost surely. In the last $n-1$ coordinates fix one edge and allow both endpoints independently. For each first stream $x\in X$ and seed $\omega$, form the set $A_x(\omega)$ of messages sent for the $2^{n-1}$ resulting tuples using the section of $Q$. For each edge $x\,G\,y$ the two sets are complementary halves of the alphabet almost surely. Indeed all $2^n$ output requirements at the common side information hold simultaneously outside a finite union of null sets, and hence all messages differ.

Fix one message and let $b_x$ be its membership indicator in $A_x$. Thus $b_y=1-b_x$ almost everywhere on each edge. Choose a countable generating algebra of seed events. The sequence

$$
\left(\int_E (2b_x-1)\,d\Pr\right)_E
$$

is Borel in $x$, changes sign across every edge, and is never identically zero. Otherwise uniqueness of finite signed measures on a generating algebra would force $2b_x-1=0$ almost everywhere. The sign of the first nonzero entry is now a Borel two-coloring, a contradiction. This proof needs no common conull set for all edges. It also shows that on any Borel graph in the same model, almost sure two-message transmission in one coordinate implies deterministic Borel two-message transmission.

## Tensor amplification and uniformity

Fix any finite collection of promised block inputs. Replace real labels by a uniform permutation of the finitely many symbols occurring in the relevant windows. Each parity comparison has the same distribution as before. For a true tuple $x$ and a candidate $y$ define the diagonal matrix $D_{x,y}$ indexed by these permutations, with entry one exactly when the two parity vectors coincide. For normalized rank $\rho$ (rank divided by matrix size),

$$
\rho(D_{x,x})=1,\qquad
\rho(D_{x,y})\le 2/(L+1)\quad (y\ne x).
$$

The second inequality uses any differing coordinate. With $t$ independent repetitions, simultaneous agreement is represented by the tensor power. Since ranks multiply,

$$
\sum_{y\ne x}\rho(D_{x,y}^{\otimes t})
\le (2^n-1)\bigl(2/(L+1)\bigr)^t ,
$$

where distinct candidates are counted once. For $L>1$ and a collection of $M$ inputs, making the right side smaller than $1/M$ gives a single deterministic list of permutations separating every required tuple from every wrong candidate, by summing the bad diagonal fractions. Extend each permutation to a label order on all naturals. The resulting continuous encoder sends $nt$ bits.

There is a precise distinction between simultaneous finite separation and global selection. Even a fixed finite alphabet suffices on every finite collection by ordinary bipartite coloring of the finite shift forest in each coordinate. Indeed orient edges toward the tail. A finite undirected cycle would force one outgoing edge at every vertex on it, hence a directed cycle, impossible by strict increase. Yet no fixed finite alphabet works globally by a Borel rule. Tensor amplification suppresses incorrect candidates on finite tests, while passage to a single regular rule carries a further obstruction measured here by Borel coloring.

