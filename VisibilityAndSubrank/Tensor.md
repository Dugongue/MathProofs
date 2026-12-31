# Border subrank of truncated free algebras below the number of inputs

## Result

Let $F$ be any field, $b\ge 2$, $k\ge 1$ and $0\le r<k$. Write

$$
A=F\langle x_1,\ldots,x_b\rangle/(\text{words of length greater than }r),
\qquad T(u_1,\ldots,u_k)=u_1\cdots u_k\in A.
$$

This is the ordered multiplication tensor, with **one output and $k$ inputs**. A width-$n$ restriction chooses $n$ elements $u_{j,h}$ in each input slot $j$ and $n$ linear functionals $\ell_h$ on $A$. It gives the diagonal if

$$
\ell_h(u_{1,i_1}\cdots u_{k,i_k})
   = [h=i_1=\dots=i_k].
$$

The largest such $n$ is $Q_F(T)$. For $\underline Q(T)$ we use the Zariski closure of the restriction image over an algebraic closure of $F$. These are single-copy parameters.

**Theorem 1.** Put $a=k-r$ and $q=b+1$. Then

$$
\underline Q(T)=
\begin{cases}
2 & (b,k,r)=(2,3,2),\\
\min\{q,\lfloor k/a\rfloor\} & \text{otherwise}.
\end{cases}
$$

Moreover, writing $\delta=k-qa$,

* If $\delta<0$, then $Q_F(T)=\lfloor k/a\rfloor$.
* If $0\le \delta<\min\{aq,a(q-1)+2\}/(a+1)$, then $Q_F(T)=b$.

In particular the exceptional binary tensor has equal ordinary and geometric values. At exact scalar saturation $k=qa$ every other tensor in this family has a strict gap of one. The same gap persists throughout the stated positive-slack interval. No exact ordinary formula for larger slack is asserted.

For example, in tangent dimension two at input orders $3a$ and truncation lengths $2a$, the geometric value jumps from two to three as $a$ passes from one to two. The ordinary value remains two. At input order $3a+1$ and length $2a+1$ the gap already holds for every $a\ge 1$.

The case $b\ge3$, $\delta=0$ of the geometric lower bound is An Ju's theorem [1, Theorem 1.2]. The proof below uses that result as an input. We supply the other constructions and the obstructions, including the small exceptional case. In particular, increasing both $r$ and $k$ by one is **not** justified simply by freezing an extra input. The extra label in that mode must still be distinguished. Our construction uses one longer word to enforce this.

## 1. Two filtration budgets

We give an argument for any finite-dimensional split local algebra $A=F1\oplus J$ with $J^{r+1}=0$ and $\dim J/J^2\le b$. We work over an algebraic closure when necessary. For input slot $j$ let $S_{j,d}$ be the subspace of the label space of dimension $n$ obtained by mapping all linear forms vanishing on $J^{d+1}$ through the input map. Explicitly the column from a form $f$ is $(f(u_{j,h}))_h$. Set $S_{j,-1}=0$. The dimensions at levels zero and one are at most $1$ and $b+1$.

These bounds also hold for limiting flags at a diagonal degeneration. Here are details handling arbitrary poles. One can take a Laurent series parameter $t$, over an algebraically closed coefficient field, for which the maps are defined over $K=F'((t))$, the resulting tensor is integral over $O=F'[[t]]$ and its reduction is the diagonal. To obtain the parameter, close the graph of the restriction map after compactifying its affine parameter space in projective space. Proper projection supplies a point over the specified limit. Take a curve through this point meeting the dense open graph, normalize it and use the completed local ring above the point. An actual diagonal needs only constant maps. This is the curve selection argument of [1, Section 2.2].

Replace each $K$-space $S_{j,d}$ by the reduction $\bar S_{j,d}$ of its saturated lattice $S_{j,d}\cap O^n$. These lattices are direct summands since the quotients are torsion-free over a discrete valuation ring. Dimensions are preserved, inclusions persist and every annihilator covector after reduction lifts to an integral covector annihilating the original space. Each $\bar S_{j,r}$ contains every axis, since otherwise a covector detecting a missing axis kills the entire slot image but has nonzero diagonal contraction.

For each label $h$ put

$$
d_{j,h}=\min\{d:e_h\in\bar S_{j,d}\}.
$$

In slot $j$ choose an integral covector annihilating $S_{j,d_{j,h}-1}$ with nonzero residue at $h$. Its input element belongs to $J^{d_{j,h}}$ over $K$, using $J^0=A$. The product over slots has a nonzero $h$-output coefficient after reduction. Consequently

$$
\sum_j d_{j,h}\le r
\quad\text{for every }h.
\tag{1}
$$

Thus each $h$ has at least $a$ zero entries. There is at most one zero per slot, so $na\le k$. If $n\ge b+2$, each slot has at most one zero and at most $b+1$ entries of value at most one. Its sum of degrees is at least $n-1+1=n$, contradicting $nr<nk$. This is the second bound. The two budgets refine the distinct-column mechanism in [2, Section 10.1] by retaining the axes of the individual limiting flags.

When $r=0$ the algebra is simply the field and the theorem is immediate. In the sequel take $r>0$. If $1\le n\le b$ and $na\le k$, pick disjoint sets of $a$ slots for the labels. The element of label $h$ is $1$ on its own slots and $x_h$ everywhere else. Select the output word $x_h^r$. Its $r$ copies of $x_h$ force all slots outside the set to use $h$, and only $h$ supplies the unit in each remaining slot. This proves the lower bound for all widths up to $b$.

## 2. Ordinary subrank with slack

Suppose an actual width-$q$ diagonal exists and $\delta\ge0$. In this section all flags are taken over the field itself. Call a slot deficient if its columns through degree one fail to span the label space. Let $p$ be the number of deficient slots, and let $z$ count slots whose scalar column vanishes. Those $z$ slots are deficient, since their degree-one column spaces have dimension at most $b=q-1$. Their sums of degrees are at least $q+1$. Every other deficient slot has sum at least $q$, and every slot has sum at least $q-1$. By (1),

$$
p+z\le qr-k(q-1)=\delta.
\tag{2}
$$

Call a label tight if it has exactly $a$ zero entries. There are at least $q-\delta+z$ such labels since the total number of zeros is at most $k-z$. At a tight label $h$ all other entries are one by (1).

Delete the $z$ slots with vanishing scalar column, leaving at most $z+1$ intervals of consecutive positions. Suppose an interval contains a nondeficient slot $i$ with $d_{i,h}=0$ for a tight label $h$. Then **every position of that interval has degree zero for $h$**.

Indeed, choose in each slot a contraction with nonzero $h$-coordinate as in (1). In zero slots its scalar part is nonzero, because the scalar column there is proportional to $e_h$. In the remaining $r$ slots the input lies in $J$. Only scalar parts and tangent classes matter in the resulting product. Its $h$-output is nonzero.

If a position of degree one for $h$ occurs in the interval, take a closest such $j$ to $i$. All intermediate slots have degree zero. At $i$ the contraction space maps onto $A/J^2$ since this quotient has dimension at most $q$ and the columns have rank $q$. Replace the contraction there by a radical one with the former tangent class from $j$. At $j$ take any contraction with nonzero scalar part, possible within this interval. The ordered list of the $r$ radical classes is unchanged and the scalar product is rescaled by a nonzero factor. But the new covector at $i$ has zero $h$-coordinate, contradicting diagonality.

If $z=0$, no such interval is possible since $r>0$. All $a$ zero positions of each tight label are deficient, so $\delta\ge p\ge a(q-\delta)$. If $z>0$, at most $z+1$ tight labels have any nondeficient zero position, as no interval can be occupied by two such labels. The remaining tight labels each require $a$ distinct deficient slots outside the deleted positions. Therefore

$$
\delta\ge p+z\ge 2z+a(q-\delta+z-(z+1))
               \ge 2+a(q-\delta-1).
$$

These inequalities prove the stated ordinary exclusion. They also give the sharper threshold $\delta<aq/(a+1)$ whenever all scalar columns are nonzero. Together with the pure-power construction this completes the ordinary part.

## 3. One marker for all positive slack

Suppose $\delta>0$. Arrange the $k$ positions as a prefix of $a+\delta$ slots followed by $b$ successive blocks of $a$ slots each. Use labels $0,1,\ldots,b$. A weighted word of cost $c$ means the input element $t^c$ times that word. All unmentioned costs are zero.

* In the prefix use the unit at label zero and $x_i$ at each label $i>0$.
* In block $h$, use the unit at $h$ and $x_i$ at each positive label $i\ne h$. Use $x_h$ of cost one at label zero.
* At the **first** slot of block one only, replace the label-zero element by the marker $x_2^\delta x_1$ of cost $-ba$.

Select the words $x_h^r$ for $h>0$ and

$$
W=x_2^\delta x_1^a x_2^a \cdots x_b^a
$$

for label zero. The pure powers cannot use the mixed marker. Each has a unique zero-cost occurrence since its $r$ letters must then occupy all positions outside its block. This forces the units in its block, hence the diagonal label at every position.

The zero-label diagonal costs $-ba+(ba-1)=-1$. Any tuple producing $W$ at negative cost must use the marker. This marker occurs exactly once as a subword of $W$, at its beginning. Consequently every preceding slot must be a unit. All subsequent slots must supply one letter each by length. The letters are forced, and at each such position the required letter belongs only to label zero. This gives exactly the zero-label diagonal.

Multiply the $W$ output row by $t$. The resulting tensor is polynomial with constant term the width-$q$ diagonal, as required.

## 4. Binary saturation above the first order

Let $b=2$, $a\ge2$ and $k=3a$, so $r=2a$. Write $a=m+n$ with positive integers satisfying $m\le2n$ and $n\le2m$. Split the slots into six consecutive blocks of lengths $m,n,m,n,m,n$. There are three labels $A,B,C$. The table gives the input word for each and the costs of the two letters. All units cost zero. Multiply every cost by four to use integer exponents.

| Block | Length | $A$ | $B$ | $C$ | Cost of $x$ | Cost of $y$ |
|---|---:|---|---|---|---:|---:|
| 1 | $m$ | $1$ | $x$ | $y$ | $21/4$ | $0$ |
| 2 | $n$ | $1$ | $y$ | $x$ | $5$ | $0$ |
| 3 | $m$ | $x$ | $1$ | $y$ | $4$ | $3$ |
| 4 | $n$ | $x$ | $1$ | $y$ | $3$ | $4$ |
| 5 | $m$ | $y$ | $x$ | $1$ | $0$ | $5$ |
| 6 | $n$ | $x$ | $y$ | $1$ | $0$ | $21/4$ |

The selected words, in the order $A,B,C$, are

$$
x^{m+n} y^m x^n,\qquad x^m y^n x^m y^n,\qquad y^m x^n y^{m+n}.
$$


Each embedding of a selected word into the $3a$ positions determines exactly one tuple. We check unique minimum cost in the unscaled table. Reversal of positions together with exchange of $x,y$ and exchange of $m,n$ interchanges $A,C$ and preserves $B$ in the corresponding table.

**Word $C$.** The middle $x^n$ uses blocks 2 through 4 only, since $m$ letters precede it and $m+n$ follow. If $s$ occur in block 3 and $u$ in block 4, the saving relative to block 2 is $s+2u$. The initial $y^m$ cannot save anything.

If $u=0$, the final run loses at least $s$ positions of cost three in block 3, paying at least five per replacement. No final $y$ can occur before block 3 by length. Hence $s>0$ strictly increases the cost. When $s=u=0$, block 2 is filled, forcing the prefix into block 1, and the suffix has its unique minimum in blocks 3 and 4.

If $u>0$, the final run loses all $m$ positions in block 3 and at least $u$ in block 4. Replacing these costs at least $5m+(21/4)u$ because block 5 has length $m$. Additional replacements also increase cost. Thus the net increase is at least

$$
2m-s-\tfrac34 u\ge 2m-\tfrac34 n-\tfrac14 s\ge m/4>0,
$$

using $s+u\le n$, $s\le m$ and $n\le2m$. Reflection proves the same conclusion for $A$.

**Word $B$.** In the initial $x^m y^n$, the first run cannot go beyond block 3 since $m+2n$ positions must remain. The second run cannot start before block 2 or finish after block 4. If any first-run letter is in block 3 the second run costs at least $3n$, whereas the first can save at most $5m/4<3n$. If instead $v$ first-run letters are in block 2 and none in block 3, they save $v/4$ but force at least $v$ second-run letters out of block 2, costing at least $3v$. Thus the first two runs have their unique minimum in blocks 1 and 2. Reflection gives the same conclusion for the last two runs in blocks 5 and 6. These minima are simultaneously attained.

Multiply each output selector by the inverse of its diagonal power of $t$. Only the diagonal entries have exponent zero. This proves the binary lower bound in every characteristic. For $b\ge3$ and $\delta=0$ use the four-label construction, alphabet enlargement and equal block stretching of [1, Sections 4.1–4.3].

## 5. Why the binary first order cannot degenerate

We prove the upper bound two for **any** split local algebra $F1\oplus J$ with $J^3=0$ and $\dim J/J^2\le2$ at $k=3$. Assume a width-three diagonal degeneration exists. By Section 1 each scalar line in the residue is a coordinate line and the three lines are distinct. Relabel so slot $i$ has scalar line $e_i$. Arrange its actual scalar column over $K$ to be exactly $e_i$. Indeed divide the column by its $i$th entry to obtain an integral vector congruent to $e_i$. Send that vector to $e_i$ by an integral transformation congruent to the identity. Compensate the overall scalar rescaling on the output. This preserves integrality and the diagonal residue.

Let $E_i$ denote the coordinate plane on labels other than $i$. In a common tangent basis let $B_i$ be the matrix of tangent columns on the two rows indexed by $E_i$, padding by zeros if needed. Let $L_h$ represent the pairing $(\bar x,\bar y)\mapsto\ell_h(xy)$ on tangent classes, well-defined since $J^3=0$. In output row $h$ fix input $i$ to its own index $i$, letting the two others vary in their planes in order. The matrices obtained are

$$
M_{h,1}=B_2L_hB_3^{\mathsf T},\qquad
M_{h,2}=B_1L_hB_3^{\mathsf T},\qquad
M_{h,3}=B_1L_hB_2^{\mathsf T}.
$$

The fixed input equals $1$ modulo $J$, and both other inputs are radical. All matrices are integral, with residue zero for $i\ne h$ and $e_he_h^{\mathsf T}$ for $i=h$ in the respective planes. Each $B_j$ is invertible. Indeed, for the two choices $h\ne j$, contracting the other varying mode of $M_{h,h}$ at index $h$ gives vectors in the image of $B_j$ reducing to the two basis vectors of $E_j$.

Set $P=B_1B_2^{-1}:E_2\to E_1$ and $R=B_2B_3^{-1}:E_3\to E_2$. Then

$$
M_{h,2}=P M_{h,1},\qquad M_{h,3}=M_{h,2}R^{\mathsf T}.
\tag{3}
$$

By elementary divisors over $O$ write

$$
P=U\operatorname{diag}(t^\alpha,t^{-\beta})V^{-1},
\qquad
R=W\operatorname{diag}(t^{-\gamma},t^\eta)Z^{-1}
$$

with basis changes invertible over $O$ and $\alpha,\beta,\gamma,\eta>0$. Indeed a primitive column of $M_{1,1}$ is sent to zero modulo $t$ by $P$, and one of $M_{2,2}$ by $P^{-1}$. These require a positive and a negative exponent respectively. The same argument on $M_{2,2}^{\mathsf T},M_{3,3}^{\mathsf T}$ applies to $R,R^{-1}$.

The only nonzero residue direction of an integral vector sent into $tO^2$ by $P$ is the first column of $\bar V$. The corresponding direction for $P^{-1}$ is the second column of $\bar U$. Applying this also to $R,R^{-1}$ gives the following lines.

| Basis column | Residue line |
|---|---|
| $\bar V_1$ | $e_1$ in $E_2$ |
| $\bar U_2$ | $e_2$ in $E_1$ |
| $\bar Z_2$ | $e_2$ in $E_3$ |
| $\bar W_1$ | $e_3$ in $E_2$ |

In $V^{-1}M_{1,1}Z^{-\mathsf T}$ entry $(1,1)$ is a unit. Indeed the first factor in the residue outer product lies on $\bar V_1$ and the second is independent of $\bar Z_2$. By (3) this entry is multiplied by $t^{\alpha-\gamma}$ in $U^{-1}M_{1,3}W^{-\mathsf T}$. The latter vanishes modulo $t$, forcing $\alpha>\gamma$.

In $U^{-1}M_{3,3}W^{-\mathsf T}$ entry $(1,1)$ is also a unit, since $e_3$ is independent of $\bar U_2$ in the first mode and lies on $\bar W_1$ in the second. Reversing (3) multiplies this entry by $t^{\gamma-\alpha}$ in $V^{-1}M_{3,1}Z^{-\mathsf T}$. This too vanishes modulo $t$, forcing $\gamma>\alpha$. This contradiction completes Theorem 1.


## 6. Exact geometric values on products

**Theorem 2.** Take a finite nonempty family of the free truncations of Theorem 1 at a common $k$, allowing different $b_c,r_c$, with none of the exceptional triples. The geometric border subrank of multiplication in the product algebra equals

$$
\sum_c \min\{b_c+1,\lfloor k/(k-r_c)\rfloor\}.
$$

The ordinary value coincides if $k<(b_c+1)(k-r_c)$ for every factor.

**Proof.** The tensor is the direct sum of the individual multiplication tensors. At width $n$ use the fixed-first Cayley polynomial

$$
C(Y)=\sum_{\sigma_1,\ldots,\sigma_k\in S_n}
\left(\prod_{j=1}^k\operatorname{sgn}\sigma_j\right)
\prod_{h=1}^n Y_{h,\sigma_1(h),\dots,\sigma_k(h)}.
$$

It equals one at the diagonal. Expand the source on tuples of input words with nonzero product, followed by arbitrary restrictions. Select one tuple in each output row. The sum over permutations factors as the product of determinants of the chosen input columns times the product of the output coefficients [1, Section 2.1, and 2, Section 10.1]. For a nonzero contribution the selected words in **each** slot must therefore be distinct within each factor, even in characteristic two.

If $l$ tuples came from factor $c$, each slot uses at most one empty word there, so $k(l-1)\le r_c l$. If $l\ge b_c+2$, the lengths in each slot sum to at least $l$ since at most $b_c$ words can have length one. This forces $kl\le r_cl$, impossible. Summing these bounds on $l$ gives the upper bound since polynomial vanishing persists under closure. Conversely combine the individual constructions with disjoint target blocks and a common parameter. The last assertion uses actual pure-power restrictions. $\square$

The exceptional obstruction in Section 5 uses three simultaneous matrices. We assert no product formula involving that exception.

## References

1. An Ju, [Symmetry, ordered words and arithmetic at scalar saturation of multiplication tensors](https://hexagonmath.org/2612.13386v1), especially Theorems 1.1 and 1.2 and Sections 2, 4 and 5.
2. David Ganz, [The complexity of tensor subrank and border subrank](https://hexagonmath.org/2612.02495v1), Section 10.1.
3. C.-Y. Chang, F. Gesmundo and J. Zuiddam, [Border subrank of higher order tensors and algebras](https://arxiv.org/abs/2604.19872), Sections 2 and 3 for comparison with the one-generator and commutative settings.
4. A. Amanov and D. Yeliussizov, [Tensor slice rank and Cayley's first hyperdeterminant](https://arxiv.org/abs/2107.08864), for the determinant framework.

This is an informal mathematical proof. The nonbinary saturated lower bound uses [1] as specified above.

