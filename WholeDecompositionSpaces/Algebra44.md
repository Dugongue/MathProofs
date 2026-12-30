# Exact tensor rank in graded local Gorenstein multiplication of socle degree three

Work in characteristic zero. For a cubic $F$ write $T_F$ for its symmetric trilinear polarization with diagonal $F$. Write $R$ for ordinary tensor rank and $R_{\rm W}$ for weighted Waring rank. We use scalar weights on cubes. Over commutative rings the ranks mean minimum lengths, and all the ground rings below contain $\mathbb Q$.

**Theorem 1.** Fix positive integers $a,b,c$. Put
$$
   m=a+b+c,\qquad h=\binom{a+1}{2}+\binom{b+1}{2}+\binom{c+1}{2},
   \qquad n=m+h,\qquad D=3h+3(n+1).
$$
For every array $T$ of format $a\times b\times c$ there is a commutative unital algebra $A_T$ with multiplication table affine linear in $T$, of dimension $2n+2$. Over fields the algebra is standard graded local Gorenstein of Hilbert function $(1,n,n,1)$. Over every nonzero commutative local $\mathbb Q$-algebra, with arbitrary entries of $T$ in that ring,
$$
 \boxed{\displaystyle R(\mu_{A_T})=R_{\rm sym}(\mu_{A_T})
                  =R_{\rm W}(\tau_{A_T})=D+R(T).}
$$
Here $\mu$ denotes full unital multiplication, $R_{\rm sym}$ uses identical linear forms on the two inputs in each product, and $\tau(u,v,w)$ is the socle coefficient of $uvw$. The top-degree pairing identifies the three-slot tensor of $\mu$ with $\tau$ by a fixed permutation of output coordinates. In particular the same cost applies to every intermediate termwise symmetry of $\tau$.

There are two further assertions.

* Every algorithm of length $D+r$, even unrestricted, admits a regular decoder on a pivot open yielding a length-$r$ list of $T$. These opens cover all algorithms. A polynomial encoding in the reverse direction lands in one fixed decoder open with composite the identity. Here use ordered raw factor lists, including zero terms, with scalars absorbed into one factor. The assertion is relative over the whole array space.
* For real and complex entries the minimum masses at corresponding lengths are comparable up to a constant and an additive one, uniformly in $T$ and $r$. Here use infima, and the precise bounds are in §4.

This uses the standard graded cubic algebra of [Ganz, Proposition 15.1](https://hexagonmath.org/pdf/2612.05887v1#page=45), with a new cost argument. The construction there estimates the tensor added to the cubic. Here the cubic and the unit terms are encoded together, and substitution gives a matching lower bound for the resulting family. Compare the [radical-cube-zero transfer](../ExactRankAndFieldTests/Algebra39.md), the [local algorithm charts](../ComponentsAndArithmetic/Algebra43.md), and [Shitov's symmetric rank reduction](https://arxiv.org/abs/1611.01559).

## 1. The cubic algebra and a sharp sandwich

Let $X$ be free of rank $n$, and suppose the contraction $\operatorname{Sym}^2 X\to X^*$ of $T_F$ is surjective. Over a field this says that $F$ is concise. Take
$$
                  A_F=k\oplus X\oplus X^*\oplus k\omega
$$
in degrees zero through three over the ground ring $k$. Use a unit and define $xx'=T_F(x,x',-)$, $x\phi=\phi x=\phi(x)\omega$. Products of larger degree are zero. Symmetry gives associativity, and the contraction hypothesis gives generation in degree one. The top-degree pairing is perfect by inspection. Over a field the positive part is the maximal ideal by nilpotence, and pairing a nonzero homogeneous component of degree below three against its complementary degree shows that the socle is exactly $k\omega$.

For a general element $(\alpha,x,\phi,z\omega)$ the diagonal of the multiplication tensor after the pairing identification is
$$
                G=F(x)+6\alpha\phi(x)+3\alpha^2 z .                    \tag{1}
$$
Over any such local ring,
$$
 R(T_F)+3(n+1)\ \le\ R(T_G)\ \le\ R_{\rm sym}(\mu_{A_F})\,
       \le\ R_{\rm W}(G)\ \le\ R_{\rm W}(F)+3(n+1).                  \tag{2}
$$

**Lower bound.** In the space of linear forms use the low coordinates $(\alpha,x)$ and the high coordinates $(\phi,z)$, by which we mean their respective coordinate functions. No term of (1) contains two high slots. The $n+1$ high slices at any slot are independent modulo the maximal ideal, since they have the forms $\alpha\otimes\alpha$ and $\alpha\otimes x_i+x_i\otimes\alpha$. Given a list of pure products, project one slot to its low space by a linear map preserving the low space and killing the factors of $n+1$ chosen terms. Such terms exist since their high coordinates must span after passage to the residue field, and an invertible minor lifts. Delete the killed terms. The high slices in the other slots are unchanged since the tensor has no double-high terms. Repeat for all three slots. Restrict to $X$ in each slot by discarding $\alpha$. All corrections from high slices have at least one $\alpha$ elsewhere and vanish there. This gives a list for $T_F$ shortened by $3(n+1)$. The intermediate inequalities in (2) are inclusions of algorithm models.

**Upper bound.** In any weighted Waring list for $F$, choose $n$ terms $\lambda_i l_i^3$ with the $l_i$ a basis and weights units. These exist by contraction and reduction to the residue field. Write $\phi(x)=\sum_i y_i(\phi)l_i(x)$ using the dual basis, so the $y_i$ are a basis of the linear forms on the $\phi$ coordinates. For one selected term suppress $i$ and take $u=2\lambda/3$, $v=-u/4$, $t=1/(2u)$. The identity
$$
 u\big((l+t\alpha+y)^3+(l-t\alpha-y)^3\big)
 +v\big((l+2y)^3+(l-2y)^3\big)
           =\lambda l^3+6\alpha l y+6ut^2\alpha^2 l               \tag{3}
$$
follows by cancellation of $ly^2$. Replace the selected cubes by these four-term groups. The remaining correction is $3\alpha^2 z'$ with
$$
              z'=z-\sum_i 2u_i t_i^2 l_i.
$$
It costs three terms by
$$
      3\alpha^2 z'=\tfrac12\big((z'+\alpha)^3+(z'-\alpha)^3\big)-(z')^3.
$$
This gives exactly the overhead in (2).

## 2. Compatibility on lists

Once the selected terms and their order are specified, the upper construction has a controlled inverse on its image. In each four-term group choose the first, second and third terms as pivots for slots one, two and three respectively. In the last three-term group choose the pivots in the displayed order, one per slot. These are valid simultaneous pivot choices since in each slot the chosen high directions are multiples by units of the $y_i$ and the final $z$ direction. They remain available successively since their labels are disjoint. On projecting further to $X$ the one surviving term in each four-term group gives precisely the selected cube as a tensor. Indeed (3) has just one high slot in each term of its expanded sum containing high coordinates, and in such terms another slot contains $\alpha$. Hence the projected sum for the group is exactly $\lambda l^3$. More concretely, with the weight placed in slot one and the displayed choices of pivots, the three surviving factors after projection are
$$
                       3v l,\qquad -l,\qquad 2l
$$
since the high part of the fourth direction is $-2y$. Their product has coefficient $-6v=\lambda$. Unselected terms are unchanged.

For clarity, the lists used with the regular maps have coordinates $(a_j,b_j,c_j)$ for each tensor product $a_j\otimes b_j\otimes c_j$. In a weighted cube the chosen representatives are $(\lambda l,l,l)$. The three fixed rescalings in the preceding display may be undone by units of product one. In particular the decoder recovers the original chosen representatives on the image when using this convention. All the pivot maps are regular on their determinant opens, so the argument is scheme-theoretic.

## 3. Input arrays and a global section

We spell out the specialization of the [symmetric transfer, §1](../CurveTestsAndOptimalLists/Transfer40.md) needed here. Group low variables $q$ in blocks of sizes $a,b,c$. In the span of quadrics using a single block at a time take a rational basis $p_j(q)^2$ of size $h$, including the coordinate squares. For example complete by using squares of pair sums within each block. In variables $(q,w)$ of total dimension $n$ put
$$
          F_T=6T(q_1,q_2,q_3)+\sum_{j=1}^h w_j p_j(q)^2 .
$$
Here $q_i$ in the argument of $T$ denotes the whole block. The contraction onto the dual is surjective over every ground ring in question. Indeed contractions at $w_j$ and a suitable $q$ yield all the $p_j$ up to units, and contractions at two $q$ positions then give all $w_j$ modulo the low coordinates by independence of the squares.

On any length-$(3h+r)$ ordinary list for $T_{F_T}$, eliminate the $w$ slices one slot at a time as in §1. They are independent by the square basis and there are no terms containing two $w$ slots. Restrict slot $i$ to the $i$th block after elimination. The corrections use a single block in two slots and vanish. The factor six ensures the result is $T$.

Conversely on input factors giving a product $a_1(q_1)a_2(q_2)a_3(q_3)$ use the cube of the sum of the three forms. Its difference from six times the product consists of terms each containing two variables in one block. Fix a rational linear right inverse expressing all cubics of this latter kind as $\sum_j b_j(q)p_j(q)^2$ with linear $b_j$. This is possible by taking a pair in a repeated block of each monomial. Thus after encoding the original terms one must add
$$
                         \sum_j L_j p_j^2,\qquad L_j=w_j+b_j(q)
$$
for suitable polynomially determined $b_j$. Each summand is a fixed nonzero-weight three-cube formula in $p_j+t_kL_j$ at three distinct nonzero rational nodes $t_k$ whose reciprocals sum to zero. Take reciprocals $1,2,-3$. Differentiation at zero on polynomials of degree at most three is a combination of those three evaluations since the node polynomial has derivative zero there. All weights are nonzero by differentiating the Lagrange basis. Apply this identity to $(p_j+tL_j)^3$ and divide by three. Use node $k$ for pivoting in slot $k$ in the reverse reduction. The original $r$ cubes survive untouched, and restriction to the three blocks recovers exactly the original factors.

We now have
$$
                 R(T_{F_T})=R_{\rm W}(F_T)=3h+R(T).
$$
Apply (2) to $F_T$ and put $A_T=A_{F_T}$. This proves the exact costs in Theorem 1. For the section of §2 choose the first node in each group of the three-cube formula, and also the second node for the $m$ groups corresponding to coordinate squares. These $n$ directions form a basis with fixed nonzero determinant. Indeed in the doubled groups take linear combinations to recover each coordinate $p_j$ and the corresponding $L_j$, then clear all remaining $p_j$ to get the other $L_j$. The replacement $w_j\mapsto L_j$ is triangular with diagonal one. The chosen weights are fixed units, so the dual basis and all formulas in §1 are polynomial. After the fixed rescalings in §2, both layers of pivot inverses work on a single open containing the entire image. This proves the regular decoder and section assertions.

## 4. Uniform algorithm masses

For a tensor $B$ over $\mathbb R$ or $\mathbb C$ write $\mu_r(B)$ in this section for the infimum, over lists of $r$ terms, of the sum of the products of the Euclidean norms of their factors. Use $+\infty$ if there is no list. For weighted cubes use $\mu_r^{\rm W}$ with each cost $|\lambda|\|l\|^3$. Both use the displayed coordinate systems, and the multiplication pairing is an isometry of the coordinate spaces. Then
$$
 c_0(1+\mu_r(T))\ \le\ \mu_{D+r}(\tau_{A_T})\,
 \le\ \mu^{\rm W}_{D+r}(\tau_{A_T})\,
 \le\ C_0(1+\mu_r(T))
$$
for positive constants depending only on format and the fixed choices.

For each slot elimination in §§1 and 3 normalize the factors of the current slot to unit vectors, setting any zero product aside. Among high projections select a basis of largest absolute determinant. Every other projected factor has basis coefficients of modulus at most one, by replacing one column. Its corrected low part therefore has norm at most one plus the number of pivots. The two successive reductions have bounded mass loss independent of $T$. A coefficient of value one from the unit and socle also bounds the initial mass below by one. This proves the lower estimate.

Given an input list of mass $M_0$, first produce a weighted list of $F_T$ of mass at most $C(1+M_0)$ as in [the symmetric transfer](../CurveTestsAndOptimalLists/Transfer40.md). Explicitly, balance each nonzero product to equal factor norms so the cube of the sum costs at most $3^{3/2}$ times the original mass. The fixed linear right inverse gives $\|L_j\|\le C'(1+M_0)$. Normalize $L_j$ to a unit vector in the three-cube formula, multiplying its weights by $\|L_j\|$. This proves the claimed bound.

Write the resulting list with unit directions $l_j$, weights $\lambda_j$, and $M=1+\sum_j|\lambda_j|$. Choose a largest-absolute-determinant basis of $n$ directions among those of nonzero weight. For each vector $v_i$ dual to the chosen basis, $|l_j(v_i)|\le1$ for all nonzero-weight terms. Hence the Hilbert norm of $T_{F_T}(v_i,-,-)$ is bounded by $M$. In this family there is a uniform estimate
$$
              \|v\|\le C''\|T_{F_T}(v,-,-)\|.
$$
Indeed the mixed $w,q$ entries detect the entire $q$ part by the coordinate squares, and the same-block $q,q$ entries detect the $w$ part by the fixed square basis. Neither set of entries sees the variable array. Thus the corresponding $\|y_i\|=\|v_i\|$ are at most $C'' M$.

To avoid denominators in small weights, use a scaled variant of (3). Put
$$
 u=M,\quad v=\lambda/2-M,\quad r_0=\sqrt{-u/v},\qquad
                \beta=1/M,\quad t=1/2 .
$$
Here the square root is real over the reals and either choice works over the complex numbers. Replace $y$ in the first pair by $\beta y$ and $2y$ in the second pair by $r_0\beta y$. The right side of (3) is unchanged with the new $u,t$, since $u+vr_0^2=0$, $2(u+v)=\lambda$ and $2ut\beta=1$. All four directions have bounded norm and weights of modulus $O(M)$. Finally $\|z'\|=O(M)$, so normalizing $z'$ in the three-term formula and multiplying the weights by its norm costs $O(M)$ as well. This proves the upper bound. The balanced estimates need not use the polynomial section.

## 5. A single structure constant and universal local tests

Suppose $T(t)=T_0+tE$ with $E$ one coordinate product, say $E=uvw$ in block notation. We can arrange that the entire multiplication table of the Gorenstein algebra varies in **one entry only**, independently of the dimensions. Replace $F_{T(t)}$ by
$$
                  F_{T_0}+t(u+v+w)^3 .
$$
The difference from the previous cubic has the form $t\sum_j b_j(q)p_j^2$ by the same repeated-block argument. Thus the replacement is an invertible shear of the $w_j$ coordinates, polynomial with polynomial inverse. Here the unsubscripted $w$ in $uvw$ denotes a coordinate of the third input block. Take a fixed change of basis making $u+v+w$ one coordinate. A change in a pure cube coefficient changes precisely one degree-one basis square in one degree-two output coordinate. The multiplication pairing stays fixed by using the dual change on degree two. Both changes preserve the exact costs and regular maps by isomorphism. The mass comparisons remain uniform on bounded parameter sets.

**Corollary.** For every affine finite-type scheme $P$ over the rational parameter line there is a one-entry Gorenstein multiplication pencil as above and an integer $N$ such that over every nonzero commutative local $\mathbb Q$-algebra $B$, with any parameter value $t\in B$, the costs in Theorem 1 all equal
$$
                   N+\mathbf 1_{\{P_t(B)=\varnothing\}} .
$$
Each length-$N$ algorithm scheme admits regular maps to $P$ on an open cover over the line. The scheme $P$ is a retract of an open in the length-$N$ scheme, even for fully symmetric terms under the pairing.

Use the three-way matrix-slice construction of [the local lifting theorem, §2](../CurveTestsAndOptimalLists/Transfer40.md) before symmetric transfer. In brief the affine input is written with two copies of the variables and bilinear equations by quadratic gates, with $t$ pinned in one equation. The slice space has a fixed rank-one basis of its entry-$00$ hyperplane, and one further slice with entry $00$ equal to one and only one other entry varying. Attaining the slice count is equivalent over local rings to having a spanning product outside the hyperplane with unit entry $00$. Normalizing that product recovers a point of $P$ and any such point gives a regular basis completion, while one extra term always suffices. This is precisely the construction and the fallback identity in the cited proof. Applying Theorem 1 and the one-entry change gives the cost formula. The encodings of the two stages compose, as do the decoders.

For the last assertion one can use the scheme of ordered **terms**, with no choice of individual scales. Every term at the displayed length is nonzero in every residue field, since a shorter list is excluded. After local factorizations the pivot maps depend only on the terms, as maps to the remaining pure tensors. Indeed killing the chosen directions depends only on their lines, all other operations are tensor projections, and the final entry-$00$ normalization uses a projective matrix direction. Thus the maps to $P$ descend, or one can simply use local normalized factors. In the section, take the specific final term used for decoding by the matrix-slice construction. It has unit entry in the required matrix chart throughout the image. The fixed opens of Theorem 1 and this last chart consequently give the claimed retraction. The argument works in each symmetry class since the same fully symmetric section lies in all of them.

For example a prescribed pointed affine scheme is a retract at a shortest algorithm, also on completed local rings. In particular taking $P$ defined by $u^j=0$ with $j\ge2$ gives elements of nilpotence order exactly $j$ there. For $u^j=t$, an algorithm of the geometric minimum length $N$ over $\mathbb C[[z]]$ at $t=z^q$, $j,q>0$, exists exactly when $j$ divides $q$. This is an assertion on all algorithms by the local cost formula. The retraction alone does not identify the remaining local factors as smooth.

**Two applications.**

* For each positive integer $j$ there is such a one-entry pencil of constant minimum cost on which the minimum masses of optimal algorithms in all models are $\Theta(|t|^{-2j})$ over $\mathbb R$ and $\mathbb C$ for $0<|t|\le1$. With one extra product the masses stay bounded, and the optimal mass at $t=0$ itself is finite. Indeed take $P$ defined by $t(t^j u-1)=0$. The exact mass estimate for its matrix-slice construction, including the bounded fallback, is proved in [§3 of the local lifting theorem](../CurveTestsAndOptimalLists/Transfer40.md). Apply §4 and the bounded shear. This separates the two lengths for full unital multiplication in the same algebra family. Compare the approximation questions of [Alter](https://hexagonmath.org/2612.12331v3) and [the optimizer geometry preprint](https://hexagonmath.org/2612.12537v1).
* Under the inputs and field hypotheses of [the uniform algebraicity test](../ComponentsAndArithmetic/Constants43.md), a single one-entry Gorenstein pencil has all three costs equal to $N$ on algebraic parameters and $N+1$ on transcendental parameters. All completions at nontrivial absolute values give $N$. Use the affine test of §1 there with all its local alternatives. This application uses the arithmetic preprint inputs cited there. Theorem 1, the corollary and the mass application do not require them.
