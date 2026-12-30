# Exact zero-error schedules after inverting one fixed integer

Write $\mathbb N=\{0,1,\ldots\}$. For a finite list of nonempty finite simple graphs write $G[a]$ for the strong product with $a_i$ factors of type $i$, and $|a|=\sum_i a_i$. Use one vertex for the empty product. With $\alpha$ denoting independence number and $\Theta$ Shannon capacity, impose the common capacity identity
$$
\Theta(G[a])=K^{|a|}\qquad(a\in\mathbb N^d),\quad K\in\mathbb Z,\quad K\ge2.
$$
Put $S=\{a: \alpha(G[a])=K^{|a|}\}$ and
$$
L_B(M)=\{a\in\mathbb N^d: \text{ for some }k\in\mathbb N,\ B^k a\in M\}.
$$

**Theorem.** There is an absolute effective integer $B\ge2$, independent even of $d$, such that for every computably enumerable additive submonoid $M\subseteq\mathbb N^d$, $d\ge1$, one can effectively construct connected graphs as above and $K$ with
$$
L_B(S)=L_B(M).
$$
More precisely, for every $a\in M$ all sufficiently large integer multiples of $a$ belong to $S$, with threshold depending on $a$. For every $a\in S$ of length $n>0$, $R^{2n}a\in M$ for a power $R$ of $B$ fixed throughout this construction.

Consequently the possible $L_B(S)$ are **exactly** the computably enumerable additive submonoids $M$ satisfying $Ba\in M\Rightarrow a\in M$. Indeed the one-shot test for $S$ is finite and independent sets concatenate. The other direction follows from the theorem.

This addresses [Shah's Question 1](https://hexagonmath.org/pdf/2612.11774v1#page=17) up to localization. It retains divisibility by every prime outside a fixed finite set. No equality $S=M$ is claimed. In fact membership of an arbitrary computably enumerable monoid need not even be decidable.

## Graph input

We use the transfer lemma of *Which proportions of finitely many channels attain Shannon capacity?*, §§1, 4–5 ([ShahCone30.md](../AttainmentDirectionsAndRealization/ShahCone30.md)), extending the binary construction of [Shah, §§5–7](https://hexagonmath.org/pdf/2612.11774v1) from the finite matrices of [Goel, Lemma 3](https://hexagonmath.org/pdf/2612.07224v1). Here is the precise input. Use tiles with $d$ colors and allowed triples of center, right and upper tiles. Ensure each color centers an allowed triple by adding an auxiliary tile per color with right neighbor forbidden to center any triple. These extra tiles have zero projection in the model below by summing forbidden products.

The transfer gives connected graphs with the common capacity identity. Every periodic tiling on a finite rectangular torus gives its exact color counts in $S$. Conversely if $a\in S$, $n=|a|>0$, there are commuting unitaries $U,V$ on a complex space of dimension $nR^{2n}$ and a partition of unity by orthogonal tile projections $P_t$. The three partitions $P_t,UP_tU^*,VP_tV^*$ commute with one another and forbidden triples have product zero. The rank of color $i$ is $a_i R^{2n}$. The integer $R$ is a power of an absolute integer $R_0$ because the port symbols are encoded bitwise using the same matrix pair factors for each bit. Take $B=\max(2,R_0)$ (if $R_0=1$, allow the zeroth power). The transfer itself places no constancy condition on colors.

We count colors along the computation, using a determinant to retain total multiplicities. Averaging frequencies alone can lose this information.

## Tiles

Superscripts $+$ and $r$ denote the next row and right neighbor. The row label contains a program state, branch, visible color $i$, trigger $c\in\{0,1\}$ and clock multiplier $\mu$. Enforce equality of labels to the right. Visible colors and triggers are freely selectable on every row, including halt. Above a row require the prescribed successor state. Each carry uses its own tile coordinate.

Use two disjoint modes, constant across both neighbors, with parameters $(l,p)=(2,3)$ or $(5,7)$. Use a finite counter program with nonnegative integer counters, increments, guarded decrements, tests for zero, finite choices and state changes. This suffices for enumeration by coding two stacks as integers with nonzero digits in fixed base, using unit transfers via scratch counters for multiplication, addition and division with remainder. A unique halt state resets the program to its initial state.

Hidden bit tracks $u_0,\ldots,u_d$ are constant vertically. We first describe the intended scalar computation on their averages. Guess $q>0$ by performing rounds until choosing to stop. On each round add the average of each track to a corresponding test accumulator and subtract a guessed bit. Count rounds and guessed ones $p_j$ separately. Test all accumulators for zero after these rounds. Then check
$$
p_0>0,\qquad p_j=b_j p_0\ (1\le j\le d),\qquad b\in M\setminus\{0\}
$$
by integer division and waiting for the prescribed vector in the enumeration. Only acceptance permits entry to halt, with arbitrarily many idle steps before entry.

The following finite triple rules implement the program.

* Represent counter $m$ by a bit $z$ of intended average $l^{-m}$. Require $z^+=\lambda z+h^r-h$ with $\lambda=1/l,l,1$ for increment, decrement or preservation. Require $z=1$ for zero and $z+z^r\le1$ for positivity. Reset with $z^+=1$ at halt.
* A test accumulator bit has update $z^+=z+u_j-\epsilon+h^r-h$ on a round with guess $\epsilon$, is copied otherwise, tested by $z=0$, and reset with $z^+=0$ at halt.
* For $j=1,\ldots,d$ a separate count bit $t_j$ must be zero at halt. At **every** step including the one leaving halt use
$$
t_j^+=t_j+1_{i=j}u_0-c u_j+h^r-h.
$$
Use integer carries from $-4$ to $4$ for these and the test accumulators.
* A clock $s$ takes integer values from 1 through $lp$. Away from halt impose $s^+=\mu s+h^r-h$ with $\mu=l$ or $1/p$. At halt there is no clock constraint on the next row. For clock and counter carries use $(lp)^{-1}\mathbb Z\cap[-1,l]$.

## Periodic witnesses

Fix $b\in M$ nonzero. Choose $q=l^m>|b|$ and hidden averages $w_0=1/q,\ w_j=b_j/q$. Realize $q$ rounds with guesses $\lfloor kw_j\rfloor-\lfloor(k-1)w_j\rfloor$ at round $k$. Test accumulators stay in $[0,1]$ and return to zero. The program accepts. Using idle steps choose total height $|b|l^a$ for some sufficiently large $a$, starting at halt and stopping just before the next halt. Repeat $l^a$ copies of any color word of counts $b$. Trigger precisely at the last letter of each copy. Starting from zero, the scalar count registers accumulate $1/q$ per corresponding letter and subtract $b_j/q$ at each trigger. They stay in $[0,1]$ and return to zero after each copy. Choose clock average $lp$ immediately after halt, multiply by $l$ when at most $p$ and divide by $p$ otherwise. This stays in $[1,lp]$.

Represent each scalar $v$ by the horizontal sequence $\lfloor(k+1)v\rfloor-\lfloor kv\rfloor$. For $v'=\lambda v$ use carry $\lfloor kv'\rfloor-\lambda\lfloor kv\rfloor$, between $-1$ and $\lambda$. For the additive rules take the floor of $kv'$ minus the specified combination of floors for the old values, using $k$ times each integer constant. The linear terms cancel, so the discrepancy is at most four. Differencing verifies the local rules. Positive counters have no adjacent ones. A common horizontal period $L$ exists with prime factors only in $\{l,p\}$ by clearing all row denominators, because the carries are periodic too. The tiling gives $l^a L b\in S$. The two modes therefore give coprime successful multipliers. Their nonnegative combinations include every sufficiently large integer, by considering residues modulo the first multiplier. The case $b=0$ is automatic.

## Reading a closed path

Apply the converse graph input to an exact schedule $a$. Write $W=V^*$ and let $\mathcal E$ be Cesàro averaging of conjugation by $U$. In an eigenbasis of $U$ this drops entries between distinct eigenvalues. It preserves order and commutes with conjugation by $W$. Represent a tile coordinate by its diagonal operator in the tile partition. A right displacement conjugates by $U$, an upward displacement by $W^*$.

Let $L_j$ be the projections for the different row labels, including modes. They commute with $U$ and thus with every averaged coordinate. A right carry difference averages to zero, including after right multiplication by a label projection. Local identities and inequalities hold by joint diagonalization of the three partitions. In particular, writing $X_h$ for averaged hidden tracks, these commute with $W$ by vertical constancy. No commutativity among the $X_h$ is needed.

Consider a cyclic list of labels $j_0,\ldots,j_{r-1}$ with
$$
\operatorname{tr}(W L_{j_{r-1}}\cdots W L_{j_0})\ne0.
$$
It has one mode and obeys the control transitions. Indeed the successor projection $L'$ required at label $j$ satisfies $L_j\le W^*L'W$, and cyclic rotation does not change the trace.

Such a list must visit halt. Otherwise, for the positive definite averaged clock $C$, the rule gives $C W L_j=\mu_j W L_j C$. The displayed product intertwines $C$ with a scalar multiple by $\prod_j\mu_j$, counting occurrences. That scalar differs from one by unique factorization, so all diagonal entries in an eigenbasis of $C$ vanish, a contradiction.

Rotate to start at halt and project again on the same label at the end. This preserves the nonzero trace since the rightmost factor is that projection. Choose an initial vector giving nonzero output. Following successive translations $W$ and projections gives a nonzero vector at every position, including the final halt.

Consider any consecutive halt-to-halt segment in this path, counting the departing halt but excluding the arriving halt. After reset each averaged counter has eigenvalue one on the current vector. Its update at nonhalt labels gives $Z W L_j=\lambda W L_j Z$ for the averaged counter $Z$, and the next label projection commutes with $Z$. Thus the eigenvalue is $l^{-m}$ for the actual counter value $m$. The zero guard forces eigenvalue one, and the positivity guard forces at most $1/2$ by averaging. All program decisions about counters are therefore valid.

For an averaged test accumulator $A_h$ the current vector $\eta$ after $k$ rounds satisfies
$$
A_h\eta=(k X_h-p_h^{(k)} I)\eta
$$
where $p_h^{(k)}$ counts the guesses equal to one. This starts at zero after reset. The averaged update gives $A_h W L_j=W L_j(A_h+X_h-\epsilon I)$ at a round, and copy steps preserve the identity. Since $X_h$ commutes with each step and the next projection commutes with $A_h$, the identity follows by induction. At the zero guard the vector is consequently a common eigenvector of all $X_h$ with eigenvalues $p_h/q$. These persist up to the arriving halt. The accepting program certifies $p_0>0$ and $p_h=b_h p_0$ for one $b\in M$.

Finally, the averaged count bit $T_h$ starts at zero on the departing halt vector. The same induction, now including the transition leaving halt, gives at the arriving vector $\eta'$
$$
0=T_h\eta'=(m_h X_0-fX_h)\eta',
$$
where $m_h$ counts occurrences of visible color $h$ on this segment and $f$ counts triggers. Hence $m_h=f b_h$ for every $h$. In particular each segment contributes a vector of $M$ and so does the whole cyclic list.

## The determinant keeps the total counts

With commuting indeterminates $z_i$, put $D(z)=\sum_j z_{i(j)}L_j$, where $i(j)$ denotes the visible color. The preceding trace argument shows that every monomial in $\operatorname{tr}((W D(z))^r)$ has exponent vector in $M$: expand over all label lists and discard the zero traces. The formal identity
$$
\det(I-WD(z))=\exp\left(-\sum_{r\ge1}\operatorname{tr}((W D(z))^r)/r\right)
$$
follows by inserting a scalar variable before $WD(z)$ and comparing logarithmic derivatives and constant terms. Substitution of one for this scalar is valid degree by degree. Additivity of $M$ puts every exponent on the left in $M$. Its top homogeneous term is
$$
\det(-W)\prod_i z_i^{a_i R^{2n}},
$$
nonzero since $W$ is unitary. Thus $R^{2n}a\in M$, proving the theorem.

## Arithmetic consequences

For any nonzero primitive vector $v$, let $g_M(v)$ be the gcd of the positive multipliers $m$ with $mv\in M$, taking zero for the empty set. For a nonempty multiplier set its eventual membership is exactly divisibility by this gcd: a finite sublist already has the same gcd, and after division by the gcd the nonnegative sums hit every residue modulo the first reduced generator. This uses that a submonoid of a finite group is a subgroup. Adding the first generator then fills the tail.

The theorem gives the same occupied rays for $M$ and $S$. On every occupied ray
$$
g_M(v)^{(B)}\mid g_S(v)\mid g_M(v),
$$
where the superscript removes all prime factors dividing $B$. The right divisibility follows by taking consecutive large multiples of every member. The left follows by clearing the factor $R^{2n}$. Thus if all occupied ray gcds are coprime to $B$, the construction realizes the entire prescribed eventual pattern on every ray.

For example, take a computably enumerable family of pairs $(e,m)$ with $e\ge0,m>0$. Form $M\subseteq\mathbb N^3$ generated by $m(1,e,e^2)$ for these pairs. The nonnegative functional on these generators with coefficients $(e^2,-2e,1)$ vanishes precisely at index $e$. Hence the gcd at this primitive vector is exactly the gcd of all $m$ listed at $e$. If these gcds, when nonzero, are prime to $B$, all are realized simultaneously. There is no boundedness requirement. This extends the two-valued construction in *Decidable directions with noncomputable exact periods* ([Periods.md](../AttainmentDirectionsAndRealization/Periods.md)).

Equivalently, among profiles with nonzero values coprime to $B$, the realizable gcd functions on this list of rays are exactly the functions $h$ for which
$$
\{(e,m):m>0,\ h(e)\mid m\}
$$
is computably enumerable, with zero dividing no positive integer. Sufficiency follows by using this very family. Necessity follows by enumerating finite nonempty lists of successful multipliers on each ray and outputting all positive multiples of their gcds. This last criterion also shows why mere computable enumerability of the occupied directions is insufficient to describe the arithmetic.

