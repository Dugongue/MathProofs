# Three scales of exceptional determinant images

Use the [random trilinear form and notation](Local.md) there. All asymptotics below fix $q>2$ and let $n$ grow. For $q=2$ the two groups coincide. Write
$$
 e_j=q^{-jn^2+O_q(n)},\quad L=(q^n-1)/(q-1),\quad d=\gcd(n,q-1),\quad B=(q-1)d^2 .
$$
An error denoted $O(e_j)$ allows a different linear term each time. Scalar charges $I_0=\det K$ have index $B$ in $D$. Put $P=\{xyz:(x,y,z)\in I\}$. Multiplication kills $I_0$, so $P$ can detect a change even when $d=1$. We give the laws through successive orders.

## First order without conditioning

Except with probability $O(e_2)$, either $H$ is trivial or exactly one contraction has a one-dimensional kernel and the stabilizer modulo scalars consists of all single-mode maps acting trivially modulo that line. The latter event has probability
$$
 3Lq^{-n^2}+O(e_2).
$$
It gives $P=k^\times$ and splitting number $B/(q-1)$. Indeed each prescribed kernel line costs $n^2$ coordinates, two distinct lines cost at least $2n^2-n$, and the order-one proof in Local excludes every remaining motion except a single rank-one difference. Its image must be in the kernel. The determinant on that line is free.

## Second order on concise tensors

Condition henceforth on conciseness. Define
$$
 A=3 L^2(q^n-1)q^{2n-2} q^{-2n^2+n},\qquad
 C=3 L^3(q^{n-1}-1)^2 q^{-2n^2+n}.
$$
Up to additive $O(e_3)$ in event probabilities, the following list is exhaustive.

| Probability | Stabilizer modulo $K$ | Splitting number |
|---|---|---|
| $1-A-C$ | trivial | $B$ |
| $A$ | multiplicative group of $k$ | $B/d$ |
| $C$ | additive group of $k$ | $B$ |

In all three rows $P=1$ (the trivial subgroup). Thus when $d>1$ the probability of losing maximal splitting is $A+O(e_3)$. When $d=1$, maximal splitting is lost exactly when $P$ is nontrivial, evaluated below.

**Proof.** Apply the small-coset estimate at order two. A single active mode is impossible by conciseness. For two active modes write the invariance as
$$
 T((1+u f)x,y,z)=T(x,(1+v h)y,z),
$$
using the inverse second map, with $u,v$ fixed representatives of input lines and $f,h$ nonzero covectors. Subtraction gives
$$
 T(u,-,-)=h\otimes w,\qquad T(-,v,-)=f\otimes w
$$
for a common nonzero covector $w$, with $f(u)=h(v)$. Conversely such slices give all simultaneous multiples of the two differences for which the maps are invertible. If the double contraction is nonzero normalize both values to one, giving a multiplicative group of reciprocal scalings with determinant pairs $(t,t^{-1})$. These enlarge $I_0$ by index $d$. If the double contraction vanishes, the differences square to zero and give the additive group with determinant one.

For each pair of lines the first case has $(q^n-1)q^{2n-2}$ choices of slices by choosing the double contraction first. The second has $L(q^{n-1}-1)^2$ by fixing a representative of the common covector line. Each fixes $2n^2-n$ entries. Two different pairs require at least three independent input directions counted modewise, hence at least $3(n-2)^2$ fixed entries with only $q^{O(n)}$ possible slice data. This also bounds the expected overcount. Given either presentation, loss of conciseness costs a further $q^{-n^2+O(n)}$ in probability. Any new kernel direction outside the specified lines has at least $(n-1)^2$ independent remaining entries, and those on the lines are already excluded. Dividing by the conciseness probability changes these masses only within the error.

## Third order on concise tensors

Let $M=q^{n-1}-1$, $J={n\brack 2}_q$ the number of two-planes, and set
$$
 R=L^3q^{3(n-1)-n^3+(n-1)^3},\qquad
 A_3=1_{q\ {\rm odd}}RM^3,\qquad A_2=3RM^2/q,
$$
$$
 A_{21}=6JLq^{2(n-2)+(n-1)}(q^n-1)(q^n-q)
 q^{-n^3+n(n-2)(n-1)}.
$$
Then the law of $P$, up to $O(e_4)$ in total variation, is
$$
 (1-A_3-A_2-A_{21})[1]+A_3[\{1,-1\}]+(A_2+A_{21})[k^\times],
$$
where brackets denote point masses and coincident outcomes are added. In particular the dominant contribution comes from three paired blocks in odd characteristic and two in even characteristic. This follows also by comparing powers of $q$ in the formulas.

### Exhaustion of possibilities

Use order three of the small-coset estimate. No motion of total rank below three contributes. For ranks $(2,1,0)$ up to order, the active maps are intertwined after inverting the second map, in the sense of the preceding display. They have identical minimal polynomials after that inversion. Indeed polynomial relations pass across the form and contraction is injective on both sides. If the rank-one perturbation is unipotent both determinants are one. Otherwise there are two complementary input splittings with exceptional spaces of dimensions two and one, on which the original maps have reciprocal scalars. Only the ordinary-ordinary and exceptional-exceptional blocks survive. The latter is a rank-two map from the exceptional plane to the dual of the third space after fixing the exceptional vector of the other mode. Conversely any such presentation permits every reciprocal scaling, giving all products.

For ranks $(1,1,1)$ each difference is either nilpotent or gives a separate exceptional eigenline. With both kinds present, decompose by the semisimple factors. A block with scalar product different from one must vanish since the remaining action is unipotent. A lone semisimple exceptional eigenline would therefore violate conciseness. Two require reciprocal eigenvalues. Neither this nor the all-unipotent case gives a nontrivial product.

It remains to consider three exceptional eigenlines with eigenvalues $s_i\ne1$ and $\prod_i s_i\ne1$. The singles and the triple vanish. Beside the unrestricted ordinary block, only pairs with $s_i s_j=1$ can survive. The nonzero pairs cover all three vertices by conciseness. Two pairs allow arbitrary $t$ on their common vertex and $t^{-1}$ on both leaves, yielding all products. Three require all eigenvalues $-1$ in odd characteristic, giving product $-1$.

### Counting without duplicate decompositions

In any of the presentations just obtained the exceptional input subspaces are intrinsic with conditional error at most $q^{-n^2+O(n)}$. They consist exactly of the directions giving matrix slices of rank at most two, including zero. Indeed this rank bound holds there by the block description. For each direction outside, restriction to the other ordinary spaces gives a uniform matrix of dimensions at least $n-2$ on both sides, from the unrestricted ordinary block. Rank at most two allows only $q^{O(n)}$ matrices by rank factorization. Take a union bound over directions. This argument also gives conciseness since the specified exceptional contractions are injective on their subspaces. Each family has at most $q^{O(n)}$ choices of subspaces, complements and exceptional data, so bad presentations affect the count by $O(e_4)$.

For the plane and line case the complements are determined as well. Contracting the exceptional line gives the map whose kernel in the plane's ambient space is its ordinary complement. Contracting the whole plane similarly recovers the ordinary hyperplane in the second mode. Thus choose the ordered roles, plane and line, their complements, and the injective two-column map. The remaining free dimension is $n(n-2)(n-1)$, giving $A_{21}$.

For three lines fix representatives and dual coordinate forms $\alpha,\beta,\gamma$ taking value one there and killing the chosen complements. With tensor symbols suppressed the expression is
$$
 T=T_0+\alpha\beta c+\alpha b\gamma+a\beta\gamma ,
$$
where $a,b,c$ kill their respective lines and $T_0$ kills all three lines in the respective slots. The coefficients $a,b,c$ are double contractions, independent of complements since the triple is zero. Changing coordinate forms by $x,y,z$ killing the lines preserves the presentation precisely when
$$
 y\otimes c+b\otimes z=0,\qquad x\otimes c+a\otimes z=0,\qquad x\otimes b+a\otimes y=0.
$$
Indeed these are the single-slot terms and the remainder is absorbed by $T_0$. With all three coefficients nonzero in odd characteristic, the proportionality constants must be pairwise opposite and hence zero. With $a=0$ and $b,c$ nonzero the solutions are $x=0,y=t b,z=-t c$, exactly $q$ choices. The same holds for the other missing edges. Thus choose three lines, three complements, and the nonzero double contractions, divide by this multiplicity and leave $(n-1)^3$ entries free. This gives $A_3,A_2$.

These intrinsic subspaces distinguish the plane case from three lines, and the double contractions distinguish the edge patterns. Outside the stated errors this also excludes extra determinant products in the three-edge case. Conditioning changes the third-order counts only by $O(e_4)$. This completes the distribution calculation.

## Probability of special-linear equivalence after ordinary transport

Draw the first array uniformly, then apply three independent uniform ordinary changes. Let $p$ be the probability that the resulting pair also admits a special-linear comparison. With no conditioning, the first order gives
$$
 Bp=1+3(q-2)Lq^{-n^2}+O(e_2).
$$
Conditioning the first array on conciseness instead gives
$$
 Bp=1+(d-1)A+O(e_3).
$$
When $d=1$ the second correction vanishes and the sharper answer is
$$
 (q-1)p=1+A_3+(q-2)(A_2+A_{21})+O(e_4).
$$
Indeed each orbit gives reciprocal splitting probability. For $d=1$ the scalar charges already fill the kernel of multiplication, so the multiplier relative to the baseline is exactly $|P|$.

For example, over $\mathbb F_3$ the limiting probability along even dimensions is $1/8$ and along odd dimensions it is $1/2$. These probabilities describe the existence of a comparison in the specified sampling model. They give no method for locating the correct determinant coset of a given pair.
