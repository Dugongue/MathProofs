# Linear bounds for simultaneous interpolation of division values

Let $E/K$ be a finite abelian extension of number fields with group $H$ of order $n>1$. Put $h=n-1$ and $A=\widehat H\setminus\{1\}$. The following two bounds distinguish places chosen for a construction from places fixed in advance.

* At suitably chosen split places, **$2h$ fresh prime factors** suffice simultaneously for arbitrary lifts of finitely many algebraic residue prescriptions, including a common positive depth on every nontrivial frequency at any selected places. This gives the full power and subfield conclusions below with the same bound.
* At every sufficiently large split place, **$3h$ factors** suffice for every attainable unit array using factors regular modulo that place. There is an exact subgroup criterion for attainability.

Use places over distinct rational primes for simultaneous prescriptions. Both bounds are independent of the number of places and the finite precisions. Even at one place, arbitrary precision throughout an open set requires at least $h$ factors. Section 5 gives the power conclusions simultaneously for a trace vector **and its dual**, with $3h$ fresh primes.

## 1. Two families of factors

Write $z_\chi(u)=\chi(u)^{-1}$ and

$$
 V_u(t)_\chi=\frac{t-z_\chi(u)}{t-1}\qquad(\chi\in A).
$$

The omitted trivial entry is always one. A regular argument is nonzero and avoids every root of unity of order dividing $\operatorname{ord}(u)$. Work first over $\overline{\mathbf Q}$. Put $I_{u,z}(\chi)=\mathbf1_{z_\chi(u)=z}$ for $u\ne1$ and $1\ne z\in\mu_{\operatorname{ord}(u)}$.

**Choice of basis.** There are $h$ pairs $(u_i,z_i)$ for which the indicators $I_i=I_{u_i,z_i}$ are a basis over $\mathbf Q$ and

$$
 N\mathbf1=\sum_{i=1}^h k_i I_i,\qquad N\ge2,\quad k_i\in\mathbf Z_{\ge0}.
$$

Indeed the $h$ columns $(1-z_\chi(u))_{\chi\in A}$ for $u\ne1$ are independent. A vanishing linear combination vanishes also at the trivial character, hence its coefficients are zero by Fourier inversion. Each column is in the span of the indicators. To get the nonnegative relation, weight each indicator by $w_d=1-\mu(d)/\varphi(d)$ for $d=\operatorname{ord}(z)>1$, using the Möbius function. For a character of order $e>1$ the weighted sum is

$$
 \frac ne\sum_{d\mid e,\ d>1}\varphi(d)w_d=n.
$$

In any dependence among the positively weighted columns, orient the dependence to have a positive entry. Subtract the largest nonnegative rational multiple preserving all weights nonnegative. This removes at least one column. Repeat until independent, complete to a basis with zero weights and clear denominators.

**Interpolation theorem.** Use the ordered list of $h$ labels $u_i$ just chosen, followed by all $u\ne1$ once each. Fix finitely many arrays $a\in(\overline{\mathbf Q}^{\times})^A$. There is a finite normal extension of $\mathbf Q$ containing their entries and $\mu_n$ with the following property at all sufficiently large rational primes $p$ splitting completely in it. Choose any place above $p$. For arbitrary integers $d_i\ge0$, put $v=\sum_i d_i I_i$. Given any $p$-adic unit array $B$ reducing to one of the arrays $a$, the listed factors with $p$-adic unit arguments can realize

$$
 \prod V_u(t)_\chi=p^{v_\chi}B_\chi\qquad(\chi\in A).
$$

The arguments have $t-1$ a unit. In the first family $v_p(t_i-z_i)=d_i$ when $d_i>0$, and all other arguments are regular modulo $p$. In particular one may independently take $v=0$ or $v=mN\mathbf1$ for arbitrary positive integers $m$ at each place.

**Proof.** Fix the subset $J$ of indices of positive depth. In the first family, when $i\in J$, write $t_i=z_i+p^{d_i}\lambda_i$ with $\lambda_i$ a unit. Divide the factor entrywise by $p^{d_i I_i}$. Its reduction is modeled by the algebraic map

$$
 W_i(\lambda_i)_\chi=
 \begin{cases}
 \lambda_i/(z_i-1)& z_\chi(u_i)=z_i,\\
 (z_i-z_\chi(u_i))/(z_i-1)& z_\chi(u_i)\ne z_i .
 \end{cases}
$$

For $i\notin J$ use $V_{u_i}(t_i)$ itself on the regular locus. Denote the product map to the $h$-dimensional torus by $P_J$. Its logarithmic derivative columns in the variables $\log\lambda_i$ for $i\in J$ are $I_i$, where logarithmic differentiation means $\lambda_i\partial_{\lambda_i}$ followed by division by the output. For $i\notin J$ the ordinary derivatives divided by the output are

$$
 (t_i-z_\chi(u_i))^{-1}-(t_i-1)^{-1}.
$$

Multiplying each such column by $t_i-z_i$ and specializing $t_i=z_i$ gives $I_i$. Thus the determinant is generically nonzero, including when some basis weights are zero. The second family's product map $Q$ also has generically nonzero determinant. In variables $s_u=1/t_u$ at $s=0$ its derivative has the independent columns $1-z_\chi(u)$.

By the Jacobian criterion and constructibility of images, the images of the nonsingular loci contain nonempty Zariski opens $U_J$ and $U$ in the torus. Here all parameter restrictions are open and dense. For each $a$ choose a point of $U_J\cap aU^{-1}$, nonempty by irreducibility. Choose algebraic preimages in the two nonsingular loci giving product $a$. There are finitely many choices to make, even allowing every $J$. Adjoin their coordinates and take a normal closure. Outside finitely many primes these choices reduce with all unit conditions and determinants intact.

At $p$ lift the first family's chosen parameters arbitrarily within their residue classes, using the displayed substitution at positive depths. The normalized output has the prescribed reduction of $P_J$. Divide $B$ by that output. Lift the second family to this quotient by multivariate Hensel lifting, since the derivative of $Q$ is invertible modulo $p$. This proves the theorem. $\square$

For a single prescribed rational vector $v\ge0$ in the cone generated by all indicators, the same proof realizes a positive integral multiple of $v$ by choosing the basis for this vector. This cone is necessary when all $t-1$ are units, since at $p\nmid n$ each factor contributes either zero depth or a multiple of one indicator.

**Lower bound.** With fewer than $h$ arguments, for each fixed list of labels the rational coordinate functions are algebraically dependent. Multiply one nonzero relation for each of the finitely many lists. The resulting nonzero polynomial vanishes on every possible product and hence on its local closure. A polynomial vanishing on a nonempty $p$-adic open set is zero by successive univariate restriction. This lower bound allows arbitrary arguments away from the actual poles.

**Cyclic refinement.** If $H$ is cyclic, $n$ factors with the same generator label $u$ suffice in §1, even with arbitrary independent nonnegative depths at all coordinates. To see this, include the trivial coordinate with value one. Interpolate the desired entries $p^{v_\chi}B_\chi$ at $z_\chi(u)$ by a polynomial $P$ of degree below $n$ over $\mathbf Z_p$. Its reduction is modeled by one of finitely many algebraic polynomials $P_0$ coming from the residue arrays with arbitrary subsets of their entries replaced by zero. For each such template choose $c\ne0$ so that

$$
 P_0(X)+c(X^n-1)
$$

has $n$ simple nonzero roots. At the common roots of the two summands this excludes at most one $c$ per root by differentiation. Elsewhere a repeated root would be a critical point of the nonconstant rational function $P_0(X)/(X^n-1)$, so only finitely many further values are forbidden. Avoid also vanishing at zero. Include $c$ and all roots in the splitting data. The roots of $P(X)+c(X^n-1)$ now lift by Hensel to units $t_i$, none congruent to one. Since the polynomial takes value one at one it equals $\prod_i(t_i-X)/(t_i-1)$, as desired. This refinement applies to all the conclusions in §4.

## 2. Arbitrary unit targets at fixed primes

For $p\equiv1\bmod n$ let $D_p\le(\mathbf F_p^\times)^A$ be generated by $c^{I_{u,z}}$ for all allowed pairs and $c\in\mathbf F_p^\times$. Choose an identification of the roots of unity with their reductions. For every sufficiently large such $p$, a $p$-adic unit array is a product of factors regular modulo $p$ **if and only if** its reduction belongs to $D_p$. Three copies of the list of all $u\ne1$ suffice.

Necessity follows by grouping coordinates by $z_\chi(u)$. For sufficiency, let $\nu$ be the distribution on $D_p$ of one list's product with independent uniform regular arguments in $\mathbf F_p$. For each character $\rho$ of $D_p$, let $S$ consist of the labels $u$ on whose fibre subgroup $\langle c^{I_{u,z}}\rangle_{c,z}$ the character is nontrivial. Then

$$
 |\widehat\nu(\rho)|\ll_n p^{-|S|/2}.
$$

Indeed for each active label, express the characters on its individual fibres as powers of a generator of the multiplicative character group. The character of the product becomes that generator evaluated on a product of linear factors at the roots $z$ and at $1$, reducing exponents modulo $p-1$. At least one nonidentity root has exponent strictly between zero and $p-1$. The multiplicative Weil bound with at most $n$ distinct roots, followed by omission of boundedly many points and normalization, gives $O_n(p^{-1/2})$ for that label. See R. Lidl and H. Niederreiter, *Finite Fields*, second edition, Theorem 5.41.

There are $O_n(p^{|S|})$ characters with active set contained in $S$. Indeed the inactive indicators have rational rank at least $h-|S|$ by the independent columns $1-z_\chi(u)$. Their image on multiplicative parameters has size $\gg_n(p-1)^{h-|S|}$ by Smith normal form, since each nonzero invariant factor costs at most its absolute value. The desired count is the index of this image in $D_p$. Only the trivial character has empty active set.

Consequently Fourier inversion gives, uniformly in the target $b\in D_p$,

$$
 \nu^{*3}(b)=\frac{1+O_n(p^{-1/2})}{|D_p|},
 \qquad \nu^{*2}(b)\ll_n |D_p|^{-1}.
$$

The first list has singular derivative with probability $O_n(1/p)$ by the nonzero determinant for $Q$ after clearing denominators and the polynomial zero bound. Conditioning on that list, the second estimate bounds the contribution of this event to the triple probability by $O_n(1/(p|D_p|))$. Thus each target admits a nonsingular first list, which lifts to arbitrary precision as before. $\square$

## 3. Passing to actual division values

Use the identity-class value $x=V_{m,S_*,1}(1)$ in the ray field $L=K(m,S_*)$ including all real places, with $E\subseteq L$. We use the normal basis and Fourier formulas of W. Howe, G. Huffman, J. Kohlmeyer and L. Kruer, [*Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1), (27), (37), (41) and Proposition 5.1. Put

$$
 b^{(0)}=\operatorname{Tr}_{L/E}(x)/\operatorname{Tr}_{L/K}(x),\qquad
 r_\chi(b)=\sum_{g\in H}\chi(g)^{-1}g(b).
$$

These resolvents are nonzero by normality and coset summation, and $r_1=1$. Appending a fresh prime $\mathfrak q$ of arithmetic Frobenius $u$ in $E/K$ multiplies each such resolvent by $V_u(N\mathfrak q)_\chi$. Indeed trace retains the inflated Fourier frequencies, and the trivial Fourier factor is unchanged in the normalized expansion.

Apply §1 to desired resolvent arrays after division by $r_\chi(b^{(0)})$, including these fixed constants in the splitting data. Enlarge that data by a normal closure of $E$. At any finite number of distinct sufficiently large completely split test primes prescribe the arguments to arbitrary finite precision. Combine by the Chinese remainder theorem at each position. For the product $M$ of the test prime powers, the intersection of the normal closure of $E$ with $\mathbf Q(\mu_M)$ is trivial, since inertia at the test primes generates the cyclotomic group and the intersection is unramified there. Hence Chebotarev supplies distinct primes of $K$ with the prescribed Frobenius and unit norm class at each position, avoiding any finite set. This also realizes §2 at split primes with its list of labels.

Write $x'$ for the new value and $L'$ for its ray field. The change on the entire complex orbit can be made uniformly arbitrarily small by taking all norms large. Indeed the cited Fourier expansion has absolutely summable level-independent coefficients multiplied by Euler products. The old factors from $m$ are uniformly bounded and the bounded number of new factors tend uniformly to one. New characters have conductor divisible by a fresh prime, so their contribution lies in an absolutely summable tail. The house estimate of [Deforming every embedding](Absolute.md) proves this approximation on every lift of every original conjugate, simultaneously over every embedding of $K$.

## 4. Simultaneous power consequences at cost $2(n-1)$

Put $b=\operatorname{Tr}_{L'/E}(x')/\operatorname{Tr}_{L'/K}(x')$ and $b_T=\operatorname{Tr}_{E/T}(b)$. Call an element good if it and its trace-pairing normal-basis dual are completely normal over $K$, meaning normal over every intermediate field. One choice of the fresh primes achieves all the following conclusions. In each assertion of goodness we can also **recompute the dual over any intermediate base** and require complete normality over that base.

1. For every $T$, all nonzero integral powers of $b_T$ and of its dual are good.
2. For every nonempty collection of distinct $T$ with compositum $W$, put $G=\operatorname{Gal}(W/K)$ and let $X\subseteq\widehat G$ be the union of the inflated character groups. Write characters additively and put $s=\min\{j\ge1:jX=\widehat G\}$. Positive powers of $\sum_T b_T$ are normal exactly from $s$ onwards, when they are good. All negative powers are good.
3. All nonzero integral powers of $\prod_T b_T$ are good. Independent positive exponents also give good products. Independent nonzero signed exponents work whenever each negatively powered field is not contained in the compositum of the others.

**Proof.** Use normalized Fourier coefficients on $G$. Nonvanishing of all coefficients tests normality by diagonalization of the embedding matrix. For complete normality one needs nonzero sums over every set of characters extending a given character of a subgroup, by restriction. The dual coefficients are $1/(|G|^2\widehat b(-\chi))$ for a vector $b$ on $G$, by the trace pairing. Thus one also tests reciprocal sums. A unique coordinate of least valuation suffices for goodness. Translate it to the identity and scale locally to reduce to the identity delta. The dual reduces likewise after reciprocal scaling, since it is convolution inversion followed by index reversal. All subgroup embedding matrices are then invertible. Translation preserves goodness by commutativity.

At one test prime prescribe the coordinates of $b$ modulo $p^{2M_0}$ to be $p^{j_g}$ for $g\ne1$, with distinct $M_0<j_g<2M_0$ and $M_0>n$, adjusting the identity entry for trace one. All $r_\chi$ reduce to one. Coset sums preserve the distinct valuations on every quotient, and the dual has the same valuations up to reversal by expanding the convolution inverse to first order modulo $p^{2M_0}$. This proves 1 and the independent positive product conclusion by unique dominance.

At a second prime prescribe $r_\chi(b)\equiv p^N/n\bmod p^{N+1}$ off the trivial character by §1. Then $n_T b_T=1+p^N V_T$, where $n_T=[T:K]$ and $V_T$ has Fourier support on the nontrivial characters of $T$, with coefficients $1/n$ modulo $p$ there. Dividing the sum by $\sum_T1/n_T$ gives $1+p^N V$ with coefficients of $V$ reducing on $X\setminus\{0\}$ to fixed positive rationals and zero elsewhere. For $\ell=\ell(\chi)$ the shortest length in $X$ giving $\chi$, including length zero at zero, the coefficient of its $a$th power for $a\ge s$ or $a<0$ is

$$
 p^{N\ell}\binom a\ell(c_\chi+O(p))
$$

with $c_\chi$ a fixed positive rational by convolution. Indeed shorter terms vanish and the binomial ratio at degree $k>\ell$ loses at most $v_p(k!)\le k-\ell$ for $p>s+2$. This also controls the convergent negative series. The displayed scalar valuations increase strictly with $\ell$. Thus shortest lengths govern each extension sum, longest lengths each reciprocal sum. At tied lengths positivity excludes cancellation outside finitely many primes, chosen in advance across all collections and subgroups. For positive $a<s$ the support lies in $aX$, proving the converse.

For common powers of the product, after scaling, the analogous leading term is $(p^N a)^\ell(c'_\chi+O(p))$ with $c'_\chi$ positive rational. Minimal representations use distinct fields because two characters from a single field combine there. Every term at degree $k>\ell$ uses at least $\ell$ active fields for the same reason, providing at least $\ell$ numerator factors $a$ and losing at most $v_p(k!)$ through denominators. The same comparison applies.

Finally use a separate prime per allowed sign pattern and collection with negative exponents. For each negative $T$ let $J_T$ be the nontrivial image on $T$ of the subgroup fixing all other fields. On $\operatorname{Gal}(T/K)$ choose a rational vector with identity entry zero, $J_T$-coset sums equal to the identity delta on the quotient, every other entry nonzero and every resolvent nonzero. Each required entry can be nonzero by varying two entries in its coset, or by a point mass in the identity coset away from the identity. Such a point mass also witnesses nonvanishing of every resolvent. Avoid finitely many proper affine subspaces over $\mathbf Q$.

Change the identity entry to $p$ and subtract $p$ at one other member of $J_T$. Starting with the identity delta on $H$, add each negative field's difference from its delta by inflation divided by $[E:T]$. Each correction traces to zero on every other specified field by the coset sums. Their Fourier supports are disjoint, since a correction is supported on characters of its own field occurring in none of the other fields. Thus every resolvent reduces to a fixed nonzero algebraic number outside finitely many primes. Prescribe this vector modulo $p^2$. At the identity each negative factor has valuation one and each positive factor is a unit. Away from the identity in $G$ at least one field moves and the signed product has strictly larger valuation. This proves 3.

For the assertion about changing bases restrict to any subgroup $J$ of $G$. In the distinct-valuation argument the valuations remain distinct. In the sign-pattern argument the identity still dominates. In the length arguments the Fourier coefficient at $\psi\in\widehat J$ is the sum over all extensions of $\psi$. It has the same displayed leading form with length replaced by the minimum length among these extensions and leading constant the sum of the positive constants at this minimum. The identical comparison of shortest and longest lengths thus works for all further restrictions and their reciprocal tests. Avoid the finitely many additional prime divisors of the resulting rational constants and sums.

All test prescriptions have either depth zero or the single simultaneous depth $N$, with finitely many algebraic leading arrays independent of the test primes. Choosing the splitting data first therefore implements them all by §3 with the same $2h$ fresh primes. $\square$

## 5. Sharp power thresholds on both sides

**Theorem.** At most $3(n-1)$ fresh primes suffice for all conclusions of §4 simultaneously for $(b_T)_T$ and for $(b_T^\vee)_T$. In the cyclic case $n+1$ suffice. In either case one may include any finite list of additional unit prescriptions of the type in §1, at separate test primes chosen in the construction.

**Proof.** Duality commutes with trace because $r_\chi(b^\vee)=1/r_{\chi^{-1}}(b)$ and tracing keeps precisely the inflated resolvents. Thus the dual prescriptions of §4 require either unit arrays or a common **negative** depth $-N$ in the original nontrivial coordinates. We are free to increase $N$ by taking integral multiples.

Take three lists of $h$ labels each. The first two are the basis list and the list of all $u\ne1$ in §1. To specify the third put
$$
D=\sum_{u\ne1}\sum_{z\ne1}I_{u,z},
$$
where $z$ ranges over the allowed roots for $u$. For a sufficiently large integer $R$, $RD-N\mathbf1$ belongs to the rational cone of the indicators. Indeed subtract from each weight $R$ the weight $Nw_{\operatorname{ord}(z)}/n$ of the nonnegative relation in §1. Reduce to independent columns as there, complete to a basis, and multiply $R,N$ by the same integer so that the resulting basis coefficients are nonnegative integers. This maintains the first basis representation of $N\mathbf1$. Use the labels of this new basis as the third list.

At primes requiring zero or positive depth take fixed algebraic regular arguments on the third list and absorb their outputs into the targets for the first two lists. At primes requiring negative depth take $t=1+p^R$ on the second list. Its product has vector of valuations $-RD$, and after removal of those powers of $p$ its unit part reduces to a fixed algebraic array. Indeed a coordinate at $z\ne1$ contributes $p^{-R}(1-z+p^R)$ and one at $z=1$ contributes one.

Use the third list for the correcting depths $RD-N\mathbf1$ and the first list for regular lifting. The proof of §1 works in this order. The third list gives the dominant map $P_J$ for its own basis. The regular first list has generically invertible differential by the very same basis argument with $J=\varnothing$. Hence the open-image intersection and Hensel argument realize the required units. The splitting data involve only finitely many algebraic arrays, including those for the added unit tests. Actual prime norms can approximate the pole arguments to any needed precision, since $t-1$ is nonzero and the rational maps are continuous at the prescribed arguments. Apply §3.

For a cyclic group add a single generator label to the $n$ positions of the cyclic refinement. Use $1+p^N$ at negative-depth tests, which supplies exactly depth $-N$ in every nontrivial coordinate. Use a fixed regular argument elsewhere. The remaining depths are nonnegative and the refinement applies. $\square$
