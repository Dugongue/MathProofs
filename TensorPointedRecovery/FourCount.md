# Counting four-forms of small contraction rank

**Research draft.** Let $H$ have dimension $h$ over a finite field $k=\mathbb F_q$ of characteristic two, and put $m=\binom h2$. View $\omega\in\Lambda^4 H$ as a four-linear alternating form on $H^*$. Its contraction pairing on $\Lambda^2 H^*$ is
$$
             B_\omega(x\wedge y,z\wedge w)=\omega(x,y,z,w).
$$
It is alternating in characteristic two. Indeed the elementary bivectors have zero self-pairing and the pairing is symmetric. In the dual exterior square $\Lambda^2(\Lambda^2 H)$ this is the embedding sending a basis four-set to the sum over its three pairings. We call $\operatorname{rank}B_\omega$ the contraction rank. The embedding is injective by evaluation on basis quadruples.

**Theorem.** For all sufficiently large $h$, uniformly in $q$ and $1\le r\le10^{-10}m$,
$$
       \#\{\omega\in\Lambda^4 H: \operatorname{rank}B_\omega\le r\}
                    \le q^{0.39mr}.
$$
In particular the estimate holds for rank exactly $r$. We count over the ground field by revealing vectors one at a time in a suitable ordered basis. The main saving comes from choosing this basis in reverse order.

## 1. Intersections with a single exterior factor

Let $E$ have dimension $j$ and $S\le\Lambda^2 E$ have dimension $s$. Put
$$
                d=\min_{0\ne x\in E}\dim(S\cap(x\wedge E)).
$$
Then
$$
                  jd\le2s,\qquad d(j-d-4)\le s .
                  \tag{1}
$$
For the first inequality use any ordered coordinate basis of $E$ and a fixed order on its pairs. The set of possible leading pairs of members of $S$ has size $s$ by row reduction. In the intersection associated to one coordinate vector every leading pair contains its index. Sum over all indices, counting each pair twice.

For the second bound choose, for each $x\ne0$, a $(d+1)$-space $U_x$ containing $x$ with $x\wedge U_x\subseteq S$. This is possible by taking preimages of a $d$-space of the intersection. Take a uniform ordered basis $x_1,\ldots,x_j$. Put $a=j-d-4$, assuming $a>0$. For $1\le i\le a$, let $P$ be the span of the preceding $i-1$ basis vectors. Conditional on $x_i=x$, its projection modulo $kx$ is a uniform $(i-1)$-space. The chance this meets $U_x/kx$ nontrivially is at most
$$
        (q^d-1)\frac{q^{i-1}-1}{q^{j-1}-1}
                         \le 2q^{d+i-j}
$$
by a union bound over nonzero vectors. Summing through $a$ gives at most $2q^{-4}/(1-q^{-1})<1$.

Choose a basis avoiding all these events. In $\Lambda^2(E/P)$ the image of $x_i\wedge U_{x_i}$ has dimension $d$ since $U_{x_i}$ embeds in $E/P$. Every earlier exterior subspace $x_b\wedge U_{x_b}$, $b<i$, maps to zero there. The first $a$ of these subspaces therefore sum directly in $S$. This proves (1).

## 2. Prescribing the two-form contractions of three-forms

If $S\le\Lambda^2 E$ has dimension $s$, the space of $\xi\in\Lambda^3 E$ all of whose one-variable contractions belong to $S$ has dimension at most $2s^{3/2}$.

Order the basis subsets lexicographically, using the same coordinate order in both degrees. If a triple leads a nonzero admissible form, all three of its pairs must be leading pairs in $S$. Indeed contraction by the dual of one index deletes that index from surviving terms while preserving their relative order. Thus possible leading triples are triangles in a graph with $s$ edges. To bound the triangles, remove a minimum-degree vertex repeatedly. Its degree at removal is at most $\sqrt{2s}$, since a graph of minimum degree $b$ has at least $b(b+1)/2$ edges. The sum of removal degrees is $s$ and each triangle is counted once at its first removed vertex. The sum of the binomial coefficients of the removal degrees is at most $2s^{3/2}$. Row reduction now gives the dimension bound.

## 3. A flag for a low-rank pairing

For now fix **exact** rank $r>0$. The rank is even. Let $K$ be a fixed $r$-dimensional space with a nondegenerate alternating pairing $\langle-,-\rangle$. Factoring $B_\omega$ by its radical and choosing a symplectic basis gives a surjective linear map
$$
              g: \Lambda^2 H^*\longrightarrow K,\qquad
              B_\omega(u,v)=\langle g(u),g(v)\rangle .
$$
Here the symplectic basis follows by splitting off nondegenerate planes successively. We need only that such a map exists. A map determines at most one $\omega$.

We choose an ordered basis of $H^*$ with prefix spaces $L_j$ of dimension $j$ so that, writing $s_j=\dim g(\Lambda^2 L_j)$,
$$
                  s_j\ge r(j/h)^{1.04}
                    \qquad(\lceil h/10\rceil\le j\le h).
                  \tag{2}
$$
Begin with $L_h=H^*$ and proceed downwards. On the current $L_j$ take the image $S$ of the dual of the restricted map into $\Lambda^2 L_j^*$. It has dimension $s_j$. Passing to the hyperplane $\ker x$ for $0\ne x\in L_j^*$ loses exactly $\dim(S\cap (x\wedge L_j^*))$ dimensions, since this exterior subspace is the kernel of restriction. Minimize that loss, calling it $d$.

For $j\ge h/10$, (1) gives $d\le 2s_j/j\le2r/j\le10^{-8}j$. Therefore for all large $h$ the second part of (1) gives $d\le1.02s_j/j$. We obtain
$$
                s_j\ge r\prod_{i=j+1}^{h}(1-1.02/i)
                      \ge r(j/h)^{1.04}.
$$
The last inequality follows by $\log(1-1.02/i)\ge-1.04/i$ for large $i$ and $\sum_{i=j+1}^h i^{-1}\le\log(h/j)$, with natural logarithms. Complete the flag arbitrarily below the cutoff and use an adapted basis. This proves (2).

## 4. Counting in the adapted basis

Fix an ordered basis with prefix spaces $L_j$. Suppose the values of $g$ on pairs within $L_j$ have been exposed. Let $P_j=g(\Lambda^2 L_j)\le K$ of dimension $s_j$. Write $v$ for the next basis vector. The $j$ new vectors $g(v\wedge x)$, for basis vectors $x$ in $L_j$, determine functionals on $P_j$ by the pairing on $K$. Their values on old pairs are
$$
       \langle g(v\wedge x),g(y\wedge z)\rangle
                       =\omega(v,x,y,z).
$$
As $x,y,z$ vary in $L_j$, this is a three-form on $L_j$. Each one-variable contraction lies in the image of $P_j^*$ in $\Lambda^2 L_j^*$ under the dual of the old map. This image has dimension $s_j$. By §2 there are at most $q^{2s_j^{3/2}}$ possible three-forms. Each determines the $j$ functionals uniquely since the old values span $P_j$. Each functional on $P_j$ has $q^{r-s_j}$ representing vectors in $K$ by nondegeneracy of the pairing on $K$, even if it is degenerate on $P_j$.

Thus at this step the number of choices is at most
$$
                   q^{j(r-s_j)+2s_j^{3/2}} .
$$
All valid maps admit at least one basis meeting (2). Sum over at most $q^{h^2}$ bases and retain only prefixes satisfying (2) where required. At each prefix we may bound $s_j$ from below by (2) in the negative term and from above by $r$ in the other term. No additional choices of ranks are needed. The resulting exponent is at most
$$
        h^2+mr-r\sum_{j=\lceil h/10\rceil}^{h-1}j(j/h)^{1.04}
                             +2hr^{3/2}.
$$
The sum divided by $m$ tends to $2\int_{1/10}^1x^{2.04}\,dx>0.65$. For $r\ge100$ the initial $h^2$ costs at most $0.021mr$ for large $h$, and $2hr^{3/2}\le0.001mr$ by the stated range. This gives an upper bound $q^{0.38mr}$ for each such exact rank.

## 5. Small ranks and summation

For $1\le r<100$ the basis cost can be avoided. For each $v\in H^*$ the three-form $\iota_v\omega$ has its one-variable contractions in the image of $B_\omega$, of dimension $r$. Hence it lies in the exterior cube of a subspace of $H$ of dimension at most $r$. Indeed the annihilator of the kernel of its one-variable contraction map has that dimension and supports the form, as seen in an adapted basis.

Choose $r$ contractions by pairs of vectors spanning the image of $B_\omega$. Each resulting two-form is supported on one of those subspaces of dimension at most $r$. Their sum of supporting spaces is a space $A\le H$ of dimension at most $r^2$. Thus every pair contraction of $\omega$ lies in $\Lambda^2 A$, implying $\omega\in\Lambda^4 A$ by coordinates. Choosing spanning vectors and the four-form on their span costs at most $q^{hr^2+\binom{r^2}{4}}$. This is at most $q^{0.38mr}$ for bounded positive $r$ and sufficiently large $h$.

Rank zero gives only the zero form. Summing the exact-rank bounds through $r$ multiplies the largest by at most $r+1$, absorbed by $q^{0.01mr}$ uniformly for large $h$. This proves the theorem. $\square$
