# Raising the socle degree in four variables and the Iarrobino–Kanev conjecture

Let $k$ be an algebraically closed field, with no restriction on the characteristic. Write
$$
 R=k[x,y_1,y_2,y_3],\qquad S=k[y_1,y_2,y_3].
$$
We take forms of degree $d$ to be linear functionals on the degree $d$ part of the polynomial ring. Their annihilators use contraction. For a functional $F$, write $D_\xi F$ for the functional on the next degree given by $u\mapsto F(\partial_\xi u)$, using the ordinary constant-coefficient derivation on the polynomial ring.

**Induction theorem.** Let $s\ge14$. Suppose a general $F\in R_{2s-1}^*$ has compressed apolar algebra and, for $K=(\operatorname{Ann} F)_s$,
$$
                       \dim R_{2s}/K^2=4.
$$
Here and below the square of a vector space denotes the span of its products. Then for a general $F'\in R_{2s+1}^*$ the apolar algebra is compressed, and with $I'=\operatorname{Ann} F'$ we have
$$
 \dim(R/(I')^2)_{2s+2}=4,\qquad (R/(I')^2)_{2s+3}=0 .
$$

**Consequence using the finite initial cases.** [Small tangent spaces for odd-degree apolar algebras](https://hexagonmath.org/abs/2612.05186v1), in the section on the first seven conjectured degrees in four variables, gives the initial cases $8\le s\le14$ by integer certificates. Starting at $s=14$ the theorem covers every subsequent odd degree. Together with the other dimensions in that manuscript this yields the full range of [Szafarczyk, Conjecture 3](https://arxiv.org/abs/2206.03732) over algebraically closed fields. This deduction uses those earlier results as inputs. The induction below is independent of the certificates and uses no computation.

The construction specializes to a ternary form $H$ on the hyperplane $x=0$. The old kernel returns multiplied by $x$. The ternary kernel contributes additional generators, with a necessary correction divisible by $x^2$. Relations between their products first eliminate the four old derivatives and then bound all surviving functionals on the plane.

## 1. Relations on the plane

Let $H\in S_{2s+1}^*$ be general, $J=\operatorname{Ann} H$, and write $p_1,\ldots,p_m$ for a basis of $P=J_{s+1}$. Then $m=s+2$, and the following properties hold.

* $J$ has no elements in degree $s$. The listed basis generates $J$ with at most one further generator $f$ of degree $s+2$.
* $P S_j=J_{s+1+j}$ for $j\ge2$. The $p_i$ have no common factor.
* The relations on a minimal generating set are generated in total degrees at most $s+3$. If there is an extra generator, the coefficients on $f$ in degree $s+3$ relations span $S_1$.

Here are details. For an example use the [Buchsbaum–Eisenbud theorem on grade three Gorenstein ideals](https://doi.org/10.2307/2373926). For odd $m$ take a general alternating matrix of size $m$ with quadratic entries. For even $m$ add one row and column with linear entries, keeping the original $m$ by $m$ block quadratic. The submaximal Pfaffians have no simultaneous projective zero. At a fixed point evaluation is onto the space of alternating matrices, and corank at least three has codimension at least three by choosing a three-dimensional subspace of the kernel and counting the forms on the quotient. Varying the point adds only two parameters. The Pfaffian resolution thus gives an Artinian Gorenstein quotient with last shift $2s+4$, hence socle degree $2s+1$. It is apolar to a functional in that degree by perfect pairing. The first $m$ generators have degree $s+1$ and the optional last generator has degree $s+2$. In the latter case the linear entries span $S_1$, so the relations from the columns put $S_1 f$ in the ideal of the first $m$ generators.

Having no annihilator in degree $s$ is open and fixes the entire Hilbert function by duality. On this open the bounds on the numbers of minimal generators follow for the general form by openness of maximal rank for multiplication, checking through degree $2s+2$. The same argument gives $P S_j=J_{s+1+j}$ for $2\le j\le s+1$, hence for all larger $j$. In particular $P$ has no base point. For the bound on relation degrees, the minimal resolution of the Artinian Gorenstein quotient is self-dual with shift $2s+4$, by dualizing the resolution and using graded local duality. Thus a generator of degree $b$ corresponds to a relation of degree $2s+4-b$. Finally $f S_1\subset P S_2$ gives the claimed span of the coefficients.

For $r=1,2,3$ a relation of degree $r$ on the list $p_i$ alone means a tuple $a_i\in S_r$ with $\sum_i a_i p_i=0$. We will use all such relations. At $e=(1,0,0)$ some such relation has not all $a_i(e)$ zero. Indeed with no extra generator the degree-two relations span the rational kernel of the row $(p_i)$ over the fraction field. With an extra generator use the degree-one relations and the combinations of two degree-two columns canceling their linear coefficients on $f$, giving degree-three relations. These again span the rational kernel by elimination over the fraction field. Some relation therefore has nonzero evaluation somewhere, and for general $H$ we can prescribe $e$ by a linear change of coordinates. The dimensions of these relation spaces are constant on a dense open by the multiplication bounds above.

## 2. A simultaneous contraction test

Choose also a general $g\in S_{2s}^*$. For $r=1,2,3$ define
$$
 W_r=\{w\in S_{s+r}: H(w S_{s+1-r})=0,\quad
                g(w u)=0\ \text{for all }u\in S_{s-r}\text{ with }u(e)=0\}.
$$
Then $W_1=W_2=0$. Also $W_3=0$ if $s\ge15$, and in the remaining case $s=14$ multiplication $S_1\otimes W_3\to S_{s+4}$ is injective.

Indeed in degree $s+r$ there are
$$
 \binom{s+r+2}{2}
$$
unknowns and
$$
 \binom{s+3-r}{2}+\binom{s+2-r}{2}-1
$$
tests. The second number is at least the first except at $(s,r)=(14,3)$ where it falls short by three. The tests have maximal rank. Specialize $H$ and $g$ to sums of evaluations at disjoint general points of the affine chart $y_3=1$, using as many points in each sum as its test dimension. Evaluation of each test space at its own points is invertible. This follows by choosing points successively where a remaining nonzero polynomial does not vanish, then using openness. Thus the joint kernel is the space vanishing at all these points, which has the asserted dimension by the same argument.

In the exceptional case the $168$ points impose independent conditions in degree $17$. For the additional multiplication assertion it suffices to specialize the points, still with independent conditions. Take the lower set of all nonnegative pairs $(a,b)$ with $a+b\le17$, omitting just $(2,15),(4,13),(6,11)$. Use points $(\alpha_a,\beta_b,1)$ with distinct entries within each coordinate sequence. Interpolation by the products
$$
 \prod_{i<a}(y_1-\alpha_i y_3)\prod_{j<b}(y_2-\beta_j y_3)
$$
homogenized to degree $17$ is triangular with nonzero diagonal on the lower set. For each omitted pair the corresponding product vanishes on the points. The three such products span the kernel, and modulo $y_3$ their six multiples by $y_1,y_2$ are distinct monomials. Hence there is no linear relation with linear-form coefficients. This open property for the point set holds together with the two test evaluation isomorphisms, and then by openness for general $H,g$.

**Detection lemma.** Suppose $B_i\in S_s$ satisfy
$$
                      \sum_i a_i B_i\in W_r
$$
for every relation of degree $r=1,2,3$ on the list $p_i$. Then all $B_i=0$.

Indeed the equations of degrees one and two already hold with zero right side. If there is no extra generator this gives proportionality to the row $(p_i)$ over the fraction field. Otherwise write the relations of total degree $s+3$ on the full generating set as columns $(q_{ij},L_j)$ with quadratic $q_{ij}$ and linear $L_j$. It suffices to take a generating list with the nonzero $L_j$ three independent linear forms, by column operations. Put $C_j=\sum_i q_{ij}B_i$. For $L_j=0$ we have $C_j=0$. For the other three indices set
$$
                 E_{jk}=L_j C_k-L_k C_j\in W_3 .
$$
They obey $L_1 E_{23}-L_2 E_{13}+L_3 E_{12}=0$. The multiplication assertion and independence give $E_{jk}=0$ also when $W_3\ne0$. We have killed all the relations spanning the rational kernel in Section 1. Thus again the $B_i$ are proportional to the $p_i$. Their common ratio is a polynomial since the $p_i$ have no common factor. The degree difference forces zero.

## 3. The one coefficient used from four variables

Take $F\in R_{2s-1}^*$ general. The pairing $(a,b)\mapsto F(xab)$ on $R_{s-1}$ is perfect. For example take a sum of evaluations at an interpolation set in the chart $x=1$. Thus restriction to $x=0$ identifies $K$ with $S_s$. Write the lift of $h\in S_s$ as
$$
                       q(h)=h+x q_1(h)\in K,\qquad
                       U(h)=q_1(h)|_{x=0}.
$$

We will specialize the linear operator $U$ to
$$
                    U(h)=-h(e)y_1^{s-1}.
$$
This operator belongs to the closure of those just constructed. To see this, let $F$ be the sum of evaluations on all points
$$
 (1,\lambda_{1,b_1},\lambda_{2,b_2},\lambda_{3,b_3}),\qquad
 b_j\ge0,\quad \sum b_j\le s-1,
$$
using distinct entries in each coordinate sequence. These interpolate $R_{s-1}$ by the same triangular argument. For $|\alpha|=s$ the lift of $y^\alpha$ is exactly
$$
                \prod_{j=1}^3\prod_{i<\alpha_j}(y_j-\lambda_{j,i}x).
$$
It vanishes at the indicated points and has the correct restriction. Its coefficient of $x$ is polynomial in the nodes. Set all nodes to zero except $\lambda_{1,s-1}=1$ in this coefficient. The result is the displayed operator. Only the operator is specialized this way, without imposing the small tangent hypothesis at coinciding nodes.

## 4. A joint injectivity assertion

Introduce $G\in R_{2s+1}^*$ by
$$
 G|_{S_{2s+1}}=0,\qquad G(xu)=g(u)\quad (u\in S_{2s}),\qquad
 G(x^2 v)=F(v)\quad (v\in R_{2s-1}).
$$
For each relation $(a_i)$ of degree $r=1,2,3$ and $u\in S_{s-r}$ set
$$
 h_i=a_i u,\qquad q_i=q(h_i),\qquad q_{1,i}=q_1(h_i).
$$
In particular $\sum_i p_i h_i=0$. Allow tuples $B=(B_i)\in S_s^m$ satisfying $\sum_i a_i B_i\in J$ for all these relations. For such tuples and a scalar $c$ consider the map whose entries indexed by $a,u$ are
$$
             E(B,c)_{a,u}
            =\sum_i G\big(x(q_i B_i-c p_i q_{1,i})\big).
$$

**Claim.** For general choices the map $E$ is injective.

Replace $g$ by $t g$ with a free scalar $t$. It suffices to prove injectivity of the coefficient of $t$, since this gives a maximal minor with nonzero leading coefficient. This coefficient is
$$
                  g\left(\sum_i h_i B_i-c\sum_i p_i U(h_i)\right).
$$
Use the specialization of $U$ from Section 3. For $u(e)=0$ the second sum vanishes. Thus vanishing of the map gives $\sum_i a_i B_i\in W_r$, so $B=0$ by the detection lemma. For one relation not vanishing at $e$, the polynomial $y_1^{s-1}\sum_i a_i(e)p_i$ is nonzero by linear independence. The general $g$ does not annihilate it. Taking $u(e)=1$ gives $c=0$. This proves the claim by openness, first for general $F$ with $H,g$ fixed as above, then with the scalar chosen generally. All the conditions needed on $F$ in addition to injectivity can therefore be imposed simultaneously.

The tuples $B_i=\partial_\eta p_i$ for ternary directions $\eta$ are allowed by differentiating the relations. The map $\eta\mapsto(\partial_\eta p_i)$ is injective. Indeed if all these derivatives vanish then $D_\eta H$ vanishes on $P S_{s+1}=S_{2s+2}$. The derivatives of a general $H$ are independent. For instance take the sum of coordinate evaluations and test on monomials $y_i^{2s+1}y_j$ for $i\ne j$. The same proof gives independence for general $F$. The products in $K^2$ are killed by all $D_\xi F$ by the product rule, so by the induction hypothesis their annihilator consists precisely of these four derivatives.

## 5. Lifting the middle kernel

Set
$$
                         F_z=H+zG
$$
over $k[[z]]$, extending $H$ by zero on all multiples of $x$. Use the contraction against $R_s=S_s\oplus xR_{s-1}$ and divide the equations indexed by $xR_{s-1}$ by $z$. These equations are now independent of $z$. At zero the first block has full rank by compression of $H$, using only ternary inputs. The second block is already onto on $x^2 R_{s-1}$ by perfection of $F(xab)$. Thus the divided system has a unit maximal minor, and each kernel vector at zero lifts to a power series kernel vector.

For each $i$ choose $b_i\in xR_{s-1}$ uniquely by
$$
              F(b_i v)=-G(x p_i v),\qquad v\in R_{s-1}.
$$
A basis of the initial kernel consists of
$$
        \widehat p_i=p_i+x b_i,\qquad x q(h)\quad(h\text{ in a basis of }S_s).
$$
Indeed these satisfy both blocks at zero, and subtracting off the ternary part leaves $xK$. Lift them linearly to $\widehat p_i(z)$ and
$$
                   x q(h)+z A(h)+O(z^2).
$$
The first block gives
$$
             H(A(h)|_{x=0}\,v)=-G(x q(h)v),\qquad v\in S_s.       \tag{1}
$$

The following identity explains the correction $x b_i$. For $\xi=(c,\eta)$, where $c$ is the $x$ component, put
$$
                  W=\sum_i(p_i q_{1,i}+b_i q_i)\in R_{2s}.
$$
Then $\sum_i \widehat p_i x q_i=x^2 W$, and
$$
                   (D_\xi F)(W)=E((\partial_\eta p_i)_i,c)_{a,u}. \tag{2}
$$
In fact $F(q_i\partial_\xi b_i)=0$ by $q_i\in K$. The contribution of $b_i\partial_\xi q_i$ is $-G(xp_i\partial_\xi q_i)$. Substitute
$$
            \partial_\xi q_i=\partial_\eta h_i+c q_{1,i}+x\partial_\xi q_{1,i}.
$$
The last term cancels $F(p_i\partial_\xi q_{1,i})$. Using $\sum p_i\partial_\eta h_i=-\sum h_i\partial_\eta p_i$ leaves precisely (2).

## 6. Two coefficients suffice

Take a functional $T_z=T_0+zT_1+\cdots$ on $R_{2s+2}$ annihilating all products of lifted kernel vectors. The products of the lifts of $xK$ show $T_0(x^2\,\cdot)=D_\xi F$ for some $\xi$. Evaluating the constant coefficient of the product combination in (2) gives $E((\partial_\eta p_i)_i,c)=0$. Joint injectivity and independence give $\xi=0$.

Next the mixed products give $T_0(x p_i h)=0$ for all $h\in S_s$. Since $P S_s=J_{2s+1}$, the functional $T_0(x\,\cdot)$ on $S_{2s+1}$ is a multiple of $H$. Subtract that multiple of $D_{(1,0)} F_z$ from $T_z$, which is allowed by the product rule. Now $T_0$ is supported on the ternary part only and kills $P^2$ by the products of the $\widehat p_i$.

Consequently there are unique $B_i\in S_s$ such that
$$
                    T_0(p_i v)=H(B_i v),\qquad v\in S_{s+1}.
$$
This follows because the pairing of $S_s$ with $S_{s+1}/P$ is perfect. The tuple is allowed in Section 4 since for every $a$ we can test the relation $\sum a_i p_i=0$ against every multiplier of degree $s+1-r$ using $T_0$.

Taking the linear coefficient in products of lifts of $xK$ now gives $T_1(x^2\,\cdot)=D_{\xi'}F$, since their first-order cross terms are multiples of $x$ and killed by $T_0$. Write $\xi'=(c',\eta')$. In the linear coefficient of the mixed product combination from (2) only the following terms remain:
$$
 \begin{aligned}
 0&=(D_{\xi'} F)(W)+\sum_i T_0(p_i A(h_i)|_{x=0})\\
  &= E((\partial_{\eta'}p_i)_i,c')_{a,u}-E(B,0)_{a,u}.
 \end{aligned}
$$
Here the second equality uses (1) and (2). It follows that $B_i=\partial_{\eta'}p_i$ and $c'=0$. By the product rule $T_0=D_{\eta'}H$ on all $p_i S_{s+1}$, hence on $S_{2s+2}$. Restoring the subtracted derivative proves that every possible leading term is one of the four translations of $H$.

These translations are independent. If the annihilator over $k((z))$ had dimension greater than four, impose four constant linear normalizations independent on the translations at zero. A remaining nonzero solution can be multiplied by a power of $z$ to have integral coefficients and nonzero reduction. This contradicts the leading-term conclusion. Hence the annihilator has dimension exactly four. The full middle rank and this bound on the annihilator are open conditions on forms, so hold for general $F'$ over $k$.

## 7. Higher degrees

For completeness the next degree follows from a separate open condition. Write $V=R_1$, $d=2s+1$. For general $F'\in R_d^*$ the only map $a:V\to V^*$ satisfying
$$
 (D_{a(u)}F')(v q)=(D_{a(v)}F')(u q)
 \quad (u,v\in V,\ q\in R_d)
$$
is zero. Specialize to a sum of evaluations at the four coordinate points. For $u=y_i,v=y_j$ distinct basis variables (including $y_0=x$), test on $q=y_j^{d-1}y_k$ with $k\ne j$. The right side vanishes and the left is $a(y_i)(y_k)$. For each $i,k$ choose $j$ distinct from both. The resulting injectivity is open.

A functional annihilating the products of $V$ with the squared middle kernel has each first contraction in the span of the four translations. Their independence gives a linear map $a$ as above, which therefore vanishes. This proves vanishing of the quotient in degree $2s+3$ and hence in every higher degree. Full middle rank gives compression by duality and multiplication, so the ideal starts in degree $s+1$. This completes the induction.
