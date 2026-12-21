# Arbitrary projections of the Segre cone and multiplication lower bounds

Let $L:A\otimes B\otimes C\to\mathbb C^q$ be any surjective linear map of finite-dimensional complex vector spaces. Let $g(L)$ be the least number of simple tensors whose sums have Zariski dense image under $L$. Write
$$
 V(q)=\min\{\tfrac12 q^{2/3}+2q^{1/3},\ 12^{-1/3}q^{2/3}+6q^{1/3}\}.
$$

**Projection theorem.** We have $g(L)\le V(q)$. Every fiber contains a tensor of ordinary rank at most $2\lfloor V(q)\rfloor$. The exponent $2/3$ is optimal for arbitrary projections. For identity on an $n$ by $n$ by $n$ tensor, parameter counting gives $g\ge n^3/(3n-2)$.

**Consequences.** Write $b(x)=\min\{q\in\mathbb Z_{\ge0}:V(q)\ge x\}$. In particular $b(x)=(\sqrt{12}-o(1))x^{3/2}$. Count nonscalar binary multiplications, allowing free affine operations, arbitrary complex constants, sharing and cancellation.

* Every nonzero polynomial vanishing on all three-tensors of border rank at most $r$ requires at least $(b(r+1)-1)/2$ products, hence at least $(\sqrt3-o(1))r^{3/2}$. This applies to all formats admitting such an equation and imposes no degree bound.
* Every nonlinear IPS certificate for infeasibility of a length-$r$ tensor list requires at least $(p+b((r+1)/2)-1)/2$ products, where $p$ is the dimension of the span of its first partials in list variables. Its placeholder partials span at least $b((r+1)/2)$ dimensions modulo that list span. This complements the [slice bound](../TensorSliceCircuitBounds/README.md), which can be stronger for few slices.

Both multiplication conclusions hold for coefficientwise limits of circuits computing the indicated polynomial. They are polynomial lower bounds. In balanced formats near generic rank the scale $r^{3/2}$ is comparable to the ambient number of tensor entries.

## 1. Compressing a projected variety

Let $f(x,y,z)=L(x\otimes y\otimes z)$. If $q>0$, choose a point with nonzero image and maximal differential rank $t$. In characteristic zero this equals the dimension of the image closure by the Jacobian criterion. The image vector itself is a tangent vector, by varying $x$ along $x$. Extend it to a basis of the differential image by varying one factor at a time. In each factor keep just the span of its base vector and its selected increments. Denote the dimensions by $a,b,c$. Then
$$
 a+b+c=t+2.
$$
Indeed a dependent increment in one factor would have produced a dependent tangent vector. The restricted map still has differential rank $t$. Its image closure is therefore the entire original irreducible image closure. In particular its linear span is all of $\mathbb C^q$ and
$$
 q\le abc\le((t+2)/3)^3 .
$$
This argument uses neither genericity of the projection nor symmetry of the projected cone.

## 2. Removing one tangent space

Quotient the output by that $t$-dimensional tangent space to obtain a projection $L'$ of dimension $q-t$. Then
$$
 g(L)\le 1+g(L').
$$
Indeed a dominant sum map for the quotient has a point of full differential rank. Append the fixed simple tensor from Section 1. The added differential covers the lost tangent space, giving surjectivity of the full differential and hence dominance. Start with $g(0)=0$.

For $V_1(q)=q^{2/3}/2+2q^{1/3}$, concavity and $t\ge3q^{1/3}-2$ give
$$
 V_1(q)-V_1(q-t)\ge t V_1'(q)
 \ge(1+2/q^{1/3})(1-2/(3q^{1/3}))\ge1
$$
for $q\ge1$. Induction proves the first estimate.

## 3. A sharper leading constant

Put $\alpha=(81/2)^{1/3}$, $c_0=\alpha^2/27=12^{-1/3}$ and $V_2(q)=c_0q^{2/3}+6q^{1/3}$. For $t>\alpha q^{1/3}$ the same induction works since $2c_0\alpha/3=1$.

Otherwise apply [Blomenhofer and Casarotti, Theorem 1.1(2)](https://arxiv.org/pdf/2312.12335) to the **unprojected compressed** Segre cone. The product of the three general linear groups acts irreducibly on the tensor product, and the invariant cone has dimension $t=a+b+c-2$. The bound for its generic rank is $abc/t+t$. Since the compressed linear map is onto, a dominant sum map there remains dominant after projection. Thus
$$
 g(L)\le (t+2)^3/(27t)+t
 \le t^2/27+(11/9)t+20/27\le V_2(q).
$$
The last inequality uses $\alpha<3.5$ and $q\ge1$. This completes the second induction.

## 4. From generic to every fiber

The dense image of the sum map contains a nonempty Zariski open set $U$ by constructibility. Given $y$, choose $u\in U\cap(y-U)$. Adding lifts of $u$ and $y-u$ proves the exact fiber assertion. This is the generic-to-maximum argument of [Blekherman and Teitler](https://arxiv.org/abs/1402.2371) applied to actual images. In particular no lifting of a limit through a projection is assumed.

## 5. Arithmetic circuits and nonlinear proofs

For any polynomial $P$ the directions killing its first derivative identically form a linear space. In characteristic zero $P$ is invariant along that space, and therefore factors through a linear map of rank $q$ equal to the dimension of the span of its partial derivatives. If $P$ is a nonzero equation of the border-rank cone, sums of $r$ simple tensors cannot have dense image under this map. Hence $r+1\le g(L)\le V(q)$.

For nonlinear IPS let $F(X)$ be the coordinate array of the sum of $r$ variable terms minus $T$, and let $C(X,0)=0$, $C(X,F(X))=1$. For the second argument let $K$ consist of directions $E$ for which some list direction $D$ kills the derivative of $C$ along $(D,E)$. The codimension $q$ of $K$ is the placeholder partial rank modulo the list partials. No tensor in $T+K$ can have rank at most $r$, since such a list would give $1=C(X,F(X))=C(X-D,0)=0$. Applying the exact fiber assertion to the quotient by $K$ gives $r+1\le2 V(q)$. This argument also explains why the equation bound has a different constant.

A circuit with $s$ binary products reads at most $2s+1$ linear forms of its raw inputs. Each product uses two affine combinations of raw inputs and earlier products, and there is one affine output. Thus the full first partial rank is at most $2s+1$. This is a closed condition by coefficient minors, so the same lower bounds hold for limits. For IPS we apply closedness to the **total** rank $p+q$.

## 6. Other orders and symmetric powers

For fixed order $d\ge2$ the compressed factor dimensions sum to $t+d-1$, so $q\le((t+d-1)/d)^d$. The quotient step gives $g(L)=O_d(q^{1-1/d})$. More explicitly $t\ge q^{1/d}$ and concavity shows that $d q^{1-1/d}/(d-1)$ pays at least one per step. This gives $\Omega_d(r^{d/(d-1)})$ products for nonzero secant equations and nonlinear list certificates. The exponent is again optimal for the projection estimate by balanced dimension counting.

For symmetric powers use $f(x)=L(x^d)$ with fixed $d\ge2$. Keep the base vector and $t-1$ increments, using the radial derivative $df_x(x)=d\cdot f(x)$. Then $q\le\binom{t+d-1}{d}\le t^d$ and the same argument applies to sums of powers.
