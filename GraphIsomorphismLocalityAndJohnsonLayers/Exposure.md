# The cost of leaving readings free

Testing a given assignment against all local equations and testing whether a partial assignment extends to a solution can require very different radii. We prove an exponential separation using linear equations. The coefficients at individual positions are scalars, the moving kernel is trivial, and all prescribed data lie on one orbit.

This gives a lower bound for the general implication in [Xuda Ye, *A faster deterministic algorithm for graph isomorphism*, version 1](https://hexagonmath.org/2612.07827v1), Definitions 45.15 and 45.17 and Theorem 53.8. It leaves open stronger conclusions for the systems constructed from graphs. The proof uses only elementary linear algebra and the [tensor avoidance lemma](Avoidance.md).

## 1. The separation

Let $E=\mathbb F_q$, let $r\ge 2$, and take $R\ge 2r+2$. Write

$$
Q=q^r,\qquad D=(R-r)(Q-Q/q)+Q/q,\qquad
t=D-1,\qquad L=1+\left\lfloor\frac{t-1}{q-1}\right\rfloor.
$$

In an $E$-space $V$, a star on $X\le V$ keeps the positions supported in $X$ and the tests specified there. Its radius is $\dim X$. One may instead use a paired frame with primal space $X$ and a perfectly paired dual space. Our tests ignore the dual space. Every subspace of $X$ admits such a completion inside the frame by choosing dual basis vectors.

**Theorem.** In every sufficiently large ambient dimension there is an $\operatorname{SL}(V)$-equivariant system of homogeneous linear tests with position supports of dimension at most $r$ with both properties below.

* Every full assignment passing on all stars of radius at most $R$ passes globally.
* A prescription on just the diagonal positions extends on every star of radius at most $L$ and has no global extension.

For $q=2$ this gives $L=2^{r-1}(R-r+1)-1$. The ratio $L/R$ is at least $q^{r-1}/2$. One can also leave every current reading free by treating the diagonal data as earlier readings.

## 2. The tests

Use all ordered tuples $y=(v_1,\ldots,v_t)$ of nonzero vectors with span of dimension at most $r$. The mark of a position is this span. A reading $a_y$ is a scalar in $E$. For each $U\le X$ of dimension at most $R$ require one linear functional

$$
\lambda_U\colon M_r(U)\longrightarrow E,\qquad
M_r(U)=\sum_{\substack{C\le U\\ \dim C\le r}} C^{\otimes t}
$$

such that $\lambda_U(v_1\otimes\cdots\otimes v_t)=a_y$ for every position in $U$. Equivalently impose all linear relations among those tensors. They span $M_r(U)$, so the functional is unique whenever it exists.

Every test already appears through radius $R$. The tests are transported by all linear changes of basis. Under restriction witnesses forget readings and tests.

Fix a nonzero $e\in V$ and a functional $\ell$ on its line with $\ell(e)=1$. Prescribe only

$$
a_{(v,\ldots,v)}=h(v),\qquad
h(v)=
\begin{cases}
\ell(v)^t & v\in Ee,\\
0 & v\notin Ee .
\end{cases}
$$

This respects scalar multiples. The diagonal positions form one orbit.

## 3. Every small star has a witness

Let $X$ have dimension $s\le L$. If $e\notin X$, take the zero assignment. Otherwise choose coordinates on $X$ beginning with $e$. The homogeneous polynomial

$$
x_1^{\,t-(s-1)(q-1)}
\prod_{j=2}^{s}(x_1^{q-1}-x_j^{q-1})
$$

has positive first exponent and equals $h$ on $X$. Each monomial of degree $t$ is the diagonal evaluation of a functional on $X^{\otimes t}$, by taking coordinate projections in a fixed order. Take their linear combination. Its evaluations give all readings on this star. Its restrictions supply every required $\lambda_U$.

## 4. Why the witnesses cannot agree

Choose an $R$-space $W$ containing $e$. By [Lemma 2](Avoidance.md) there is an equality

$$
e^{\otimes t}=\sum_C z_C,\qquad z_C\in C^{\otimes t},
\qquad \dim C\le r,\quad e\notin C,\quad C\le W.
$$

Use a list of forms $f_i$ on $W$ with $f_i(e)=1$ such that each indicated $C$ lies in at least one $\ker f_i$. One form per summand suffices. The blocking argument in the same note permits $k=\lceil q^r(1+rR\ln q)\rceil$ forms. Take independent $b_1,\ldots,b_k$ in a complement of $W$ and extend the forms by zero on that complement. Put $g_i=1+b_i f_i$. These determinant-one shears commute. For $S\subseteq\{1,\ldots,k\}$ put $g_S=\prod_{i\in S}g_i$.

Assume a global extension exists. Apply the test on each $g_SW$ to the transported equality. This gives

$$
h\left(e+\sum_{i\in S} b_i\right)=
\sum_C\lambda_{g_SW}(g_S^{\otimes t}z_C).
$$

Take the alternating sum over $S$ with signs $(-1)^{|S|}$. The left side is $1$ by independence modulo $W$. On the right, for each $C$ choose $i$ with $C\le\ker f_i$ and pair $S$ omitting $i$ with $S\cup\{i\}$. The two transported tensors agree. Their evaluations agree because the two tests use the same global readings on every pure tensor in $(g_SC)^{\otimes t}$. All these tuples have span at most $r$. Thus the right side is zero, also in characteristic two. This proves the theorem.

## 5. Checking the scope

The operating group is the special linear group with trivial kernel. In the notation of the cited preprint the moving count is $m=0$. The mark is primal. Every complementary scalar fixes each tuple in the star and acts trivially on its additive coefficient. Restriction of solutions is compatible, and every nonempty fiber of a linear restriction is a translate of the homogeneous solution space.

The row condition holds with paired cost $a=0$ even with fixed copies, positionwise constraints and images. Indeed every position in the star and every value is already fixed by the entire special linear group on any specified sufficiently large complementary block. That group is perfect, and with kernel trivial it is the unique subgroup projecting onto precisely that supported group. The stable floor can be chosen independently of $R$ and $t$, apart from the ordinary room for the marks.

Take $V_y=(E,+)$ and let $U_X$ consist of all homogeneous solutions on the star itself. No extension to the whole ambient space is assumed in defining $U_X$. In the current-reading formulation take the character subgroup $A_y=V_y^*$ on the diagonal and $A_y=0$ elsewhere. Thus the allowed differences on the diagonal are zero and those elsewhere are unrestricted. These subgroups are transported, even though $h$ singles out a line. Equivalently add an earlier reading at each nonzero vector and impose equality with its current diagonal value. This local equation preserves complete locality through $R$. Now prescribe the earlier readings by $h$ and leave all current readings free.

## 6. One transitive set of positions

There is a tradeoff between the number of positions and the size of a coefficient. We can require a single orbit of positions, each specified by exactly $r$ vectors, by using larger static coefficients. This also removes the need for a long tuple in the position description.

Use all injections $j:E^r\to V$ of vector spaces, marked by their images. They form one orbit when $\dim V>r$, since an extension of a frame map can have its determinant corrected on a complementary direction. The coefficient is the additive group of the dual of $(E^r)^{\otimes t}$. A change of ambient coordinates transports this coefficient by the identity between the copies. On every $U$ as in Section 2 require $\lambda_U$ whose pullback along $j^{\otimes t}$ equals the reading at every $j$ with image in $U$. These are again linear tests. With $e_1$ the first standard vector, prescribe the reading evaluated at $e_1^{\otimes t}$ to be $h(je_1)$. Thus the subgroup of allowed differences is the same hyperplane at **every** position.

Section 3 supplies witnesses by pullback. In Section 4 each $r$-space containing a nonzero vector has an ordered basis starting there, so the two tests on the left give the same required diagonal evaluations as before. For a term supported on $C$ on the right we need an entire common $r$-space containing it. In the avoidance relation first enlarge each $C$ to dimension $r$ inside $W$ while still missing $e$, and choose the killing form for that enlargement. The two paired shears then agree on the whole enlarged subspace. The two functionals agree on its transported tensor space because they share a reading at any one basis of it. The contradiction follows unchanged. The row and stabilizer checks in Section 5 still apply.

The examples rule out replacing the multiplier in this abstract implication by a polynomial in $r$ over the binary field, even with a separate additive term depending only on $r$. For each fixed $r$ take $R$ arbitrarily large. They give no reason to multiply such a loss at every stage. Whether one can share a single increase of the radius across many stages is a distinct question.
