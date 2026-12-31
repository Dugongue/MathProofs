# Recovering an unknown offset by weighted subspace optimization

Let $q_i$ be binary quadratic functions on $V=\mathbb F_2^n$, with polars $B_i$ and $p_i(x)=q_i(x)+q_i(0)$. Let $\mathcal B$ be the span of the polars. Write
$$
   \mathcal B X=\langle B_i(x,-):x\in X,\ i\rangle,\qquad
   X^\circ=(\mathcal B X)^\perp.
$$
Here the perpendicular takes the annihilator in $V$. Put $r=\operatorname{ncrk}(\mathcal B)$ and $D=n-r/2$. Every space $L$ with $B_i(L,L)=0$ for all $i$ has dimension at most $D$, by applying the rank bound to direct powers of $L$ as in [Block rank](../RankOnePopulationsAndUniqueMaxima/BlockRank.md). In particular every solution flat has this bound.

We will recover part of the offset of **all** large solution flats simultaneously. Neither an anchor nor a direction is needed.

## 1. A subspace calculation

For a matrix space $\mathcal T$ from $X$ to $Y$ one can maximize
$$
              \dim S-\lambda\dim\mathcal T S,\qquad S\le X,         \tag{1}
$$
and find a maximizer in polynomial time for positive integer $\lambda$ of polynomial magnitude. Use the space of all maps $X\to Y^\lambda$ with independent rows of blocks in $\mathcal T$. Its joint image on $S$ is $(\mathcal T S)^\lambda$. Make matrices square by zero padding. Any extra source coordinates can be included in a maximizer and contribute just their dimension. Apply the constructive rank and shrunk-subspace theorem of [Ivanyos, Qiao and Subrahmanyam, Corollary 3](https://www.cmi.ac.in/~kv/IQS2.pdf#page=3). In particular
$$
                 n-r=\max_X(\dim X-\dim\mathcal B X).
$$
For related subspace optimization see [Hamada and Hirai on noncommutative rank](https://doi.org/10.1137/20M138836X).

Fix a desired dimension $d\le D$ and let $t=\lfloor D-d\rfloor$. Choose $U$ maximizing (1) for $\mathcal B$ with $\lambda=2t+2$. Write $u=\dim U$, $P=\mathcal B U$, $b=\dim P$. Every $X\le U$ satisfies
$$
                u-\dim X\ \ge\ (2t+2)(b-\dim\mathcal B X).         \tag{2}
$$
Also $U$ is totally isotropic for all the polars. Indeed take $X=U\cap U^\circ$. If its codimension in $U$ is $c$, the pairing between $U$ and $P$ has rank $c$, and $\mathcal B X\subseteq P\cap\operatorname{ann}(U)$ has dimension at most $b-c$. Equation (2) forces $c=0$.

## 2. Uniform offset recovery

**Theorem 1.** In deterministic polynomial time either exclude a solution flat of dimension at least $d$, or find a coset $y+U^\circ$ containing every such flat. On this coset the equations separate into a system on $n-u-b$ variables with the same degree bound and a linear solve on $U$. In the presence of a flat of dimension at least $d$, the latter solve has rank at most $t$.

**Proof.** Suppose $v+L$ is such a flat. Put $X=U\cap L$, $c=u-\dim X$, $j=b-\dim\mathcal B X$ and $a=\dim L-\dim(L\cap U^\circ)$. Since $L$ pairs trivially with $\mathcal B X$ we have $a\le j$. The space
$$
                         U+(L\cap U^\circ)
$$
is simultaneously isotropic, of dimension $\dim L+c-a$. Therefore $c-a\le t$. By (2),
$$
                       (2t+2)j\le c\le t+j.
$$
It follows that $j=a=0$ and $c\le t$. In particular $L\subseteq U^\circ$ and $\mathcal B X=P$.

The restriction $p_i|_U$ is linear. Form the augmented space of maps $\mathcal T$ from $U$ to $P\oplus\mathbb F_2$ spanned by
$$
                      x\longmapsto (B_i(x,-),p_i(x)).
$$
For $x\in X$ the flat equations give $p_i(x)=B_i(x,v)$. Thus $\mathcal T X$ is the graph on **all** of $P$ of evaluation at $v$. In particular $\dim\mathcal T X=b$.

Compute any maximizer $Y\le U$ of (1) for this augmented family with weight $\gamma=t+1$. Its score is at least $u-t-\gamma b$ by $X$. If $j'=b-\dim\mathcal B Y>0$, then by (2) its score is at most
$$
                    u-\gamma b-(2t+2-\gamma)j'<u-t-\gamma b .
$$
If the projection is full but $\dim\mathcal T Y=b+1$, its score is at most $u-\gamma b-\gamma$, again too small. Hence the image must be a graph over $P$, with $\operatorname{codim}_U Y\le t$. Its functional is necessarily evaluation at $v$ because $X\cap Y$ has codimension at most $2t$ and (2) forces $\mathcal B(X\cap Y)=P$. This last argument works simultaneously for every possible flat.

If a required check fails, no such flat exists. Otherwise solve for a representative $y$ of the graph functional on $P$. All possible $v$ lie in $y+U^\circ$ and all $L$ lie in $U^\circ$.

Choose a complement $W$ to $U$ in $U^\circ$. For $w\in W$ and $x\in U$ we have
$$
           q_i(y+w+x)=q_i(y+w)+p_i(x)+B_i(y,x).
$$
The last two terms define a linear map $F:U\to\mathbb F_2^m$ with $m$ the number of equations. It vanishes on $X$, so its rank $f$ must be at most $t$. Test this. Impose on $w$ just that the vector of $q_i(y+w)$ belong to $\operatorname{im}F$, using an annihilator basis. Every accepted $w$ lifts by a linear solve to a coset of $\ker F$ of dimension $u-f$. This proves the theorem. $\square$

If $U=0$ this procedure gives no reduction, and if $b=0$ it reduces to removing common radical variables. A deterministic corollary for the empty-versus-flat promise is time $2^{n-u-b}\operatorname{poly}(N)$ by enumerating the residual coordinates. For an anchor versus a disjoint extra $d$-flat with $d>0$, retain any lifted point different from the anchor. Checking a fiber for such a point uses only a representative and a basis. If the large flat exists all its points survive, while an empty or singleton input cannot produce a spurious point.

## 3. Rank accounting and iteration

Let $\mathcal B_0$ be the space of all original polars restricted to $W$, before the image test in Theorem 1. Then
$$
                         r=2b+\operatorname{ncrk}(\mathcal B_0).
$$
For a proof set $s_0=\max_{Z\le W}(\dim Z-\dim\mathcal B_0 Z)$. Testing $U+Z$ gives shrinkage $u-b+s_0$ at a maximizing $Z$. Indeed its joint image annihilates $U$, contains $P$ and restricts on $W$ to $\mathcal B_0 Z$, with kernel of restriction inside $\operatorname{ann}(U)$ equal to $P$.

Conversely filter any subspace $S$ by $U\subseteq U^\circ\subseteq V$. Let its three successive pieces have dimensions $x,z,y'$, with first part $X=S\cap U$ and middle part projecting to $Z\le W$. The joint image contains $\mathcal B X$. From $S\cap U^\circ$ it additionally has at least $\dim\mathcal B_0 Z$ dimensions on restriction to $W$. Lastly its restriction to $U$ has dimension $c'$, where
$$
                       c'=u-\dim(U\cap S^\circ).
$$
The image of $U\cap S^\circ$ lies in the part of $P$ annihilating $S$, of codimension $y'$ in $P$. Thus (2) gives $c'\ge y'$. Adding the successive image bounds gives
$$
                \dim S-\dim\mathcal B S
                  \le (x-\dim\mathcal B X)+(z-\dim\mathcal B_0 Z)
                  \le u-b+s_0.
$$
Here the first contribution uses (2). The shrinkage formula proves the rank identity.

If $f=0$, the remaining polar space is exactly $\mathcal B_0$. Projection of a large solution flat gives a solution flat of dimension at least $d-u$ in the residual space. For $d>u$ the noncommutative rank deficiency $D-d$ is unchanged. One can iterate while the dimension decreases. Even for $f>0$ every large flat projects to dimension at least $d-u+f$ since its intersection with $U$ lies in $\ker F$. A search that finds any nonanchor solution suffices for the singleton test. Under projection one must account for the entire lifting fiber before discarding the projected anchor.

## 4. Example at arbitrary positive deficiency

Use $b\ge2$ bits $x_i$, cyclically indexed, and $s>2t+2$ bits $z_{ij}$ per index, where $t\ge1$. Impose
$$
     x_i(1+x_{i+1})=0,\qquad (1+x_i)z_{ij}=0,\qquad
                        z_{1j}=0\quad(1\le j\le t)
$$
with the first two lists over their full ranges. The solutions are the origin and the flat with all $x_i=1$ and the indicated $t$ pins. Adding $x_1x_2=0$ leaves just the origin. One may apply any invertible affine change of coordinates and invertible recombination of equations.

The $z$-space $U$ of dimension $u=bs$ has $\mathcal B U$ of dimension $b$. The pairs $(x_i,z_{i1})$ supply a polar of rank $2b$, and the shrinkage of $U$ proves that this is the noncommutative rank. The target $d=u-t$ has deficiency $t$. The weighted maximizer is exactly $U$. For a subspace in $U$, every missing active index in its joint image costs $s$ coordinates. Hence no proper subspace of $U$ does as well. If a space projects nontrivially onto $j$ of the $x_i$ positions, it gains at most $j$ dimensions over its intersection with $U$ and its image gains at least $sj$ independent coordinates on restriction to $U$. Thus it does strictly worse. There are no residual variables in Theorem 1, despite positive deficiency and arbitrarily many missing dimensions relative to the full ambient space.

## 5. Known direction

For a supplied isotropic direction $L$ of dimension $d$, solve the linear offset equations $B_i(v,x)=p_i(x)$ on a basis of $L$. If consistent their solution set is one coset of $L^\circ$. Modulo $L$ its dimension is $n-d-\dim\mathcal B L$. The shrinkage inequality gives $r\le n-d+\dim\mathcal B L$, so this residual dimension is at most $2(D-d)$. Enumerate the quotient representatives and check all equations at each. This finds all solution cosets of direction $L$ in time $2^{2(D-d)}\operatorname{poly}(N)$ when $d\le D$. Thus logarithmic deficiency suffices with known direction, even for odd rank.
