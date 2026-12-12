# An inner product inside the mixed discriminant

**Research draft.** Over a finite field $k=\mathbb F_q$ define the mixed discriminant of $n$ square matrices of side $n$ by
$$
               D(A)=[x_1\cdots x_n]\det\left(\sum_i x_i A_i\right).
$$
This uses no factorial normalization. In characteristic two this is the [intrinsic tensor invariant](../TensorIntrinsicSubspaces/Intrinsic.md). We consider an explicit tensor split between two parties by slices. The parties can read their own entries and do arbitrary local computation. This is a different restriction from [determinant probes](Probes.md).

**Theorem.** Split the slices into blocks of sizes $m,l$ with $m+l=n$, $m\ge1$, $l\ge2$. By setting entries to constants or signed input coordinates, one can realize
$$
              D(A)=\sum_{\nu=1}^{N} X_\nu Y_\nu,\qquad
              N=ml(l-1),
$$
where the first block depends only on $X\in k^N$ and the second only on $Y\in k^N$. Each input coordinate occurs in just one entry. In particular, for $m=\lfloor n/3\rfloor$ we get $N=4n^3/27+O(n^2)$.

Consequently every randomized $p$-pass streaming algorithm reading the explicit slices in order, with $S$ bits of working memory and error at most $1/3$ on each input, satisfies
$$
                   (2p-1)S\ \ge\ N\log_2 q-2\log_2 3.
$$
This holds even if correctness is required only on average on the uniform embedded input distribution. Over a binary field of two elements, the output is one bit. The result concerns worst-case explicit tensors or a special distribution, not a uniform tensor. It gives no obstruction to polynomial-space random access.

## 1. The embedding

Let the rows consist of $m-1$ upper rows and $l+1$ lower rows. Denote the lower rows by $1,\ldots,l,*$. Let the columns be $m$ left columns and $l$ right columns. Use independent variables $X_{iab},Y_{iab}$ for $1\le i\le m$, $1\le a,b\le l$, $a\ne b$.

The first $m$ slices are indexed by $i$. In left column $i$ put the upper vector $u_i$, where $u_i=e_i$ for $i<m$ and $u_m$ is all ones. In lower row $a$ and right column $b$ put $X_{iab}$ for $a\ne b$. All other entries are zero.

The last $l$ slices are indexed by $j$. Put one in lower row $j$ and right column $j$. In row $*$ put one in each right column except $j$. In lower row $b\ne j$ among the numbered rows and left column $i$ put $\epsilon_{ijb}Y_{ijb}$, where the signs are fixed below. All other entries are zero.

The coefficient in question sums signed choices of one entry per slice using each row and column once. All upper rows must be filled from the first block. Hence exactly one slice $i$ there uses a variable $X_{iab}$. In the other slices of that block the choice is unique. If $i=m$ the standard vectors fill the upper rows, and otherwise the all-ones column must supply the one missing row. Exactly the left column $i$ remains free.

In the second block a single slice $j$ must use a $Y$ entry, in that left column. Another slice must supply row $*$. If $j=b$, all remaining numbered diagonal choices use exactly the available right columns, and moving one of them to row $*$ would require using its own forbidden column. Hence $j\ne b$. Slice $b$ is then present and cannot use its diagonal since right column $b$ was used by $X$. It must supply row $*$ in right column $j$. All other second-block slices except $j,b$ use their diagonal. This leaves exactly the numbered lower rows $j,b$ for the two variables. Since $a\ne b$ we must have $a=j$, and the $Y$ entry lies in row $b$.

Thus for each $X_{iab}$ there is exactly one completion and it uses precisely $Y_{iab}$. Set $\epsilon_{iab}$ to the sign of the corresponding permutation of columns relative to rows. The two signs cancel. In characteristic two use all ones. This proves the identity.

## 2. Communication and passes

Let $\chi$ be a nontrivial additive character of $k$. The complex matrix
$$
                    H_{XY}=\chi\left(\sum_\nu X_\nu Y_\nu\right)
$$
has mutually orthogonal rows of squared norm $Q=q^N$ by character orthogonality. Thus on any rectangle $U\times V$ the absolute sum of its entries is at most $\sqrt{Q |U||V|}$ by Cauchy–Schwarz.

Fix the coins in a randomized communication protocol so its average success on uniform independent $X,Y$ is at least $2/3$. Its transcripts partition the input pairs into at most $2^c$ rectangles for communication at most $c$ bits. This follows by induction, since each next bit at a given transcript restricts one party's set. The final output need only be known to the last party. Hence on each rectangle its character is a unit-modulus function of just that party's input. The rectangle estimate still holds after multiplying by the conjugate of this function, by the same norm inequality.

The real part of the correlation between $H$ and the character of the output is at least $1/3$, since correct outputs contribute one and other outputs at least minus one. The absolute correlation is at most
$$
     Q^{-2}\sum_{\text{rectangles }U\times V}\sqrt{Q|U||V|}
                       \le 2^{c/2} Q^{-1/2}
$$
by another Cauchy–Schwarz inequality. Thus $c\ge N\log_2 q-2\log_2 3$.

For a slice stream simulate each party's part locally and send only the memory state at a block boundary or between successive passes. The coins may be shared, with fresh random bits allocated separately for each block and pass. There are $2p-1$ messages, proving the asserted bound. For a fixed different order of the slices permute the construction accordingly. $\square$

The embedding also gives a rank bound for separated formulas. Any sum of complex products $f_i(A_{\rm first})g_i(A_{\rm last})$ representing $\chi(D)$ requires at least $q^N$ terms since the embedded matrix is nonsingular. Over $\mathbb F_2$, representing $D$ itself with complex products requires at least $2^N-1$ terms by $(-1)^D=1-2D$. These rank statements concern a fixed split and a scalar output, with no restriction on how either party computes its functions.

## 3. One pass on a fully uniform tensor

**Theorem.** Suppose $q$ is even. For independent uniform slices, a randomized one-pass algorithm computing $D$ with success at least $2/3$ over the input and its coins needs
$$
                     S\ \ge\ m(n-m)^2\log_2 q-O(1)
$$
bits of memory after the first $m$ slices whenever $1\le m<n$ and $n-m$ is sufficiently large. Here $S$ bounds the number of bits retained across that boundary. Even allowing variable-length states, expected space is $\Omega(n^3\log q)$ for $m=\lfloor n/3\rfloor$.

### Prefix states

Use bases of $V=k^n$ and $W=k^n$ to regard each slice as an element of $V\otimes W$. Multiply in $\bigoplus_{a=0}^n\Lambda^a V\otimes\Lambda^a W$ by exterior multiplication separately in the two factors. The coefficient of the top basis vector in the product of the $n$ slices is exactly $D$. Indeed only selections with distinct rows and distinct columns contribute, and signs disappear. Every slice squares to zero in characteristic two by expansion in the elementary basis.

For every nonzero element $P$ in degree $a<n$, the linear map $B\mapsto PB$ on slices has rank at least $(n-a)^2$. Choose a nonzero coefficient of $P$ indexed by an $a$-set of rows and an $a$-set of columns. Restrict $B$ to the complementary rectangle. In each output coefficient obtained by adjoining one row and one column to those sets, the only contribution is that chosen coefficient times the corresponding entry of $B$.

Let $P$ be the product of the first $m$ random slices and put $l=n-m$. Sequential use of the rank bound gives
$$
                \Pr[P=0]\le\sum_{r=l+1}^n q^{-r^2}.
$$
For every particular nonzero $P_0$ of degree $m$,
$$
                \Pr[P=P_0]\le q^{-ml^2}.
$$
Indeed each of the $m$ slices must annihilate $P_0$, because its own square is zero. They are independent and the annihilator has codimension at least $l^2$.

### Distinguishing states by suffixes

Fix a nontrivial additive character $\chi$ of $k$, taking values in $\{1,-1\}$. To each possible $P$ assign the real function $f_P$ on the last $l$ slices given by applying $\chi$ to the top coefficient of their product with $P$. Use the uniform probability inner product. Each $f_P$ has norm one. For $P\ne P'$ we have
$$
           |\langle f_P,f_{P'}\rangle|
              \le\sum_{r=2}^l q^{-r^2}\le 1/15.
$$
Indeed multiply $P-P'$ by the first $l-1$ suffix slices. The rank estimate bounds the chance of reaching zero by the displayed sum. Otherwise averaging the final uniform slice gives zero by character orthogonality. For the numerical bound use $r^2\ge4(r-1)$ for $r\ge2$.

Fix the coins and a memory state after $m$ slices. Its response on uniform suffixes gives a single norm-one function $g$ by applying $\chi$ to its output. Public fresh coins for the suffix can be fixed independently of the prefix. Any prefix yielding this state and having at least $13/20$ conditional success satisfies $\langle g,f_P\rangle\ge3/10$. There are at most $50$ distinct such products. In fact, if $u$ of them qualify, Cauchy–Schwarz applied to the sum of their functions gives
$$
            (3u/10)^2\le u+u(u-1)/15 .
$$

By averaging, at least $1/21$ of all prefix and coin pairs have conditional success at least $13/20$, since the overall success is at least $2/3$. For each choice of coins the fraction of qualifying prefixes with a nonzero product and a memory state of at most $s$ bits is at most $50\cdot 2^{s+1} q^{-ml^2}$ by the atom bound and the count of bit strings. Hence
$$
        \Pr[\text{state length}>s]\ \ge\
              1/21-\sum_{r=l+1}^n q^{-r^2}-50\cdot 2^{s+1}q^{-ml^2}.
$$
Choosing $s=\lfloor ml^2\log_2 q\rfloor-14$ leaves a positive absolute lower bound for sufficiently large $l$. This proves both assertions. $\square$

This argument addresses one pass through full slices. It does not establish the multipass bound under the fully uniform law, or a bound for a different tensor isomorphism algorithm that does not compute $D$.
