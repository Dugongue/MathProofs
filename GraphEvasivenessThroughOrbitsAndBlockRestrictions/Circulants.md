# Evasiveness from a single undetermined circulant layer

Consider a nonconstant isomorphism-invariant increasing Boolean property $P$ of simple graphs on $n$ vertices. Decreasing properties are treated by changing the answer. A circulant is a graph admitting an $n$-cycle of automorphisms. This is a much smaller test family than all regular graphs, and the degree test below may leave one entire layer arbitrary.

**Theorem.** Let $n$ be even. Suppose there is a degree $d$ such that among circulants every graph of degree less than $d$ is rejected and every graph of degree greater than $d$ is accepted. There is **no condition** on the answer at degree $d$, or on noncirculants beyond monotonicity and isomorphism invariance. Then $P$ is evasive except possibly under the following simultaneous conditions, writing $n=qu$ with $q$ a power of two and $u$ odd.

1. $q\ge4$, $u\equiv3\bmod 4$ and $u<q$.
2. On **every** circulant the answer is exactly the test for degree at least $n/2$. In particular the layer permitted to vary must in fact be constant.

Sections 3 and 4 further force **$n=12$**. In particular every genuinely mixed single layer forces evasiveness at **all even orders**.

This strengthens the test in [the degree-sequence argument](../GraphEvasivenessTheorems/CombDegrees.md) by reducing the symmetry required in the test family and by allowing an entire undetermined layer. The full conjecture for unrestricted monotone properties is open in this argument. For the adjacent direction of imposing homomorphism monotonicity see [Ganz](https://hexagonmath.org/2612.05897v1). Neither homomorphism monotonicity nor any degree condition on arbitrary input graphs is used here.

## 1. Forced rounding

For a permutation group $\Gamma$ on the vertices let $o(G)$ count its selected edge orbits in a $\Gamma$-invariant graph $G$. We use the classical implication
$$
 P\text{ nonevasive}\quad\Longrightarrow\quad
 \sum_{G\text{ invariant},\,P(G)=0}(-1)^{o(G)}=0
 \tag{1}
$$
when $\Gamma$ has a normal prime-power-order subgroup with cyclic quotient. Indeed the rejected sets form a collapsible complex under nonevasiveness, so the complex of invariant faces on the edge orbits has Euler characteristic one. See [Miller, Theorems 2.1 and 4.11](https://arxiv.org/abs/1306.0110), after Kahn–Saks–Sturtevant and Oliver.

When $\Gamma$ is vertex-transitive, let $w_i$ be the degree of the graph consisting of its $i$th edge orbit alone. A rejection rule of degree below $t$ on the invariant graphs makes the sum in (1) equal to
$$
 W_\Gamma(t)=[x^{t-1}]\frac{\prod_i(1-x^{w_i})}{1-x}.
 \tag{2}
$$
We use (1) also when the rule on a layer is unknown.

Assume nonevasiveness. For the cyclic group of order $n=2b$, the weights are one $1$ and $b-1$ copies of $2$. Consequently $W_\Gamma(2i)=0$ and $W_\Gamma(2i+1)=(-1)^i\binom{b-1}{i}$. Every choice of degree $d$ has the **same sign**, because the presence of the weight-one orbit is determined by parity. If $d$ is even, (1) therefore forces *every* circulant of degree $d$ to be accepted. If $d$ is odd, compare with $W_\Gamma(d+1)=0$ to force *every* circulant of degree $d$ to be rejected. This includes the endpoint cases, which contradict nontriviality. Thus there is an even threshold $t$ with $0<t<n$ on all circulants.

For comparison, in odd order $n=2b+1$ the same argument with a single undetermined degree $2i$, $0<i<b$, forces exactly $\binom{b-1}{i-1}$ of the $\binom bi$ labelled difference choices to be rejected. Here one uses $\sum_{j<i}(-1)^j\binom bj=(-1)^{i-1}\binom{b-1}{i-1}$. This is a fraction $i/b$, not a rounding conclusion.

## 2. Testing the even threshold using only circulants

Let $Q$ be any prime power dividing $n$ with $v=n/Q$ even. Use $v$ blocks with coordinates in $\mathbb F_Q$. Act by independent translations in the blocks and a rotation of the blocks which multiplies coordinates by a primitive scalar on wrapping. The translations are a normal group of prime-power order with cyclic quotient. The internal edges form one orbit, since the $v$th power of the rotation multiplies every coordinate by that scalar. All cross edges between blocks at a given cyclic distance form one orbit. Thus the weights are $Q-1$, $Q$ at the antipodal distance, and $2Q$ for the other $v/2-1$ distances. **Every invariant graph is a circulant**. It consists of empty or complete blocks with uniform cross adjacencies according to cyclic distance, so the blocks can be rotated with a cyclic permutation of their entries on wrapping to obtain an $n$-cycle.

The polynomial in (2) is
$$
 (1+x+\cdots+x^{Q-2})(1-x^Q)(1-x^{2Q})^{v/2-1}.
$$
Its coefficient at $t-1$ vanishes precisely for $Q\mid t$ in the range $1\le t<n$. Indeed the successive blocks have $Q-1$ equal nonzero coefficients with a single gap. This forces $u\mid t$ by using the full odd prime-power divisors of $n$. It also forces $(q/2)\mid t$ by taking $Q=q/2$ when $q\ge4$. Thus $t=n/2$, requiring $q\ge4$ by parity.

Now use $Q=q$, so $v=u$ is odd. The same construction has no antipodal distance, and the polynomial is
$$
 (1+x+\cdots+x^{q-2})(1-x^{2q})^{(u-1)/2}.
$$
For $u\equiv1\bmod4$ the exponent $n/2-1$ lies at position $q/2-1$ in a nonzero block. This proves the second necessary congruence.

## 3. Synchronizing the blocks in two ways

### Ruling out composite odd parts

Suppose $u$ composite. Choose a prime $p\mid u$ congruent to $3\bmod4$, which exists since $u\equiv3\bmod4$. Write $u=pr$ with $r\ge3$.

Label the vertices by $C_n$, with blocks the fibers of reduction modulo $qr$. Generate the group by $a\mapsto a+1$ and by adding $qr$ independently on each residue class modulo $q$. These independent translations form a normal $p$-subgroup with cyclic quotient. The full $n$-cycle ensures that every invariant graph is a circulant. For a difference divisible by $q$, both endpoints move by the same amount, so its orbit is an ordinary cyclic difference pair. For a difference not divisible by $q$, any multiple of $qr$ can be added independently to the difference. Consequently there are $m=(u-1)/2$ orbits of weight two (the nonzero multiples of $q$ up to sign), one orbit of weight $p$ (differences congruent to $qr/2$ modulo $qr$), and $J=(qr-1-r)/2$ orbits of weight $2p$. The antipodal block distance is not divisible by $q$ since $r$ is odd.

Extracting the odd part of (2) with $y=x^2$ gives
$$
 W_\Gamma(n/2)=[y^{n/4-1}]
        (1-y)^{m-1}(1-y^{(p-1)/2})(1-y^p)^J .
$$
Every basic exponent is odd, hence terms contributing to the same coefficient all have the same sign. A term exists by taking $n/(4p)-1$ of the $J$ large factors and $p-1$ of the $m-1$ unit factors. The inequalities follow from $q\ge4$ and $r\ge3$. This contradicts (1).

### Ruling out large odd primes

Let $u$ be prime with $u\ge q$, so $\gcd(u,q-1)=1$. Use $C_u\times\mathbb F_q$ with the product of cyclic translations on the first factor and the affine group of the second acting **identically in every block**. The additive subgroup is normal and the quotient $C_u\times C_{q-1}$ is cyclic. Within each block there is a single edge orbit, of degree $q-1$. For each external distance there are two orbits according to equality or inequality of the field coordinates, of degrees $2,2(q-1)$. The uniform permutation of the field labels by any permutation preserves all orbits, so an arbitrary $q$-cycle there, combined with the $u$-cycle, certifies that all invariant graphs are circulants.

Put $m=(u-1)/2$. The required coefficient is
$$
 [y^D]\,(1-y^{q/2-1})(1-y)^{m-1}(1-y^{q-1})^m,
 \qquad D=n/4-1 .
$$
Again all terms have the same sign. Take $(m+1)/2$ factors of weight $q-1$ and $(m-1)/2-q/4$ unit factors. The latter number is nonnegative as $u>q$ and $u\equiv3\bmod4$. This proves the claimed bound $u<q$.

The synchronized groups here are essential to the arithmetic. Merely rotating blocks with independent translations gives a gap at every nonzero multiple of the block size in the even-block-count test.

## 4. A three-variable constant term for the remaining sizes

We prove that the necessary conditions can be strengthened to
$$
           q\in\{4,8,16,32\},\qquad
           u\text{ prime},\qquad q/2<u<q,\qquad u\equiv3\bmod4 .
 \tag{3}
$$
In particular $n<1024$. No small-order computation is used. Write $R=q/2$, $M=q/4$, $m=(u-1)/2=2h+1$. We can assume $q\ge8$, as (3) is already forced for $q=4$.

On $q=2R$ labels take two halves of size $R$. Use independent translations of the two copies of $\mathbb F_R$, a swap of the halves, and simultaneous multiplication by a primitive scalar. This group $H$ has a normal 2-subgroup (translations and swap) with cyclic quotient of order $R-1$. Its ordered pair orbits are equality, distinct labels in the same half, and labels in different halves.

On $C_u$ times these labels, act by $C_u\times H$, with $H$ acting identically over the $u$ positions. Every invariant graph is a circulant. Within labels, a cycle alternating the halves preserves the pair relations and can be chosen to have order $q$ with a single orbit. Combine this with the $u$-cycle. The orbit weights are $R-1,R$ internally and $2,2(R-1),2R$ for each external distance. When $u\nmid R-1$, the quotient by the normal 2-subgroup is cyclic and (1) holds. Even when $u\mid R-1$, (1) still holds modulo $u$. Apply the exact identity first to $H$. Rotation of the $u$ positions permutes the selected $H$-orbits, so the nonfixed terms have total zero modulo the prime $u$. The fixed choices have the same sign in both sums since each combined orbit consists of one or $u$ old orbits and $u$ is odd.

Extracting the odd terms of the orbit polynomial as before, we require
$$
 [y^D]\,(1-y^{M-1})(1-y^M)C(y)=0,\qquad D=Rm+M-1,
$$
exactly or modulo $u$ as applicable, where
$$
 C(y)=(1-y)^{m-1}(1-y^{R-1})^m(1-y^R)^m.
$$
Write $C_i=[y^i]C$. As $C$ is symmetric of degree $2Rm-1$, the tested value is $2(C_D-C_{Rm})$.

### The central term

Use
$$
 B(z,w)=(1-z)^{m-1}(1-w)^m(1-w/z)^m.
$$
Then $C(y)=B(y,y^R)$. Powers of $z$ range from $-m$ through $m-1$. Since $m<R$,
$$
 C_{Rm}=[z^0 w^m]B,\qquad
 C_D=[z^{M-1}w^m]B+[z^{-M-1}w^{m+1}]B .
 \tag{4}
$$
There are no other possibilities in the exponent range. In particular $C_D=0$ if $m<M$.

For variables $z_1,z_2,z_3$ on the unit circle write
$$
 A=\prod_{i\ne j}(1-z_i/z_j)^h,\qquad z=z_1/z_3,\quad w=z_2/z_3 .
$$
The constant term of $A$ is $S=(3h)!/(h!)^3$. To recall the short proof, replace the exponent on factors with numerator $z_i$ by $a_i$. For all $a_i>0$ the product equals the sum of products obtained by lowering one $a_i$ by one. This follows from $\sum_i\prod_{j\ne i}(1-z_i/z_j)^{-1}=1$ by Lagrange interpolation at zero. At $a_i=0$ taking the constant term in $z_i$ simply removes that variable. The multinomial coefficient has the same recurrence and boundary recursion down to one variable.

Under the normalized measure $A/S$ against uniform angular measure, let $\rho$ denote the common mean of $z_i/z_j$ for $i\ne j$. Then $\rho=-h/(1+2h)$. Indeed put $L=\sum z_i$ and integrate the sum of the angular derivatives of $z_i\overline L A$ in their respective angles. The terms from the first two factors give $\mathrm i(|L|^2-3)A$. Off coincident positions the logarithmic derivative of $A$ in angle $\theta_i$ is $h\sum_{j\ne i}\cot((\theta_i-\theta_j)/2)$. Pairing the two terms for each unordered pair uses
$$
 (z_i-z_j)\cot((\theta_i-\theta_j)/2)=\mathrm i(z_i+z_j).
$$
Thus $(1+2h)\mathbf E|L|^2=3$. Since $\mathbf E|L|^2=3+6\rho$, this gives the answer. All integrands before taking logarithmic derivatives are Laurent polynomials, so integration by parts is valid including for $h=0$.

Now $B=(-1)^h w^{2h}A(1-w)(1-w/z)$. The mean of $w^{-1}(1-w)(1-w/z)=w^{-1}-1-z^{-1}+w/z$ is $\rho-1$. Consequently
$$
                  C_{Rm}=(-1)^{h+1}S\,\frac{3h+1}{2h+1}.
 \tag{5}
$$
This is nonzero even modulo $u=4h+3$, as all factorial arguments, numerator and denominator are smaller than $u$. For $m<M$ this contradicts (1) and (4), also when only the congruence is available. We have therefore forced $u>q/2$. In that range $u\nmid R-1$ and the exact identity is necessary.

### Bounding the two shifted coefficients

We give the estimates to keep the finite exceptional range explicit. On either pair of circles
$$
 (|z|,|w|)=(2,\sqrt2)\quad\text{or}\quad(1/2,1/\sqrt2)
$$
one has $|A|\le35^h$. Indeed the three reciprocal pairs give factors $r+1/r-2\cos\theta$ before the $h$th power, with $r$ the corresponding modulus ratio. At unit radii their sum is at most nine by the squared modulus of the sum of three unit vectors. The excess is $1/2+2(3/\sqrt2-2)<3/4$. The arithmetic-geometric mean inequality bounds the product by $(13/4)^3<35$.

Apply the Laurent coefficient bound on the first pair of circles to the first shifted term in (4), and the second pair to the second term. Using the formula for $B$ in terms of $A$ gives
$$
 |C_D|\le 35^h\left(3\cdot 2^{1-M}+9\cdot 2^{-M-1}\right)
       <11\cdot35^h 2^{-M}.
$$
Indeed the additional factors after division by $w^m$ and $w^{m+1}$ respectively have bounds $(1+\sqrt2)(1+1/\sqrt2)/\sqrt2<3$ and $2(1+1/\sqrt2)(1+\sqrt2)<9$.

For $h\ge1$, $S\ge27^h/(5h)$. This holds at one and the ratio of successive values of $S/27^h$ is $(3h+1)(3h+2)/(9(h+1)^2)>h/(h+1)$. Thus
$$
 \frac{|C_D|}{|C_{Rm}|}
  <55h(35/27)^h 2^{-M}
  \le \frac{55}{2}(M-1)(35/54)^{M-1},
$$
since $2h+1=m<R=2M$. For $M\ge16$ the final bound is less than one. It decreases there and at $16$ use $35/54<13/20$ and $(13/20)^5<1/8$. This contradicts the exact identity and proves (3). The case $h=0$ had $m=1<M$.

### Refinement of the short residual range

Only $n=12$ survives. By (3) it suffices to consider $M=2,4,8$, since $M=1$ already forces $n=12$. As $u=4h+3$ is prime with $2M<u<4M$, we have $M/2\le h\le M-1$. For $M=4$ the upper endpoint would give $u=15$, and for $M=8$ the case $h=6$ would give $u=27$. Thus the only possibilities are $h=M/2$ or $M=8$ with $h\in\{5,7\}$.

In (4), a choice of exponents $s,j,l$ from the three factors $1-z$, $1-w/z$, $1-w$ of $B$ has signed multiplicity
$$
 (-1)^{s+j+l}\binom{m-1}{s}\binom mj\binom ml.
$$
For $C_D$ the two alternatives are $s-j=M-1$, $j+l=m$ and $s-j=-M-1$, $j+l=m+1$.

When $h=M/2$ we have $m=M+1$. The first alternative has $j=0,1$ and contributes $(m-1)-m^2$, while the second has $j=m$ and contributes $m$. Thus $C_D=-(m-1)^2$. For $h=1$ this has the opposite sign to (5). For $h\ge2$ its magnitude $4h^2$ is less than $27^h/(5h)$ by induction from $h=2$.

For $M=8$ and $h=5$, reduce modulo five. In $B$ the exponent $s$ must be a multiple of five and $j\bmod 5$ must lie in $\{0,1\}$ for any nonzero contribution, since $m=11$ and $(1-z)^5=1-z^5$ over this field. The first alternative forces $s=10$, $j=3$ and the second forces $s=0$, $j=9$, both impossible modulo five. Meanwhile (5) is a unit since the factors of five in $15!$ cancel precisely those in $(5!)^3$.

For $M=8$ and $h=7$, similarly reduce modulo seven. Now $m=15$ and $s$ is a multiple of seven. In the first alternative the terms with $s=7,14$ contribute $2$ and $-4$ modulo seven by $(1-z)^{14}=(1-z^7)^2$ and $(1-z)^{15}=(1-z)(1-z^7)^2$. The second alternative forces $s=0$, $j=9$, whose binomial coefficient vanishes. Thus $C_D\equiv-2$, whereas (5) gives $C_{Rm}\equiv-1$, since the multinomial coefficient of exponents $(7,7,7)$ in $(X+Y+Z)^{21}$ reduces to $3!$ modulo seven and $(3h+1)/(2h+1)\equiv1$.

## 5. Scope

For any even order other than 12, a nonevasive nontrivial increasing property must already accept and reject circulants in a way incompatible with a single undetermined degree layer. This conclusion concerns one small family of graphs on the original vertex set. The test makes no global degree-sequence, homomorphism or regularity assumption. In particular, it does not settle arbitrary monotone graph properties for which several circulant layers are mixed or the responses on different layers are interleaved.
