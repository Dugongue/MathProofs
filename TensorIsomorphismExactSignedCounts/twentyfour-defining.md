# A defining-characteristic Sylow test through the graded stabilizer

Let $k=\mathbb F_q$ be an explicitly presented field of arbitrary characteristic $p$. Let $H$ be the stabilizer of explicit bounded-order tensors on named spaces with homogeneous determinant-product constraints allowed. Use primal and dual slots. Write $G$ for the ambient product of general linear groups, $n$ for the total dimension, and $L$ for a positive polynomial bit bound on $|G|$.

**Theorem.** For a coded $p$-subgroup $P\le H$ and a positive integer $v$ of at most $L$ bits there is an exact signed witness sum
$$
 [P\in\operatorname{Syl}_p(H)]\,[v=|N_H(P)/P|]\,v^{2t},
 \qquad t=\max(1,\omega(|G|)).
$$
Here $\omega$ counts distinct prime divisors. The exponent can be increased to any larger polynomially bounded integer by an explicit multiplier. No normalizer generators are supplied. The theorem deliberately makes no demand to return the normalizer order for a nonsylow group.

We use the prime-index strata of *Exact gaps from Sylow indices and an integer correction* and the subgroup and torus codes of *Sylow indices with unrestricted prime divisors*. The main issue is extending these tools to a projected group in arbitrary characteristic.

## Removing the normalizer condition

On each vertex $V$ take the intrinsic flag
$$
 F_0=0,\qquad F_{i+1}/F_i=(V/F_i)^P
$$
until the whole space is reached. Every nonzero quotient has a nonzero fixed vector by orbit counting. Compute by fixed-space equations of generators and choose echelon splittings. Let $B\le G$ preserve the flags, $U$ be the kernel of its action on successive quotients and $\pi:B\to G_{\rm gr}$ the graded projection. Then $U$ is a $p$-group, $P\le H\cap U$, and every element normalizing $P$ preserves the flags.

Test $H\cap U=P$ by the unitriangular procedure below. Failure excludes every Sylow candidate. On success,
$$
 N_H(P)=H\cap B,\qquad Q=\pi(H\cap B)\simeq N_H(P)/P.
$$
Indeed $H\cap B$ normalizes its kernel $P$. The opposite inclusion follows from the intrinsic flag. Thus lifts need satisfy **only the original tensor and determinant constraints**. The extra condition $p\nmid |Q|$ is essential. Together these tests characterize Sylow subgroups. A proper subgroup of a finite $p$-group is strictly contained in its normalizer in that group, while the quotient by a normal Sylow subgroup has order prime to $p$.

## Unitriangular fibers

Reverse the levels so $U=1+J$ for the algebra $J$ of strictly level-raising block matrices. Give duals reversed levels and tensor words additive levels. On the space of data $W=\bigoplus_i W_i$, every $u-1$ for $u\in U$ strictly raises levels. Use $\mathbb F_p$ for all additive operations.

For a table $x$ let $U_i(x)$ fix it below level $i$. The displacement
$$
 d_i^x:U_i(x)\longrightarrow W_i,\qquad u\longmapsto(ux-x)_i
$$
is additive by the raising property, with kernel $U_{i+1}(x)$. Denote the image by $D_i^x$. Refine powers of $J$ by a full prime-field vector flag. For successive terms $I>I'$ one has $JI+IJ\subseteq I'$. Ordered basis lifts $1+a$ in increasing depth therefore give unique product coordinates with exponents from zero through $p-1$. To impose one additive coordinate kernel take the last lift with nonzero coordinate, right multiply earlier lifts by powers of this lift to clear their coordinates, and delete the selected lift. If all vanish do nothing. Surviving leading positions are unchanged, so ordered products remain distinct and have precisely the kernel size. Iterate on coordinates. Generator images span the displacements and linear systems followed by binary powers lift any requested displacement.

This computes $|H\cap U|$ since determinants are trivial on $U$. Equality with $|P|$ suffices after containment. To decide membership in $Q$ pull back the target by the block diagonal lift of the graded matrix and correct determinant conditions. When levels below $i$ agree solve for a displacement giving agreement in level $i$ and apply a lift. All solutions through that level differ by the next stabilizer on the updated data. This decides existence without counting lifts.

## Graded torus sections

For a prescribed commutative reduced unital graded block algebra $A$ and $a\in G_{\rm gr}$ we need existence in $Q\cap aA^\times$ and field-monomial equations, orders and weight tests for $Q\cap A^\times$. Write $T=A^\times$. Pull back the target by the block diagonal lift of $a$ and divide every determinant target by the corresponding character of that lift. The remaining unipotent factor has determinant one. Decompose $A$ into field factors and the vertices into field copies. Then each $W_i$ decomposes into field components carrying monomials in embedded field units by trace duality on duals and splitting tensor products of slot fields over $k$. Determinants use the corresponding norms with module multiplicities.

Apply simultaneous normalization from *Exact comparison through an arbitrary radical with commutative quotient*, with the following prime-field modification. Maintain tables $x,y$ changed separately by $U$ and a solution coset $C_i\subset T$ given by monomial equations. It consists of the $t$ satisfying determinant conditions and sending the current $x$ to $y$ below level $i$, and equally of those admitting such a lift $ut$. Initially impose just determinants. Stop upon emptiness.

For $t\in C_i$ we have $tD_i^x=D_i^y$ by conjugation since $tx-y$ starts in level $i$. Lifting through this level is equivalent to $y_i-tx_i\in D_i^y$. Write $C_i=t_0 S$. Average any prime-field projection onto $D_i^x$ by conjugation under $S$, obtaining $B_x$, and transport it by $t_0$ to obtain $B_y$. The average exists since $p\nmid |S|$ and remains a projection as every summand has the same image and fixes it pointwise. Thus $B_y t=t B_x$ throughout $C_i$.

Neither $t_0$ nor a list of $S$ is needed. Split the space of **prime-field** linear maps between components $E,F$ as $F\otimes_{\mathbb F_p}E$ by trace duality and then into fields. Each conjugation weight is an output multiplier divided by an input multiplier with the indicated embeddings, including prime-field Frobenius twists. The average retains precisely components where this weight is constant on $C_i$, killing all others by character summation. For $B_y$ multiply retained components by those constants.

Change each table by its own element of $U_i$ with displacement $-B_x x_i$ or $-B_y y_i$. Equality of the new entries after applying $t$ is exactly the old lift criterion by equivariance. Impose it componentwise by zero-pattern tests and monomial equations. Indeed if the old lift is $ut$, then after the changes $x'=u_x x$ and $y'=u_y y$ the new lift is $u_yu(tu_x^{-1}t^{-1})t$. Its first factor before the final $t$ is in $U$, and the change is reversible even on truncated levels since these maps preserve the filtration. At termination the equations describe exactly the graded solutions, each counted once.

## Uniform scalar arithmetic

We spell out uniformity of the scalar calculation of *Rigid transporter search across unboundedly many extension fields*. Each required polynomial factorization has a unique transcript of sorted distinct monic irreducible factors with multiplicities. Check the product, and for a factor of degree $d$ over the field of size $b$ test divisibility into $Z^{b^d}-Z$ and coprimality with $Z^{b^{d/s}}-Z$ for all primes $s\mid d$. This follows from the degrees of roots of the field polynomials. Use modular powering. To split a finite reduced algebra take its fixed space under the base-field Frobenius and split multiplication operators of an echelon basis simultaneously. The fixed space is a product of copies of the base field and separates the factors. Sorted factor lists give all needed eigenvalues.

Use degrees over $\mathbb F_p$. The variable fields, row fields and any one test field have polynomial degrees since even a projection calculation uses only two bounded-slot fields. For each prime power maximal for its prime among divisors of these degrees choose the first available field with degree divisible by it. Take the subfield of this prime-power degree by Frobenius fixed spaces, nesting lower powers inside it. Tensor the coprime prime-power parts in prime order to obtain compatible models of every requested degree and divisor. Such products are fields and give consistent inclusions. Identify each presented field with its model by splitting their tensor product over the prime field and taking the first factor with its two inclusions. Every embedding into a row field then differs from the model inclusion by a known prime-field Frobenius power found by basis comparisons. This avoids searching for new defining polynomials.

For each unit order $p^d-1$ take its sorted prime factorization checked by multiplication and polynomial-time primality tests. For one prime part let $M$ be the largest occurring power and $f$ a degree realizing it. Project values by Chinese remainder exponents. A component of order dividing the corresponding part $m_d$ at degree $d$ moves into the degree-$f$ field through the degree-$\gcd(d,f)$ intersection since $m_d$ divides $\gcd(p^d-1,p^f-1)$. Use linear systems for descent. Thus every equation in this part lives in one cyclic subgroup of order $M$. Substitute $x_j=y_j^{M/m_j}$ for variables of component order $m_j$, with $y_j$ in that subgroup. Absorb Frobenius twists into exponents. Integer Smith reduction with polynomial-bit multipliers counts solutions. A diagonal equation of exponent $c$ and right side $b$ has $\gcd(c,M)$ solutions if $b^{M/\gcd(c,M)}=1$ and zero otherwise. Account for free variables and zero rows and divide by the explicit substitution multiplicity $\prod_j M/m_j$. Multiply over the prime parts.

For weight row $w$ after substitution and equation matrix $D$, constancy on a nonempty coset is equivalent to $w=uD\bmod M$ for some row $u$ by diagonal reduction. The value is the product of right sides with exponents $u$. Move it back through the intersection with the test field and recombine prime parts. This proves the weight tests without choosing multiplicative generators. For the integer matrix bounds see [Polynomial algorithms for computing the Smith and Hermite normal forms of an integer matrix](https://doi.org/10.1137/0208040).

## The exact order selector

Factor $|G|$ by a uniquely verified sorted transcript. Take its prime divisors as the set $\mathcal R$, using $\{2\}$ when $|G|=1$. Since $|Q|$ divides $|G|$, reject $v\nmid |G|$ or $p\mid v$. Write $h=|Q|$. For each $r\in\mathcal R$ use the signed prime-index formula with both decorations taken in $Q$ itself
$$
 D_{r,j}=[j=v_r(h)]\,(h/r^j)^2 .
$$
Here are details checking its interface.

* For $r=p$ or $r\le n$ all $r$-subgroups of the graded group have canonical codes and canonical right coset representatives by *Exact signed selection for matrix cosets with controlled composition factors*, applied to the **generated subgroup alone**. Its nonabelian factors are absent, and primes outside the characteristic are bounded by $n$. No bound is imposed on the composition factors of $Q$. Check membership of each generator in $Q$ by the lift test. One can first certify the guessed group is an $r$-group by the unitriangular or rotation pivot code of *Sylow indices with unrestricted prime divisors*. For varying fields the rotation method obtains the required scalar field by adjoining a root of the first sorted irreducible factor of $1+Z+\cdots+Z^{r-1}$, then roots of the first sorted factors of $Z^r-\zeta$ for the successive primitive roots $\zeta$. Stop at exponent $\max_{1\le i\le n}v_r(q^i-1)$, using the trivial group if zero. Each adjoining extends to the field generated by the next primitive root and so the total degree is at most $n$ by the choice of exponent. All root and eigenspace splittings use sorted transcripts. The pivot code itself suffices for both subgroup and representative verification. Generator sifting checks strict flags and simultaneous normalization.
* For $r>n$, $r\ne p$, the torus code takes $K=Q\cap A^\times$, $T=K_r$, requiring $A=k[T]$. The projected scalar calculation gives $|K|$ and tests the span by counting distinct characters of the $r$-part, obtained by raising to the $r$-free part of $|G|$. Character independence holds since $K$ has order prime to $p$. Thus the same closed-subgroup flags apply. For the right coset decoration use the subspace $aA$ and check $Q\cap aA^\times\ne\varnothing$ by projected lifting. An invertible reference in that subspace is obtained by taking the first nonzero component of its basis at each primitive idempotent and adding these components, with invertibility and equality of subspaces checked. For the joint normalizer decoration require the reference to normalize all flag algebras. This is independent of the reference because the first algebra's units centralize all later algebras in the chain. The multiplicity for each decoration is $|K|/|T|$. Thus the same flag counts and cancellation apply to $Q$.

In each case the flags start at a subgroup of order $r^j$, with sign given by parity of the number of strict inclusions. Every auxiliary transcript must be uniquely determined by the relevant input, including when a lift or section test is negative. Use fixed orders and padding. The projected calculations do not require a signed predicate to be treated as a deterministic answer. No lift matrices are guessed as extra choices.

Finally take independent witnesses for
$$
 \prod_{r\in\mathcal R} r^{2v_r(v)}D_{r,v_r(v)}.
$$
The product vanishes unless every valuation agrees, and on agreement equals $v^{2t}$. The initial kernel test and the restriction $p\nmid v$ supply exactly the Sylow condition. There are polynomially many factors, all explicit integer multipliers have polynomial bit length, and the verifications above have polynomial cost. No division by a witness count is involved.
