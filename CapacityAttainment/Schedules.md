# Exact transmission schedules on several channels

Let $S\subseteq\mathbb N_0^s$ be any finitely generated additive submonoid. There exist connected graphs $X_1,\ldots,X_s$ of diameter two and a common integer $R$ such that, for every nonnegative integer vector $n$,

$$
\Theta\left(\prod_i X_i^{n_i}\right)=R^{\sum_i n_i},
\qquad
\alpha\left(\prod_i X_i^{n_i}\right)=R^{\sum_i n_i}
\quad\Longleftrightarrow\quad n\in S .
$$

Each channel can fail to attain at every positive length on its own while mixed transmissions attain exactly on a prescribed ray, for example $(2t,3t)$. A second application produces a graph first attaining at any specified $k\ge2$ on $\exp(O((\log k)^2))$ vertices.

## 1. Independent balance conditions

Use the notation and weighted inequality (1) from [Which block lengths attain Shannon capacity?](Attainment.md). For $d\ge3$ let $G_d,H_d$ be the perpendicular and nonperpendicular graphs on nonzero even-weight vectors of length $2d+1$ over the binary field. Set $q=2^d$, $a=2d+1$, $b=q-1$, $t=q^2-1$. Use two systems of prices.

| System | $G_d$ | $H_d$ |
|---|---:|---:|
| Binary | $a$ | $t/a$ |
| Real | $t/b$ | $b$ |

Each system bounds products simultaneously across dimensions. Indeed $G_d$ has a binary fitting matrix of rank at most $a$ from the vectors $\mathbf1+u$ as in the 63-vertex example. For $H_d$ the adjacency matrix $A$ has row sum $q^2/2$ and $A^2=(q^2/4)(I+J)$ by nondegeneracy. Thus $I+2A/q\succeq J/b$, by checking constants and their orthogonal complement. Independent sets of sizes $a$ in $G_d$ and $b$ in $H_d$ come from $\mathbf1+e_i$ and a totally isotropic $d$-space minus zero. By transitivity these give random cliques on the opposite graphs. For the binary bound restrict all $H$ coordinates to random cliques and tensor the binary matrices on the remaining coordinates. For the real bound interchange roles, tensoring the real certificates. The diagonal of $G_dH_d$ gives $t$ messages.


Take $d_j=3j+1$ for $j=1,\dots,D$ and use corresponding subscripts. The rationals $r_j=t_j/(a_j b_j)=(2^{d_j}+1)/(2d_j+1)$ are multiplicatively independent. By [Zsigmondy's theorem](https://pommetatin.be/files/zsigmondy_en.pdf) there is a prime for which 2 has order $2d_j$, since $2d_j\ge8$. It divides $2^{d_j}+1$ and is at least $2d_j+1$. The latter number is composite, being a multiple of three larger than three. Thus the prime exceeds all denominators up to index $j$, and by its order misses every earlier numerator. Take the greatest index in a putative relation.

## 2. Integer vectors as blocks

Each channel offers a finite list of ordinary choices $v\in\mathbb Z^D$. The geometric means of the two prices on $G_{d_j}^2$ and $H_{d_j}^2$ are $L_j=a_j t_j/b_j$ and $K_j=b_j t_j/a_j$, respectively. Form

$$
U_v=\prod_j G_{d_j}^{2\max(v_j,0)}H_{d_j}^{2\max(-v_j,0)},
\qquad
P_v=\prod_j L_j^{\max(v_j,0)}K_j^{\max(-v_j,0)} .
$$

Choose an integer $R>1$ divisible by the reduced numerators of all $P_v$. Use $(R/P_v)U_v$ as the block for $v$. Its geometric mean price is $R$, with binary and real prices $R\exp(-z(v))$ and $R\exp(z(v))$ where $z(v)=\sum_j v_j\log r_j$.

Take the join of the offered blocks at each position. When every position offers at least one choice, averaging the two weighted inequalities (1) gives, for a code $C$ of length $m$,

$$
\sum_{w\in C}\cosh\left(z\left(\sum_i v_i(w)\right)\right)\le R^m .
\tag{2}
$$

Here $i$ indexes positions. A code of size $R^m$ requires zero vector sum for every word by multiplicative independence. Conversely any single pattern with sum zero gives $R^m$ messages by pairing factors of each dimension diagonally and using all copy indices.


## 3. Ensuring capacity without introducing equality

Reserve one extra dimension among the $D$ dimensions, indexed by $e$, and set all ordinary vectors to zero there. Put $Y=b_e G_{d_e}+a_e H_{d_e}$. At the geometric mean prices the two groups contribute equally, since $b_e^2 L_e=a_e^2 K_e=a_e b_e t_e$. Thus the sum of geometric mean prices of the labeled monomial terms of $Y^2$ is $4a_e b_e t_e$. This bounds capacity by expansion and the interpolated product bound. At $2l$ uses of $Y$ the equal-count terms give $\binom{2l}{l}(a_e b_e t_e)^l$ messages, so $\Theta(Y^2)=4a_e b_e t_e$.

Make $R$ also divisible by $4a_e b_e t_e$. Offer an additional block $(R/(4a_e b_e t_e))Y^2$ at each position, even those without ordinary choices. It has capacity $R$. Expand this block into its disjoint monomial terms, including individual copy indices. Each term has its own geometric mean price $p$, summing to $R$. A term has vector $+1,0,-1$ in the reserved coordinate according as its two factors are $GG$, mixed, or $HH$, and zero elsewhere. Its endpoint prices are $p\exp(\mp z(v))$.

Independently at each position choose one additional-block term with probability $p/R$. Retain all ordinary blocks there and only the chosen term of the additional block. Apply the two weighted inequalities to the surviving code in the resulting product of joins. On averaging over choices, each factor $1/p$ is multiplied by $p/R$, so (2) follows verbatim. This proves the upper bound at every length and under repetition. The all-additional product gives the capacity lower bound.

If $|C|=R^m$, every word has zero vector sum and every conditional inequality averaged over the two endpoints must be tight, since each is bounded above by one after normalization and every selection has positive probability. Choose a $GG$ term at every position. At least one word must survive. Its reserved coordinate forces it to use only ordinary choices. Consequently the exact test remains the existence of an ordinary pattern with sum zero. Adding a universal vertex if needed leaves the test and capacity unchanged and gives diameter two.


## 4. Encoding a monoid

For each nonzero generator $g$ make a list with $g_i$ occurrences of channel $i$. If its length is $l$, allocate $l-1$ fresh coordinates to this generator. Give the first $l-1$ occurrences their individual unit vectors and give the last the negative of their sum. When $l=1$ use the zero vector. Offer each occurrence's vector on its indicated channel. Retain occurrence labels even for equal vectors.

A selection sums to zero precisely when, for each generator, every one of its occurrences is used equally often. This is equivalent to the schedule being a sum of the generators. The construction also handles the zero monoid by offering only the additional block. This proves the multichannel theorem.

## 5. Small descriptions of long first attaining lengths

For one graph the additional block is unnecessary whenever some nonempty pattern balances. Write $k=\sum_{i=0}^{l} c_i2^i$ with $c_i\in\{1,2\}$. Choose 1 for an odd remainder and 2 for an even one, subtract and halve until the remainder vanishes. Thus $l=O(\log k)$. Introduce counts $x_i$ of block choices, and when $c_i=2$ a second count $y_i$. Impose

$$
x_{i+1}=2x_i\ (0\le i<l),\qquad y_i=x_i\ (c_i=2).
$$

Use each column of the coefficient matrix as an ordinary vector. Nonnegative integer solutions have total length exactly $kx_0$, and every such length occurs. By (2) and the diagonal code the set of attaining lengths is $k\mathbb N_0$. The common integer price is the capacity since length $k$ attains it.

There are $D=O(\log k)$ rows and all entries have absolute value at most two. Take $R$ to be the product over $j$ of the squared reduced numerators of both $L_j$ and $K_j$. Their bit lengths are $O(j)$, so $\log R=O(D^2)$. The same estimate bounds the logarithm of each block order including its copy count by the formulas for $P_v$ and $t_j$. There are $O(\log k)$ blocks. This gives the asserted order bound.
