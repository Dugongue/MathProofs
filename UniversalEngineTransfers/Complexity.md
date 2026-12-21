# The complexity of simultaneous rounding, with only pairwise tests

Each site receives an arbitrary law on its alphabet and must output a letter of positive probability. A finite list of tests gives, for a pair of distinct sites, a rational cost table and one forbidden output pair. All tests share one threshold. A test requires avoidance of the forbidden pair whenever the independent expected cost is at most the threshold. Seek one deterministic rule per site working simultaneously on every input.

**Theorem.** This decision problem is complete for the existential theory of the reals, even with threshold $1/2$, alphabets of size at most three, and cost tables in a fixed finite list with entries in $[0,1]$. The same conclusion holds under the convention of avoidance only when the cost is strictly below the threshold. Different tests may use the same pair of sites.

The ability to impose exact equations is the key point. There are conditions on every face of the input simplices, including strict conditions on the actual outputs chosen at centers. The construction below checks all those faces.

## Finite certificates

Use [the endpoint criterion](Endpoint.md). Write each test by specifying a separately affine expression $G$ and an output pair $(i,j)$ for two sites. Use the table of values of $1/2+G/8$ on pure inputs. All expressions below have absolute value at most four on those inputs. Expected cost under independent laws is $1/2+G/8$ evaluated on the laws.

The finite criterion requires $G\ge0$ at each pair of face centers whose indexing sets contain $i$ and $j$, respectively. Under the non-strict input convention it also requires $G>0$ when the two actual center labels are $i,j$. Since the alphabet bound gives at most seven centers per site, these conditions are an existential real formula of polynomial length, even with the finite disjunctions for choosing labels. This proves membership.

For hardness reduce from [ETR-INV of Abrahamsen, Adamaszek and Miltzow](https://arxiv.org/pdf/1704.06969#page=7). Its variables lie in $[1/2,2]$ and constraints have the forms $X=1$, $X+Y=Z$ and $XY=1$. Scale by $x=X/4$ and similarly for the other variables. Thus $1/8\le x\le1/2$, the constant is $1/4$, addition stays unchanged and inversion becomes $xy=1/16$.

## Scalar sites and bounds

A scalar site has alphabet $\{0,1\}$ and its full-face center represents $x$ by its probability of one. Singleton centers are forced. In the forward construction from a satisfying arithmetic tuple all scalar full centers use output label one. In the descriptions below a scalar argument in $G$ denotes its probability of one at the chosen face center.

Two sites representing $x,y$ can be equated by the tests $x-y$ with pair $(1,0)$ and $y-x$ with pair $(0,1)$ in the order $(x,y)$. On full centers they force equality. At a satisfying interior value, either replacing the positive term by one or the negative term by zero strictly improves the tested expression, and the two full labels never match a forbidden pair.

To impose $x\ge a$, take a fresh equal copy $y$ and use $2x-y-a$ with pair $(1,0)$. To impose $x\le b$, use $b-2x+y$ with pair $(0,1)$. On full centers these impose precisely the bounds. For the intended interior values the same strict-improvement check works even at the arithmetic endpoints. Use both bounds to prescribe constants, including a separate scalar site for $1/16$.

## Addition with a three-letter site

Introduce a site with labels $1,2,3$ and center coordinates $p_i$. Pair it with the respective scalar sites for

$$
u_1=x,\qquad u_2=y,\qquad u_3=1-z.
$$

Write $m_i$ for the scalar label at which $u_i$ is zero and $M_i$ for the one at which it is one. Thus $m_3=1,M_3=0$, and the others have $m_i=0,M_i=1$. With indices cyclic modulo three, use

$$
\begin{array}{c|c}
G & \text{forbidden pair, three-letter site first}\\ \hline
p_i-u_i &(i,m_i)\\
u_i-p_i &(i+1,M_i).
\end{array}
$$

The full centers give $p_i=u_i$, so normalization forces $x+y=z$.

For a satisfying triple all $u_i$ are strictly positive and sum to one. Use the full center $p_i=u_i$ and output one there. On the pair face $\{i,i+1\}$ put mass $u_i$ on $i$ and the rest on $i+1$. Output $i$ on these faces for $i=1,2$ and output one on $\{3,1\}$. Singleton laws and outputs are fixed.

To check the inequalities, a face containing $i$ has mass at least $u_i$ at $i$. A face containing $i+1$ has mass at most $u_i$ at $i$. Replacing the scalar full center by the tested singleton strictly improves the corresponding bound. With the scalar full center, equalities occur only on the full three-letter face and the pair $\{i,i+1\}$ for coordinate $i$. For $i=1,2$ the only forbidden equality label on the three-letter side is $i+1$, and for $i=3$ it is three. The stated choices avoid all of them.

## Multiplication with a three-letter site

To impose $xy=z$ for $x,y,z$ strictly between zero and one with $x+z<1$, use another site with labels $1,2,3$. The reduction needs this only for $z=1/16$. For $i=1,2$ let $u_1=x,u_2=z$ and use

$$
\begin{array}{c|c}
G & \text{forbidden pair}\\ \hline
p_i-u_i &(i,0)\\
u_i-p_i &(3,1).
\end{array}
$$

Against the scalar site $y$ add

$$
\begin{array}{c|c}
G & \text{forbidden pair}\\ \hline
p_1 y-p_2 &(1,1)\\
p_2-p_1 y &(2,0).
\end{array}
$$

The full centers force $p_1=x,p_2=z$ and $p_1y=p_2$. Use the following centers and labels for a satisfying tuple.

| Face | Center | Label |
|---|---|---|
| $\{1,2,3\}$ | $(x,z,1-x-z)$ | $2$ |
| $\{1,2\}$ | $(x,z,0)/(x+z)$ | $2$ |
| $\{1,3\}$ | $(x,0,1-x)$ | $1$ |
| $\{2,3\}$ | $(0,z,1-z)$ | $2$ |

On singletons use the forced data. For the first pair of tests, a face containing $i$ has $p_i\ge u_i$, and a face containing three has $p_i\le u_i$. In equality cases with the full scalar label one, the only label to exclude is three and the table avoids it. Substitution of a tested scalar singleton improves the inequality strictly.

For the multiplication tests, faces containing both one and two have ratio $p_2/p_1=y$. A face containing only one of those labels has the appropriate strict inequality for the test it triggers. Changing the scalar center to the tested singleton improves the first inequality strictly on a face containing one. In the second test at scalar zero, $p_2$ is strictly positive whenever that test is triggered. In the two ratio-equality cases with full scalar label one, the three-letter label is two, avoiding both forbidden pairs.

All construction steps have fixed size per gate. Every satisfying source assignment supplies the complete finite certificate, including the strict requirements. Conversely even the weak conditions at full centers suffice to recover a satisfying source assignment. This proves both complexity statements.
