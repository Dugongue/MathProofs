# Simultaneous test of the four arguments

The [parity construction](Model.md) can meet the pointwise conclusions of the other three arguments at the same target. This matters because separate examples defeating different tests need not defeat their combination.

Fix any sufficiently large even $n$. Use one realization of the random set $\mathcal P_n$ from that construction. All first labels lie in $[n/4,3n/4]$. All complements, all their prime factors, and the product sequences used in the tests remain ordinary integers with their actual factorizations. Put $L=\log n$, $B_n=\mathfrak S(n)n/L^2$ and $g(d)=\prod_{r\mid d,\ r>2}(r-1)/(r-2)$ over primes.

**Proposition.** The realization can be chosen so that it has no prime complement, satisfies Theorem 2 of [the model](Model.md), and also has the following properties.

* The [cubic estimate](Cubic.md), including its uniform bound at all real frequencies, holds with $p$ ranging over these labels and some absolute positive constants.
* Both rows of the [bilinear excess table](Bilinear.md) hold for the labels, for individual columns and for rectangles. Even restricting the passing indices to $k=2$ suffices. In these tests the condition on $n-uv$ is membership in $\mathcal P_n$. The factors of $uv$ still have to be prime.
* The every-target conclusion of [the progression theorem](Overlap.md) holds with these labels, with $R=0$. The fraction $C/S$ in fact has order $\delta^3$ on almost all the indicated classes and moduli for $\delta=L^{-1/4}$.

We do not require a common substitute set for different targets. This proposition concerns the stated pointwise tests. The almost-all assertion about actual primes in the progression theorem uses the same primes as the target varies.

## 1. Prescribed small divisors

Write $z=\exp(L^{1/8})$ and $V=\prod_{r\le z}(1-1/r)$. Recall that labels $p$ with even $\Omega(n-p)$ and no prime factors $\le z$ are sampled independently with probability $2/(V\log p)$. All other labels are absent.

We first record an elementary consequence of [Bombieri–Vinogradov](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11). Fix $w\le n^{1/2}$ with $(n,w)$ having no prime divisor $\le z$. Take a central interval $I$ of length $H\ge n/L^A$, a modulus $d\le L^A$ coprime to $w$, and an admissible class $b$, meaning $(b(n-b),d)=1$. For $\Omega(w)$ odd, the expected count of primes $u$ with $p=n-wu\in I\cap\mathcal P_n$ and $p\equiv b\bmod d$ is
$$
(2+o(1))\frac{\mathfrak S(ndw)}{\varphi(d)L}\,
\frac{H}{w\log(n/w)}. \tag{1}
$$
This is uniform in these parameters. For an even $\Omega(w)$ the count is zero.

Indeed the restriction on $u$ modulo $d$ is reduced. At each prime $r\le z$ dividing $ndw$, the exclusion $r\nmid p$ follows automatically from admissibility, the hypothesis on $(n,w)$ and $u>z$. At each other such prime it removes one reduced class. Use the adjacent Bonferroni bounds at orders $s=2\lceil L^{1/10}\rceil$ and $s+1$ as in the model proof. Their joint tests are reduced classes for $u$ modulo $de$ with $e\le\exp(L^{1/4})$. These moduli are well within Bombieri–Vinogradov at scale $n/w\ge\sqrt n$, with the maximum over classes and uniform bounds at each endpoint. For fixed $d$ each $e$ gives a distinct modulus. Summed errors are $O_{A,T}((n/w)L^{-T})$ for every fixed $T$, uniformly for each choice of $w$. The main product divided by $V$ is
$$
V^{-1}\prod_{r\le z,\ r\nmid ndw}(1-1/(r-1))
=(1+o(1))\mathfrak S(ndw).
$$
The omitted prime divisors cost $O(L/z)$, and the Bonferroni errors decay faster than any inverse log power. Insert the uniform sampling factor and use $\log u=\log(n/w)+O(1)$ to prove (1). The same main term holds in the realization. A simultaneous deviation bound $O(L\sqrt{n/w})$ follows by Hoeffding and a union bound over polynomially many $w,d,b$ and integer endpoints. We may impose this together with the sampling events of the model proof, including all moduli $d\le n$ for the deviation bound.

Take $d=1$ in (1) and use the full central window. For any $h\le n^{1/12}$ coprime to $n$, we claim at least $0.369 B_n g(h)/h$ labels have $n-p=hm$, where $m$ has one or two prime factors all at least $n^{1/11}$. For odd $\Omega(h)$ take $w=h$ and $m=u$. Equation (1) gives at least $(1-o(1))B_n g(h)/h$. For even $\Omega(h)$ take $w=hr$ with prime $n^{1/10}\le r\le n^{1/4}$ and $m=ru$. These give disjoint labels because $u>n^{1/4}$ and $h$ is fixed. Equation (1) gives at least
$$
(1-o(1))\frac{B_n g(h)}h\sum_{n^{1/10}\le r\le n^{1/4}}\frac1r
=(\log(5/2)+o(1))\frac{B_n g(h)}h .
$$
Here $w\le n^{1/3}$, $r>z$, and $g(nhr)\ge g(n)g(h)$. This proves the required prescribed divisor bound without exceptions.

## 2. The small-cutoff Fourier estimate

The lower bound just proved supplies the families in Sections 1 and 3 of [the cubic argument](Cubic.md) with exponent $1/12$. Its denominator bound needs a change because the first labels can be composite. Instead use the distribution estimate (2) in [the model](Model.md) and the upper linear sieve from [the local estimates](LocalFactors.md), at level $n^{1/3}$. For primes $r<y$ not dividing $n$, remove the reduced class $n\bmod r$. Ignoring primes dividing $n$ only increases the upper bound. For $2\le y\le n^\kappa$ and sufficiently small fixed $\kappa$ this gives
$$
S\ll\frac nL\prod_{r<y,\ r\nmid n}(1-1/(r-1)).
$$
For example use the linear sieve at the smaller level $y^3$ for $y$ tending to infinity, with the same upper constant for all sufficiently large $y$, and use the total label count for bounded $y$. The summed progression errors are negligible even compared to $n/L^2$. By the product comparison in Section 2 of the cubic argument this is $O(B_n Z)$, with $Z$ the normalizing product there. Thus the Fourier proof applies. In particular the cubic phase has a strict gap from full alignment while at frequency $\pi$ all phases are exactly one.

## 3. Bilinear excess on the same labels

In the notation of [the bilinear test](Bilinear.md) take $k=2$ and $v$ prime with $n^{1/5}\le v\le n^{3/10}$. Use (1) with $w=v$. It applies even if $v\mid n$, since $v>z$, and $v>d$. In this range $u$ automatically exceeds $n^{1/6}$. Since $\mathfrak S(ndv)/\mathfrak S(nd)=1+o(1)$ uniformly, we obtain
$$
Y_{2,v}=(2+o(1)) M_{2,v}.
$$
Indeed the number of allowed primes $u$ before testing $n-uv$ is $(1+o(1))H/(v\log(n/v))$. The sum of the reciprocal $v$ is $\log(3/2)+o(1)$, and the total comparison mass is at least $(\tfrac12\log(3/2)-o(1))B$ with $B=\mathfrak S(nd)H/(\varphi(d)L^2)$. This exceeds both requirements for the columns.

For rectangles use the whole grid bands in the $v$ coordinate contained in this range. Their reciprocal sum has the same limit. The union of retained rectangles for each such $v$ contains every allowed $u$ and loses no counted labels. Its comparison mass exceeds the trimmed one by $o(B)$ in aggregate, by the spill estimate. To lower bound the mass of the passing rectangles, use also the uniform inequality $Y_T\le(2+o(1))M_T$ on these bands. For a fixed $v$ in a rectangle, its full $u$ interval has relative length $\eta=L^{-2A-5}$. Enlarge the sampled central domain in the expectation calculation to cover this entire interval, which can only increase the upper estimate. The proof of (1) applies with $A$ replaced by $2A+7$ since $n-uv$ stays in $[n/5,4n/5]$ and the length in the first label is $\gg\eta n$. The same deviation bound holds on the actual intersection, and is negligible on the scale of the full interval main term. Sum over $v$. Thus the nonpassing rectangles for either multiplier $h\le1.16$ have total mass $o(B)$ in the bands, by comparing the lower bound for the union with the upper bound $hM_T$ on that subset. This proves both rows, including the proportion assertion by the rectangle count in the bilinear proof.

## 4. The larger moduli

The averaging step (1)–(3) of [the progression argument](Overlap.md) applies unchanged to indicators of the sampled labels. For the small-prime part of the modulus insert the two asymptotics of Theorem 2 of [the model](Model.md) for $S$ and $U$. The scaled error in (3) is $o(\delta^3 d M_d)$ and $s M_s\sim dM_d$. Thus for the indicated moduli and classes
$$
\frac CS=\frac US=\left(\frac{1024}{9\log 3}+o(1)\right)\delta^3.
$$

The same construction therefore has strict cubic cancellation at small cutoffs, both bilinear excesses at the sixth-root cutoff, and simultaneous deficiency across overlapping progressions near the fourth-root cutoff. For actual primes, a proof must make use of information beyond this list of consequences. The model imposes no condition that a sampled label itself be prime.
