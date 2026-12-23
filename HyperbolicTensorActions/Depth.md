# 3. Mixed tensor degenerations with no increase in pole order

Let $k$ be **any** field. A record is a finite ordered list of tensors in words in named spaces $V_i$ and their duals. One $g_i$ acts at all primal occurrences of its name and $g_i^{-T}$ at all dual occurrences. Place primal and dual slots in the first and second halves of $W_i=V_i\oplus V_i^*$ respectively, giving $j(x)$. At each name use either the symplectic group or the full orthogonal group of the split quadratic form $\alpha(v)$. Both admit the hyperbolic lift $\operatorname{diag}(g_i,g_i^{-T})$.

An arc witness from $x$ to $y$ is a tuple over $K=k((t))$ whose action on $x$ has coefficients in $O=k[[t]]$ and reduction $y$. Its depth at a name is the least $b\ge0$ for which both the matrix and its inverse have entries in $t^{-b}O$.

**Theorem 3.1.** The sets of attainable upper bounds on the depth vector for $x\to y$ and $j(x)\to j(y)$ coincide. In particular the minimum possible maximum pole order is unchanged, including infinity. No extension of $k$ or reparametrization is needed. This holds for repeated names, mixed variances, zero tensors and deficient supports.

In fact, for a padded witness $u$, we recover $g$ satisfying at each name, for $1\le h\le\dim V$,

$$
\min\{v(\bigwedge^h g),v(\bigwedge^h g^{-T})\}
\ge v(\bigwedge^h u),
$$

where $v$ takes the minimum valuation of the matrix entries.

The diagonal blocks of a symplectic matrix need not act by mutually inverse transposes. We instead factor the pairing between two moving lattices. This factorization must avoid killing either visible part of the special fiber.

## 3.1 A choice over the residue field

Let $R=R_1\supseteq R_2\supseteq\cdots\supseteq0$ be a finite filtration. Each $D_a=R_a/R_{a+1}$ carries a perfect bilinear pairing, with no symmetry required. Give subspaces the intersection filtrations. If $P_0,Q_0\subset R$ are disjoint, there exists $K_0$ disjoint from $P_0$ whose graded pieces pair perfectly on the left with the graded pieces of $Q_0$ on the right.

Work from the deepest level upwards. Let $K'$ be the chosen space in $R_{a+1}$, $U$ the image of $P_0\cap R_a$ in $D_a$, and $m=\dim\operatorname{gr}_a Q_0$. Choose an $m$-space $B$ complementary to the left annihilator $N$ of $\operatorname{gr}_a Q_0$ and meeting $U$ in dimension

$$
s=\max(0,m+\dim U-\dim D_a).
$$

Indeed lift a basis of the image of $U$ in $D_a/N$ inside $U$ and complete to a section. Modify these first lifts by vectors of $N$ independent modulo $N\cap U$, up to the smaller of the two available dimensions. The resulting image achieves exactly $s$.

Now lift $B$ into $R_a$. On a basis of $B\cap U$ start with lifts in $P_0$, then add vectors in $R_{a+1}$ independent modulo $K'+(P_0\cap R_{a+1})$. There is room since

$$
s\le\dim R_{a+1}-\dim K'-\dim(P_0\cap R_{a+1}),
$$

by disjointness of $P_0,Q_0$ in $R_a$ and $\dim K'=\dim(Q_0\cap R_{a+1})$. Lift the remaining basis vectors arbitrarily. Their span together with $K'$ meets $P_0$ trivially, first by projection and then by the independence just imposed. This proves the claim even over finite fields.

## 3.2 Two moving halves

Suppress the name. Let $L,M$ be the intersections of $u(V_K),u(V_K^*)$ with $W_O$. They are saturated direct summands of rank $n=\dim V$. Each is its own annihilator under the alternating or polar pairing, and the pairing between them is generically perfect. Use a bar for reduction. Set

$$
R=\bar L\cap\bar M,\qquad P=\bar L\cap V,\qquad Q=\bar M\cap V^* .
$$

For $a>0$ the reductions of

$$
L[a]=\{l\in L\mid \langle l,M\rangle\subset t^a O\}
      = L\cap(M+t^a W_O)
$$

and the analogous $M[a]$ agree. Indeed the map $W_O\to M^*$ is onto with kernel $M$ by unimodularity and the direct summand property. Congruent representatives modulo $t^a$ give elements on both sides. Let $R_a$ be this common image in $\bar W$, so $R_1=R$.

If the pairing has Smith entries $t^{a_i}$, the $a_i$ are nonnegative. In paired Smith bases the images at level $a$ on both sides are spanned by indices with $a_i\ge a$. After division by $t^a$ and reduction, the pairing on $L[a]\times M[a]$ induces a perfect pairing on the two copies of $R_a/R_{a+1}$. Only indices $a_i=a$ contribute, as the representatives at indices $a_i<a$ have both coefficients divisible by $t^{a-a_i}$.

Apply §3.1 to $P_0=P\cap R$ and $Q_0=Q\cap R$. Choose a basis of $\bar L$ adapted simultaneously to the flag and the resulting $K_0$, a subset $I$ of positive-grade indices spanning $K_0$. Lift the basis to $l_i\in L[a_i]$, using $L[0]=L$. The determinant valuation of the pairing is $\sum a_i$. Dividing row $i$ by $t^{a_i}$ gives a unimodular matrix, so there is a basis $m_i$ of $M$ with

$$
\langle l_i,m_j\rangle=t^{a_i}\delta_{ij}.
$$

Define $F:L\to V_O$ and $G:M\to V_O^*$ by

$$
F(l_i)=t^{b_i} e_i,\qquad G(m_i)=t^{a_i-b_i}e_i^*,\qquad
b_i=\begin{cases}a_i&i\in I,\\0&i\notin I.\end{cases}
$$

Their evaluation is the original pairing. The kernel of $\bar F$ is $K_0$, disjoint from $P$. The kernel of $\bar G$ is spanned by the unselected positive-grade vectors of $\bar M$. It lies in $R$, with graded pieces right orthogonal to the selected pieces. Perfect pairing with $\operatorname{gr} Q_0$ therefore makes $\bar G$ injective on $Q$.

## 3.3 Recovering the arc

Over $K$, composing $u$ on the two original halves with $F,G$ gives mutually inverse-transpose maps. Every transformed integral tensor lies in the tensor product of its indicated $L,M$ lattices. Indeed these are slotwise direct summands, and membership holds generically. Its reduction $j(y)$ belongs in the corresponding $P,Q$ slots, by taking individual flattening images.

The two injections $\bar F|_P,\bar G|_Q$ preserve evaluation. Any such injections $f,h$ extend simultaneously to $c,c^{-T}$ on the full space. Choose an isomorphism $\operatorname{Ann}(Q)\to\operatorname{Ann}(hQ)$ extending $f$ on the intersection with $P$. Together with $f$ this defines $c$ on $P+\operatorname{Ann}(Q)$, since $f(P)\cap\operatorname{Ann}(hQ)=f(P\cap\operatorname{Ann}(Q))$. On the quotients the map is prescribed by duality with $h$. Lift the remaining quotient basis vectors arbitrarily to their prescribed cosets. This yields an invertible map with both required restrictions.

Postcompose the recovered pair by $c^{-1},c^T$. Its special action now gives precisely $y$. Since $F,G$ extend individually to integral maps on $W_O$, the minors formula gives the exterior inequalities in Theorem 3.1. The forward block lift preserves depths since the inverse blocks are $g^{-1},g^T$. This completes the proof.

**Corollary 3.2.** Over an algebraically closed field the embedding preserves and reflects directional orbit degeneration of every mixed record.

Indeed membership in an orbit closure gives an arc by taking a curve through the target with generic point in the orbit and normalizing a branch. A generic group element mapping the source to that point exists after a finite field extension, by taking a closed point of the nonempty transporter over the function field. Normalize again, then complete. The residue field stays $k$ and the completed ring is a power series ring in one parameter. Constant arcs cover the orbit itself. Apply Theorem 3.1 in this parameter. The implication from an arc to closure follows by specialization.

This concerns inclusion of a specified point in a closure. Two padded pure tensors can both degenerate to zero regardless of their original orbits.
