# Short integer relations in the Heilbronn triangle construction

Let $\Delta(n)$ be the largest possible minimum area of a triangle on three distinct points among $n$ points of the closed unit square.

**Theorem.** For every real $\eta<2/3913$ there is a constant $c_\eta>0$ such that for all sufficiently large $n$,

$$
\Delta(n)\ge c_\eta n^{-2+\eta}.
$$

In particular $\eta=1/1957$ works. This is a proposed lower bound for independent review. The asymptotic order remains undetermined.

We follow the power improvement of OpenAI, the slab cap of Blinov, and [Niedbala Giraudin's composite modulus construction](https://hexagonmath.org/pdf/2611.00095v1), abbreviated NG below. We use the digit choices of André Röhrig and the ordering of Manan Gupta, as recorded with Petersen's and 4latte's related improvements in the *Optimization Problems* table of constants, entry 103a, *Heilbronn triangle saving exponent*. Its entry Gup26H, *A 188-position design for the Heilbronn triangle construction*, dated 15 December 2026, lists a bound $1/5618$ for the supremum from Gupta's design.

We spend two more digit positions to encode a label by the ratio of two entries at both primes of the main modulus. The key change is in counting singular matrices. A short determinant forces a label repetition. This leaves only two independent labels in the first two rows. For a short integer relation this restricts its possible coefficients, while randomness in the third row bounds its probability. Averaging **before** summing these relations reduces both the necessary slab restriction and the size of the auxiliary prime.

## The polynomial column

Take a sufficiently large prime $r$, $F=\mathbb F_r$ and $K=\mathbb F_{r^3}$. Fix a power basis $1,\theta,\theta^2$ with coordinate maps $c_i$. Write $N$ and $\operatorname{Tr}$ for norm and trace to $F$. For $x\in K^\times$ define three ordinary rows using

$$
P_1(X,u)=X^2-u-Xu^2,\quad
P_2(X,u)=X^2+u+u^3-Xu^4,\quad
P_3(X,u)=X^2+u-u^3+Xu^4.
$$

Use $(e_1,e_2,e_3)=(2,1,0)$ and $(d_1,d_2,d_3)=(0,10,0)$. In row $j$ take every term $Z t^a$ of

$$
N(x)^{-2}x^{e_j r^2} P_j(x,t)P_j(x^r,t^6)
$$

and replace it, linearly over $F$, by

$$
t^{a+d_j}
\begin{cases}
\sum_{i=0}^2 c_i(Z)t^{36i} & j=1,3,\\
\sum_{s=0}^4\operatorname{Tr}(\theta^s Z)t^{36(4-s)}&j=2.
\end{cases}
$$

The row degrees are at most $86,182,100$. The first row has constant coefficient one. Allow three arbitrary additional coefficients at degrees $0,1,2$ in row two. Denote the column by $R(x)$.

Set $H=189$, $k=H+1$, and $V(x,y,z)=(y-x)(z-x)(z-y)$. We have

$$
[t^H]\det(R(x),R(y),R(z))
=
\frac{-3 N(V(x,y,z))}{N(x)^2N(y)^2N(z)^2}.
\tag{1}
$$

Indeed the added terms can reach only $86+100+2=188$. Write $A,D$ for the sums of the chosen exponents of $u$ in the first and second factors $P_j$ respectively, over the three rows. They belong to $[0,10]$. For coordinate indices $i,l$ and trace index $s$, the required equation is

$$
(A-5)+6(D-5)+36(i+l-s)=0.
$$

Twice reducing modulo six gives $A=D=5$, then $i+l=s$. Summing these coordinates takes the trace of the product of the three field values by bilinearity of multiplication. Direct multiplication gives

$$
[u^5]P_1(x,u)P_2(y,u)P_3(z,u)=V(x,y,z).
$$

The two low factors therefore give $V(x,y,z)V(x^r,y^r,z^r)$, invariant under permutations of labels. The alternating sum of the remaining factor $x^{2r^2}y^{r^2}$ gives $-V(x^{r^2},y^{r^2},z^{r^2})$. Applying the trace to a base field element multiplies by three. This proves (1).

## Two deterministic entries and one randomized entry

Put

$$
M=4800 k^2 r^3,\qquad 600 k^2 r^2 M<b\le1200 k^2 r^2 M,\qquad
B=rb,\quad h=rB^H,\quad \tau=\lfloor B^H/2\rfloor ,
$$

where $b$ is prime, available by Bertrand's postulate. In particular $M^2\ge4B$, $rM<b$ and $B\asymp r^6$. Represent all coefficients of $R(x)$ through degree $H$ by integers in $[0,r-1]$.

For the first two rows write $a_x,f_x$ for their evaluations at $B$. Fix a bijection $x\mapsto n_x$ onto $\{1,\ldots,r^3-1\}$. Choose the three free digits of the second row so that

$$
f_x\equiv n_x a_x\pmod {r^3}.
$$

This is triangular since $B^j/r^j=b^j$ is a unit modulo $r$. The first entry is one modulo $B$. Hence the second entry modulo $r$ has fibers of size at most $r^2$.

**Separation.** For distinct $x,z$,

$$
\gcd(h,a_x f_z-a_z f_x)\mid B^2. \tag{2}
$$

The minor is nonzero modulo $r^3$ by construction. If it vanished modulo $b^3$, its three low coefficients as a polynomial in $B$ would vanish as integers. Indeed each has absolute value at most $6r^2<b$ and one can successively reduce modulo $b$, divide by $B$ and continue since $b\nmid r$. This would force vanishing modulo $r^3$ too.

Choose $x$ uniformly among nonzero labels. In row three independently add $rm_j$ to each digit $j$ with $m_j$ uniform in $\{0,\ldots,M-1\}$. Evaluate at $B$ and reduce the three entries modulo $h$. Call the resulting column a source column. Take three independent source columns as a matrix $C$. Write $J$ for the event that $\det C$ has a representative in $[-\tau,\tau]$ modulo $h$.

**Repetition.** The event $J$ implies a repeated label. In the determinant polynomial over the integers, each coefficient is bounded in absolute value by $6k^2r^3M$ since two positions determine the third for each permutation. The total contribution from degrees below $H$ is less than $B^H/50$ in absolute value. The contribution starting at degree $H$, divided by $B^H$, is nonzero modulo $r$ for distinct labels by (1). The last property survives addition of any multiple of $h$, which proves the assertion.

## Two probability bounds

Use the notation of NG, Lemma 3.2. The two local Smith forms modulo $r^{H+1}, b^H$ have first divisor one by the pivot $a_x$. Let $D,E$ be the respective products of the middle and last divisors, valued up to the full local modulus. Thus $D\mid E\mid h$. Let $\Lambda$ be the lattice of integer row vectors in the row span of $C$ modulo $h$. It has index $I=DE$ and contains $E\mathbb Z^3$. For a primitive integer vector $v$ define $g=g(v)$ by $\Lambda\cdot v=g\mathbb Z$. Then $g\mid E$, and for $d\mid h$ we have $d\mid g$ exactly when $Cv=0\bmod d$.

For clarity, in the local Smith description the row span is taken after an invertible change of ambient coordinates. In these coordinates the last two entries must be multiples of their respective divisors. This gives the index and inclusion above by the Chinese remainder theorem. The image of $\Lambda$ modulo $h$ is the full row span, giving the test by $Cv$. The divisibility $g\mid E$ follows by primitivity.

We use

$$
\mathbb E[D\mathbf{1}_J]\ll r^{-3},\qquad
\Pr\big(\{d\mid g(v)\}\mid\text{fixed labels}\big)\ll\sqrt{r/d}.
\tag{3}
$$

In the second expression the event is divisibility by $d$, conditional on all three labels. To see this, write $d=r^i b^j$. One coefficient of $v$ is a unit modulo $b$. Vanishing of the bottom product modulo $b^j$ fixes the first $j$ random digits of that column successively, conditional on the other digits up to those positions. Each digit is less than $b$ and the corresponding place after division by $b^u$ is $r^u$, a unit. The probability is at most $M^{-j}$. Reveal all columns through position $j-1$. For depths $t+1$ at $r$ with $j+1\le t<i$, choose a column with coefficient prime to $r$. At position $t-1$ its fresh random variable enters with coefficient $r^t b^{t-1}$ times that component of $v$. All later random terms vanish at this depth. Thus each such test costs $1/r$ since $r\mid M$. The resulting bound $M^{-j}r^{-\max(i-j-1,0)}$ is at most $\sqrt{r/d}$.

For $d\mid D$ all two-by-two minors must vanish modulo $d$. Conditional on the first column this determines both other bottom entries modulo $d$ using the unit pivot. By independence after conditioning, the same argument gives $M^{-2j}r^{-2\max(i-j-1,0)}$. For $i>0$ it also requires agreement of the three $n_x$ modulo $r$. Using $D\le\sum_{d\mid D}d$ gives a conditional expectation bounded by $O(1)$ plus $O(r)$ times the indicator of that agreement. Indeed the $i=0$ terms sum to at most $\sum_j(b/M^2)^j$, and the $i>0$ terms to at most $3r\sum_j(B/M^2)^j$. Label repetition has probability $O(r^{-3})$ and repetition with agreement has probability $O(r^{-4})$. This proves (3).

## The shorter range of normals

Set $T=r B^6$. Use Euclidean norm for integer vectors. For every dyadic shell $Y\le |v|<2Y$ with $Y\ge T$, summing over primitive $v$ with all coordinates and their sum nonzero, we claim

$$
\mathbb E\left[\mathbf{1}_J\frac{D}{I}\sum_v g(v)^3\right]\ll Y^3r^{-3}. \tag{4}
$$

For the portion $g\le Y$, fix the matrix. For $d\mid E$, the fraction of residues modulo $d$ satisfying $Cv=0$ is $\gcd(d,D)/d^2$ by Smith form. When $d\le Y$ the number in the shell is at most a constant times this fraction times $Y^3$. Summing with weight $d^3$ gives $O(Y^3 I)$, since $d\gcd(d,D)\le ED$ and the number of divisors of $h$ is bounded independently of $r$. Apply the first part of (3).

For $g>Y$ fix the labels. We may assume there is a repetition. If all labels agree, $g$ divides $v_1+v_2+v_3$. When this sum is nonzero we have $g\le 4Y$ and the preceding residue count still works with a constant factor. The exclusion of zero coordinate sum is automatic in the application to affinely independent residues below.

Otherwise take labels $x,x,z$ with $x\ne z$, relabeling columns as needed. For $d=g>Y$ the first two rows imply

$$
a_x(v_1+v_2)+a_z v_3=0\bmod d,\qquad
d\mid (a_x f_z-a_z f_x)v_3.
$$

As $v_3\ne0$, (2) gives $d\le 2YB^2$ and at most $4YB^2/d$ possible values for $v_3$. Each fixes the sum of the first two coordinates modulo $d$, leaving only $O(Y)$ pairs. These restrictions involve the deterministic rows alone. Also $Dg^3/I=g^3/E\le g^2$. By the second bound of (3) the conditional expectation for a given $d$ is at most

$$
O\left(\frac{Y^2 B^2}{d}\,d^2\sqrt{r/d}\right)
=O(Y^{5/2}B^3\sqrt r)=O(Y^3).
$$

Summing over the bounded number of divisors and paying for the repetition proves (4) with the stated exclusion.

For **every** fixed primitive $v$, with no exclusion, we also have

$$
\mathbb E[\mathbf{1}_J Dg^3/I]\ll r^{-3}\sqrt r\,h^{3/2}.\tag{5}
$$

Indeed for each fixed triple of labels with a repetition, sum $d^2\sqrt{r/d}$ over $d\mid h$ by (3). Then multiply by the $O(r^{-3})$ probability of a repetition.

## A smaller auxiliary modulus

Write $P=\sqrt r\,h^{3/2}$. Take a prime $P T^4<q\le2PT^4$ by Bertrand's postulate. Set $X=hq$. We use the slab cap as in NG, Section 4, with relation parameter $2T$ in place of $2h$. We record its construction to specify the dependencies.

Take $w=\lfloor q/(4000T^2)\rfloor$, a nonsquare $\nu$ in $\mathbb F_q$, and

$$
S=\{(x,y,x^2-\nu y^2):0\le x<w,\ y\in\mathbb F_q\}.
$$

Its size $s$ satisfies $s\asymp q^2/T^2$. Every line meets it at most twice by the anisotropic leading form. Translate by a uniform vector $a$ subject to $\|m a_1\|_q>6Tw$ for $1\le m\le6T$, where $\|\cdot\|_q$ is least absolute residue. This condition has probability at least $1/2$ since a union bound costs at most $6T(12Tw+1)/q$. Then apply a uniform invertible linear map over $\mathbb F_q$ to obtain $U$. It excludes zero and excludes any relation with primitive integer coefficients $v$ of norm at most $2T$ between three distinct elements. Indeed for nonzero coordinate sum the first coordinate before linear transformation violates the translation condition. For zero sum, affine independence applies.

For any integer matrix $A$ of three columns write

$$
W(A)=(q^3/s)^3\Pr(\text{all three columns modulo }q\text{ lie in }U).
$$

For affinely independent residues the weight is $O(1)$. It is $O(qT^2)$ for rank at least two modulo $q$ and $O((qT^2)^2)$ in general. To see this, ignore the translation restriction at cost two. A uniform affine transformation is transitive on ordered affinely independent triples, distinct pairs and individual points. Apply these bounds to the largest available affinely independent subset. A positive weight requires either affine independence or an equal pair.

In addition to the shared choice of $U$, choose a shared uniform $G\in\mathrm{SL}_3(\mathbb Z/h\mathbb Z)$ independently. For each source column $c$ choose independently a uniform element of $U$ and take the unique lift of this element modulo $q$ and $Gc$ modulo $h$ into

$$
\mathcal B=([0,X)^2\times[X,2X))\cap\mathbb Z^3 .
$$

Project a lift to the square by dividing its first two entries by its third.

**Coincident projections.** Given the shared choices, each ray from the origin has mass at most $2/(s M^H)$. Indeed its primitive integer direction gives a line modulo $q$ with at most two allowed elements. Along the ray and for a fixed label, the first coordinate after applying $G^{-1}$ modulo $h$ must equal $a_x$. As $a_x$ is a unit, the scalar multiplying the primitive direction is determined modulo $h$ if a lift exists. Thus the entire residue is determined modulo $h$, fixing the first $H$ randomized digits by reduction modulo $b^H$. This gives the asserted bound after averaging over labels.

## Weighted count of triples

Fix the source matrix $C$. As in NG, Lemma 3.2, the image under $G$ is uniform on an orbit of size $\gg h^8/(D^3E^2)$. Here is a verification. Work locally modulo $p^a$ and write the Smith diagonal as $1,p^u,p^w$. Invertible changes of rows and columns preserve the orbit size since the special linear group is normal. The local special linear group has order $p^{8a}(1-p^{-2})(1-p^{-3})$ by counting bases modulo $p$, lifting entries and dividing by the number of units. A stabilizer must fix the first basis vector and its second column must equal the second basis vector modulo $p^{a-u}$, leaving at most $p^{3u}$ choices. With these fixed, the last column is prescribed modulo $p^{a-w}$. The determinant equation leaves at most $p^{2w}$ choices because at least one cofactor in that column must be a unit. Multiplying the two orbit bounds gives the claim.

Each matrix $A$ with columns in $\mathcal B$ and reduction modulo $h$ in that orbit has conditional probability

$$
\frac{W(A)}{q^9|\mathcal O_C|}
\ll \frac{h D^3 E^2}{X^9} W(A).
$$

Its rows lie in $\Lambda$, and $\det A\equiv\det C\bmod h$. The event $|\det A|\le\tau$ requires $J$ and fixes at most one value of the determinant.

For nonzero determinant of magnitude at most $\tau$, the weight is $O(1)$ since $\tau<q$. We will show below that for each such prescribed determinant and every $\epsilon>0$ the number of matrices with rows in $\Lambda$ of lengths at most $4X$ is

$$
O_\epsilon(r^\epsilon X^6/I^2). \tag{6}
$$

This slightly weaker version of the nonzero count used in NG, Proposition 5.1, suffices. As $D^3E^2/I^2=D$, (3) then gives probability $O_\epsilon(r^\epsilon h/(X^3r^3))$ after averaging.

Suppose now $\det A=0$ with pairwise distinct projections. Its rows have rank two. A primitive right null vector $v$ has all components nonzero and $|v|\ll X^2$ by the cross product. In the shell $Y\le |v|<2Y$ the plane lattice $\Lambda_v=\Lambda\cap v^\perp$ has covolume $I|v|/g$ by the layer spacing $g/|v|$. For a sublattice of index $m$ in this plane lattice, the number of spanning triples of rows of length at most $4X$ is

$$
\ll \frac{X^6 g^3}{m^3 I^3 Y^3}.
$$

Indeed if two independent rows fit in the ball, the planar lattice has a basis of length $O(X)$ by taking a shortest vector and reducing the second basis vector along it. Counting fundamental parallelograms touching the ball bounds the row count by the ball area up to a constant divided by the covolume. Otherwise there is no spanning triple. Reduction of $\Lambda_v$ maps onto the whole plane perpendicular to $v$ modulo $q$ since $E$ is a unit there and $v$ is primitive.

Multiply the count by the orbit probability bound, and average with the factor $\mathbf{1}_J$. After removing a common factor $h/X^3$, each shell costs at most a constant times the sum over its normals of

$$
\frac{1}{Y^3}
\mathbb E[\mathbf{1}_J D g^3/I]\cdot \frac{\text{weight bound}}{m^3}.
\tag{7}
$$

We show this is $O(r^{-3})$ for each of the following classes.

* **Affinely independent residues.** Here $Y>T$ and the coordinate sum of $v$ cannot be zero, since $v$ remains nonzero modulo $q$. Take $m=1$ and use (4).
* **Equal residues in positions $i,j$ and $v$ modulo $q$ outside the line spanned by $e_i-e_j$.** The equality imposes an independent linear constraint on each row, giving $m=q$. There are $O(Y^3)$ normals. By (5), after removing $r^{-3}$ the cost is $O(P q^{-3}(qT^2)^2)=O(1)$.
* **Equal residues in positions $i,j$ and $v$ on that line modulo $q$.** The remaining component of $v$ is a nonzero multiple of $q$, so $Y>q/2$. There are $O(Y^3/q^2)$ possible normals by the two congruences. At rank at least two modulo $q$ use $m=1$. By (5) the cost after removing $r^{-3}$ is $O(P q^{-2} qT^2)=O(1)$. At rank at most one all rows lie on one of the $q+1$ lines in the residue plane. Each choice gives a sublattice of index $q$. The cost is $O(P q^{-2}(q+1)q^{-3}(qT^2)^2)=O(1)$.

There are $O(\log(2X))$ shells. Thus including both determinant cases, for every fixed $\epsilon>0$,

$$
\Pr(|\det A|\le\tau,\ \text{pairwise distinct projections})
\ll_\epsilon r^\epsilon\frac{h}{X^3r^3}.
$$

## Verification of the nonzero count

Fix a nonzero integer $t$ with $|t|\le\tau$. For the first two rows take a primitive normal $v$ as above, now without any coordinate restrictions. Let $J_v=I|v|/g$ be the plane covolume. The cross product of these rows is $\pm l J_v v/|v|$, where $l$ is a positive integer. Dotting with the third row shows that $l$ divides $|t|$, since $I/g$ is integral. In particular $|v|\le 16X^2g/I$.

For fixed $v,l$ we claim at most $O(d(l)X^2/J_v)$ choices for the ordered first two rows, with $d$ the divisor function. Let $\lambda$ be the shortest nonzero length in the plane lattice. We may assume two independent rows fit, so $J_v\le 4X\lambda$ by pairing a shortest vector with an independent row. Write the first row as $u$ times a primitive plane lattice vector $a$ with $u>0$. Necessarily $u\mid l$. For either sign the second row is constrained to a translate of $\mathbb Za$, leaving $O(X/|a|)$ choices. Summing over primitive $a$ of length at most $4X$ costs

$$
O(X/\lambda+X^2/J_v)=O(X^2/J_v).
$$

Indeed the vectors below the second successive minimum are confined to one line with at most two primitive vectors. In each dyadic ball of radius $R$ reaching that minimum the lattice point bound is $O(R^2/J_v)$ by the planar basis argument above. Summation with weight $X/R$ gives the claim. For a fixed pair of rows, the third row lies on a translate of the plane lattice, with $O(X^2/J_v)$ options by the same argument.

The divisor factors for $l$ and $|t|$ cost $r^{o(1)}$ since $|t|\le h=r^{O(1)}$. This follows for instance by bounding $a+1\le p^{\delta a}$ for large primes and absorbing constants for the finitely many smaller primes, with arbitrary $\delta>0$. It remains to bound the sum of $g^2/|v|^2$ by $O(X^2)$, since the other factor is $X^4/I^2$.

On shells $Y<h$, the trivial estimate gives a sum $O(h^3)=O(X^2)$ in total. For $Y\ge h$ fix a divisor $g$ of $E$. The residue bound from (4), which in this range requires no coordinate restrictions, counts at most $O(Y^3\gcd(g,D)/g^2)$ vectors with this value. The shell contributes $O(YD)$, and the largest possible radius is at most $16X^2 g/I$. Summing the geometric progression costs $O(X^2 gD/I)=O(X^2)$ per divisor. The number of divisors of $E$ is bounded independently of $r$. This proves (6).

## Deletion and the exponent

The powers of $r$ up to constant factors follow from the definitions.

| Quantity | $B$ | $h$ | $\tau$ | $T$ | $P$ | $q$ | $X$ | $s$ | $M^H$ |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Exponent | 6 | 1135 | 1134 | 37 | 1703 | 1851 | 2986 | 3628 | 567 |

Choose $0<\gamma<1$, take $0<\epsilon<2-2\gamma$, and draw $2m$ columns with $m=\lfloor r^\gamma\sqrt{X^3/\tau}\rfloor\asymp r^{3912+\gamma}$. The expected number of coincident pairs plus triples with distinct projections and determinant at most $\tau$ in absolute value, divided by $m$, is

$$
O_\epsilon\left(\frac{m}{sM^H}+m^2r^\epsilon\frac{h}{X^3r^3}\right)
=O_\epsilon\left(r^{\gamma-283}+r^{2\gamma-2+\epsilon}\right)=o(1).
$$

Delete one index per offending pair or triple in a realization having fewer than $m$ such events. Retain $m$ indices. Their triangles have area greater than $\tau/(16X^3)$ by the area formula $|\det A|/(2w_1w_2w_3)$ for heights $w_1,w_2,w_3$ and the upper bound $2X$ on each height. Consequently $m^2\Delta(m)\gg r^{2\gamma}$. For any sufficiently large $n$ choose a prime $r$ between $(n/c)^{1/(3912+\gamma)}$ and twice that number, with $c$ the lower comparison constant for $m$. Then $n\le m\ll n$. Taking an $n$-point subset gives saving $2\gamma/(3912+\gamma)$. Letting $\gamma$ approach one proves the theorem.

## Exact checks

The companion program verifies the integer polynomial identity for one low digit, all possible degree sums, the control separation on every distinct pair of labels in $\mathbb F_{125}^\times$, the determinant coefficient on 500 sampled triples in that field, and the exponent arithmetic. The probability estimates and the lattice arguments use the proofs above.

[Back to overview](README.md)
