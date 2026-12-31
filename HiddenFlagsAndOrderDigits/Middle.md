# Either value of the middle bit determines the full order

For a positive integer $z$, number binary digits from zero at the right, and put
$$
                     M(z)=\operatorname{bit}_{\lfloor(\log_2 z)/2\rfloor}(z).
$$
This is the lower middle bit at even bit length. It is defined by the unknown integer itself. There is no digit index in the input. Compare [earlier digit tests](../TensorComparisonByContractionAndOrbits/Digit.md) with a supplied exponent.

**Theorem.** Fix either ordinary or special-linear stabilizers of dense three-tensors over explicit finite fields. For that choice, each of the following is equivalent to total FUP computation of the exact stabilizer order.

* The language with middle bit one belongs to UP.
* The language with middle bit zero belongs to UP.

In the sufficient direction it suffices to have the corresponding promise verifier only on concise tensors with scalar pairwise adjoint algebras. For the ordinary order it suffices even over prime fields on three consecutive dimensions with even middle dimension. The theorem uses the [diagram constructions](../PrimeFieldsAndTensorStabilizerOrders/Components.md), independently of unique maxima. A single middle-bit test is not claimed to be available.

## 1. The binary separation lemma

Fix an integer $b\ge2$ and unknown $1\le y<2^b$. For
$$
 A=\{1\}\cup\{3^i,5\cdot3^i:0\le i\le b+2\},\quad R=10b,
 \qquad 0\le u\le30b+20,
$$
consider all bits $M(2^u a3^R y)$ with $a\in A$ in fixed order. Their sets of one positions form an antichain as $y$ ranges over the allowed integers. So do their sets of zero positions.

First, for $0<z<2^j$ some $a\in A$ has $\operatorname{bit}_j(az)=1$ when $j\le b$. For $t=z/2^j\le1/2$ take an odd multiplier in $[1/t,2/t)$. For $t>1/2$ take one in $(1/(1-t),2/(1-t))$, so $at$ lies strictly between $a-2$ and $a-1$. Such multipliers exist since the available list starting $3,5,9,15,27,\ldots$ has successive ratios less than two, begins below four and extends beyond $2^{b+1}$. Thus for two distinct odd residues modulo $2^b$ one can force a one in the first and zero in the second at some common digit $j<b$ after multiplying both by the same $a$. At the lowest differing digit take $a=1$ if the orientation is correct. Otherwise their identical lower part is nonzero and the preceding choice creates the carry reversing that digit, as $a$ is odd.

For distinct $y=2^v x$ and $y'=2^w x'$ with $x,x'$ odd, set
$$
 c=\lfloor\log_2(a3^R x)\rfloor-v,\qquad
 c'=\lfloor\log_2(a3^R x')\rfloor-w .
$$
The first measured bit is the digit of $a3^R x$ at $\lfloor(c-u)/2\rfloor$, with negative digit positions defined to give zero. The other measurement has the same description with primes. The difference $c'-c$ is a floor or ceiling of $\Delta=\log_2(x'/x)+v-w$. Let $d$ be the nearest integer to $\Delta/2$, breaking ties away from zero. Then $|d|\le b$ and $|(c'-c)-2d|\le1$ for every $a$. For any $0\le j<b$, one of $u=c-2j,c-2j-1$ simultaneously accesses digits $j,j+d$. Both choices lie in the prescribed range by the bounds on $a,R,v,x$.

* If $d<0$ use $j=0$, giving one and zero.
* If $d>0$ use $j=0$ and choose $a$ so that digit $d$ of $a3^R x'$ is zero. Use one if possible and otherwise use the carry construction on its nonzero odd lower part.
* If $d=0$ then $x\ne x'$, since a nonzero integer $v-w$ would give $|d|\ge1$ when $x=x'$. The two odd residues $3^R x,3^R x'$ modulo $2^b$ differ. Apply the common-digit argument.

Reversing the ordered pair proves both antichain statements. The logarithms here establish separation. The verifier itself uses only integer products and digit extraction.

## 2. Implementing the multipliers

Use the diagram of [Components, Sections 2–7](../PrimeFieldsAndTensorStabilizerOrders/Components.md). We give the exact interfaces and the effect of the extra factors.

* For ordinary order $h$ over $\mathbb F_{p^f}$, restrict the bilinear presentation to $\mathbb F_p$ with a loop for multiplication by the polynomial-basis field generator on each original space. This retains precisely the original rational maps. The ordinary compilation has order $(p-1)^2h$ on the consecutive format. The same construction with special-linear output has order $h$.
* For special-linear order $h$ keep the original field and use the character balancing of Section 7 of that construction. The special-linear output has order $(q-1)^2h$. The auxiliary independent diagrams used below have paired duals with equal row multiplicities, no extra columns and equal vector multiplicities in the pair. Consequently they contribute no determinant characters of their own to equations (7) there. The scalar normalization (8) on the three original maps leaves all their separate choices free.

In each case set $y$ to the indicated multiple of $h$. A polynomial $b$ with $y<2^b$ follows from the ambient matrix orders. To contribute $r\in\{2,3,5\}$ take the split coordinate algebra $k^r$ over the output field, with multiplication and a cyclic shift as a named operator. Every algebra automorphism permutes the primitive idempotents and commuting with the cycle permits exactly its powers. This works even in characteristic $r$. Use distinct named systems with their required duals, sharing only the fixed ground line. Use $u$ systems for two, $R+i$ for three and at most one for five, realizing exactly $2^u a3^R y$. The choices have polynomial total size. Unused systems can be held rigid by pinning all coordinate idempotents, with zero pin maps on active systems, if one common template is desired.

## 3. One polarity suffices

Guess $y$ in exactly $b$ bits. For every multiplier where the predicted middle bit equals the chosen polarity require a positive proof from its verifier, in fixed order with fixed padding. An incorrect $y$ requires at least one impossible proof by the antichain lemma. The true $y$ has exactly one full extension. Divide by the known factor to return $h$. The converse evaluates the exact order and keeps the unique transcript only for the desired bit.

In particular a one-sided special-linear middle-bit verifier on the union of the two special-linear output families supplies **both** orders, since the first compilation can also use special-linear output. For ordinary comparison alone, ordinary orders suffice unconditionally relative to the diagram construction. Attach the two inputs to the two idempotents of a split two-coordinate algebra, using separate spaces for each mode with the coordinate action and componentwise tensor arrows. An automorphism fixing both idempotents contributes $h_X h_Y$ choices. The swap contributes as many exactly when the inputs are equivalent. Divide the compiled ordinary order by the known scalar factor and $h_X h_Y$. This gives one or two, hence the decision and exact count. [Local verification](Local.md) states the additional hypothesis used for determinant-one comparison.

