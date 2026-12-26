# Nearly linear broadcast loss from additivity at one link

## Result

For an unbounded sequence of $N$ there are interference digraphs on $N$ vertices on which the following separation holds. Each message is uniform on the **same** nontrivial finite abelian group $M$, independently. The group can change arbitrarily with the block length and the graph. Receivers have all other messages except those at out-neighbors.

Even with arbitrary decoders and average joint error strictly below $1/2$, an affine homomorphism as broadcast costs at least $N^{1-o(1)}$ times the unrestricted asymptotic zero-error cost, in log alphabet size per message bit. The bound holds simultaneously for every $M$, including groups of unbounded exponent and mixed characteristic. In fact it suffices that the fibres be cosets of one subgroup. The unrestricted comparison can use long messages or repetitions.

Consequently in the [one-bit network](../NetworkIndexTransfer/README.md) the same order of loss persists if **only the dependence of the word $W$ on the keys for fixed other inputs** has coset fibres. All other functions can be arbitrary and the key decoders need not be additive. We give an application to simultaneous reductions of arithmetic groups at every prime below.

The construction uses the characteristic separation method of Lubetzky and Stav, *Nonlinear index coding outperforming the linear optimum*, and the interference convention in [Ganz, Section 8](https://hexagonmath.org/abs/2612.03015v1) and [Zhou, Section 7](https://hexagonmath.org/pdf/2612.08462v1). The issue for arbitrary groups is that passage to a residue field can lose most of the message entropy. We use a scalar matrix with a controlled integer diagonal for long cyclic factors and a separate filtration argument for short ones.

## Proof

Fix a power of two $q\ge2$, $r=q^2-1$, and $m>r$. Put $v=\binom mr$, $d=\sum_{j=0}^{q-1}\binom mj$ and $N=2v$. On the $r$-subsets of $[m]$ put arcs both ways between different sets if the intersection size is **not** $q-1\bmod q$. Call this graph $G$. Take $D$ to be the disjoint union of $G$ and its loopless complement on separate copies.

For $x=|S\cap T|$ the matrix $\binom{x}{j}$ is the product of the incidence matrix of $j$-subsets with its transpose. Thus any integer combination with $0\le j<q$ factors through $d$ columns over the integers.

The following three scalar matrices will be used.

1. $B(x)=\binom{x}{q-1}$ modulo two has diagonal one and vanishes at arcs of $G$ by Lucas's theorem.
2. $P(x)=\binom{(x+1)/q-1}{q-1}$ has diagonal one and vanishes at arcs of the complement since the relevant values are $x=r-jq$ for $1\le j<q$. Its expansion in the binomial basis has coefficients in $\mathbb Z[1/2]$. Indeed at every integer $x$ and odd prime $l$ the upper argument belongs to $\mathbb Z_l$. By continuity and density of nonnegative integers its binomial coefficient is $l$-integral. Taking forward differences at zero proves the coefficient assertion.
3. $R(x)=\prod_{j=1}^{q-1}(x-r+jq)$ has the same zeros as $P$, integer binomial coefficients and diagonal $c=q^{q-1}(q-1)!$. Write $a=v_2(c)>0$.

All three factor through $d$ columns over their indicated rings. Using $B$ over the binary field and $P$ over the ternary field gives an unrestricted cost at most $2d$ per message bit asymptotically. Indeed a factorization with diagonal one and zeros at interference positions lets each receiver subtract the known entries. Independent alphabet conversions and padding of long messages incur negligible overhead.

### The subgroup inequality

Write $H\subseteq M^N$ for the common fibre direction, so the cost is $\log_2|M^N/H|$. If some $h\in H$ has all the keys known to a receiver zero and the desired one nonzero, then conditioning on the broadcast and known keys leaves the desired value uniform on a coset of size at least two. Thus even average error below $1/2$ forces exact recoverability. This condition is inherited on restriction to any subgroup and any subset of coordinates with the others set to zero.

Here is a useful integer matrix argument. On one half of the graph suppose a matrix $T=LJ$ with inner dimension $d$ has diagonal $c'$ and zero entries at all off-diagonal **known** positions. Scalars may act in any ring acting on the restricted group $M'$ provided $H$ is closed under the scalar actions used. For integer scalars this is automatic, as it is for odd-order groups and dyadic scalars by modular inversion. Write $\pi$ for the quotient by $H$, with the restricted input embedded by zeros. Send the $d$ quotient values obtained by multiplying every coordinate by its entry in each row of $J$ and applying $\pi$. If these all vanish, the row combinations given by $L$ put each vector $(T_{ij}x_j)_j$ in $H$. Its known coordinates vanish at receiver $i$, so $c'x_i=0$. Consequently
$$
d\log_2|M^N/H|\ge v\log_2|c'M'|.
$$
For dyadic scalars this argument takes place entirely on the odd-order subgroup, including in the image.

Apply $P$ on the $G$ half for the odd-order part of $M$, giving the full odd-order logarithm on the right. Apply $R$ on the same half for the sum of cyclic 2-primary components of exponent $2^e$ with $e>2a$. Multiplication by $c$ preserves at least half their log size.


For each fixed $1\le e\le2a$ group all cyclic summands of order $2^e$ into $M_e=(\mathbb Z/2^e)^b$. Restrict to the complement half, with $S=M_e^v$ and $H'=S\cap H$. Filter by $2^iS$ for $0\le i<e$. The image of $H'\cap2^iS$ in $2^iS/2^{i+1}S$ is a binary independent subspace for this index problem. Indeed a forbidden difference there would lift to a forbidden difference in $H'$ by multiplication by $2^{e-i-1}$, since all these cyclic summands have equal order. Apply the matrix argument with $B$ to the quotient by this subspace. Its codimension is at least $vb/d$. Adding over all layers gives
$$
\log_2|M^N/H|\ge\log_2|S/H'|\ge ve b/d.
$$

Summing the separate estimates with weight two for the long components yields
$$
\frac{\log_2|M^N/H|}{\log_2|M|}
\ge\frac{v}{(2a+3)d}.
$$
This argument never assumes that the kernel splits along cyclic summands. The loss relative to unrestricted coding is at least $v/(2(2a+3)d^2)$. For fixed $q$ the lower-bound exponent in $N$ tends to $1-2/(q+1)$ as $m$ increases. Take successively larger $q$ and sufficiently large $m$. The exponent is optimal in the limit by uncoded transmission and the unit lower bound for one demand.

By [Zhou, Theorem 8.1](https://hexagonmath.org/pdf/2612.08462v1), each fixed-level generalized Mycielski lift increases the unrestricted asymptotic upper bound by at most one. The old graph remains induced, so restriction preserves the subgroup lower bound. Any fixed sequence of such lifts preserves the exponent.

## Consequence for one link

In the [network construction](../NetworkIndexTransfer/README.md) with the key graph $D$, fix $C,X,Y$ with conditional error below $1/2$ whenever the total error is below $1/2$. The helper also becomes constant. All non-key words other than $W$ are now constants. The key sinks therefore give a broadcast code on the independent keys with the stated coset condition. Since $W$ carries at most 28 bits per use, the equal key rate is at most $28(2a+3)d/v$. This holds with or without the helper. Unrestricted zero-error communication even at deletion and with the other sources at their full corner attains at least $(28-\delta/3)/(2d)$ per key by the transfer theorem. This proves the network separation. In particular allowing other relays arbitrary nonlinear processing cannot compensate for this one restriction. The result is for identical key groups and does not impose a single field on the network.

## Arithmetic keys at every prime

Here is a simultaneous application of the [logarithmic incidence theorem](../LogarithmicIncidence/README.md) and the weighted transfer. The only conditional step is identifying the ranks with generic ranks using He–Jian's independence assertion. The finite abelian group lower bound above is unconditional.

For each key vertex $i$ fix a finitely generated subgroup $\Gamma_i$ of rational points of an abelian variety over $\mathbb Q$, or of a vector extension of one. For each prime $p$ take a sufficiently small open logarithm subgroup $U_{i,p}$ identified with a full $\mathbb Z_p$-lattice $\Lambda_{i,p}$. Let the independent uniform key be in
$$
M_{i,p,n}=\operatorname{im}\bigl(\log_p(\Gamma_i\cap U_{i,p})\to
\Lambda_{i,p}/p^n\Lambda_{i,p}\bigr).
$$
Local choices and the prime are fixed as precision grows. Put $h_i$ equal to the generic matrix rank on the tangent space of the connected cyclic closure of a generating tuple. By [He–Jian, Theorems 1.2–1.3](https://hexagonmath.org/pdf/2612.08419v1) and the linked projective genericity argument, the closure of the logarithm subgroup has rank $h_i$ at **every** prime. Smith normal form gives
$$
\log_2|M_{i,p,n}|=n h_i\log_2 p+O_{i,p}(1)
$$
because passage to the closure does not change the finite images.

Let $b_D(h)>0$ be the unrestricted weighted index cost. Measure precision in $p$-adic digits per use multiplied by $\log_2 p$. With non-key sources at the full corner, the supremal common normalized precision is
$$
\frac{28-\delta/3}{b_D(h)}
\quad\text{at zero error after deletion},\qquad
\frac{28}{b_D(h)}
\quad\text{with one bit or with vanishing error}.
$$
Indeed one may identify each finite key alphabet with consecutive integers, and continuity of the weighted cost absorbs the bounded errors. Conversely any precision strictly below the bound fits the corresponding code by padding and restriction. No uniform bound in the prime on the error term is required.

For identical positive-rank arithmetic data at all vertices and identical lattice choices, the same nearly linear penalty at the single link holds at every prime, even if its encoder changes with the precision. This last ratio conclusion alone only needs the common local rank to be positive. For example one may use the additive group with generator one without any transcendence input.
