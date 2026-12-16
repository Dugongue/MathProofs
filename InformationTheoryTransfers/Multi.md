# The exact region of nested broadcast layers on parallel links

For $K$ receivers, how much does it cost to restrict the active decoding sets to a **single decreasing chain per branch**? On parallel links the region is a polymatroid. Its rank is the expected maximum of independent exponential random variables whose means are the link capacities. On arbitrary broadcast channels the same construction gives both an outer bound on nested coding and a sharp guarantee after regularization.

### Model and theorem

Use a finite discrete memoryless broadcast channel $W$, a single encoder, independent uniform private messages, no feedback, no input cost and vanishing joint average error. Write $\mathcal C$ for the closed private capacity region, $c_i=\max_{P_X}I(X;Y_i)$ for individual capacities, and $U=\{1,\ldots,K\}$.

We use the nested unbinned trees in §6.4 of anadim's *How much private broadcast capacity can a fixed Marton construction recover?*, allowing any $K$. A finite tree starts at $U$. At a node $v$ with active set $S$, a finite random symbol $Z_v$ chooses a child with a strictly smaller active set or ends the branch. Each leaf specifies an input distribution. For a tree on $W^n$ the normalized credit for $i\in S$ is

$$
 b_{S,i}=\frac1n\sum_{v\,\colon\,S_v=S}\Pr(v)\,I(Z_v;Y_i^n\mid v).
$$

Conditioning on $v$ fixes the path up to that node. A layer of rate $0\le x_S\le\min_{i\in S} b_{S,i}$ may be split among members of $S$. **Average before taking the minimum.** Write $\mathcal N_n$ for the closed downward convex hull of the resulting private rates per use, and $\mathcal N_\infty$ for the closed convex hull over all $n\ge1$.

For $a\ge0$ let $E_i$ be independent exponentials of mean one and put

$$
 F_a(A)=\mathbb E\max_{i\in A} a_i E_i,\qquad
 P(a)=\left\{z\ge0:\ \sum_{i\in A}z_i\le F_a(A)\ \text{for all } A\subseteq U\right\}.
$$

The empty maximum is zero. The rank is monotone and submodular because each realized maximum has both properties.

**Theorem.** For every $R\in\mathcal C$,

$$
 P(R)\ \subseteq\ \mathcal N_\infty\ \subseteq\ P(c)\cap\mathcal C .
$$

On parallel links, where $X=(X_i)_i$ and receiver $i$ has marginal law $W_i(y_i\mid x_i)$, one has $\mathcal N_n=P(c)$ for **every** $n$. The outputs may be coupled given the input. More generally, $c\in\mathcal C$ implies $\mathcal N_\infty=P(c)$.

Writing $H_K=\sum_{j=1}^K 1/j$, the largest constant $\alpha$ with $\alpha\mathcal C\subseteq\mathcal N_\infty$ for every such channel is $H_K/K$. The same constant is sharp for the sum. Equal parallel noiseless binary links attain it.

### Proof

**Achievability of the tree rates.** Represent the tree by one auxiliary $Z_S$ per nonempty set, constant when inactive. Given the symbols at strict supersets of $S$, one can follow the path until $S$ is reached or excluded. Thus $I(Z_S;Y_i^n\mid (Z_T)_{T\supsetneq S})=n b_{S,i}$. Generate superposition codebooks in decreasing order of set size. For each tuple of strict superset indices and each layer index, draw a codeword independently conditional on the corresponding ancestor codewords, coordinate by coordinate using the tree law. Draw the input from the terminal distribution in each coordinate. Each receiver decodes its incident layers in this order.

Over $m$ independent superletters the true conditional information density in bits divided by $m$ converges in probability to $n b_{S,i}$ by the law of large numbers. Given the true ancestor codewords, each wrong codeword at that layer is independent of the actual output with the prescribed conditional law. Its probability of passing a threshold $m t$ is at most $2^{-m t}$ by the likelihood ratio bound. Take rates with slack and choose $n x_S<t<n b_{S,i}$ for each positive layer and incident receiver. A union bound over wrong indices, layers and receivers gives vanishing average error with the true ancestors supplied at each step, hence also by the first-error bound for successive decoding. Zero-rate symbols are known from ancestor indices and fixed codebooks. Averaging fixes codebooks and encoder randomization. Closure and time sharing give $\mathcal N_\infty\subseteq\mathcal C$.

**One distribution of orders realizes all subset constraints.** First take positive $a_i$. Draw independent clocks $T_i=a_i E_i$. Starting from $U$, remove receivers in increasing order of $T_i$. Conditional on reaching $S$, the next departure is $i$ with probability $r_i/r(S)$, where $r_i=1/a_i$ and $r(S)=\sum_{i\in S}r_i$. The holding time has mean $1/r(S)$ by exponential memorylessness. Define

$$
 x_S=\Pr(\text{visit }S)/r(S).
$$

With the root fixed at time zero, the total time that the surviving set meets $A$ is $\max_{i\in A}T_i$. Consequently

$$
 \sum_{S\,\colon\,S\cap A\ne\varnothing} x_S=F_a(A).
$$

Splitting these budgets realizes precisely $P(a)$. Connect a source to each layer with capacity $x_S$, the layer to its members with unlimited capacity, and member $i$ to the sink with demand capacity $z_i$. The least cut with members $A$ on the sink side costs $F_a(A)+\sum_{i\notin A}z_i$. Max-flow min-cut gives the claim.

On parallel links sample independent capacity-achieving inputs, using product samples for $n$ uses. At a visited set reveal the departing index and that receiver's input block. The order is independent of the inputs. Conditional on departure of $i$, its normalized information gain is $c_i$. With $a=c$ each member therefore earns at least $\Pr(\text{visit }S)(r_i/r(S))c_i=x_S$. This proves the parallel lower bound.

For general $W$ take a sequence of good block codes approaching $R$ and use $a=R$. Reveal the departing index and its **message** instead. Earlier disclosures are messages independent of $M_i$. Averaged over their values for each fixed order prefix, the gain for $i$ at its departure is at least

$$
 I(M_i;Y_i^n\mid M_{\rm earlier})\ge I(M_i;Y_i^n)\ge n(R_i-o(1))
$$

by independence and Fano's inequality. The terminal input is the original encoder output. Thus each target layer is available up to $o(1)$, and there are finitely many layers. Shrinking the allocations by these losses and passing to the limit gives $P(R)\subseteq\mathcal N_\infty$. Zero coordinates in either construction can be omitted by a constant initial transition to the positive set. If all vanish the claim is trivial.

**The converse uses increasing prices along a branch.** Fix $A$ and set $V(S)=F_c(A\cap S)$. For $i\in S$ write $d_i(S)=V(S)-V(S\setminus\{i\})$. These differences are nonnegative and increase when the surviving set shrinks while retaining $i$. With positive capacities, conditioning on the first clock departure gives

$$
 \sum_{i\in S}d_i(S)/c_i=\mathbf 1_{\{S\cap A\ne\varnothing\}}.
$$

Indeed the expected time until the last member of $A$ disappears includes the first holding time precisely when $S$ meets $A$. Thus the sum of private rates in $A$ is bounded by $\sum_S\sum_{i\in S} d_i(S)b_{S,i}/c_i$.

For each $i$ follow a random branch until it leaves. The price starts at zero before the root, and rises to $d_i(S)$ at each incident node. Expand each price as the sum of its nonnegative increments. Conditional on reaching a node $v$, the expected remaining normalized information credit for $i$, including this node, is at most $c_i$. Indeed, the chain rule for the remaining path symbols and data processing bound it by $I(X^n;Y_i^n\mid v)/n\le c_i$, using memorylessness. Multiplying this conditional bound by the increment at $v$ and summing shows that the priced credits divided by $c_i$ cost at most the expected last price for $i$.

On every branch refine any simultaneous departures, including termination, into an arbitrary order of single deletions. Diminishing returns makes each last price at most its refined deletion marginal. These refined marginals telescope to $V(U)$. This proves the subset bound. If some $c_i$ vanish, apply the same upper argument to the positive budgets $c_i+\varepsilon$ and use continuity as $\varepsilon\downarrow0$. The upper bound passes through convexification and closure.

**Sharp fraction.** For $|A|=m>0$, symmetry and convexity in $a$ permit averaging over all permutations within $A$ to obtain

$$
 F_a(A)\ge \frac{\sum_{i\in A}a_i}{m}\,\mathbb E\max_{1\le i\le m} E_i
 =\frac{H_m}{m}\sum_{i\in A}a_i.
$$

The last identity sums the successive mean holding times. Since $H_m/m$ decreases with $m$, the vector $(H_K/K)R$ belongs to $P(R)$. On equal unit links the full sum capacity is $K$ and the nested sum is $H_K$ by the rank formula. This proves both sharpness statements.

### Scope and relation to prior work

The cited §6.4 gives the equal-pipe examples $3/4$ and $11/18$ for two and three receivers. Here the same mechanism yields the full private region for arbitrary unequal parallel links. For example, capacities $1,2,3$ give a total nested rate $6-2/3-3/4-6/5+6/11=2593/660$ by inclusion-exclusion. In general the regularized guarantee allows arbitrarily large superletters and gives no effective bound on the length needed. It does not settle the one-letter guarantee for four or more receivers, or constrain unrestricted Marton coding. For background on superposition and message splitting see [Romero and Varanasi](https://arxiv.org/abs/2011.04745).

The accompanying Lean proof addresses the finite optimization behind the converse. For any normalized monotone submodular reward $w$, replace $V(S)$ by the expected integral of $w$ on the surviving set until extinction. The same first-departure equation has right side $w(S)$, and integrating over a common realization of all clocks preserves diminishing returns. The marginal prices cover every layer exactly. Conversely any prices covering $w(S)$ earn at least $V(U)$ in expectation under the inverse-capacity order when charged at departure. Some order therefore earns at least this much. The Lean theorem `nested_minimax` proves that least worst-case price directly by finite recursion. The channel coding arguments, exponential representation and region theorem above are written proofs.
