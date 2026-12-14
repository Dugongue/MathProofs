# Exact universal fidelity for many graph-state outputs

Use the characteristic-two graph ensemble and Fourier coordinates of [the stabilizer conversion note, §4](../Wires.md). Let $F$ have order $Q=2^a$, with $s\ge1$ labelled vertices and independently variable edge weights in $F$. From $k\ge0$ copies of the phase-erased code of an unknown graph $g$, the target is $p\ge1$ identical copies of the normalized graph state $T_g$. Denote by $\mathcal F_{s,Q}(k,p)$ the best worst-case squared fidelity of a global linear map, conditional on success, with nonzero success required for every graph. The optimum below is unchanged if the output may be mixed by combining several successful branches.

## 1. A finite probability law

Write $R=2k$, $W\sim\operatorname{Bin}(s,1-1/Q)$ and $j=\lfloor(p-1)/2\rfloor$. The following recipe is exact.

* If $p$ is odd, start the rank variable at $2\lfloor W/2\rfloor$.
* If $p$ is even, use the starting distribution with cumulative probabilities, for even $r\ge0$,
$$
 \Pr(\text{rank}\le r)
 =\Pr(W\le r)+Q^{r+1-s}\Pr(r<W\le r+2).
$$
* Perform $j$ steps. From rank $s-c$, where $c$ is corank, increase rank by two with probability $D(c)$, decrease it by two with probability $U(c)$, and otherwise stay put, where
$$
 D(c)=(1-Q^{-c})(1-Q^{1-c}),\qquad
 U(c)=Q^{-2c-1}(1-Q^{c-s}).
$$

**Theorem.** The probability that the final rank is at most $R$ is exactly $\mathcal F_{s,Q}(k,p)$. In particular the exact global threshold is $\lfloor s/2\rfloor$ input copies for every number of desired outputs. For fixed $Q$ and any fixed positive margin, fidelity is exponentially small in $s$ when
$$
 \frac{2k}{s}<\min(1,1-1/Q+p/s)-\text{margin}
$$
and exponentially close to one when $2k/s$ exceeds that minimum by the margin. The statements allow $p$ to vary with $s$.

The finite law also resolves the transition region. For example, at $k=0$ the formula for two outputs gives $Q^{-s}+Q^{1-s}\Pr(1\le W\le2)$, which includes repeated frequencies among the target coordinates.

## 2. The Fourier optimization

Use $X\in F^{s\times p}$ for a target word and put
$$
 K(X)=XX^t+\operatorname{diag}((X\mathbf1)_i^2).
$$
This is the alternating matrix obtained by dropping the diagonal of $XX^t$. With uniform independent entries in $X$, the optimum is
$$
 \max_{A\text{ alternating}}\Pr(\operatorname{rank}(A+K(X))\le R). \tag{1}
$$
Indeed the coordinate $X$ of the target is $Q^{-sp/2}$ times the character of frequency $K(X)$. Each input frequency of rank at most $R$ is available, and no other one occurs. In the Parseval calculation of [§4](../Wires.md), the coefficient sum at shift $A$ now has at most $Q^{sp}\Pr(\operatorname{rank}(A+K(X))\le R)$ terms. Cauchy–Schwarz followed by summation over output words and branches gives the upper bound (1) for the norm-weighted average fidelity, hence also for the worst case. Conversely, for a maximizing $A$ keep exactly those output coordinates for which $A+K(X)$ is available. Read each from a corresponding input coordinate and rescale as in the one-output case. The shift introduces only a common phase depending on $g$. Thus the retained proportion is achieved on every graph, and a common scaling can make the linear map a contraction. The success probability need not be bounded uniformly in $p$ or $s$.

We show that **zero is always a maximizing shift**, by stochastic comparison. The upper bound one is attained exactly when $R\ge 2\lfloor s/2\rfloor$, since all alternating ranks are then available, while the coordinate words with all but one column zero already require the one-output threshold.

## 3. Adding an independent random alternating pair

For independent uniform $u,v\in F^s$ write $u\wedge v=uv^t+vu^t$. Adding this matrix to a fixed alternating matrix of corank $c$ gives the transition of §1. To see this, use congruence coordinates with a nonsingular alternating block $H$ of size $s-c$ and a zero block of size $c$. The last $c$ coordinates of the two vectors are independent as vectors with probability $D(c)$. In that event one can shear the first coordinates by the last to kill both first blocks, without changing the original matrix under congruence. Rank rises by two. When the two projections span one dimension, change the pair by a determinant-one operation to make one projection zero and shear away the first block of the other vector. The new off-diagonal block has rank at most one and its Schur complement contribution vanishes because $H^{-1}$ is alternating. Thus rank is unchanged.

Both projections vanish with probability $Q^{-2c}$. Then rank drops by two precisely when $u_H^tH^{-1}v_H=1$, using subscripts for the first blocks. Indeed the determinant ratio is $(1+u_H^t H^{-1}v_H)^2$ by the two-column determinant identity, and rank is even. This event has conditional probability $(1-Q^{c-s})/Q$ by first requiring $u_H\ne0$. This proves the formula for $U$, also when the first block is empty.

These transitions preserve stochastic order of the initial ranks. In corank coordinates, couple all starts by the same uniform number in $[0,1]$, jumping down at the left end and up at the right. Adjacent possible starts $c,c+2$ cannot cross since
$$
 U(c)\le Q^{-c-1}\le 1-D(c+2).
$$
The claim follows by iteration.

## 4. The initial ranks

Decompose the index space $F^p$ with its usual dot product. For $p$ odd the all-ones vector has norm square one and its orthogonal complement is nonsingular alternating. For $p$ even take the orthonormal pair $e_1,\mathbf1+e_1$, whose orthogonal complement is again nonsingular alternating. In either case choose a symplectic basis of the complement. The coordinates of the rows of $X$ in these bases are still independent uniform. The dot product of two rows is the dot product on the one- or two-dimensional part plus a sum of symplectic pairings. Consequently $K(X)$ is the sum of $j$ independent random alternating pairs as in §3 and an independent starting matrix.

For odd $p$ the starting matrix is $K_t=tt^t+\operatorname{diag}(t_i^2)$ with $t=X\mathbf1$ uniform. The one-output counting lemma gives $\operatorname{rank}(A+K_t)$ stochastically at least $\operatorname{rank}(K_t)=2\lfloor\operatorname{wt}(t)/2\rfloor$, with weight counting nonzero entries.

For even $p$ the two ordinary columns can be written $z,t+z$ with $t,z$ independent uniform. The shifted starting matrix is
$$
 N+t\wedge z,\qquad M=A+\operatorname{diag}(t_i^2),\qquad N=M+tt^t.
$$
Let $h=\operatorname{rank}(M)$. Every $v\in\ker M$ has $(t^tv)^2=v^t Mv=0$, so $t\in\operatorname{im} M$. In particular $\operatorname{im} N\subseteq\operatorname{im}M$. Since $N$ is alternating and differs by rank at most one, its rank is $h$ when $h$ is even and $h-1$ when $h$ is odd. In the even case $t\in\operatorname{im}N$, in the odd case $t\notin\operatorname{im}N$ since otherwise $\operatorname{im}M\subseteq\operatorname{im}N$.

For any even threshold $r\ge0$, conditional on $t$, the chance of rank at most $r$ after adding $t\wedge z$ is bounded above by
$$
 f_r(h)=
 \begin{cases}
 1 & h\le r,\\
 Q^{r+1-s} & h=r+1\ \text{or}\ h=r+2,\\
 0 & h>r+2.
 \end{cases}
$$
This follows from the same three cases as in §3 with the first vector fixed. If $h$ is odd the projection of $t$ to the zero block is nonzero, so rank either stays at $h-1$ or rises to $h+1$. When $h=r+1$ the projection of $z$ must lie in the line of that projection of $t$, of probability $Q^{1-(s-r)}$. If $h$ is even the rank can only stay at $h$ or drop by two. At $h=r+2$ the projection of $z$ must vanish and its remaining coordinates must meet one nonzero linear equation, of combined probability $Q^{-(s-r-2)-1}$ provided $t\ne0$. The only loss from the displayed bound occurs at $t=0,h=r+2$.

The function $f_r$ is nonincreasing on the possible ranks. By the diagonal count of [§4](../Wires.md), $h$ is stochastically at least $W$, as squaring permutes the field. For $A=0$ the distribution is exactly $W$, and the exceptional case above is impossible. Thus the starting rank has the asserted cumulative probabilities at zero shift and is stochastically minimal there. Section 3 propagates this property to all remaining pairs. This proves the exact law.

## 5. Quantitative bounds and the transition window

Let $\delta=1$ for odd $p$ and $2$ for even $p$, and $d=p-\delta$. For every integer $a\ge0$,
$$
 \Pr(W\le R-p)\le\mathcal F_{s,Q}(k,p)
 \le \Pr(W\le R-p+2\delta+a)+(1+Q)Q^{R+\delta-s}+Q^{-a}. \tag{2}
$$
The lower bound uses $\operatorname{rank} K(X)\le p+\operatorname{wt}(t)$. For the upper bound at zero shift, condition on $t$ and put $M=\operatorname{diag}(t_i^2)$ of rank $h$. The matrix is $M+UJU^t$ up to a correction of rank at most $\delta$, where $U$ is an independent uniform $s\times d$ matrix and $J$ is a nonsingular alternating form. We have
$$
 \mathbf E\big|\ker(M+UJU^t)\big|\le 1+Q+Q^{s-h-d}.
$$
Indeed, for fixed $v\ne0$, $b=U^tv$ is uniform. If $b=0$ one needs $Mv=0$, contributing in total at most $Q^{s-h-d}$. Given $b\ne0$, $UJb$ is uniform on an affine hyperplane, since each column of $U$ is independently uniform on a prescribed translate of $v^\perp$ and $Jb\ne0$. The probability of $-Mv$ is at most $Q^{1-s}$. Sum over nonzero $v$ and add the zero vector. Now rank at most $R$ after correction requires kernel size at least $Q^{s-R-\delta}$ before correction. Apply Markov's inequality for $h>R-p+2\delta+a$ to get (2). This argument also covers $d=0$. Taking $a$ proportional to the margin times $s$ and using binomial tails proves the exponential assertions of §1, with exact fidelity one for $R\ge s$.

**Uniform window including the last few ranks.** Write $\pi_{s,Q}(R)$ for the proportion of alternating matrices of rank at most $R$ and $b=\Pr(W\le R-p)$. Then uniformly over all $p,k$ at fixed $Q$,
$$
 \mathcal F_{s,Q}(k,p)=b+(1-b)\pi_{s,Q}(R)+O_Q(s^{-1/4}). \tag{3}
$$
Thus away from the top ranks the ordinary Gaussian transition for a binomial law describes the window. The additional term is needed when even a uniform alternating matrix has substantial probability of meeting the threshold.

To prove this, the corank of a uniform alternating matrix is stationary under §3 by translation invariance. It has bounded expected size since the expected kernel cardinality is at most $1+Q$, by testing each nonzero vector whose image is uniform on its orthogonal hyperplane. A chain started at $c$ has total variation distance $O_Q(1/u)$ from stationarity after at least $c/2+u$ steps for $u>0$. Indeed couple to a stationary chain and to the chain started at the larger of the two initial values. All coincide once the upper chain hits the minimum parity value $c_0\in\{0,1\}$. For any start $x$, the mean time to hit that value is at most $(x-c_0)/2+O_Q(1)$. Use the potential zero at $c_0$ with increments $1+4(Q+2)Q^{-x}$ from $x-2$ to $x$. Its expected decrease before hitting is at least one since
$$
 D(x)-U(x)\ge 1-(Q+2)Q^{-x},\qquad D(x)-Q^{-2}U(x)\ge1/4
 \quad(x\ge2).
$$
Sum up to a bounded stopping time and pass to the limit. The upper chain needs at least $(c-c_0)/2$ steps, so the expected excess over that baseline is bounded by the potential estimate and bounded stationary mean. Markov's inequality proves the coupling bound.

Set $u=\lceil s^{1/4}\rceil$. If $s-R>u$, (2) with $a=u$ and $\pi_{s,Q}(R)\le(1+Q)Q^{R-s}$ give (3), since a binomial atom is $O_Q(s^{-1/2})$ by Stirling's formula. Otherwise condition on the first $\delta$ columns in the split coordinates of §4. When $W\le R-p$ the target rank bound holds surely. When $W>s-p+2\delta+2u$, the starting rank is at least $W-\delta$ and $d/2$ remaining steps exceed half the starting corank by at least $u$. The conditional probability then differs from $\pi_{s,Q}(R)$ by $O_Q(1/u)$. For $R<s$ the intervening interval has at most $3u+2\delta$ integer values, giving (3) once more by the atom bound. For $R\ge s$ the identity holds exactly.
