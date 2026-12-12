# Joint trace-hull tails for tensor slices

**Research draft.** Fix $k=\mathbb F_q$, and choose a uniform linear pencil $T:k^n\to M_n(k)$. At each invertible label $x$ define $h(x)$ as the nullity of the symmetric form
$$
         (y,z)\longmapsto
          \operatorname{tr}(T(x)^{-1}T(y)T(x)^{-1}T(z)).
$$
For an injective pencil this is the trace-hull dimension of its normalized space. These quantities are invariant under the three ground changes of basis, with the corresponding relabeling.

**Theorem.** There are positive constants $\delta,\eta,C$ depending at most on $q$ with the following properties.

1. There is a common exceptional event of probability at most $q^{-\eta n^2}$. For any specified independent labels $x_1,\ldots,x_r$ with $r\le\delta n$, the probability outside that event that they are all invertible with each $h(x_i)\ge t$ is at most $q^{-\eta r t^2}$ for $C\le t\le n$.
2. Except with probability at most $q^{-4n}$ for large $n$, every subspace of codimension $c\le\eta\sqrt{n/\log(n+1)}$ contains an invertible label with $h(x)\le C\sqrt{c+1}$, simultaneously in all presentations. In particular all subspaces of codimension $O(\log^2 n)$ have such labels with hull of logarithmic dimension.

The result controls prescribed lists with linearly many positions and a simultaneous family of large subspaces. It does not give a logarithmic bound on every half-dimensional subspace.

## 1. An affine agreement bound for inverse matrices

For a uniform invertible $A$, let $M$ be fixed and let $\lambda\in k$. Assume either $\operatorname{rank} M\ge 9n/10$ or $M=0$ and $\lambda\ne0$. For any fixed affine linear map $L$ from matrices to matrices,
$$
  \Pr[A^{-1}MA^{-1}+\lambda A^{-1}=L(A)]
                           \le q^{-\Omega(n^2)}.
  \tag{1}
$$

We use two elementary facts. A uniform matrix of side lengths $a,b$ has probability at most $4q^{-(a-j)(b-j)}$ to have rank at most $j\le\min(a,b)$ by counting possible image spaces. Also a subset of a product of finite vector spaces of density $\rho$ contains all four corners of a random rectangle with probability at least $\rho^4$, by Cauchy–Schwarz twice. Here the rectangle is $(x,y),(x+u,y),(x,y+v),(x+u,y+v)$ for four independent uniform choices of $x,y,u,v$.

First suppose $M$ has high rank. Take disjoint coordinate blocks $I_1,I_2,J$ of size $a=\lfloor n/3\rfloor$. Put $I=I_1\oplus I_2$. Write
$$
                  A=A_0(1+X),\qquad X:J\to I
$$
with all other entries of $X$ zero. Draw $A_0$ uniform invertible and $X$ independently uniform. This gives the required uniform law, and $A^{-1}=(1-X)A_0^{-1}$ since $X^2=0$. For fixed $A_0$ the agreement equation after right multiplication by $A_0$ and restriction to its $I,J$ block is
$$
                       X D X=\text{an affine function of }X,
           \qquad D=(A_0^{-1} M)_{J,I}.
$$
The restriction $D_2$ to columns $I_2$ has rank at least $a/3$ outside probability $q^{-\Omega(n^2)}$. Indeed the columns of $M$ there span dimension at least $a-n/10$, and their images under $A_0^{-1}$ followed by projection onto $J$ have the required rank by the rectangular bound. Conditioning a uniform square matrix to be invertible costs at most a constant factor.

Use the rectangle bound in the row blocks $I_1,I_2$ of $X$. For increments $Y:J\to I_1$ and $Z:J\to I_2$, four agreements imply $YDZ+ZDY=0$ by subtraction. The two terms have disjoint row support, so $Y D_2 Z=0$ in the corresponding blocks. With the indicated lower bound on $\operatorname{rank}D_2$, a uniform $Z$ makes $D_2Z$ have rank at least $a/6$ except with probability $q^{-\Omega(n^2)}$ by the same rectangular bound. The independent $Y$ annihilates this image with probability at most $q^{-a^2/6}$. Thus the fourth power of the agreement density on each good fiber is exponentially small in $n^2$. Averaging proves (1).

For $M=0$ take three disjoint blocks $I,J,K$ of size $a$ and use $A=A_0(1+X+Y)$ with independent uniform $X:J\to I$, $Y:K\to J$. The inverse is $(1-X-Y+XY)A_0^{-1}$. Four agreements imply that the product of two independent uniform $a$-square increments is zero. This costs $q^{-\Omega(n^2)}$ as above and proves (1) in the remaining case.

## 2. Independent constraints at different marks

With failure probability at most $q^{-\Omega(n^2)}$, for every independent list of at most $\delta n$ invertible labels $x_i$, the map
$$
       (y_i)_i\longmapsto\sum_i T(x_i)^{-1}T(y_i)T(x_i)^{-1}
       \tag{2}
$$
is injective. To prove this, fix the labels and a nonzero tuple $(y_i)$, taking $y_1\ne0$ after permuting. In a label basis beginning with the $x_i$, condition on all basis slices except $A=T(x_1)$. The term at $1$ is
$$
                        A^{-1}MA^{-1}+\lambda A^{-1}
$$
when $T(y_1)=M+\lambda A$. If $y_1$ is a multiple of $x_1$ the second case of (1) applies. Otherwise before conditioning, $M$ is uniform, so it has the required rank except with probability $q^{-\Omega(n^2)}$. All other terms are affine in $A$ whenever the other marked slices are invertible. Thus (1) bounds the probability of a relation with all marked slices invertible. There are at most $q^{2rn}$ choices at each length $r$. Taking $\delta$ sufficiently small proves the assertion. Define the common exceptional event to be failure of this assertion.

## 3. Exposing the remaining slices

Fix an independent list of $r\le\delta n$ labels, extend to a basis and expose the slices in that order. Require the first $r$ slices to be invertible. At each stage with current span $D$ let $h_i$ be the nullity of the $i$th form restricted to $D$, and let $H_i$ be its radical in $D$. Stop the experiment unsuccessfully if (2) on $(y_i)\in D^r$ is noninjective. Such a stop can only happen within the exceptional event and uses only exposed slices.

Adding the new slice $B$ changes each nullity by at most one. The nullity falls by one whenever the new cross term is nonzero on $H_i$. Indeed, after clearing a nonsingular block the old zero block gains one row and column, giving rank two in that case. Vanishing of the cross term is precisely orthogonality of $B$ for the trace pairing to
$$
                       T(x_i)^{-1} T(H_i) T(x_i)^{-1}.
$$
Before any stop these spaces have dimensions $h_i$ and are in direct sum by (2). Since the trace pairing on all matrices is nondegenerate, the vanishing events are conditionally independent with probabilities $q^{-h_i}$. No conditioning on future success of (2) is used.

Realize these events by independent uniform real variables $U_i$ in $[0,1]$ at each step, using the condition $U_i\le q^{-h_i}$ and drawing the new slice conditionally. Until a stop the nullities are dominated coordinatewise by independent chains started at $r$. A chain at $j$ moves up one for $U_i\le\min(1,q^{1-j})$, down one otherwise. Indeed if $h_i$ is $j$ or $j-1$ a chain descent forces an actual descent, and if $h_i\le j-2$ even an actual rise is harmless.

Here is a tail bound after $n-r$ steps, with $\delta<1/8$. For an integer $t$ sufficiently large put $a=\lfloor t/2\rfloor$. If the final value is at least $t$ and the chain ever visited $a$, the final segment from its last visit has length $l\ge t-a$, stays at or above $a$, and requires at least $l/2$ upward moves. The probability is at most
$$
                    \sum_{l\ge t-a} 2^l q^{-(a-1)l/2}
                          \le q^{-\Omega(t^2)} .
$$
If it never visited $a$, it must have stayed above $a$ throughout and made at least $(n-2r)/2$ upward moves, at cost at most $2^n q^{-(a-1)(n-2r)/2}=q^{-\Omega(t^2)}$ for $t\le n$. Independence of the chains now proves assertion 1.

## 4. Invertible labels in large subspaces

We need a density estimate to avoid a union bound over every choice of the marked labels. Put $\gamma=\prod_{j\ge1}(1-q^{-j})>0$. We claim that for sufficiently small $\epsilon>0$, except with probability at most $q^{-6n}$, every subspace $D$ of codimension $c\le\epsilon\sqrt{n/\log(n+1)}$ has at least a $\gamma/16$ fraction of invertible projective labels.

Fix $D$ and take an independent uniform ordered basis of it. Split the basis into blocks of length $b=\lceil 10\log_q(n+1)\rceil$, discarding a remainder. For each block consider the $N=(q^b-1)/(q-1)$ projective labels of its span. Put $l=2\lceil A(c+1)\rceil$ for a sufficiently large fixed constant $A$ and put $m=bl$. We choose $\epsilon$ small enough after $A$ that $lm\le n/4$ for all large $n$.

For one block expose just the first $n-m$ rows. Except with probability at most $4Nq^{-m}$ all $N$ rectangular slices have full row rank by the rectangular bound. Their kernels then have dimension $m$. Except with further probability $q^{-\Omega(n)}$, any at most $l$ of the kernels are in direct sum. Indeed a failure yields a minimal dependence among nonzero kernel vectors $y_i$ at distinct projective labels $x_i$, with $2\le j\le l$ terms. Rescale so that the last vector is the sum of the earlier ones. Those earlier vectors are independent, so the tensors $x_i\otimes y_i$ for all $j$ are independent. A relation involving the last one would force its label to be proportional to an earlier label by comparison of coefficients. Thus the probability of a failure is bounded by
$$
          \sum_{j=2}^l N^j q^{n(j-1)}q^{-(n-m)j}
                     \le\sum_{j=2}^l q^{bj+mj-n}
                     \le q^{-\Omega(n)}.
$$

On the good exposure the last $m$ rows restricted to these kernels give $l$-wise independent uniform $m$-square matrices. Indeed for each new row the coefficient tensors from any at most $l$ kernel bases are independent by the direct sums. Invertibility of the original slice is equivalent to invertibility of the associated small matrix, with probability at least $\gamma$. If $Z$ counts successes, the conditional $l$th centered moment is at most $l^{l+1}N^{l/2}$. In its expansion each singleton index vanishes by independence, leaving at most $l/2$ distinct indices and products bounded by one. Thus
$$
             \Pr[Z<\gamma N/2\mid\text{good exposure}]
                  \le l^{l+1}(2/\gamma)^l N^{-l/2}.
$$
Combining with the earlier estimates, the probability a block has fewer than $\gamma N/2$ successes is at most $q^{-bl/5}$ for all sufficiently large $n$. Here $l=O(\sqrt{n/\log(n+1)})$, and $b$ exceeds $10\log_q n$ up to rounding.

For each fixed basis, block events are independent in the random tensor. With $J=\lfloor(n-c)/b\rfloor$ blocks the probability that at least half are bad is at most $2^J q^{-blJ/10}$. Conversely, for any fixed tensor with invertible fraction below $\gamma/16$ on $D$, each block in the random basis has expected fraction below $\gamma/16$ by symmetry. The expected fraction of good blocks is then at most $1/8$ by Markov's inequality. Thus at least half are bad with probability at least $3/4$. Averaging in both orders and summing over at most $4q^{cn}$ choices of $D$ at each $c$ proves the claim for sufficiently large $A$.

## 5. Simultaneous conclusion

Take $r=\lfloor\delta n\rfloor$. For each fixed $D$ of codimension in the asserted range sample $r$ independent labels uniformly among ordered linearly independent lists in $D$. If the invertible fraction is at least $\gamma/16$, the conditional probability for a fixed tensor that all sampled labels are invertible is at least $(\gamma/32)^r$ for large $n$, since each preceding span removes a negligible fraction. If every invertible label in $D$ has nullity at least $t$, outside the common exception of §2 this gives a probability bound for such tensors of
$$
                       (32/\gamma)^r q^{-\eta r t^2}
$$
by assertion 1. For $t=\lceil C\sqrt{c+1}\rceil$ with sufficiently large $C$ this beats the $4q^{cn}$ subspaces with margin at least $6n$ in the exponent. Summing over $c$ and adding the two common exceptions proves assertion 2, decreasing $\eta$ and increasing $C$ as needed. The simultaneous properties are invariant under the three basis changes. $\square$
