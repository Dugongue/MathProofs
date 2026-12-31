# Two sections of one symmetric matrix space

Let a polynomial-time relation have one highest-scoring word on every input. Scores are nonnegative polynomially bounded integers. The chosen word gives a bit $b$. Lower levels may contain arbitrarily many ties. An $M$ language has this form by adding one dummy at level zero with output zero and giving real witnesses output one and scores increased by one. We use only this abstract property here.

**Theorem.** Fix $0<\epsilon<1$. From an input one can produce in deterministic polynomial time a binary linear space $U\le\mathrm{Sym}_D(\mathbb F_2)$ and two distinct hyperplanes $U_0,U_1$ in it. Write $R_i$ for the number of rank-one matrices in $U_i$.

* The projective rank-one locus in $U$ is reduced, entirely rational and partitioned by the two sections. One rank-one matrix in each section is explicitly available.
* For some $h\ge0$, a known even $L$ and a known odd $a\ge D^{1-\epsilon}$,
$$
                    R_i=2^{Lh+a(b\mathbin{\mathrm{xor}} i)} .
$$
Thus $R_b$ is a square and $R_{1-b}$ is twice a square. Both sections have the same linear dimension.
* Each section of rank-one points admits a bijective coordinate projection to a Boolean cube of dimension $\log_2 R_i$. The projection may depend on the unknown optimum level.

In particular, assuming $M$ for the two tensor decisions, **the same one-sided promise test** for larger rank-one population would suffice for both decisions in $\mathsf{UP}\cap\mathsf{coUP}$. The test need only work on ordered pairs from the construction and their reversals. The same holds for either one-sided square-class test on the individual sections. This is a reduction. No unambiguous test of either statistic is presumed available.

## 1. Encoding an optimal bit in two positive counts

This refines the [unsigned recurrence for unique scores](../UniqueScoresAndIsomorphism/structure.md) by keeping the two counts in a single system. Pad the valid word encodings to width $w$ and use rows $0,\ldots,s$ including the dummy if needed. Write $b(y)$ for the output of a word. Introduce a selector bit $i$. For an odd positive parameter $a$, choose even $L$ between $w+a+1$ and $w+a+2$. Each row has an $L$-bit block. Start with the empty string accepted. At row $j$ the old string $z$ has length $Lj$. Accept precisely in the following disjoint cases.

1. The new block is all zero and $z$ was accepted.
2. The new block begins with one, then contains a valid row-$j$ word $y$, an $a$-bit integer $t$ and zero padding. Require $0\le t<2^{a(b(y)\mathbin{\mathrm{xor}} i)}$. Exclude exactly the case that $t=0$ and $z$ was accepted.

Compute the old acceptance bit only once. For old count $C$ the new count is
$$
  C+\sum_{y\text{ in row }j}\big(2^{Lj+a(b(y)\mathbin{\mathrm{xor}}i)}-C\big).
$$
An empty row leaves $C$ unchanged. At the highest nonempty row $h$ there is exactly one summand and the old count cancels. Every higher block must be blank. The $Lh$ old bits are unrestricted. With $t=0$ there is precisely one extension of each old word, using the blank branch on old acceptances and the nonblank branch on rejections. For nonzero allowed $t$ the unique extension uses the optimizing word. This proves the cube projection including zero-valued indices. The all-blank assignment always works for either selector.

## 2. Realizing the counts by linear sections

Make one circuit of fan-in at most two with AND and NOT gates, all internal wire values forced, for the preceding test. Use an extra coordinate $v_0$ and coordinates $v_j$ for all inputs and wires, including selector $v_\tau$. Impose the following homogeneous quadratics.
$$
 v_j^2=v_0v_j,\quad
 v_u v_v=v_0v_j\quad(j=u\ \mathrm{AND}\ v),\quad
 v_0v_j=v_0^2-v_0v_u\quad(j=\mathrm{NOT}\ u),\quad
 v_0 v_{\rm out}=v_0^2 .
$$
Constants are fixed similarly. Replace each product $v_u v_v$ by the single symmetric matrix entry $A_{uv}$, counting off-diagonal entries only once. Append a separate diagonal block $c I_2$ and set both cross blocks to zero. This defines $U$. The two sections have equations
$$
                 A_{0\tau}=c,\qquad A_{0\tau}=A_{00}+c
$$
respectively. They are genuine hyperplanes by the free coordinate $c$, and the all-blank assignments distinguish them.

At a projective rank-one point all $2$-minors vanish. If $A_{00}=0$, the diagonal equations force the other core diagonal entries to vanish, and the minors then force every remaining core entry to vanish. The last block has rank zero or two, impossible. Thus the whole locus is on the chart $A_{00}=1$. There the minors imply $A_{uv}=A_{0u}A_{0v}$ and $c=0$ even scheme-theoretically. All free first-row coordinates satisfy $x^2=x$. Their coordinate ring is a quotient of a finite product of copies of $\mathbb F_2$, hence reduced and split. The circuit forces one extension of every accepting input. This proves the count and realizes the earlier coordinate projection in the first row.

The verifier and score circuits for one word have size polynomial in the original input length $N$ independently of $a$. Scanning for zero blocks, testing the index and combining results costs $O(L)$ gates per row in addition to these circuits. Thus $D\le C(N)(1+a)$ for a polynomial $C$ independent of $a$. Choose an odd polynomially bounded $a$ large enough that $a\ge D^{1-\epsilon}$, for example by using a fixed rational smaller than $\epsilon$ and the displayed bound. This proves the theorem. Taking the ordered larger-section test in the two opposite orders gives the two one-sided machines. No claim about arbitrary section pairs is needed.

## 3. Equal-order groups and tensor stabilizers

The shear groups
$$
                K_i=\left\{\begin{pmatrix}I&A\\0&I\end{pmatrix}:A\in U_i\right\}
                       \ \le\ \mathrm{SL}_{2D}(2)
$$
are explicitly generated elementary abelian groups of the same known order. Their transvections are precisely the $R_i$ nonidentity shears of displacement rank one. Thus the result also concerns the intersection sizes with a single conjugacy class, even though computing the two group orders is just linear algebra. Each rank-one square-zero displacement has a basis consisting of a two-step chain and fixed vectors, so the class is indeed single.

For a direct stabilizer realization write any matrix subspace as the common kernel of linear forms $\sum_j u_j A v_j$ with rows $u_j$ and nonzero columns $v_j$. Use a named space $M=L\oplus R$ with $L,R$ of dimension $D$. Pin the basis of $L$ and all coordinate functionals on the quotient to force exactly the shears. Use a fixed ground line for pins. For each nonempty equation with $t$ terms introduce $B=k\oplus k^t$ with the analogous conditions, so its shear row is $\ell$. For each term introduce a separate $L\oplus k$ with arrows
$$
       (x,z)\longmapsto (x,zv_j)\ \text{in }M,\qquad
       (x,z)\longmapsto (u_j x,z e_j)\ \text{in }B.
$$
The first arrow forces the map on this space to be $(x,z)\mapsto(x+zAv_j,z)$. The second requires $\ell(e_j)=u_j A v_j$. Pin $(0,\sum e_j)$ in $B$. This is exactly the equation, and all auxiliary maps are forced. Every map has determinant one.

The [three-tensor construction, Sections 2–6](../PrimeFieldsAndTensorStabilizerOrders/Components.md) realizes this diagram group on a concise binary tensor of consecutive dimensions with scalar pairwise adjoints. The two scalar factors there are trivial over $\mathbb F_2$. The transvection statistic is on the **specified recovered diagram space** $M$. It need not be transvection rank on an entire compiled tensor slot. Ordinary TI decision provides no such class-size statistic in this argument.
