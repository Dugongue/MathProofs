# Noncomputable rank data in optimal matrices for one finite graph

Fix a field $k$ of characteristic different from two. A fitting matrix $M$ of block size $s$ for a finite simple graph has $s$ by $s$ identity diagonal blocks, arbitrary blocks on edges and zero blocks on distinct nonedges. Write $h_k$ for the infimum of $\operatorname{rank}M/s$. A sequence is optimal in the limit if this ratio tends to the infimum. We study simultaneous limits of ranks of prescribed block expressions divided by $s$. A subsequence with all these limits always exists for a countable list of square block polynomials.

**Theorem.** Let $K$ be any nonempty effectively closed subset of $(\{0,1\}^{\mathbb N})^d$, with $d\ge1$ finite. From a program enumerating cylinders covering exactly its complement one can construct one finite graph $G$ with a known integer
$$
 h_k(G)=\alpha(G)=D
$$
and the following observations on fitting matrices.

* There is a computable list of block polynomials indexed by cylinders $C$ for which the simultaneous limiting normalized ranks along optimal sequences are precisely $(\mu(C))_C$, where $\mu$ ranges over all probability measures supported on $K$.
* There are $d$ individual off-diagonal blocks whose limiting normalized ranks, jointly with these observations, are exactly
$$
 \left(\int \sum_{i\ge0}2^{-i-1}\omega_{a,i}\,d\mu(\omega)\right)_{a=1}^d .
$$

The same graph and observations work over all the indicated fields. The polynomial observations use only products, differences, sums and dyadic coefficients, with all intermediate products interpretable as compositions between the vertex spaces.

Consequently **every nonempty effectively closed convex subset of the unit cube occurs as the full simultaneous limit set of ranks of individual blocks**. Take its inverse image under binary expansion, a computable continuous surjection with effectively open preimages of rational open boxes. The integrals lie in the convex set, and point masses suffice to attain every point. In particular one block can have any right-c.e. number in $[0,1]$ as its largest limiting rank fraction, by using the interval from zero to that number.

There is also **one graph for which every simultaneous limiting polynomial rank vector computes a noncomputable binary sequence**. Take $d=1$ and forbid bit $e$ from equalling the output of binary program $e$ on input $e$ whenever it halts with a bit. This is an effectively closed nonempty set with no computable member, by diagonalization. Given approximations to cylinder masses, start at the root and search in parallel for a positive-mass child at each stage. The path lies in $K$, since a forbidden prefix would have zero mass. Even uniform lower approximations to the masses suffice. In particular no subsequence of optimal matrices on which the prescribed ranks converge can have a uniformly computable limit vector for this example.

This last fact is compatible with computable sequences of rational matrices approaching a known optimum. It is their entire limiting observation vector that encodes a path. The ordinary fractional Haemers value itself is an integer throughout.

## 1. From approximate sign equations to observable blocks

Work with matrix sequences modulo differences of rank $o(s)$, where $s$ denotes their dimension or a fixed proportional scale. This convention respects sums and products, including fixed block constructions, by the rank inequalities. We use exact identities in this quotient. Ranks of equivalent representatives differ by $o(s)$. We can take subsequences for any countable list of normalized ranks used in a proof. Taking direct sums of repetitions allows dimensions tending to infinity.

Take any finite system of noncommutative polynomial equations on signs (involutions) over $\mathbb Z[1/2]$, closed under formal word reversal fixing each sign. Suppose it has solutions modulo negligible rank. By the partitions and conjugacy elimination in [the appendix](Compiler.md), it can be imposed by partitions of identity into pairwise annihilating idempotents and additional conflicts requiring both products to vanish. Each sign is recovered as twice its positive event minus identity. In the other direction the sector and doubling extensions repeat the original signs diagonally, so all normalized polynomial ranks are preserved. We use only that algebraic conversion. We do not assume a finite penalty estimate on an objective.

Here is a graph conversion preserving observations. We specify nonedges as conflicts. For each partition take two copies, called lists. Use a common anchor $a$ and, for each list of length $m$, another $m-1$ private anchors. All $D$ anchors conflict pairwise. Give the list $m$ vertices conflicting pairwise and conflicting with every anchor outside its own private set and $a$. Between distinct lists add conflicts for all pairs with conflicting labels, including different parts of the same partition. If zero events are required one can impose them by conflict with a separate singleton partition. Repeated labels can be handled by giving occurrences separate names and matching by conflicts with all other parts of the corresponding list in each direction. Equivalently, keep the labels and use the conflict relation on labels throughout. We use partitions with distinct labels inside each list.

To build fitting matrices use $D$ copies of the original space with the anchor projections. On $a$ put at each list vertex its prescribed idempotent. On the $m-1$ private anchors put the other cyclic permutations of the list of idempotents, one cyclic shift per anchor. Put zero elsewhere. Thus within-list products vanish and across lists only the common anchor matters. Each vertex idempotent has rank $s+o(s)$ because each list sums to identity with annihilating parts in the quotient. To justify this rank statement, a representative $E$ with $E^2-E$ of negligible rank may first be repaired by keeping $E$ on the invariant kernel of that error and setting it to zero on a complement. Then intersect each image with the kernels of its conflicting neighbors and postcompose the idempotent with a projection inside its image onto the retained subspace. The lost ranks are negligible, and all required products now vanish exactly. For a partition the sum of these corrected ranks is the rank of the sum, namely $s+o(s)$. The same repair applies to the full vertex construction.

Trim all idempotents to a common rank $s-o(s)$, preserving zero products. Rank factorizations as in the appendix give fitting matrices with ratio tending to $D$. Since the anchors form an independent set, $h_k=\alpha=D$. Trimming and correction change all ambient products by negligible rank. In particular observations compressed to $a$ retain their ranks, since the anchor identification with its image is invertible.

Conversely factor an optimal sequence into blocks $M_{uv}=V_u U_v$ through a space of dimension $Ds+o(s)$, with $V_uU_u=I_s$. Write $E_u=U_u V_u$. The anchors sum to identity in the quotient, being mutually annihilating with total rank $Ds$. Replacing the allowed anchors of a list by its vertices gives another independent set of size $D$. Thus the sum of the list idempotents equals the sum of its allowed anchor idempotents. Put
$$
 X_u=M_{au} M_{ua}=V_a E_u U_a
$$
for list vertices $u$. On each list the $X_u$ sum to identity. For conflicting vertices $u,v$ in distinct lists,
$$
 M_{ua} M_{av}=V_u U_a V_a U_v=0
$$
since all other anchor contributions vanish by disjointness of the private sets and $V_u U_v=0$. Hence $X_u X_v=0$. For two occurrences of the same label in distinct lists, multiplying their compressed matrices gives each of the two matrices, by summing over the other list and killing all inconsistent labels. They are therefore equal idempotents. Using the duplicate lists now gives all the within-list products as well.

Moreover $X_u M_{au}=M_{au}$ by summing over the duplicate list. Consequently the **single block** $M_{au}$ has the same limiting normalized rank as $X_u$. Every recovered sign polynomial is a block polynomial at $a$. In the forward construction these compressions are the original events up to the indicated repetitions and negligible changes. This proves the conversion in both directions.

## 2. Two copies of a shift

We recall the shift and zero test of D. Ganz, *One finite graph distinguishes every field characteristic* (unrefereed manuscript), giving the details needed here. We use two independent shifts, one for the binary expansion and one for time. For either shift take complementary events $P,T$ (positive and negative parts of a sign), two events $Q_j$ partitioning identity, and $U_j=x_j y_j T$ with fresh signs $x_j,y_j$, $j=1,2$. Require
$$
 U_j=Q_j U_j T,\qquad U_j^* U_j=T,\qquad U_j U_j^*=Q_j ,
 \qquad \Phi(Y)=\sum_j U_j Y U_j^* .
$$
Here $*$ is formal reversal and the last expression defines a polynomial operation. Include reversals of all imposed equations. In the quotient $U_i^*U_j=0$ for $i\ne j$. Thus $\Phi$ is a unital homomorphism on the commutant of $P$. Writing $r$ for normalized limiting rank, one has
$$
 r(P)=r(T)=1/2,\qquad r(\Phi(Y))=2r(TYT).
$$
Indeed the block row of the $U_j$ and the block column of their reversals multiply in the two orders to identity and $\operatorname{diag}(T,T)$, so each side factors through the other for the rank comparison. If $Y$ commutes with $P$, then
$$
 r(Y)=r(PYP)+\tfrac12 r(\Phi(Y)).
$$
This follows by dropping the negligible off-diagonal terms in the splitting by $P,T$. In particular if also $\Phi(Y)=Y$, then $PYP=0$ forces $Y=0$ in the quotient.

Finite models through depth $l$ have $2^{l-i}$ copies of a common space at level $i=0,\ldots,l$. The root $P$ selects level zero. Map the tail by $U_1,U_2$ onto the two halves of the preceding levels, identifying corresponding internal coordinates. Each partial permutation extends to a permutation, a product of two reflections by factoring its disjoint cycles.
 The sum of the $Q_j$ misses only the final level, of vanishing relative size. On a levelwise assignment constant among the copies of each level, $\Phi$ moves the next entry to the current one, filling the last level by zero.

## 3. Checking an enumerable list in a finite presentation

Call the first shift the inner shift. The fixed inner data $O$ are its generating signs and $d$ more signs with positive events $A_a$. Set
$$
 Y_{a,i}=\Phi^i(A_a),\qquad B_{a,i}=P Y_{a,i} P .
$$
We will impose the following countably many identities on these data in the quotient.

1. Each $Y_{a,i}$ commutes with $P$. Each $B_{a,i}$ is idempotent, and these compressed events commute pairwise.
2. For each enumerated forbidden cylinder the product of its indicated $B_{a,i}$ for ones and $P-B_{a,i}$ for zeros, starting with $P$, vanishes.

We give the implementation to ensure the infinite list is checked even if the enumeration is arbitrarily slow. Interleave the tests by a deterministic finite counter program. Counters allow increments, zero tests and positive decrements. They suffice to enumerate the instructions of a Turing machine by storing two tape stacks as integers, using a fixed base with nonzero symbol digits and zero for an empty stack. Push uses repeated addition and pop uses repeated division with remainder by a fixed base, both implemented by transfers to temporary counters and finite control. Dovetail the forbidden cylinders with the unconditional tests. Every required test is reached at a finite time.

The program has a fixed number of extra matrix registers represented as events. To construct a requested $Y$ reset a register to $A_a$ and iterate $\Phi$ the requested number of times. Form the compression by $P$ in a register, keeping a second one when checking pairwise commutation. Accumulate cylinder products in another register. A test asks for a fixed polynomial of the current data to vanish in a designated state. In the intended finite models below all stored values are diagonal events, so this finite register convention introduces no representability assumption there.

For clarity the counter implementation uses fixed signs $A,B$ unrelated to $A_a$, and products $L,R,V$ of two signs each. Write $A_n=L^n A L^{-n}$. Require
$$
 AB=-BA,\quad [A_1,B]=0,\quad [R,L^2]=[R,B]=0,\quad R A_1R^{-1}=A_3,\quad
 VLV^{-1}=L^2,\quad [V,A]=[V,B]=0 .
$$
Conjugation by $R$ propagates commutation with $B$ from each positive odd index to the next odd index. Conjugation by $V$ doubles indices. Thus the test
$$
 Z(C,C^-)=\tfrac12(I-(CAC^-)B(CAC^-)B)
$$
on $(L^n,L^{-n})$ returns identity at zero and zero at every positive integer, in the quotient. No bound uniform in $n$ is needed.

Here are approximate models of these fixed equations. On the dyadic rationals use translation by one for $L$, doubling for $V$, and translation by two on odd integers only for $R$, fixing the other points. The generated permutation group has finite nonempty sets $F$ with vanishing relative left boundary for each fixed generator. Indeed a finite collection of conjugates of $L,R$ by powers of $V$ acts by translations on each residue class of $2^{-a}\mathbb Z$ modulo $2^b\mathbb Z$ and by a single translation on its complement, for sufficiently large $a,b$. The exceptional sets are $2^i+2^{i+1}\mathbb Z$. The kernel of the permutation of the finitely many classes is a finitely generated free abelian group, by recording all translations. Large boxes in this kernel and all their translates by fixed coset representatives give arbitrarily small relative boundary for the collection, since each generator permutes the cosets with fixed kernel translations. Take such a set $E$ with boundary ratios at most $1/h$ for $V^{-j}L V^j,V^{-j}R V^j$, $|j|\le h$.
 The union of $V^j E$ for these $j$ works for all three generators. The levels are disjoint since elements generated by the chosen conjugates have bounded displacement and nonzero powers of $V$ have unbounded displacement.

Complete the partial left actions on $F$ arbitrarily to permutations. Use basis vectors $(g,\omega)$ for $g\in F$ and bit strings on the finite set of sites $\{g^{-1}(0):g\in F\}$. Permutations act on $g$ only. In sector $g$, let $A$ flip the bit at $g^{-1}(0)$ and $B$ multiply by the sign of that bit. Conjugation by a fixed word $W$ moves the site to $g^{-1}(W(0))$ outside a vanishing fraction of sectors, since only finitely many intermediate translations must stay inside $F$. This proves the displayed equations modulo negligible rank, using $R(1)=3$, $R(0)=V(0)=0$ and the actual permutation identities. All generating signs can be symmetric by factoring permutations into two involutions. The same construction works over every field under consideration.

Now form a tuple $X$ consisting of $O$, the fixed test operators and their inverses, counter pairs (two-sign products and their reversals), state events forming a partition and the register events. The intended initial tuple $X^0$ retains the fixed coordinates, starts counters at identity, selects the initial state and clears registers. A polynomial update $f$ retains the fixed coordinates. For each branch use as weight the current state event times $Z$, $I-Z$ or identity according to its test. Set each new state event to the sum of incoming weights. Each new counter coordinate is the sum over branches of weight times $L^\Delta C$ or $C^-L^{-\Delta}$ respectively, with change $\Delta$ prescribed by the branch. Registers use the weighted sum of their indicated polynomial updates. Impose every state-specific test as its state event times the test polynomial equal to zero.

Use the second shift with root $P'$ and operation $\Psi$. Impose coordinatewise
$$
 [P',X]=0,\qquad P'X=P'X^0,\qquad \Psi(X)=f(X).
$$

This completes a finite presentation. For any state-specific relation $g(X)=0$, applying $\Psi$ repeatedly yields $g(f^t(X))=0$ for each fixed $t$ by multiplicativity on the commutant of $P'$. Compressing to $P'$ gives $P'g(f^t(X^0))P'=0$. The test formula selects the intended state and counter contents at each fixed time by induction. At a scheduled test time the latter compressed relation is exactly $P' R(O)P'=0$ for the requested identity $R$. Since $\Psi$ fixes $O$, the final observation of Section 2 gives $R(O)=0$ globally. This is the reason the outer clock can enforce every test on the same inner data.

For existence fix any point of $K$. On the inner levels set each $A_a$ to the successive bits of its stream times identity. Use an independent tensor factor for the counter test models. On the outer levels put the tuples of the intended successive program states with the same inner data and test operators at all times. For any fixed outer cutoff take inner depth at least as large as every bit index accessed up to that time. All inner register operations give diagonal events, and forbidden cylinders have zero product since the point lies in $K$. The counter powers are permutations, hence products of two involutions. For this finite run, making the test models sufficiently accurate makes the relative errors of every prescribed update arbitrarily small by the fixed-word identities. The final outer level may be discarded in the estimates. Taking increasing outer cutoffs, inner depths tending to infinity and sufficiently accurate test models gives all equations modulo negligible rank. Reversal causes no further errors since the generating signs are symmetric.

## 4. Reading the measures

In any limiting solution pass to subsequences so all required normalized ranks converge. We have $r(P)=1/2$. To a cylinder assign twice the rank fraction of its product in the corner $P$, with empty product $P$. These numbers are consistent probabilities by splitting each idempotent into two annihilating idempotents on specifying another bit. Rank is additive here by the idempotent repair and trimming argument of Section 1. The cylinder probabilities extend to a probability measure, for example by the usual extension theorem on the clopen algebra, where compactness reduces countable disjoint unions with clopen union to finite ones.
 Every forbidden cylinder has zero mass, so the measure is supported on $K$. To observe the factor two as an actual rank, take the block diagonal of two copies of the cylinder polynomial and normalize by the original block size $s$.

The shift recurrence gives
$$
 r(Y_{a,i})=r(B_{a,i})+\tfrac12r(Y_{a,i+1}).
$$
All normalized ranks are bounded by one. Iterating and letting the tail vanish gives
$$
 r(A_a)=\sum_{i\ge0}2^{-i-1}\mu(\omega_{a,i}=1).
$$
By Section 1 each $A_a$ reads as one off-diagonal block. Passing to auxiliary subsequences did not change any prescribed convergent observations.

Finally the point models give exactly the point masses in the limit. Finite mixtures follow by direct sums with multiplicities adjusted to approximate the desired proportions of block sizes. Every probability measure on $K$ is a weak limit of finite mixtures, by selecting representatives of its positive-mass prefix cylinders of increasing depth. The bit-sum functions are continuous, and a diagonal choice of matrices realizes the full countable list together with the individual block ranks. This proves the theorem.

