# Full flattening ranks of the characteristic-two determinant gradient

**Research draft.** Fix $k=\mathbb F_q$ of characteristic two. On tensors of side $n$ use the relative invariant and gradient
$$
        D(T)=\sum_{\sigma,\tau\in S_n}
                  \prod_{i=1}^n T_{i,\sigma(i),\tau(i)},\qquad
        U(T)=\nabla D(T).
$$
A minor of order $m$ is $D$ on a restriction to $m$ coordinates in each mode. The order-zero minor is one. Each entry of $U$ is the minor obtained by deleting its three labels. A flattening of $U$ is a matrix of size $n$ by $n^2$, with any one of the modes assigned to the rows.

**Theorem.** Let $T$ be uniform. For a prescribed mode and any fixed nonzero linear combination of its rows of $U$, the probability of a zero matrix after reshaping the combination is $O_q(q^{-2n})$. With probability $1-O_q(q^{-n})$ **all three flattenings of $U$ have full row rank**. Moreover
$$
   \Pr[D(T)=0]=q^{-1}+O_q(q^{-2n}),\qquad
   \Pr[D(T)=b]=q^{-1}+O_q(q^{-2n})\quad(b\in k^\times).
$$
All three flattenings still have full row rank with probability $1-O_q(q^{-n})$ conditional on $D(T)=0$.

The full rank assertion holds simultaneously in all presentations. Indeed $D$ is alternating multilinear in the slices of each mode. Swapping assignments at two equal slices pairs the terms without fixed points. Thus under three basis changes it transforms by the determinant product, and its gradient transforms by the contragredient actions times this product. The same alternation shows that vanishing of all minors of a prescribed order is basis invariant. These assertions also follow from [intrinsic endomorphisms, §1](../TensorIntrinsicSubspaces/Intrinsic.md), which gives deterministic evaluation in $2^n\operatorname{poly}_q(n)$ time and polynomial space. For $D(T)\ne0$ full row rank follows already from cofactor expansion. The zero fiber is the substantive case.

**Slice corollary.** Every nonzero label in every mode of the gradient gives a matrix of rank greater than $n/4$ except on a simultaneous event of probability $O_q(q^{-n/2})$.

## 1. Rectangular probabilities

Let $f_N(r)$ be the probability that all minors of order $m=N-r$ vanish on a uniform tensor of shape
$$
                              m\times N\times N .
$$
Use $r\ge1$ and put $f_N(r)=0$ for $r\ge N$. In particular $f_N(1)$ is the vanishing probability of one prescribed cofactor matrix on the $N$-cube.

We use a simple bound for adjoining one extra first-mode slice to $j$ old matrices of side $B$, with $0\le j<B$. The list of minors of order $j+1$ in the augmented tensor is a linear function of the new slice. If the old list of order-$j$ minors contains a nonzero value, the rank of that linear function is at least $(B-j)^2$. Indeed fix the two old coordinate sets of this nonzero minor. Append an extra label to each set. As the two labels vary, use just the coefficients at the entries of the new slice indexed by the two appended labels. This square coefficient matrix is diagonal with the chosen nonzero minor on every diagonal position. In case all old minors vanish, expansion gives rank zero.

For two independently chosen new slices, ask for the vanishing of both lists obtained by adjoining one slice at a time to the same old list. Conditional on the old matrices, the probability is $q^{-2l}$ where $l$ is the rank just considered. Except when all old minors vanish, this is at most $q^{-(B-j)^2}q^{-l}$. This second use of the same linear function is the source of the gain in the recurrences.

## 2. Rectangles with at least two extra labels

For $2\le r<N$ put $b_r=q^{-2r-1}$ and $c_r=q^{-r^2}$. We have
$$
 f_N(r)\le b_r f_{N-1}(r-1)
          +(1-b_r)\big(c_r f_{N-1}(r)+(1-c_r)f_{N-1}(r+1)\big).
 \tag{1}
$$
Expose the old tensor of shape $m\times(N-1)\times(N-1)$. Its order-$m$ minors must vanish, at cost $f_{N-1}(r-1)$.

Suppose some old minor of order $m-1$ is nonzero. Take its index sets and add the unique missing first label $i$, the fresh second label and any unused old third label. This gives $r$ independent equations on the fresh face. Indeed the entries with first label $i$, fresh second label and unused old third label have a diagonal coefficient matrix with the selected nonzero minor on its diagonal. Reversing the last two modes gives $r$ further independent equations on the disjoint fresh third face. Finally use both fresh labels and the first label $i$ in the same minor extension. The corner entry at these three labels has the selected nonzero minor as its coefficient and is independent of both previous faces. Thus the three sets of tests cost probability at most $b_r$ conditional on the old tensor.

Let $A$ be the event that all old minors of order $m-1$ vanish. It implies old order-$m$ vanishing. Hence
$$
                  f_N(r)\le b_r f_{N-1}(r-1)+(1-b_r)\Pr(A).
$$
For $m=1$ the event $A$ is impossible. Otherwise expose just the first $m-2$ slices of the old tensor. Vanishing in $A$ requires that adjoining either one of the last two slices makes all order-$(m-1)$ minors zero. Use the two-slice estimate of §1 with $B=N-1$ and $j=m-2$, so $B-j=r$. The one-slice probability averaged over the exposed slices is $f_{N-1}(r)$. The probability that the old order-$(m-2)$ minors on those exposed slices all vanish is $f_{N-1}(r+1)$, and the conditional one-slice probability in that case is one. Consequently
$$
               \Pr(A)\le c_r f_{N-1}(r)+(1-c_r) f_{N-1}(r+1).
$$
This proves (1).

## 3. The first rectangle and two gradient tests

For $N\ge3$ put $a=N-1$. We claim
$$
   f_N(1)\le q^{-2a}
       +\big(q^{-4}+(q+1)q^{-a}\big) f_a(1)
       +(1-q^{-4})f_a(2).
       \tag{2}
$$
Expose the old $a$-cube and write $R_Y,R_Z$ for its gradient ranks in the last two modes. Vanishing of the order-$a$ minors replacing one second label by the fresh second label costs $q^{-R_Y}$ by expansion in that slice. The analogous tests using a fresh third label have independent entries. Ignoring all other requirements gives
$$
                f_N(1)\le \mathbb E q^{-R_Y-R_Z}
                         \le \mathbb E q^{-2R_Y},
$$
by Cauchy–Schwarz and symmetry of the two distributions.

The last expectation is the probability that two independent uniform coefficient vectors in $k^a$ give zero linear combinations of the gradient rows in mode $Y$. The probability of two zero vectors is $q^{-2a}$. The probability that they span a line is at most $(q+1)q^{-a}$, by distinguishing whether the first vector vanishes. Conditional on any fixed linearly dependent pair spanning a line, the chance of success on the old cube is $f_a(1)$ by covariance.

For any fixed linearly independent pair the same covariance lets us use the first two coordinate vectors. Expose the other $a-2$ slices in this mode. Each of the first two slices must separately extend these to an array whose order-$(a-1)$ minors all vanish. Apply the two-slice estimate with $B=a$ and $j=a-2$. The conditional success probability averaged over the $a-2$ slices is bounded by
$$
                    q^{-4} f_a(1)+(1-q^{-4}) f_a(2).
$$
This gives (2).

## 4. Summing the recurrences

Define $\eta_2=0.795q^{-2}$ and $\eta_r=0.53q^{-2r+2}$ for $r\ge3$. Put $w_1=1$ and $w_r=\eta_r w_{r-1}$ for $r\ge2$. For some constant $C_q$ we have
$$
                         f_N(r)\le C_q q^{-2N} w_r .
                         \tag{3}
$$
To verify this by induction, first consider (1) divided by the proposed bound. Its right side after induction is at most
$$
               q^2\big(b_r/\eta_r+(1-b_r)
                      (c_r+(1-c_r)\eta_{r+1})\big).
$$
For $r=2$ and $q=2$ this equals
$$
            \frac{1}{2\cdot0.795}
              +\frac{31}{32}\left(\frac14+\frac{15}{16}\frac{0.53}{4}\right)
                <0.993.
$$
For $r=2$ and $q\ge4$ it is bounded by $1/(0.795q)+1.53/q^2<1$. For $r\ge3$ it is bounded by
$$
                  \frac{1}{0.53q}+q^{-7}+0.53q^{-4}<1.
$$
For (2) the corresponding bound is
$$
         q^2/C_q + (q+1)q^{3-N}
                  +q^{-2}+(1-q^{-4})\,0.795.
$$
The last two terms sum to at most $0.996$ for $q=2$ and at most $0.858$ for $q\ge4$. Choose $N_0$ so the second term is below $0.001$ for $N\ge N_0$ and choose $C_q$ so the first term is below $0.001$ and all the finitely many initial cases $1\le r<N<N_0$ hold. This proves (3).

In particular $f_n(1)=O_q(q^{-2n})$. The transformation law extends this bound to every prescribed nonzero row combination. A union bound over the three modes and all projective coefficient vectors gives full row rank except with probability $O_q(q^{-n})$.

Finally expose all but the first slice of the $n$-cube. Its cofactor matrix is independent of that first slice. If the matrix is nonzero, $D$ is a nonzero linear functional of the fresh slice and so is uniform. Otherwise $D$ is zero. The latter event has probability $f_n(1)$, giving the stated probabilities and a lower bound $1/q$ on the zero fiber. Dividing the unconditional failure bound by this lower bound proves the conditional assertion. $\square$

## 5. From two rows to all slice ranks

Fix a nonzero label in the first mode of $U$ and let $M$ be its $n$-square matrix in the other modes. For any two independent coefficient vectors taking linear combinations of the rows of $M$, we claim that both combinations vanish with probability $O_q(q^{-2n})$. By covariance we may use the first label and the first two rows.

Delete the first slice in the first mode of $T$ and expose all but the first two second-mode slices in this restriction. The remaining random slices are independent matrices of shape $(n-1)\times n$. The two required rows are obtained from them in reverse order by the same linear map $L$ to $k^n$. It lists the order-$(n-1)$ minors obtained by adjoining a fresh second-mode slice to the exposed tensor, omitting one third-mode label at a time.

For a fixed nonzero row $z$, the probability that $zL=0$ is $f_{n-1}(1)$. By changing the third basis we can take $z$ to be the first coordinate functional, since the output list transforms by the contragredient action times the determinant. The coefficients of that component of $L$ are then all the order-$(n-2)$ minors of the old array with first third-mode label omitted, of shape $(n-1)\times(n-2)\times(n-1)$, together with some zeros. This proves the identity.

Put $h=n-\operatorname{rank} L$. Counting the nonzero left null vectors gives
$$
             \mathbb E(q^h-1)=(q^n-1)f_{n-1}(1)=O_q(q^{-n}).
$$
Since $q^{2h}-1\le(q^n+1)(q^h-1)$, we obtain $\mathbb E q^{2h}=O_q(1)$. The two fresh slices both pass with probability $\mathbb E q^{-2\operatorname{rank} L}=O_q(q^{-2n})$, proving the claim.

There are at most $q^{2n}$ ordered independent row pairs to test. Thus the expected number of ordered independent pairs in the left kernel of $M$ is $O_q(1)$. Rank at most $r\le n-2$ gives at least $(q^{n-r}-1)(q^{n-r}-q)$ such pairs, so
$$
                   \Pr[\operatorname{rank}M\le r]
                                = O_q(q^{-2(n-r)}).
$$
Use $r=\lfloor n/4\rfloor$ and sum over all nonzero labels and the three modes. This proves the slice corollary. $\square$

### Scope

The estimate controls the flattenings of a single intrinsic dual tensor. It supplies no failure bound for commutation or generation of an algebra by operators built from that tensor. The cost $2^n$ of evaluation is at most $q^{n/2}$ for even $q\ge4$.
