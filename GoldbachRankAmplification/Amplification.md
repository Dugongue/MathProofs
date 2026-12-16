# A stronger lower bound for integral direct sums

Let $T_i$ be integer three-tensors. Write $r_i$ for the rational dimension of the span of the matrices obtained by fixing the third index. Write $R_i$ for the least number of products of three integral vectors summing to $T_i$. In a direct sum all three index sets are disjoint across blocks.

**Theorem.** Put $r=\max_i r_i$, $M=r+1-\lceil\sqrt{r+1}\rceil$, and let $b$ count the blocks with $R_i>r_i$. Then

$$
R_{\mathbb Z}\left(\bigoplus_i T_i\right)
\ \ge\ \sum_i r_i+
\left\lceil\frac{2M+1}{4M+1}\,b\right\rceil .
$$

The coefficient is $1/2+1/(8M+2)$. In particular two blocks that each need one extra term have **additive integral rank**, even when both attain the flattening bound over the rationals. For a fixed tensor of flattening rank $r$ needing one extra term, the improvement over a half per copy grows linearly in the number of copies. The gain depends on the format.

In fact, given any decomposition of length $\sum_i r_i+h$, one can recover length-$r_i$ integral decompositions for all but at most $\lfloor(4M+1)h/(2M+1)\rfloor$ blocks. The proof gives an algorithm using rational linear algebra and integer lattice bases. No rank oracle is needed.

For comparison with additivity results over fields see [Buczyński, Postinghel and Rupniewski](https://arxiv.org/abs/1902.06582). Field decompositions alone can lose the arithmetic obstruction studied here.

## Two counts on the mixed terms

Discard zero terms. Regard the first two factors of each term as a matrix $xy^t$ with the two ambient spaces written as $\bigoplus A_i$ and $\bigoplus B_i$ over $\mathbb Q$. A pure matrix lies in a single diagonal block. Every other product has a nonzero off-diagonal block by rectangular support. Call it mixed. Let $p_i$ count the pure matrices at $i$ and $m$ the mixed matrices.

On the span of the mixed matrices take the map retaining just the off-diagonal blocks. Let $k$ be its rank, $C$ its kernel, and $C_i$ the projection of $C$ to diagonal block $i$. Write $u_i,v_i$ for the dimensions of the joint column and row spans of $C_i$. Let $a$ count the active blocks, where $C_i\ne0$, and $t$ count those where **both** $u_i,v_i\ge2$. We prove

$$
2a+t\le4k,\qquad \sum_i\max(u_i,v_i)\le m. \tag{1}
$$

### The second inequality

In the coefficient space of the mixed list, take the subspace of combinations with off-diagonal part zero. Drop indices whose coefficient vanishes identically there. Choose a combination with every remaining coefficient nonzero by avoiding finitely many proper hyperplanes. It has matrix $F\Delta G^t$, where the $m'\le m$ columns of $F,G$ are the remaining left and right factors and $\Delta$ is invertible diagonal. Their spans contain the column and row spaces of every element of $C$. As those matrices are block diagonal, the spans contain the direct sums of the respective local supports. Hence

$$
\sum_i\min(u_i,v_i)\ \ge\ \operatorname{rank}(F\Delta G^t)
\ \ge\ \operatorname{rank}F+\operatorname{rank}G-m'
\ \ge\ \sum_i(u_i+v_i)-m'.
$$

The middle inequality follows by bounding the dimension lost on intersection with the kernel of $F\Delta$. This proves the second count.

### Local relations for the first inequality

Choose $k$ mixed members whose off-diagonal images form a basis. Let $X,Y$ span their left and right factors respectively. From each mixed member subtract the linear combination $H$ of chosen members having the same off-diagonal image. The residuals

$$
D=xy^t-H=\bigoplus_i D_i
$$

span $C$. Put $P_i=X\cap A_i$, $Q_i=Y\cap B_i$, $s_i=\dim P_i+\dim Q_i$. All local vectors are extended by zero. For any functional $\lambda$ on $B_i$ the column $D_i\lambda$ equals $\lambda(y_i)x$ modulo $X$. The row relation is the transpose modulo $Y$.

Three consequences will be useful.

1. If $y_j\ne0$ with $j\ne i$, each column of $D_i$ is the component at $i$ of a vector in $X$ supported on $\{i,j\}$. Subtract $\lambda(y_i)$ times a column at $j$ obtained using a functional taking value one on $y_j$. There is a matching row statement when $x_j\ne0$.
2. If $x\notin X$, $y\notin Y$, and $x_j\ne0$ but $y_j=0$, then $D_j$ has a nonzero row by the row relation. All its columns belong to $P_j$, so $s_j>0$. The transpose holds as well. In particular, at an index with $s_j=0$ the two factors are either both present or both absent for such a residual.
3. When $s_i=0$, each nonzero $D_i$ has rank one. Its columns map injectively into the quotient by $X$ and there span at most a line. Also $x_i,y_i$ are nonzero and $x\notin X$, $y\notin Y$, by the two relations.

### Counting dimensions in two stages

For an ordered set of indices expose them in order. At a prefix $S$ count the dimensions of the parts of $X,Y$ supported on $S$. On adding $i$, the increase on the left equals the dimension of the projection to $A_i$ of the part of $X$ supported on $S\cup\{i\}$, by rank-nullity. In particular we count $P_i$ and all the columns in consequence 1 with earlier partner. Likewise on the right. The total increase is at most $2k$. We show its expectation pays one per active block and an extra half for each of the $t$ blocks.

**First stage.** Order all indices with $s_i>0$ uniformly at random. Each contributes at least $s_i$. Only a block with $s_i=1$ and $u_i,v_i\ge2$ needs attention. Select one residual having a column outside $P_i$ and a row outside $Q_i$. Indeed choose outside the one-dimensional space on its side, and the other space is zero. This forces $x\notin X$, $y\notin Y$, $x_i,y_i\ne0$.

Call $j\ne i$ a partner if $x_j$ or $y_j$ is nonzero. Some partner exists by mixedness. If there is a positive-$s_j$ partner, fix one in advance. With probability one half it comes earlier and supplies at least one new dimension by consequence 1.

Otherwise fix a zero-$s_j$ partner. Both factors there are nonzero by consequence 2. By consequence 1 we have a left and a right relation supported on $\{i,j\}$ with components outside $P_i,Q_i$ at $i$. The components at $j$ are nonzero, since otherwise those at $i$ would belong to $P_i,Q_i$. At each such $j$ keep records of pairs of relations from earlier indices in this stage.

If either component at $j$ is in the span of the earlier recorded components on its side, subtract that combination of earlier relations. The component at $i$ is unchanged, so we obtain a new dimension now. Otherwise record both relations at $j$, deferring half a unit of the required count to that index. At a given $j$ the recorded components are independent on each side. Each record comes from a different index.

**Second stage.** Order the zero-$s_j$ indices uniformly at random, independently of the first stage. If $j$ has $q\ge1$ records, its increment is at least $2q$, since all their partners have appeared. This covers even $3/2+q/2$, paying for $j$ and all deferred amounts.

At an active $j$ without records, choose a nonzero residual block there. It has rank one by consequence 3. If each factor has a partner outside $j$, a column and a row each become available with probability at least one half by consequence 1, using one fixed partner per side. If only one factor has a partner, that partner already appeared by consequence 2, so one direction is certain. Thus the expected contribution is at least one.

When $u_j,v_j\ge2$, choose two residual blocks there with distinct column lines and distinct row lines. Such a pair exists. Starting from one, either another differs on both sides, or one can pair a member differing only on the left with one differing only on the right. The two expected contributions add because the directions on each side are independent. This supplies at least two in expectation. The count proves $a+t/2\le2k$ as required.

## Returning to integers

Call a block successful if the following procedure produces $r_i$ terms. Restrict its pure terms to the block, including the third coordinates. Subtract their sum from $T_i$. The residual slices are integral and lie in $C_i$ because on every global slice the mixed combination is block diagonal. Compute a basis of the integer lattice generated by these residual slices, for example by Hermite normal form, and express all slices in that basis. If all basis matrices have rank one, factor each over the integers by taking a primitive column direction. This is possible since any integral column in its rational line is an integer multiple of that primitive vector. Use the slice coefficients as the third factors. Accept if the total length is $r_i$. One may discard zero terms or pad with zeros. Let $b'$ count failures, so $b'\ge b$.

For inactive blocks $p_i\ge r_i$ and a failure needs an extra pure term. Put $e=\sum_{i\ \mathrm{inactive}}(p_i-r_i)$. The mixed terms and the active pure terms together number at least $k+\sum_{i\ \mathrm{active}}r_i$. Indeed project their matrices to all off-diagonal blocks and the active diagonal blocks. Their span has off-diagonal image of dimension $k$ and kernel containing the active slice spaces on disjoint supports. Thus

$$
b'\le a+e,\qquad h\ge k+e,\qquad 4h\ge2b'+t. \tag{2}
$$

Write $w_i=\max(u_i,v_i)$. If $\min(u_i,v_i)\le1$, all residual matrices have rank at most one, and the residual lattice has rank at most $w_i$. Hence $r_i+[i\text{ fails}]\le p_i+w_i$.

For each remaining block put $s=w_i$. The slice dimension gives $r_i\le p_i+u_i v_i$. In fact, if the procedure fails, we can arrange that $r_i+1\le p_i+u_i v_i$ by one extra test. When equality $r_i=p_i+u_i v_i$ holds, take lattice bases for the intersections of the two rational support spaces with the coordinate lattices. Their pairwise outer products span every integral residual matrix over the integers. Indeed each intersection is saturated and its basis extends to an integral basis of its ambient lattice by Smith normal form. In these bases only the supported rectangle can be nonzero. This gives a successful decomposition. Include this test in the procedure.

Consequently the excess of $r_i+[i\text{ fails}]$ over $p_i+w_i$ is at most $\min(s^2,r+1)-s\le M$. For $s\ge\lceil\sqrt{r+1}\rceil$ the second argument gives this. Below that threshold use monotonicity of $s^2-s$ for positive integral $s$ and $(\lceil\sqrt{r+1}\rceil-1)^2\le r$. Summing and applying the second count of (1) gives

$$
b'\le h+Mt. \tag{3}
$$

Multiply (2)'s last inequality by $M$ and add (3) in the form $h\ge b'-Mt$. This gives $(4M+1)h\ge(2M+1)b'$, proving both assertions. When $t=0$ the full estimate $h\ge b'$ holds directly.

## Formal scope

The Lean proof below verifies the final elimination of the integer counts. The matrix, dimension and lattice arguments above are written proofs.

~~~lean
import Mathlib.Tactic.Linarith

theorem mixedBlockAmplification (b a t k e h M : ℤ)
    (hM : 0 ≤ M) (he : 0 ≤ e) (blocks : b ≤ a + e)
    (spanBound : 2*a + t ≤ 4*k) (excess : k + e ≤ h)
    (rankBound : b ≤ h + M*t) :
    (2*M + 1)*b ≤ (4*M + 1)*h := by
  have aux : 2*b + t ≤ 4*h := by linarith
  have hm := mul_le_mul_of_nonneg_left aux hM
  linarith only [hm, rankBound]
~~~
