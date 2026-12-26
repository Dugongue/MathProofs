# Finite dependence, the Markov property and periodic lines

## Results

Let $X=(X_z)_{z\in\mathbb Z^d}$ be a stationary random field on a finite alphabet $A$, $d\ge1$. Suppose it is $k$-dependent, meaning that restrictions to sets at sup-norm distance greater than the nonnegative integer $k$ are independent. Suppose also that it has the Markov property of finite range $r\ge1$. Thus for every finite $D$, the conditional law in $D$ given all exterior sites depends only on the sites of $D^c$ at sup-norm distance at most $r$ from $D$. This is a finite-set property. We make no assumption of positivity, symmetry, or full support on an ambient shift.

Write $S$ for the topological support of the law, so that a configuration belongs to $S$ precisely when all its finite restrictions have positive probability.

**Theorem 1.** For every nonzero $v\in\mathbb Z^d$, there is a configuration in $S$ invariant under the shift by $v$. The configuration may depend on $v$.

**Theorem 2.** Given $x\in S$, a coordinate direction, a slab of $h\ge 1$ consecutive layers normal to that direction, and any integer $p\ge h+k$, there exists $y\in S$ agreeing with $x$ on the **whole slab** and periodic with period $p$ in that direction. Here and below a period need not be a least period.

**Corollary.** No stationary finitely dependent finite-range Markov random field on a finite alphabet can be supported on proper colorings of $\mathbb Z^d$. In fact no observation by a fixed finite-window rule can be a proper coloring. More generally, for any finite graph $H$ without loops there is no such field supported on $\operatorname{Hom}(\mathbb Z^d,H)$. Indeed a configuration fixed by a coordinate shift has equal values at the ends of an edge. A finite-window equivariant observation maps a support point to a support point by continuity, and preserves any shift fixing that point.

These results give negative answers to parts (1) and (2) of [Chandgotia and Thorat, Question 9.5](https://arxiv.org/pdf/2605.02226v2#page=63), since a nearest-neighbor Gibbs measure has the finite-set Markov property. For part (3) the same exclusion holds for **every finite simple graph**, and more generally every finite loopless graph. If loops are permitted, a loop is necessary and sufficient for a Markov law supported on the homomorphism shift, by taking the constant field. The latter is also a Gibbs law if additional hard constraints fixing that symbol are permitted. This observation does not assert full support or finite interaction energies on every edge of a prescribed graph. We do not treat countably infinite alphabets.

Theorem 2 gives dense points periodic in any one prescribed direction. For $d>1$ this alone is weaker than periodicity under a finite-index subgroup as asked in Question 9.6 of the same paper.

## A finite-rank argument on the line

For a stationary process $Y$ on a finite alphabet $B$, put $p(w)=\Pr(Y_1\cdots Y_{|w|}=w)$ for each word, including $p(\varnothing)=1$. Its word matrix has rows

$$
R_u=(p(uw))_{w\in B^*},\qquad u\in B^*.
$$

Here juxtaposition means concatenation and $B^*$ includes the empty word. Suppose the real span $V$ of these rows is finite dimensional and $Y$ is $l$-dependent.

The following is a word-matrix form of the trace argument in [Holroyd and Liggett, Lemma 14 and the proof of Proposition 3](https://arxiv.org/pdf/1403.2448#page=19). We include the argument for arbitrary words and periods.

For each word $a$ define $T_a R_u=R_{ua}$, extending linearly. This is well defined: on a row it selects the coordinates indexed by words $aw$, so all linear relations persist. Composition appends words in order of application. Put $T=\sum_{b\in B} T_b$ and let $e$ denote evaluation at the empty word. Then

$$
T R_\varnothing=R_\varnothing,\qquad eT=e,\qquad
T^j R_u=p(u)R_\varnothing\quad(j\ge l).
$$

The first two identities follow from stationarity and summing the last symbol. For the third, summing over a gap of length $j$ separates the words $u$ and $w$ by at least $j+1$ sites, giving the product $p(u)p(w)$ in the $w$ coordinate.

In particular $T$ fixes $R_\varnothing$ and acts nilpotently on $\ker e$. Consequently $\operatorname{tr}(T)=1$. Some $T_b$ has nonzero trace. Since no power of that operator can vanish, the words $b^n$ have positive probability for every $n$. In detail, if $p(b^n)=0$ then every word containing it has probability zero by stationarity, implying $T_b^n=0$. Thus the support of $Y$ contains a constant sequence.

For every word $u$ of positive probability and every $j\ge l$,

$$
\sum_{w\in B^j}\operatorname{tr}(T_{uw})
=\operatorname{tr}(T^j T_u)
=e(T_u R_\varnothing)=p(u)>0.
$$

The middle identity uses $T^j z=e(z)R_\varnothing$. Some $T_{uw}$ therefore has nonzero trace, and all powers of $uw$ occur with positive probability by the same argument. When $u$ is nonempty, the bi-infinite repetition of $uw$ belongs to the support. This proof does not need entrywise positivity of the traces.

## Finite rank from a tube

Fix a finite nonempty window $W\subset\mathbb Z^d$ and a nonzero vector $v$. Observe the line process

$$
Y_i=(X_{iv+w})_{w\in W},\qquad i\in\mathbb Z.
$$

It is stationary and finitely dependent since $W$ is finite. We claim that its word matrix has finite rank. The key is to condition on the **outside** of a tube of fixed width and then to cut that tube across its middle.

Write $D=W+[-k,k]^d$ using integer points and for $n\ge 1$ put

$$
U_n=\bigcup_{i=-n}^{n}(iv+D).
$$

Condition on any pattern of positive probability on the exterior $r$-boundary of $U_n$, meaning $\{z\notin U_n: \operatorname{dist}_\infty(z,U_n)\le r\}$. Every observation site for $-n\le i\le n$ is at distance greater than $k$ from this boundary. Finite dependence preserves their **joint law** under this conditioning.

Choose a coordinate $s$ with $v_s\ne 0$ and put $a(z)=\operatorname{sign}(v_s)z_s$. Take an integer $b>r+\max_{z\in D}|a(z)|$. Split $U_n$ into the three parts

$$
L_n=\{a<-b\},\qquad C_n=\{|a|\le b\},\qquad F_n=\{a>b\},
$$

with the intersection with $U_n$ understood. The size of $C_n$ is bounded independently of $n$. Indeed $iv+D$ can meet that strip only if $|i|\,|v_s|\le b+\max_{z\in D}|a(z)|$. Negative-time observations lie in $L_n\cup C_n$ and nonnegative-time observations in $C_n\cup F_n$.

Under the boundary conditioning, the variables in $L_n$ and $F_n$ are conditionally independent given $X_{C_n}$. To see this, the exterior $r$-boundary of $L_n$ lies in $C_n$ and the already fixed exterior boundary of $U_n$, since $F_n$ is too far away. Apply the finite-set Markov property to $L_n$ and the tower property of conditional expectation.

For all $u,w$ of lengths at most $n$, place $u$ immediately before time zero and $w$ starting at zero. Their joint probability is $p(uw)$ by stationarity and is unchanged by the fixed exterior condition. Given the central pattern as well, the two events are independent. Thus the submatrix indexed by these words is a sum of at most $|A|^{|C_n|}$ rank-one matrices, one per positive-probability central pattern, using its conditional weight and the two conditional probabilities. The bound is uniform in $n$. It bounds every finite submatrix, hence the dimension of the row span, since finitely many independent rows can be distinguished on finitely many columns.

## Passing from a window to the whole field

For each $W$ the constant sequence result gives a configuration of $S$ with $x_{iv+w}$ independent of $i$ for every $w\in W$. Indeed the map from fields to the observed process is continuous, and its image of $S$ is exactly the support of the process by compactness. These are nested nonempty closed conditions as $W$ increases along an exhaustion. Compactness proves Theorem 1.

For Theorem 2 take $v$ the chosen coordinate unit vector and $W$ a finite subset of the transverse coordinate plane. Now the line process is $k$-dependent regardless of the width of $W$, since displacement along $v$ alone separates the sites. The $h$-word seen in the given slab of $x$ has positive probability. Take $j=p-h$ in the trace identity. Lift the resulting periodic line to $S$, aligning the word with the given slab by a translation. The closed conditions of agreement there and period $p$ on $W+\mathbb Z v$ again have the finite intersection property as $W$ increases. This yields the claimed $y$.

## Scope and the Cartesian product example

The paragraph after Question 9.5 in [Chandgotia and Thorat, version 2, pages 63–64](https://arxiv.org/pdf/2605.02226v2#page=64) asserts existence for certain Cartesian products. Under finite-set Markov and finite-dependence definitions this assertion conflicts with Theorem 1. For instance take both factors equal to $K_4$. The hypothesis on the two lines holds by the [1-dependent 4-coloring of Holroyd and Liggett](https://arxiv.org/abs/1403.2448), but the Cartesian product graph is finite and loopless. The direct array $(Y_i,Z_j)$ from two independent line colorings does respect the Cartesian product edges. It repeats its first coordinate at arbitrarily distant sites in the same column, so is not finitely dependent. The tube proof excludes other constructions as well under the stated hypotheses.

Theorem 1 also works for a finite-alphabet invariant field on a countable group $G$ and any element $v$ of infinite order. Use left shifts, finite dependence across $E,F$ whenever $EK\cap F=\varnothing$ for a fixed symmetric finite $K$ containing the identity, and a finite-set Markov boundary $ED'\setminus E$ for a symmetric finite $D'$ containing the identity. Use the observations on $v^iW$ and the tube pieces $v^iD$ with $D=WK$. If $v^iDD'$ meets $v^jD$ then $v^{j-i}\in DD'D^{-1}$, so all such differences $j-i$ have absolute value at most some $b$. Take the union of the tube pieces with $|i|\le b$ as the central set, and assign the remaining sites by the sign of the index of a piece containing them. The two signs cannot overlap or interact outside the central set. This proves the same rank bound. The observed process is finitely dependent by the same finite-difference observation with $K$ and $W$, so the constant sequence argument and compactness apply unchanged.
