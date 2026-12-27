# Two constraints on adaptive one-way forehead protocols

In the deterministic one-way model sender $i$ sees the preceding transcript and all blocks except block $i$. The last player sees all blocks except $y$ and outputs one bit after the messages. See [Yang and Zhang, Definition 2.3](https://arxiv.org/pdf/2506.12420). Write $X$ for all blocks other than $y$. Use binary protocol trees of depth $C$ with public message boundaries and arbitrary decoders at leaves. Fixed lengths and prefix-free messages fit this convention. Delimiting arbitrary messages by encoding each bit with two bits and adding a stop bit per message costs at most $2C+k$ for $k$ players.

We give an explicit function for $k=\lceil\log_2 n\rceil$ and necessary conditions for low communication. They imply linear cost under a bounded degree hypothesis on the **differences** of message bits as $y$ varies. The degree of any function of $X$ alone can be arbitrary. The unrestricted superlogarithmic lower bound remains open here.

## Function

Take odd $m=2t+1\ge5$. Each of the $k-1$ blocks consists of an $m$-bit $u_i$ and a $(2m-1)$-bit $v_i$. Work over the two-element field. Interpret bit strings as polynomial coefficient lists starting in degree zero. Let $L_y(v)$ be the coefficients of degrees $m-1$ through $2m-2$ of the ordinary product $vy$, with $y$ of length $m$. Put
$$
 U=\sum_i u_i,\quad V=\sum_i v_i,\quad
 f(X,y)=H(U+L_y(V)),\qquad
 H(w)=1_{\{|w|\ge t+1\}}+1_{\{w=0\}},
$$
where $|w|$ denotes Hamming weight. This takes polynomial time. Choosing the largest odd $m$ with $3m-1\le n$ and padding gives $n$ bits per block. With total input length $n$ one can instead use $m=\Theta(n/k)$ by padding.

## A necessary inequality on every varying block

Fix all $v_i$ so $V$ is the monomial of degree $m-1$. Let $u_i=A_i z+e_i$ for arbitrary binary $m$ by $m$ matrices with $\sum_i A_i$ invertible. On this slice the matrix of outputs, with rows $z$ and columns $y$, has binary rank $2^m$. Indeed after permuting rows it has entries $H(z+y)$. Its square is the identity. The off-diagonal sums cancel by pairing terms under translation by the difference of the indices, while the support size $2^{m-1}+1$ is odd.

For a history $h$ let $b_h(z,y)$ denote its next bit on the slice, defined on all inputs by any extension of the local rule. Decompose
$$
 b_h(z,y)=a_h(z)+\sum_{j=1}^{R_h} g_{hj}(z) p_{hj}(z,y)
$$
with arbitrary $a_h,g_{hj}$ and with each $p_{hj}$ of binary multilinear degree at most $d_h$ in $z$ for every fixed $y$. Degrees and term counts can differ by history. Allow $R_h=0$ for pure advice. Set $B(m,D)=\sum_{j=0}^{\min(m,D)}\binom mj$. For every such decomposition,
$$
 2^m\ \le\ \sum_{\ell}\ \sum_{S\subseteq P_\ell}
 \left(\prod_{h\in S}R_h\right)
 B\left(m,\sum_{h\in S} d_h\right). \tag{1}
$$
Here $P_\ell$ is the set of internal nodes on the path to leaf $\ell$.

Indeed write the output as the sum over leaves of the decoder times the path indicator. For each node the edge indicator is the bit or its complement. Expand the product by selecting a summand with index $j$ at nodes in $S$ and the advice or its complement elsewhere. Each resulting matrix is a row multiplier independent of $y$ times a polynomial in $z$ whose coefficients are functions of $y$. Its columns belong to one common space spanned by the row multiplier times monomials through the indicated degree. Counting these dimensions proves (1). One may also use the dimension of the joint sum of these spaces before the last inequality.

Suppose $R_h\le R$ and $d_h\le d$ on the slice. Then
$$
 2^m\le [2(1+R)]^C B(m,Cd).
$$
Either $Cd>m/4$ or $C\log_2(2+2R)\ge (1-h_2(1/4))m$, by the binary entropy bound on the binomial sum. Thus
$$
 C=\Omega\left(\frac{m}{1+d+\log_2(1+R)}\right).
$$
For example if $b_h(z,y)+b_h(z,0)$ has degree at most $d$ in $z$, take $R=1$. Even polynomially many arbitrary row multipliers with polylogarithmic degree still give a superlogarithmic bound. One slice suffices. In particular vary just $u_i$ for any chosen $i$. Every bit sent by $i$ then has degree zero in $z$ and only the other senders can supply the missing dependence. A cheap protocol has to pass (1) for **every** choice of the varying block and every permitted change of coordinates.

## A collision test on individual leaves

For any distinct $y,y'$, the two arguments of $H$ are jointly surjective linear functions of $X$. Indeed $L_{y+y'}$ has rank $m$. If the lowest nonzero coefficient of $y+y'$ has index $j$, use the $m$ successive monomials in $v$ from degree $m-1-j$ through $2m-2-j$. The selected outputs form a triangular system with unit diagonal. The free $U$ gives the other argument.

A polynomial of degree below $t$ vanishing on either level set of $H$ is zero as a Boolean function. For the upper ball this follows by complementing coordinates and determining the coefficients from evaluations through weight $t$. For the lower punctured ball, values through weight $t$ can only be nonzero at the origin. If that value is one, every degree-$t$ coefficient is one by Boolean inversion, impossible. Consequently any nonzero polynomial supported on
$$
 f(X,y)=f(X,y')
$$
has degree at least $t$. Change linear coordinates to the two independent arguments and complementary coordinates. Fix the second argument and the complementary coordinates, then apply the level-set assertion to the first.

For a leaf $\ell$ let $P_{\ell,y}(X)$ indicate arrival for input $y$. If two distinct strings can arrive at the same leaf on the same $X$, their product $P_{\ell,y}P_{\ell,y'}$ is nonzero and supported on the equality above by correctness. Hence
$$
 \deg P_{\ell,y}+\deg P_{\ell,y'}\ge t.
$$
In particular at each fixed $X$ at most $2^C$ of the $2^m$ strings can arrive with indicator degree strictly below $t/2$. This statement holds for unrestricted rules. For any such high-degree arrival the sum of the degrees in $X$ of its successive bit rules at that fixed $y$ must also be at least $t/2$.

The two tests control different data. The collision test constrains almost all arrivals when $C\ll m$, but pure advice can increase the indicator degrees. The rank test tolerates arbitrary pure advice, but a single message mixing $y$ with a visible block may already have high degree and high rank. The forehead restriction alone does not bound those quantities in (1). A deduction of high communication would need to control their simultaneous use across the different missing blocks.
