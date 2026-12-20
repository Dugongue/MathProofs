# One extra simple matrix removes a two-way communication requirement

Fix any computably enumerable set $S\subseteq\mathbb N$. There is a fixed integer three-tensor format with $r$ slices and an affine array

$$
 T_e(x,y)=T_*+eE_{\rm pub}+xE_{\rm A}+yE_{\rm B}.
$$

Here $T_*$ is binary, the three coordinate positions are distinct zeros of its first slice, $e$ is public, and Alice and Bob hold $x$ and $y$. Each has one private scalar entry. Every integer instance has ordinary integral tensor rank exactly $r$.

## The communication problem

Alice outputs an ordered list of $q$ integral column vectors $a_j$, Bob an ordered list of $q$ integral column vectors $b_j$. They succeed if the matrices $a_j b_j^t$ span all slices **over the integers**, meaning every slice is an integral linear combination. No independence is required. The coefficients in those combinations are unrestricted. Equivalently some third-mode factors complete the announced first two modes to a decomposition. The protocol need not communicate those third factors. This convention makes the lower bound applicable also if additional output requirements are imposed. The upper bounds refer to the stated task.

Use worst-case binary communication. Local computations and output lengths are unrestricted. For a fixed $e$ the parties may prearrange constants. On the input square $[N]^2$, where $[N]=\{0,\ldots,N-1\}$, the following hold.

* At width $r+1$ zero communication always suffices.
* At width $r$ zero communication suffices if $e\in S$. One pair of affine lists works simultaneously for all integer inputs.
* If $e\notin S$, any randomized protocol at width $r$ with average success probability $\eta>0$ on the uniform input square and at most $c$ bits satisfies
  $$ c\ \ge\ 2\log_2 N-2\log_2(r/\eta). $$
  For deterministic exact protocols $c\ge2\log_2 N-\log_2 r$. Exchanging both labels gives the upper bound $2\lceil\log_2 N\rceil$.

In particular even though the rank is constant, distinguishing zero communication at minimum width from asymptotically full exchange is computably enumerable complete on the constructed family for complete $S$.

## The arithmetic predicate

Choose an integer polynomial $F(e,w)$ with existential projection $S$ on natural $e$ by DPRM. Use internal unknowns $s,u,v,w$ and equations

$$
 s(s-1)=0,\qquad s F(e,w)=0,\qquad
 u=(1-s)x,\qquad v=(1-s)y.
$$

A solution always exists at $s=0$. Outside $S$ all solutions store $u=x,v=y$. In $S$ the choice $s=1$ gives constant internal data independent of the private inputs.

## Placing private inputs on opposite factors

Use the [sparse construction](Construction.md). Its exceptional slice, with $0,a,L,Z$ distinct row indices and $0,b,R,J,H$ distinct column indices, is

$$
 D=E_{00}+E_{ab}+E_{Zb}+E_{0H}+xE_{Lb}+yE_{0R}+eE_{0J}.
$$

Write $f_i$ for coordinate vectors on the appropriate side. Then

$$
 D=f_0(f_0+f_H+y f_R+e f_J)^t+(f_a+f_Z+x f_L)f_b^t .
$$

All other $r-1$ slices are fixed simple matrices. This proves the zero-bit assertion at width $r+1$. The full slice list has a fixed integral left inverse when columns are vectorized.

The external row $L$ and column $R$ are deliberately **not** tied to opposite copies. On a normalized simple matrix they take the values $x$ and $y$. Use the stored internal variables $S_0=2s,U=2u,V=2v$ of the construction. To impose the two private equations use residuals

$$
 U-(2-S_0)x,\qquad V-(2-S_0)y.
$$

Only the two indicated multiplications access private inputs. In the first product use row $L$ with an ordinary column wire carrying $2-S_0$. In the second use an ordinary row wire carrying that value with column $R$. Use fresh operands. All other gates use ordinary tied wires and the public input. On the $s=1$ branch both products vanish identically. All tied wires and their auxiliary lifts can be held constant. The normalized simple matrix therefore has a left factor affine in $x$ alone and a right factor affine in $y$ alone. Replace $D$ by this matrix, keeping the other slices. The pivot coefficient is one, so this triangular basis change works integrally. This proves the minimum-width positive assertion. The same replacement pointwise for $s=0$ and the split flattening prove the rank assertion for all inputs.

## Turning a certificate into an exchange

The [recovery lemma](Construction.md) forces exactly one index $j$ in **any** successful length-$r$ list to have nonzero pivot $a_j(0)b_j(0)$. The pivot is a sign. After division by their own zeroth coordinates, both vectors carry the same tied registers $U,V$. On the negative branch these are $2x,2y$. Thus Alice can recover $y$ from her own vector given $j$, and Bob can recover $x$ from his. There is no requirement that the pivot index be fixed across inputs or transcripts.

Fix the coins of a protocol and a transcript rectangle $X\times Y$. For a particular $j$, the successful pairs with that pivot form a matching. For fixed $x$ Alice's ratio at that index specifies at most one $y$, and conversely for Bob. Thus the number of successes in this rectangle is at most $r\sqrt{|X||Y|}$. The at most $2^c$ rectangles partition the square. Cauchy–Schwarz bounds the total successes by $r\,2^{c/2}N$. Averaging the coins proves the claimed bound for private or public randomness.

For exact protocols the pairs with both zeroth coordinates nonzero at index $j$ in a leaf form a rectangle themselves. They are all successful, so this rectangle is a matching and contains at most one cell. Consequently each leaf contains at most $r$ cells. The exact argument also applies to zero-error protocols with a worst-case bit cap by fixing coins correct on the finite domain.

## Consequences for powers

For $k$ independent pairs take the grouped product of the $k$ tensors. At width $r^k$ the grouped recovery lemma gives a **single** pivot index and recovers all $k$ pairs. With uniform input vectors from $[N]^k$, success satisfies

$$
 \eta\le 2^{c/2}(r/N)^k.
$$

For deterministic exact communication the lower bound is $k(2\log_2 N-\log_2 r)$. This is a direct product statement for independent labels. On the positive branch tensor the zero-bit bases. On the negative branch even bounded-error success tends to zero exponentially in $k$ whenever the bit rate per slot stays strictly below $2\log_2(N/r)$.

The [one-extra-term theorem](Powers.md) strengthens the easy side. Just $r^k+1$ separated matrices always suffice at zero communication. Thus passing from $r^k$ to $r^k+1$ can save an arbitrarily large number of bits. The width ratio tends to one.