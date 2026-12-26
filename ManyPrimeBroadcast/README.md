# One receiver per key and a nearly linear gap for arbitrary finite groups

Informal proof. We replace the two-level construction of [the finite-group converse](../GroupFibreConverse/README.md) by many mutually different prime characteristics. The first coordinate where two vertices differ determines which message is known. On any primary group it suffices to sacrifice at most one factor in a tensor product of scalar matrices.

## Theorem

Along a sequence of vertex-transitive undirected interference graphs with $N$ vertices, both the graph and its complement connected, the following hold with **one receiver per key**.

* Unrestricted zero-error index broadcasting costs at most $N^{o(1)}$ bits per message bit asymptotically.
* A broadcast whose output fibres are cosets of subgroups of products of arbitrary finite groups needs at least $N^{1-o(1)}$ bits per message bit even for success bounded away from zero. The groups need not be abelian, the subgroups need not be normal, and the alphabet groups can differ between vertices and even between pieces of a fibre. The bound persists with subexponentially many disjoint coset pieces per output in the common message length.

Each vertex demands its own independent uniform message and knows the other messages outside its neighborhood. All decoders are unrestricted. We take the long-message limit at each fixed graph before varying the graph. The proof gives an explicit success bound for unequal alphabet sizes.

## The graph and its unrestricted code

Fix $k\ge2$ and choose distinct primes $p_i>k^3$, $1\le i\le k$. Put
$$
r_i=p_i^2-1,\quad m_i>2r_i,\quad v_i=\binom{m_i}{r_i},
\quad d_i=\sum_{j=0}^{p_i-1}\binom{m_i}j.
$$
On the $r_i$-subsets of $[m_i]$ join distinct sets in $G_i$ if the intersection size is **not** congruent to $p_i-1$ modulo $p_i$. Let $G$ be the lexicographic product in the displayed order. Two distinct tuples are adjacent just when they are adjacent in the first coordinate where they differ. Put $N=\prod v_i$ and $d=\prod d_i$.

Permuting ground sets acts transitively. Each $G_i$ contains the disjointness graph, which is connected since two sets differing by one element have a common disjoint neighbor and single exchanges connect all sets. Two such sets also have a common neighbor in the complement, obtained by taking $r_i-p_i$ elements of their intersection and $p_i$ outside their union. This proves both connectivity assertions since a lexicographic product with connected outer graph of order at least two is connected, and complementation commutes with this product.

For $x=|S\cap T|$ the scalar matrix $\binom{x}{p_i-1}$ over $\mathbb F_{p_i}$ has diagonal one and vanishes on edges by Lucas's theorem. It factors through $d_i$ columns by subset incidence. This gives a broadcast of cost at most $d_i$ by applying the right factor to the messages and letting receivers use the left factor and subtract known contributions. Broadcast first inside each innermost copy, then encode the resulting words as keys for the next outer level. A receiver knows all messages in its known outer blocks and can reconstruct their words. Repetition gives rate at most $d$, since conversion to the next alphabet incurs bounded rounding per step at each fixed graph. This uses the classical characteristic-separation idea of Lubetzky and Stav, *Nonlinear index coding outperforming the linear optimum*, in the interference convention of [Ganz](https://hexagonmath.org/abs/2612.03015v1) and [Zhou](https://hexagonmath.org/abs/2612.08462v1).

## Converse on one coset piece

For any one piece identify the input alphabets coordinatewise with groups $M_u$. Translate the piece to a subgroup $H\le\prod_u M_u$. Put
$$
L=\sum_u\log_2|M_u|,\quad c=\log_2[\prod_u M_u:H],\quad
t=-\log_2\Pr(\text{joint success}\mid\text{piece}).
$$
Assume positive conditional success. At receiver $u$ the projection of the elements of $H$ trivial on its known coordinates is an uncertainty subgroup of order at most $2^t$. Indeed given any fixed known values occurring on the piece, the desired message is uniform on a coset of that subgroup.

Recall the reduction to abelian groups. Order the vertices and project the elements supported on the prefix through $u$, respectively suffix from $u$, onto coordinate $u$, obtaining groups $B_u,D_u$. Their log indices in $M_u$ each sum to $c$ by telescoping. Let $C_u=B_u\cap D_u$ and $N_u$ be the group at $u$ supported solely there. Commuting a prefix lift with a suffix lift gives an element supported only at $u$. Hence $A_u=C_u/N_u$ is abelian, with normality following by conjugating pure-coordinate elements. Since $N_u$ lies in the uncertainty group,
$$
\sum_u\log_2|A_u|\ge L-2c-Nt.
$$
The subgroup $F=(H\cap\prod C_u)/\prod N_u$ in $\prod A_u$ has log index at most $c$. Its uncertainties still have orders at most $2^t$, since known entries trivial modulo $N_u$ can be cleared individually by pure-coordinate elements.


## A different matrix for each primary part

Define
$$
P_i(x)=\binom{(x+1)/p_i-1}{p_i-1}.
$$
It has diagonal one and vanishes at every distinct **known** position in factor $i$, since there $x=r_i-jp_i$ for $1\le j<p_i$. Its binomial-basis coefficients belong to $\mathbb Z[1/p_i]$. For every other prime the upper argument at integral inputs is locally integral. Continuity of the binomial polynomial and density of the nonnegative integers give locally integral values. Taking forward differences at zero proves the coefficient claim. Each matrix $\binom{|S\cap T|}{j}$ factors through the incidence matrix for $j$-subsets, so $P_i$ factors through $d_i$ columns over this localization.

Split each $A_u$ into its $p_j$-primary parts $A_{u,j}$ and one residual part $A_{u,0}$ for the other primes. The subgroup $F$ splits accordingly as $\prod_j F_j$ since the primary projections act by integer multiplication. Write $c_j$ for the log index of $F_j$ in its corresponding product, and $t_{u,j}$ for the log order of the uncertainty subgroup there. Then
$$
\sum_j c_j\le c,\qquad \sum_j t_{u,j}\le t.
$$

For the residual part use $T_0=\bigotimes_i P_i$. For the $p_j$-part use the same tensor product with just factor $j$ replaced by $I_{v_j}$. Each $T_j$ has diagonal one and vanishes on known positions by looking at the first differing coordinate, even when that coordinate was replaced. All denominators act invertibly on the relevant groups and their subgroups. The inner dimensions of the factorizations are
$$
D_0=d,\qquad D_j=v_j\prod_{i\ne j}d_i,\qquad D_*=\max_{0\le j\le k}D_j.
$$

Write $T_j=IJ$ and apply $D_j$ copies of the quotient by $F_j$ to the input, first scaling each coordinate by the respective entry of one row of $J$. This is a group homomorphism of log image size at most $D_j c_j$. In its kernel, combining the scaled vectors with any row $u$ of $I$ gives an element of $F_j$ trivial on the known positions and equal to the original input at coordinate $u$. Hence the log kernel size is at most $\sum_u t_{u,j}$. This reasoning only adds elements within each coordinate and works for unrelated groups. Summing the image and kernel inequalities over all parts gives
$$
L\le (D_*+2)c+2Nt.
$$

## Success bound and sharp exponent

Suppose each of $R$ output fibres splits into at most $J_0$ disjoint pieces as above, allowing the coordinate identifications to change with the piece. Put $B=D_*+2$, $H_0=\max(B,2N)$. For each piece of mass $p=2^{-c}$ its successful mass is at most $2^{-L/H_0}p^{1-B/H_0}$. This holds trivially for zero success too. Summing by concavity yields
$$
\Pr(\text{joint success})\le
2^{-(L-B\log_2(J_0 R))/H_0}.
$$
For equal key lengths $\ell$, any fixed fractional shortfall below $N\ell/B$ in combined output and piece cost forces exponentially small success in $\ell$.

For fixed $k$ choose $m_i=\lfloor X^{1/r_i}\rfloor$ for arbitrarily large $X$. Then $v_i=\Theta_k(X)$ and $d_i=\Theta_k(X^{1/(p_i+1)})$, with the primes fixed as functions of $k$. Thus $N=\Theta_k(X^k)$, $d=O_k(X^s)$ and $D_*=O_k(X^{1+s})$ where $s=\sum_i1/(p_i+1)<1/k^2$. The cost ratio is at least
$$
\frac{N}{(D_*+2)d}=\Omega_k(N^{1-(1+2s)/k}).
$$
Let $k$ increase and take sufficiently large $X$ at each step. This proves the claims with the largest possible limiting exponent, since uncoded transmission uses $N$ units and a single demand requires one.

## Transfers

Any fixed sequence of fixed-level generalized Mycielski lifts preserves the separation exponent by [Zhou, Theorem 8.1](https://hexagonmath.org/pdf/2612.08462v1). Each lift adds at most one to the unrestricted cost and retains the original induced graph. For the converse fix the external keys and intersect each piece with the resulting coordinate slice. A nonempty intersection of a coset with fixed outside coordinates projects to a coset on the old coordinates, so the same bound applies conditionally and then by averaging. Transitivity was asserted for the original products.

In the [one-encoder network](../OneEncoderBit/README.md) impose these keys at each of the three key stations. Fixing the other sources fixes all the non-key observations except $W$, including the helper. Thus the bound applies with $\log_2 R\le28n$ if only the conditional fibres of $W$ obey this restriction. The other operations and decoders can be arbitrary. The weighted transfer gives unrestricted equal key rate at least $(28-\delta/3)/d$ even at deletion and the full non-key corner. This preserves the nearly linear ratio.

The same exponent holds for unequal long key lengths of bounded ratio by using the sum in the converse and padding to the largest length for achievability. In particular the [universal extension observations](../UniversalExtensionRanks/README.md) at fixed primes give such examples whenever their positive image ranks have bounded ratio. The arithmetic interpretation of the ranks depends on He–Jian's independence assertion. The finite-alphabet separation does not.
