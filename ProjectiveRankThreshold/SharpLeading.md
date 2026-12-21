# The sharp leading constant for every rank density

In [Sharp characteristic bounds](../ProjectiveGradedInjectivity/SharpCharacteristic.md), the binary projective configurations attain both logarithmic terms in [Jafari’s Theorem C](https://hexagonmath.org/pdf/2612.04439) along a subsequence of densities. The leading constant holds for **every** sufficiently large density. The same construction gives a lower bound for simultaneous avoidance alone.

For integer $r\ge2$ let $K_r$ be any admissible constant in Theorem C. Thus for every prime power $Q$, positive integer $t$ with $Q\ge3tK_r$, and list of linear forms of density at most $r$, multiplication by the $t$th power of their product in
$$
          \mathbb F_Q[X_1,\ldots,X_n]/(X_1^Q,\ldots,X_n^Q)
$$
must be injective in every degree less than $Q-tK_r$. Density is the largest ratio of cardinality to rank over nonempty sublists, counting repetitions.

**Theorem.** For every prime power $q$,
$$
 K_r\ \ge\
 \max_{n\ge2}
 q^{n-1}\left\lfloor\frac{rn(q-1)}{q^n-1}\right\rfloor .
 \tag{1}
$$
In particular for $r\ge4$,
$$
                  K_r\ge\frac r2(\log_2 r-2).
 \tag{2}
$$
Together with Theorem C, this determines the leading asymptotic of the infimum of admissible constants as $(1/2+o(1))r\log_2 r$. The secondary term for general $r$ is not determined by (2).

The lower bound (1) also holds for any $C_r$ such that $Q>tC_r$ ensures existence of a point avoiding arbitrary lists of $t$ forbidden values per form. In both bounds the term at $q$ already holds over extensions of $\mathbb F_q$ alone.

## Multiplicity and the external power

Fix $n\ge2$, put $M=q^{n-1}$ and $b=\lfloor rn(q-1)/(q^n-1)\rfloor$. Suppose $b\ge1$. Choose one normalized linear form for each line of $\mathbb F_q^n$, and let $P$ be their product. Include each **$b$ times** in the list. The resulting density is $b(q^n-1)/(n(q-1))\le r$, since a rank $j$ flat contains at most $(q^j-1)/(q-1)$ distinct forms by counting lines, and this bound divided by $j$ increases with $j$. The ranks persist in any extension by the minor test.

For $k\ge0$ use an **external power**
$$
                       t=\left\lceil q^k/b\right\rceil.
$$
Then $P^{bt}$ is divisible by $P^{q^k}$. Choose $Q=q^m$ arbitrarily large with $m\ge k+n-1$ and $Q\ge3tK_r$. A nonzero element of degree $Q-q^kM$ annihilates $P^{q^k}$ and hence $P^{bt}$.

Here is the determinant proof of this last statement. Let $D$ have columns indexed by $i$ and rows $(X_i^{q^j})_i$ for $j=0,\ldots,n-2,m-k$. The determinant is nonzero by distinct monomials and is divisible by $P$ since each listed linear relation on the variables gives the same column relation modulo that form. The quotient raised to the $q^k$th power has degree $Q-q^k M<Q$ and is nonzero in the truncated ring. Multiplying by $P^{q^k}$ gives $(\det D)^{q^k}$, zero by expansion along the last row and Frobenius. This is the Moore determinant argument of the companion note, using the classical quotient in [Ha, Hai and Nghia, Definition 2.2](https://arxiv.org/pdf/2408.16250#page=6).

Thus $tK_r\ge q^k M$. Letting $k\to\infty$ gives $K_r\ge bM$, proving (1). With $q=2$, $n=\lfloor\log_2 r\rfloor$,
$$
 bM\ge\frac{rn}{2}-2^{n-1}\ge\frac r2(\log_2 r-2).
$$

## Avoidance alone

For this part take $Q=q^{k+n-1}$. Fix any $\mathbb F_q$-subspace $V\subseteq\mathbb F_Q$ of dimension $k$. At each distinct form split $V$ into $b$ pieces of sizes at most $t$, permitting empty pieces. Assign these to the $b$ occurrences of that form and pad to $t$ values if desired. For every point $X$ the images of its $n$ coordinates in $\mathbb F_Q/V$ are linearly dependent since that quotient has dimension $n-1$. Some normalized projective form therefore has value in $V$, and one occurrence forbids it. No point passes. Consequently
$$
                       C_r\ge Q/t\to bM .
$$
When $k$ is a multiple of $n-1$, one may in particular use the kernel of the trace from $\mathbb F_Q$ to $\mathbb F_{q^{n-1}}$ for $V$. No subfield restriction is needed for the general construction.
