# The leading constant for generic symmetric border subrank

Let $K$ be an algebraically closed field and fix $d\ge3$. In positive characteristic $p$ assume $d$ is not a pure power of $p$. We use forms, so the action is linear variable substitution on homogeneous polynomials. Write $I_r=\sum_{i=1}^r z_i^d$. For an $n$-variable form $f$, its symmetric border subrank is the largest $r$ such that $I_r$ belongs to the Zariski closure of the set of forms $f(Az)$ for $n$ by $r$ matrices $A$. Symmetric subrank requires actual membership. Generic means on a nonempty Zariski open set.

[Biaggi, Draisma, de Nooij and van Santen, §§1.4, 4 and 5](https://arxiv.org/pdf/2604.12801#page=4) obtain the order of growth and discuss whether passing to the border gives a strict generic increase. They also prove that a single one-parameter subgroup acting after a fixed coordinate change cannot produce that increase under their degree hypothesis. We use moving coordinate changes. The upper bound draws on the weight comparison of [Biaggi, Chang, Draisma and Rupniewski](https://arxiv.org/abs/2402.10674).

## Result

Set

$$
\beta_d=\max_{1/2\le u\le1}
\frac{u^d-\tfrac12(2u-1)^d}{u}.
$$

**Theorem.** In characteristic zero or characteristic not dividing $d$, the least ambient dimension $n$ in which a general form has symmetric border subrank at least $r$ is

$$
\frac{\beta_d}{d!}r^{d-1}+O_d(r^{d-2}).
$$

Equivalently, as $n$ tends to infinity the generic symmetric border subrank is

$$
\left(\frac{d!\,n}{\beta_d}\right)^{1/(d-1)}+O_d(1).
$$

If the positive characteristic divides $d$, the construction below still gives the stated lower bound for generic symmetric border subrank, with a bounded additive loss. In §5 we obtain a matching pair of bounds using a variational constant in place of $\beta_d$.

In particular in all these cases the generic symmetric border subrank is strictly larger than the generic symmetric subrank for all sufficiently large $n$ at each fixed $d$. Indeed $\beta_d<1$ by continuity and the strict inequality at every point of the interval, including $u=1$. An exact substitution to $I_r$ has full column rank. For fixed such $A$, equality to $I_r$ costs $\binom{r+d-1}{d}$ independent affine constraints on $f$, while $A$ has only $nr$ parameters. Thus generic exact subrank is at most $(d!n)^{1/(d-1)}$.

## 1. What a degeneration forces

Write $d=hb$ with $h$ the largest power of $p$ dividing $d$ in positive characteristic, and $h=1$ in characteristic zero. Thus $b\ge2$ and $b$ is nonzero in $K$. Any invertible transform of $I_r$ is the $h$-th power of a smooth degree-$b$ Fermat form in new coordinates. Smoothness here means that the first partial derivatives have no common nonzero zero.

If $I_r$ belongs to the indicated closure, there is a Laurent series matrix $A(t)$ with $f(A(t)z)$ regular at zero and specializing to $I_r$. Indeed, take the closure of the graph of the substitution map in the product of a projective compactification of the matrix space and the affine space of outputs. Projection is proper, so there is a point over $I_r$. Take a curve through that point meeting the original graph, normalize at a branch over the point, and complete its local ring. One may obtain the curve in an affine neighborhood by finite Noether normalization and pulling back a general line through the image point avoiding containment in the image of the boundary. A component through the point has dimension one by finiteness and the height theorem. A constant arc suffices for an actual substitution.

The matrix has rank $r$ over $K((t))$. Otherwise take a kernel vector over $K[[t]]$ with nonzero reduction. The limiting polynomial would be invariant under translations along that reduction, as a polynomial identity with the translation parameter indeterminate. Taking the $h$-th root would give the same identity for the degree-$b$ Fermat form, impossible by independence of its first partials. This also proves the exact rank assertion above.

By Smith form after clearing poles, write

$$
A(t)=U(t)\operatorname{diag}(t^{w_1},\ldots,t^{w_r})B(t)
$$

with $U(0)$ an independent frame, $B(0)$ invertible, both matrices regular, and integer weights in increasing order. Removing $B(t)$ on the right changes the limit to $H=I_r(B(0)^{-1}z)$. The weight of a monomial is the sum of its variable weights with repetitions. The monomial coefficients of $f(U(t)z)$ are regular, so

* $H$ has support in weights at most zero,
* $f(U(0)z)$ has no negative terms and its weight-zero terms agree with those of $H$.

Only finitely many sign patterns on the monomials are possible. For each pattern and each $a\le r$ let $M(a)$ count the nonpositive monomials of degree $d$ on the first $a$ variables. For a fixed frame of these $a$ columns and fixed $H$, the second condition prescribes $M(a)$ independent coefficients of $f$, because restriction to an independent frame is surjective. The frame and target use at most $na+r^2$ parameters. Hence if the border condition holds generically, at least one pattern compatible with the first condition must satisfy

$$
M(a)\le na+r^2 \qquad (1\le a\le r).
$$

Otherwise each pattern would give a subset of positive codimension, by using just one violating prefix. The finite-pattern argument works also over countable algebraically closed fields.

## 2. Forced counts on prefixes

In this section suppose $h=1$ and let $r=2s$. Write $N(a)=\binom{a+d-1}{d}$, including $N(0)=0$. Every positive weight $v$ can be paired with a distinct negative weight at most $-(b-1)v$. To see this, for each threshold $v>0$ consider the variables of weight at least $v$. If there are $j$ of them, restrict the gradient of the degree-$b$ root of $H$ to their coordinate space. A nonzero partial there can only be indexed by a variable of weight at most $-(b-1)v$, since the root also has nonpositive support. Fewer than $j$ such partials would have a common nonzero zero by the height theorem. This proves the pairing by taking the positive weights in decreasing order and pairing with successive most negative weights.

For $s\le a\le r$ delete the largest $r-a$ weights. If no positive remains, every remaining monomial is nonpositive. Otherwise the deleted weights have distinct negative partners. Any monomial using such a partner is nonpositive in degree $d$, since all remaining positive weights are no larger than its deleted partner.

Deleting also the partners leaves $2a-r$ variables. Swapping the remaining pairs and fixing unmatched nonpositive variables gives an involution under which each monomial's two weights sum to at most zero. At least half of these monomials are nonpositive. Thus

$$
M(a)\ge N(a)-\tfrac12 N(2a-r).
$$

Take $a$ nearest to $ur$ for a maximizing $u$ in the definition of $\beta_d$. Using $N(a)=a^d/d!+O_d(a^{d-1})$ and $a\ge r/2$, the previous two bounds imply

$$
n\ge \beta_d r^{d-1}/d!-O_d(r^{d-2}).
$$

Here rounding costs $O_d(r^{d-2})$ since the maximized function has bounded derivative on the interval, and the term $r^2/a=O(r)$ is absorbed for $d\ge3$.

## 3. A sufficient condition for moving frames

Give $r$ variables integer weights in increasing order. Suppose an invertible transform $H$ of $I_r$ has strictly negative support. Let $D$ be all degree-$d$ monomials of negative weight, and $D(a)$ their number on the first $a$ variables. We claim that generic symmetric border subrank is at least $r$ whenever

$$
n-r\ \ge\ \max_{1\le a\le r}\left(r-a+\frac{D(a)}a\right).
\tag{1}
$$

Let $\pi$ retain just the coefficients in $D$, and let $S_j$ denote forms of degree $j$ in the $r$ variables. Put $m=n-r$. First we show there are $g_1,\ldots,g_m\in S_{d-1}$ such that $\sum_i S_1g_i$ projects onto $K^D$.

A nonzero obstructing functional $\lambda$ on $S_d$ is supported on $D$ and annihilates all $S_1g_i$. If the pairing $(l,g)\mapsto\lambda(lg)$ on $S_1\times S_{d-1}$ has rank $a$, let $L$ be its left kernel. Then $\lambda$ factors through degree $d$ on $S_1/L$ since it vanishes on the degree-$d$ part of the ideal generated by $L$. Pick $a$ coordinate variables forming a basis modulo $L$. On these variables at most $D(a)$ coefficients of the functional are available, as replacing their ordered indices with $1,\ldots,a$ can only decrease weights. The projective family thus has dimension at most $a(r-a)+D(a)-1$, allowing the kernel to vary. Each $g_i$ has to satisfy $a$ independent linear conditions. By (1) the incidence of obstructed tuples has dimension strictly less than the tuple space, as desired.

In $n$ variables start with $f_0(z,y)=\sum_i y_i g_i(z)$. At the coordinate frame $U_0$ the map

$$
U\longmapsto \pi(f_0(Uz))
$$

has value zero and surjective differential, by varying the last $m$ rows. Therefore for a general ambient form $f$ there is an independent frame $U_*$ with $\pi(f(U_*z))=0$ and with the differential in $U$ still surjective. Indeed the equations in $(f,U)$ have an invertible Jacobian minor in the frame coordinates at the exhibited pair. On that open chart the projection of their zero locus to $f$ is smooth and open by the relative Jacobian criterion.

For a monomial $M\in D$ of weight $w(M)$ prescribe its coefficient in $f(U(t)z)$ to be $t^{-w(M)}H_M$, where $H_M$ denotes its coefficient in $H$. These prescriptions have zero constant term. They lift simultaneously from $U_*$ by formal substitution. At each positive order in $t$ the unknown frame coefficient enters by the same surjective differential, and lower orders have already been fixed. In the weights we use below there are no zero-weight monomials. More generally, to apply (1) as stated one must ensure that all weights of degree-$d$ monomials are nonzero, which can always be arranged by adding a small positive rational number to all variable weights and clearing denominators. This leaves precisely the same negative set.

Apply the diagonal substitution with entries $t^{w_i}$ after this adjustment, using the adjusted weights in the prescriptions. The resulting form tends to $H$, since every other coefficient acquires a positive power of $t$. Formal limits suffice because every polynomial relation on the substitution image holds on the Laurent series point and hence on its specialization. Equivalently one may truncate the frame beyond the largest pole order of a monomial. A final fixed change of coordinates gives $I_r$. This proves (1).

## 4. Weights realizing the bound

Let $r=2s$ and take $s$ pairs $(x_i,y_i)$ with weights $-d B^i,B^i$ respectively, for an integer $B>d^2$ and $1\le i\le s$. Sort the variables by weight. In each pair the form

$$
(x_i+y_i)^d-y_i^d
$$

has strictly negative support, and is equivalent to the two-variable diagonal form by an invertible substitution and a $d$-th root of $-1$. Sum over the pairs. In every degree-$d$ monomial the largest pair index occurring controls the sign. If its $x_i$ occurs the weight is negative, and otherwise it is positive. Indeed at this index the nonzero contribution has absolute value at least $B^i$, while smaller indices contribute at most $d^2B^{i-1}$ in absolute value.

For $a\le s$, $D(a)=N(a)$. For $a=s+j$ the prefix consists of all the negative variables and the $j$ smallest positive ones. All monomials involving any unpaired negative variable in this prefix are negative. Among the monomials on the $j$ whole pairs, those with distinct pair indices are exactly half negative by swapping the members of each pair. The number using some index twice is $O_d(j^{d-1})$, by choosing a repeated pair and the other at most $d-2$ indices. Consequently

$$
D(a)=N(a)-\tfrac12 N(2a-r)+O_d(r^{d-1})\qquad (a\ge s).
$$

Dividing by $a$ and maximizing gives $\max_a D(a)/a\le \beta_d r^{d-1}/d!+O_d(r^{d-2})$. The range $a\le s$ is covered by the endpoint $u=1/2$. The $O(r)$ additional variables in (1) fit in the error. This proves sufficiency.

Odd targets are sandwiched between the neighboring even ones by coordinate restriction. Their leading expressions differ by $O_d(r^{d-2})$. Increasing the ambient dimension preserves generic attainability by restriction to a fixed coordinate subspace. Inverting the two bounds gives the claimed bounded additive error in the generic subrank, since changing $r$ by a sufficiently large constant changes the leading term by more than the error.

## 5. The constant when the characteristic divides the degree

There is also a variational answer with bounded additive error in the remaining case $h>1$, $b\ge2$. In fact the description here works for every $h$, including $h=1$.

Let $\nu$ be any probability distribution of finite support on the nonnegative integers. For $V$ of law $\nu$, let $\mu$ be the equal mixture of the laws of $V$ and $-(b-1)V$. For $0<u\le1$ let $\mu_u$ be the bottom mass $u$ of $\mu$, splitting an atom if necessary and keeping total mass $u$ without renormalizing. Define

$$
F(\nu)=\sup_{0<u\le1}
\frac{\mu_u^{\otimes d}\{(z_1,\ldots,z_d):\sum_i z_i\le0\}}{u},
\qquad
\gamma_{d,b}=\inf_\nu F(\nu).
$$

**Theorem.** The least generic ambient dimension is
$\gamma_{d,b}r^{d-1}/d!+O_d(r^{d-2})$. In particular the generic symmetric border subrank is $(d!n/\gamma_{d,b})^{1/(d-1)}+O_d(1)$, where
$2^{1-d}\le\gamma_{d,b}\le\beta_d$ and $\gamma_{d,d}=\beta_d$.

To prove this, fix an even target $r=2s$. Consider just lists of $s$ integer pairs $(-(b-1)v,v)$ with $v\ge0$, sorted into increasing order. Write $M(a)$ for their prefix counts of nonpositive monomials as in §1. We first show that, up to an additive $O_d(r)$ in the ambient dimension, the problem reduces to minimizing $\max_{a\ge s} M(a)/a$ over these lists.

Indeed the gradient pairing argument at the start of §2 works for every $h$ with the multiplier $b-1$, since the degree-$b$ root has nonpositive support. Raise each paired negative weight to exactly $-(b-1)v$ and raise every unpaired weight to zero. The number of unpaired weights is even, which now form zero pairs. Raising weights can only raise each sorted order statistic, so none of the prefix counts increases. Thus the bound from §1 implies necessity with a loss at most $2r$ on prefixes of length at least $s$.

Conversely, on every pair use $(x+y)^d-y^d$. In characteristic $p$ this is $(x^h+y^h)^b-y^{hb}$, so the exponent of $x$ in every surviving monomial is at least $h$. Its weight is therefore at most $(d-bh)v=0$. The same argument applies for $h=1$. Multiply all weights by $2d$ and subtract one from each to make the old nonpositive set strictly negative and its complement positive. The transformed diagonal is now supported in the negative set, so §3 gives sufficiency within $2r$ of the stated maximum, with integer rounding. For $a\le s$ all weights in the prefix were nonpositive and $N(a)/a$ is increasing, so these smaller prefixes do not change the maximum.

For the empirical law $\nu$ of a list of $s$ values of $v$, the numerator defining $F$ at $u=a/r$ counts ordered $d$-tuples of labels in the prefix having nonpositive weight, divided by $r^d$. Tuples with repeated labels contribute only $O_d(r^{d-1})$ before division, and the same bound holds for monomials with repeated labels. All other monomials have exactly $d!$ orderings. The supremum in $F$ can be restricted to $[1/2,1]$ since the quotient is $u^{d-1}$ below $1/2$. On this interval it is uniformly Lipschitz, because increasing the retained mass by $\delta$ changes the numerator by at most $d\delta$ by telescoping the factors. Thus

$$
\max_{a\ge s}\frac{M(a)}a
=\frac{r^{d-1}}{d!} F(\nu)+O_d(r^{d-2}).
$$

Finally approximate any $\nu$ by $s$ equally weighted atoms with repetitions, taking its quantiles at $(i-1/2)/s$ for $1\le i\le s$. This changes the mass of each lower or upper ray by at most $1/s$, hence also each lower ray for the mixture. Truncating to the bottom mass $u$ caps the distribution functions at $u$, preserving this bound. In each variable separately the nonpositive sum condition is a lower ray, so replacing one measure at a time changes the numerator by at most $d/s$ and $F$ by at most $2d/s$. This proves the stated asymptotic for even $r$, and the sandwich and inversion of §4 apply again.

Taking $u=1/2$ gives the lower bound on $\gamma_{d,b}$. The upper bound follows from §4, and equality for $b=d$ from §2.
