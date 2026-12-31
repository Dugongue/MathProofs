# Triple product sets from point–hyperplane matchings

[Cohn and Umans, §§5 and 8.1](https://arxiv.org/pdf/math/0307321#page=7) ask for improved triples in finite special linear groups and constructions using quotient sets. We fix the upper and lower unitriangular subgroups as the first two factors. We determine the largest third factor in dimension two over square fields and give a recursive construction in all dimensions.

Write $G_n=\mathrm{SL}_n(\mathbb F_q)$, $U_n$ for the upper unitriangular group and $L_n$ for the lower unitriangular group. Let $b_n(q)$ be the largest $|Z|$ such that $(U_n,L_n,Z)$ has the triple product property. The results include

- $b_2(s^2)=s^3-1$, improving the size $s^3-s$ in [Cohn–Umans, Proposition 5.2](https://arxiv.org/pdf/math/0307321#page=7). This is an exact optimum with the prescribed first two factors.
- $b_n(q)\ge n!(q-1)^{n-1}$ over every finite field, using monomial matrices.
- For each fixed $n\ge 3$, as $q$ tends to infinity through primes or squares of primes,

$$
b_n(q)\ge q^{\,n(n-1)/4+2-o(1)}.
$$

For a finite group $G$ let $\alpha(G)$ be its pseudo-exponent, the minimum of $3\log|G|/\log(|X||Y||Z|)$ over triples with the property and product of sizes larger than one. Since $|U_n||L_n|=q^{n(n-1)}$ and $|G_n|=q^{n^2-1}\prod_{j=2}^n(1-q^{-j})$, the third result yields

$$
\limsup_{q\to\infty}\alpha(G_n)
\le \frac{3(n^2-1)}{5n(n-1)/4+2}
$$

along those fields. The denominator exceeds $n^2-1$ by $(n^2-5n+12)/4>0$. The bound tends to $12/5$ as $n$ then tends to infinity. This order of limits matters. We give an explicit finite bound below.

These are estimates for the pseudo-exponent. The unrestricted optimum remains open and the estimates give no new bound for the ordinary matrix multiplication exponent. The [Cohn–Umans inequality](https://arxiv.org/pdf/math/0307321#page=5) also involves character degrees. See [Blasiak, Cohn, Grochow, Pratt and Umans, Theorem 3.2 and Corollary 3.4](https://arxiv.org/pdf/2204.03826#page=6) for restrictions on the use of finite groups of Lie type.

## Trailing minors

The right quotient set of $A$ is $Q(A)=\{ab^{-1}:a,b\in A\}$. The triple product property means that a product of one element of each of $Q(X),Q(Y),Q(Z)$ in that order equals $1$ only if all three are $1$. Since $U_n\cap L_n=\{I\}$, it suffices here to show

$$
zz'^{-1}\in U_n L_n\quad\Longrightarrow\quad z=z'.
$$

Every trailing principal minor of $ul$ with $u\in U_n$, $l\in L_n$ equals one. Indeed the bottom right block of each size is the product of the corresponding two triangular blocks. Call a subset of $G_n$ **separated by trailing minors** if every quotient of two distinct members has some trailing principal minor different from one. Such a set works as $Z$.

For example, take all determinant-one monomial matrices. A monomial matrix with every trailing principal minor nonzero has a permutation preserving each suffix of the coordinates. That permutation is the identity, and if all these minors are one then every diagonal entry is one. The matrices form a group of order $n!(q-1)^{n-1}$, proving the stated bound. At fixed $q$ the resulting product of sizes divided by $|G_n|$ is at least $n!(1-1/q)^{n-1}$.

## A recursion

In dimension $d$ consider pairs $(r_i,c_i)$ of a nonzero row and a nonzero column over $\mathbb F_q$ with

$$
r_i c_j=1\quad\Longleftrightarrow\quad i=j .
$$

This is an induced matching between points and affine hyperplanes avoiding the origin. Write $M_d(q)$ for its maximum size.

For $d\ge 2$ choose $g_i\in G_d$ with last row $r_i$ and final column of $g_i^{-1}$ equal to $c_i$. Indeed the first $d-1$ rows can be a basis of the rows annihilating $c_i$, with one rescaled to make the determinant one. Then $g_i c_i$ is the last standard vector.

Starting with $Z_1=\{1\}$, set

$$
Z_d=\{\operatorname{diag}(z,1)g_i:z\in Z_{d-1},\ i\text{ in the matching}\}.
$$

The bottom right entry in the quotient of members indexed by $(z,i)$ and $(z',j)$ is $r_i c_j$. If all trailing minors equal one, then $i=j$. The quotient is now $\operatorname{diag}(zz'^{-1},1)$, so induction gives $z=z'$. This also proves that the parametrization is injective. We have shown

$$
b_n(q)\ \ge\ \prod_{d=2}^{n} M_d(q).
$$

In dimension two we have equality. Every matrix in $G_2$ with bottom right entry one has the form

$$
\begin{pmatrix}1+ab&a\\b&1\end{pmatrix}
=\begin{pmatrix}1&a\\0&1\end{pmatrix}
 \begin{pmatrix}1&0\\b&1\end{pmatrix}.
$$

Thus for any admissible $Z$ its last rows and the last inverse columns give exactly the matching condition.

## The planar optimum over squares

Index an incidence matrix $A$ by the $N=q^2-1$ nonzero rows and nonzero columns of length two, with entries $[rc=1]$. All degrees are $q$. Distinct proportional rows have disjoint neighborhoods and two independent rows have one common neighbor. Consequently

$$
AA^{\mathsf T}=qI+J-\operatorname{diag}(J_{q-1},\ldots,J_{q-1}),
$$

where $J$ denotes the all-ones matrix and the blocks group proportional rows. The norm of $A^{\mathsf T}$ on the orthogonal complement of the constants is at most $\sqrt q$.

For an induced matching of size $h$ the two endpoint indicator vectors have incidence product $h$. Subtracting their constant components leaves vectors with squared norm $h-h^2/N$. Cauchy–Schwarz gives

$$
q h^2/N-h\le\sqrt q\,(h-h^2/N),
\qquad h\le N/\sqrt q.
$$

For $q=s^2$ this gives $h\le s^3-1$ by integrality. Write $\bar x=x^s$. Use the affine Hermitian curve with the origin removed,

$$
P=\{(x,y):y+\bar y=x\bar x\}\setminus\{(0,0)\}.
$$

This is the classical Hermitian unital construction in affine coordinates, with the deletion allowing normalization of every tangent. For the incidence context see [Hunter, Pohoata, Verstraete and Zhang](https://arxiv.org/abs/2601.19879). There are $s$ choices for $y$ at each $x$ by surjectivity of the field trace, and $y=0$ forces $x=0$. Use the row $(x,y)$ and the column

$$
c_{x,y}=\frac{1}{-\bar y}\begin{pmatrix}-\bar x\\1\end{pmatrix}.
$$

The incidence of $(u,v)\in P$ with this column says $v+\bar y=u\bar x$. Adding the conjugate equation and using the curve equations yields $(u-x)\overline{(u-x)}=0$. Thus $u=x$ and $v=y$, and conversely incidence holds at the assigned point. This proves the exact formula in every characteristic.

For primes $p$ the same spectral estimate and [Chao, Hunter, Pohoata, Yu and Zhang, Theorem 1.3 in dimension two](https://arxiv.org/pdf/2612.02415#page=3) give $b_2(p)=p^{3/2+o(1)}$. Indeed their affine induced matching has size at least $p^{3/2-\epsilon}$ for each fixed $\epsilon>0$ and all sufficiently large primes. Some point lies on at most a $1/p$ fraction of its lines by averaging. Delete those lines and their partners and translate that point to the origin. Each surviving line admits the normalization $rc=1$, as required.

## Higher dimensional matchings

Let $D$ be a quadratic form on $\mathbb F_q^{d-1}$, with polar form $B(t,u)=D(t+u)-D(t)-D(u)$. Suppose a set $T$ of vectors satisfies $D(u)\ne 0$ for each $u\in T$ and $D(t-u)\ne 0$ for distinct $t,u\in T$. Put

$$
r_t=(t,D(t)),\qquad
c_u=\frac{1}{D(u)}\begin{pmatrix}B(-,u)\\-1\end{pmatrix},
$$

where the linear functional is written as a column. Then $r_t c_u=1-D(t-u)/D(u)$, giving the required matching.

For $d=3$ use the binary norm form of $\mathbb F_{q^2}/\mathbb F_q$ and take every nonzero vector. This gives $M_3(q)\ge q^2-1$ in all characteristics.

For $d\ge 4$ let $q=p^e$ with $p$ an odd prime. We will prove the elementary bound

$$
M_d(q)\ge
\left\lfloor\sqrt{\frac{p-1}{e(d-1)}}\right\rfloor^{e(d-1)} .
$$

We give the argument also for extensions. Choose $a\in\mathbb F_q^\times$ so that in suitable $\mathbb F_p$-coordinates the form $\operatorname{Tr}_{q/p}(ax^2)$ is the sum of $e$ squares. Here is a justification. The trace pairing is nondegenerate, since the trace polynomial is nonzero of degree less than $q$ and multiplication by any nonzero element is bijective. Multiplying one argument by $a$ multiplies the Gram determinant by the field norm of $a$, which runs over $\mathbb F_p^\times$ by cyclicity of the multiplicative group and the norm formula $a^{(q-1)/(p-1)}$. Choose $a$ to make the determinant a square. Diagonalizing by completing squares and rescaling reduces the coefficients to ones and an even number of copies of a fixed nonsquare $\nu$. Every $\nu$ is $b^2+c^2$ over $\mathbb F_p$ because the squares including zero and their translates reflected about $\nu$ each have size $(p+1)/2$. The invertible change $(x,y)\mapsto(bx-cy,cx+by)$ converts $x^2+y^2$ to $\nu(x^2+y^2)$, absorbing each pair of nonsquares.

Now take $D(t)=a\sum_j t_j^2$. In the resulting $e(d-1)$ prime-field coordinates use the positive integer grid of side $\lfloor\sqrt{(p-1)/(e(d-1))}\rfloor$. For a grid vector or a nonzero difference of grid vectors the trace of $D$ is represented by a sum of integer squares between $1$ and $p-1$. It cannot vanish. This proves the bound, with an empty grid giving a vacuous estimate.

Combining the matchings for $n\ge 3$ gives the explicit inequality

$$
b_n(p^e)\ge b_2(p^e)(p^{2e}-1)
\prod_{d=4}^n
\left\lfloor\sqrt{\frac{p-1}{e(d-1)}}\right\rfloor^{e(d-1)}.
$$

For fixed $n$ and $e$ each factor in the product is $q^{(d-1)/2+o(1)}$ as $p\to\infty$. For $e=1$ or any fixed even $e$, the planar contribution has exponent $3/2+o(1)$ and the three-dimensional contribution has exponent $2+o(1)$. Summing gives $n(n-1)/4+2+o(1)$, as claimed. The square-field case uses the explicit Hermitian construction alone for its planar input. The same estimates hold jointly, for example, for fixed even $e$ and $n\to\infty$ with $\log n=o(\log p)$, in the sense that the product over $d\ge4$ has base-$q$ logarithm $\sum_{d=4}^n(d-1)/2+o(n^2)$. Indeed the rounding and division by $\sqrt{e(d-1)}$ cost $O_e(n^2\log(n+1)/\log p)$ in that logarithm.

## A factorial factor with planar matchings

A different construction combines the factorial gain from monomial matrices with a gain from two-dimensional matchings. Put $n=2m+\delta$, $\delta\in\{0,1\}$. For $q\ge 12$ one has

$$
b_n(q)\ge \frac{n!}{2^m}
\left(\frac{M_2(q)}{32}\right)^m(q-1)^{m+\delta-1}.
$$

First we thin a planar matching while ensuring that a single-coordinate overlap cannot create an incidence. Apply a uniformly random invertible change $(r,c)\mapsto(rA,A^{-1}c)$ to the whole matching. For a given pair, the transformed row is uniform among nonzero rows and the column is uniform on its incidence line. This follows from transitivity, by completing the column to a basis with the other vector in the row kernel. The probability of a zero row coordinate is $2/(q+1)$. For a row with both coordinates nonzero, at most four of the $q$ incident columns have some coordinate product $r_a c_b=1$ with $a,b\in\{1,2\}$, since prescribing either column entry fixes the other. Thus at least half the pairs survive these two tests in expectation.

Fix such a change keeping at least half. Color the nonzero field elements independently red or blue with equal probabilities. Keep a pair if its row entries are red and the inverses of its nonzero column entries are blue. These color requirements have no conflict within a surviving pair, so a fraction at least $1/16$ survives for some coloring. We now have a matching of size at least $M_2(q)/32$ such that **any** row entry times **any** column entry, even from different pairs, differs from one.

Complete the retained pairs to matrices $g_i\in G_2$ as before. For $a\in\mathbb F_q^\times$ use blocks $B_i(a)=\operatorname{diag}(a,1)g_i$. Their last rows and final inverse columns are unchanged. Let $Z$ consist of matrices $DP$ with $D$ block diagonal, an initial scalar block if $\delta=1$, followed by $m$ such two-dimensional blocks. The permutation matrix $P$ assigns the columns to the blocks in any order, with the assigned indices increasing inside each pair. Choose the nonzero block determinants subject only to $\det(DP)=1$.

To test $(DP)(D'P')^{-1}$, consider the final pair of rows. If its two assigned column sets differ, their intersection has size at most one. Thus the bottom right entry of the quotient is zero or a single row entry times a single inverse column entry. Neither can be one. If the assigned sets agree, their internal ordering agrees too, and the quotient splits off a final diagonal block $B_i(a)B_j(a')^{-1}$. Its bottom right entry forces $i=j$ and its determinant forces $a=a'$ when the trailing minors all equal one. Strip off this identity block. The same argument applies to the remaining quotient, with the same remaining column indices on both sides. At the end any singleton quotient must be one as well.

This proves separation and injectivity. The permutation contributes $n!/2^m$ choices, the block labels contribute at least $(M_2(q)/32)^m$, and the determinant constraint leaves $m+\delta-1$ free nonzero scalars. This proves the additional bound.
