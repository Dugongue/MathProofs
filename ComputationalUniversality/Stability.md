# Robust tensor hardness by a one-sided inverse

Here is a short proof of the robust gap in [Ganz, *Constant-factor hardness of complex tensor border rank*, Theorem 1.1](https://hexagonmath.org/pdf/2612.02657v1#page=3), taking the graph hardness input of §10 there as given. We keep the graph tensor, commuting multiplication operators and common subspace of that work. The change is to leave the last row completely unnormalized. This permits a three-valued random probe independent of the graph and its orientation. No simultaneous estimates for a probe-dependent correction to the last row are required. The resulting stability constant grows at most linearly in the maximum degree.

## The estimate

For any simple graph on $n$ vertices with $m>0$ edges, orient each edge arbitrarily as $(a_i,b_i)$. Let $\Delta$ be maximum degree, $\alpha$ the independence number and $\tau=n-\alpha$. Use the graph tensor with pencil
$$
 T(x)=\binom{D(x)}{w(x)},\qquad
 D_{ii}(x)=x_{a_i}+x_{b_i},\qquad w_i(x)=x_{b_i}
$$
with $D$ diagonal. For every complex tensor $X$ of this format, write $r$ for its border cactus rank and $\epsilon=\|X-T\|_F$. Then
$$
                     m+\tau-r\le 2200(1+\Delta)\epsilon^2. \tag{1}
$$
We use Euclidean norms, including the Frobenius norm of coefficient arrays. Orthogonal restriction never increases these norms. The proof also applies to graphs with isolated vertices.

**Compression.** Write $X=(D+E,w+e)$ in top and bottom blocks. Choose $u$ with independent uniform cube-root-of-unity entries. Then $1\le |D_{ii}(u)|\le2$, and $\mathbb E\|E(u)\|_F^2=\|E\|_F^2$. Fix an outcome with $\|E(u)\|_F\le\epsilon$ and put $D_0=D(u)$. Let $J$ be an isometry onto the right singular space of $E(u)$ for singular values at most $1/2$. Its column count $l$ satisfies $m-l\le4\epsilon^2$. Put
$$
 H=I+J^*D_0^{-1}E(u)J,\qquad L=H^{-1}J^*D_0^{-1},\qquad B=JL.
$$
Then $L(D_0+E(u))J=I_l$, $\|B\|_{\rm op}\le2$ and
$$
 \|B-D_0^{-1}\|_F\le 2\epsilon+\sqrt{m-l}\le4\epsilon .
$$
Indeed $\|H^{-1}-I\|_F\le2\epsilon$ and the omitted projection has rank $m-l$.

**An unnormalized row.** Form the pencil
$$
                 M(x)=L(D(x)+E(x))J,\qquad v(x)=(w(x)+e(x))J .
$$
On a subspace of codimension at most $r-l$ one has
$$
                        v(x)M(y)=v(y)M(x). \tag{2}
$$
Here $r\ge l$ since $M(u)=I_l$. To check this, use the finite algebra factorization in [the clause proof](ClauseGap.md). An approximating pencil has blocks $P A(x) C$ and $p A(x) C$ with commuting multiplication operators of size at most $r$. Perturb by a scalar times the unit at the probe to make $A(u)$ invertible, normalize it to identity by absorption into $C$, and normalize the top block at $u$ by left multiplication tending to identity. Then $PC=I_l$. The kernel of $x\mapsto pA(x)(I-CP)$ has codimension at most $r-l$. On it $pA(x)=v(x)P$ for the approximating bottom row, giving (2) by commutation. Take a Grassmannian limit of subspaces of the required dimension, using zero if the bound is vacuous. Crucially **nothing requires $pC=0$**. The bottom row at the probe can be arbitrary.

**Error accounting.** Intersect this subspace with the right singular space of the map $e$ for singular values at most one, giving $S$ with
$$
      \dim S\ge n-r+l-\epsilon^2,\qquad
      \|(w+e)|_S\|_{\rm op}\le\sqrt\Delta+1.
$$
On $S\times S$ compare the product in (2) with $w(x)D_0^{-1}D(y)J$. Before multiplication by $J$ the difference is
$$
 e(x)D_0^{-1}D(y)+
 (w+e)(x)(B-D_0^{-1})D(y)+
 (w+e)(x)B E(y).
$$
The three Frobenius norms are bounded respectively by
$$
       \sqrt2\epsilon,\qquad
       4\sqrt2(\sqrt\Delta+1)\epsilon,\qquad
       2(\sqrt\Delta+1)\epsilon .
$$
For the first two, multiplying a row by $D(y)$ costs at most $\sqrt2$ in coefficient norm, since each diagonal linear form has that norm. For the last, fix each orthonormal basis vector $y$ of $S$ and apply the operator norm bound on the row map to each column of $BE(y)$, then sum squares.

Let $F(x,y)$ be the antisymmetrization of $w(x)D_0^{-1}D(y)$, using the difference without a factor of one half. Its entries are the edge determinants divided by $D_{ii}(u)$ up to sign. By (2) the norm of $FJ$ on $S\times S$ is at most twice the sum of the preceding bounds. The missing part $F(I-JJ^*)$ costs at most $\sqrt{2(m-l)}$ since the full coefficient columns of $F$ are orthogonal with norms at most $\sqrt2$ by simplicity. Thus
$$
                  \|F|_{S\times S}\|_F\le 22(\sqrt\Delta+1)\epsilon .
$$

**Rounding (Ganz, Lemma 14.2).** Write $s=\dim S$ and let $Z$ have orthonormal columns spanning $S$. Sample an $s$-element vertex set $I$ with probability $|\det Z_I|^2$. These sum to one by Cauchy–Binet. The probability that $a,b$ both occur is the squared norm of the wedge of their two rows. Indeed in
$$
 \det(Z^*\operatorname{diag}(t)Z)=\sum_I |\det Z_I|^2\prod_{i\in I} t_i
$$
put all variables equal to one except $t_a=1+x,t_b=1+y$ and compare the coefficient of $xy$ by the two-row determinant lemma. Each restricted edge determinant has squared coefficient norm twice this inclusion probability. Since $|D_{ii}(u)|\le2$, the expected number of induced edges is at most $2\|F|_{S\times S}\|_F^2$. Delete one endpoint per induced edge. Consequently
$$
        m+\tau-r\le 5\epsilon^2+2\|F|_{S\times S}\|_F^2.
$$
For an explicit constant, the unsimplified bound above gives
$$
 \|F|_{S\times S}\|_F\le
 [4\sqrt2+(8\sqrt2+4)(\sqrt\Delta+1)]\epsilon .
$$
Cauchy–Schwarz on the constant and $\sqrt\Delta$ terms gives (1). $\square$

## The gap

The ordinary rank upper bound $m+\tau$ follows by collecting the corrections at a vertex cover as in the clause proof. Setting $\epsilon=0$ proves equality for all four ranks. For the four-regular graph inputs of [Ganz, Theorem 10.3](https://hexagonmath.org/pdf/2612.02657v1#page=40), choose any rational $\gamma<\gamma'<250/249$ with $\gamma>1$. The graph gap gives ordinary rank at most $r_0$ or $m+\tau>\gamma'r_0$, with $r_0\ge m$ on sufficiently large inputs by the threshold formula there. The squared norm is $3m$. Taking a fixed positive rational $\theta$ with $33000\theta^2<\gamma'-\gamma$ guarantees border cactus rank greater than $\gamma r_0$ throughout the relative Frobenius ball of radius $\theta$ in the negative case. This recovers the stated factor and robustness, including for balanced orientations. The combinatorial hardness theorem and the original tensor design remain essential inputs.


## Orientations with concentrated degree

There is a useful refinement when most of the graph has low degree. Let $b_v$ count the edges whose designated second endpoint is $v$. For every integer $j\ge0$,
$$
 m+\tau-r\le |\{v:b_v>j\}| + 2200(1+j)\epsilon^2 .
$$
Indeed the only use of $\Delta$ is the operator norm of $w$. Intersect $S$ also with the coordinate subspace where the indicated high-count vertices vanish. The dimension decreases by at most their number, and $w$ on the smaller space has operator norm at most $\sqrt j$. All other estimates are unchanged.

Since $\sum_v b_v=m$, taking $j=\lceil\sqrt m/\epsilon\rceil$ for $\epsilon>0$ yields the degree-independent bound
$$
                   m+\tau-r\le 2201\sqrt m\,\epsilon+4400\epsilon^2.
$$
At relative radius $\theta$ this loses only $O(\theta+\theta^2)$ of the rank even along families with unbounded degrees, since $\|T\|_F^2=3m$ and the unperturbed rank is at least $m$. This bound is uniform over all orientations. At bounded degree the quadratic estimate (1) is stronger.
