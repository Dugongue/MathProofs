# A finite ramification test for plane Keller maps of geometric degrees nine through eleven

## 1. Claim and dependencies

A plane Keller map is a pair of complex polynomials with Jacobian determinant a nonzero constant. Its geometric degree $d$ is the field degree $[\mathbf C(x,y):\mathbf C(f,g)]$, equivalently the number of inverse images of a general point.

**Conditional theorem.** Assume the structural results specified below of Manvir Jaswal, [*Plane Keller maps of geometric degree six, seven and eight*](https://hexagonmath.org/pdf/2612.01596v1), abbreviated J. Then $d$ cannot be 9, 10 or 11. With the exclusions through eight in J this would raise the lower bound for a counterexample to the plane Jacobian conjecture to **12**.

This is an informal proof for review. We use the preprint's structural arguments as hypotheses. In particular we need the edge divisibility, the approximate-root estimate under a spacing condition and the obstruction to composition on general fibres. We do **not** extrapolate J's small-degree spacing lemma or its list of shapes. We also use the polynomial degree bound in [Guccione, Guccione, Horruitiner and Valqui, Theorem 2.1](https://arxiv.org/pdf/2204.14178#page=2). The exclusions of geometric degrees 9 through 11 do not use the exclusions of smaller geometric degrees. Nothing here settles the conjecture in unbounded degree.

The method combines two sides of a projective curve. At one end we bound the genus using the common poles of two functions. This bounds ramification at the other end and makes a reverse search over branch configurations finite, without an assumed upper bound on the polynomial degrees. A local calculation beyond height one eliminates the last configuration. [KellerChecks.py](KellerChecks.py) contains all finite searches.

## 2. Structural inputs and notation

We record the inputs precisely to delimit the conditional claim. In each case $d$ is unchanged under the coordinate automorphisms used for the reduction.

* By J §§2–3 take a pair of lexicographically minimal degrees in its equivalence class. The support rectangles of $f,g$ have upper right corners $(k,l)$ and $(\beta k/\alpha,\beta l/\alpha)$ respectively, with both corner coefficients nonzero. Here $k>l>0$, $\alpha\mid k,l$, $2\le\alpha<\beta$ and $\gcd(\alpha,\beta)=1$. In $w=x+y,y$ make $f$ monic of degree $k+l$ in $y$. On the smooth projective completion $\Gamma$ of the irreducible general fibre $f=A$, let $p$ be the genus. The function $g$ has degree $d$.
* Expand the $k+l$ roots in $y$ at $w=\infty$. On the $x$-side $l$ roots have bounded $y$, and on the $y$-side $k$ roots have bounded $x$. At rational height $u$ the common truncation $\phi$ contains terms of exponent greater than $-u$. Substitute $y=\phi+\eta w^{-u}$. Write $w^mP(\eta)$ and $w^nR(\eta)$ for the leading terms of $f,g$. For $m>0$, $j=\deg P$ is the group size, $m$ has slope $-j$ between splits and the roots of $P$ describe the next coefficients. A split has at least two distinct such roots. Write $\kappa$ for the joint denominator of $\phi,u$ and $v$ for its quotient by the denominator of $\phi$. Continuation permutes the roots of $P$ by multiplication by the $v$th roots of unity.
* By J §§3–4 stop at the first pole vertex $m+n=1-u$ with $m>0$, or at $m=0$. Before stopping, $n/m=\beta/\alpha$ and $P$ is an $\alpha$th power up to scalar. On a path without a pole, $n=0$ at $m=0$ and the final equation $P(\eta)=A$ has simple nonzero roots for general $A$. All poles occur on the $y$-side. At $u<1$ every split with $m>0$ satisfies $(1-u)j>m$ by J Lemma 3.1. By J Lemma 4.2 the $x$-side has no such split. On the $y$-side follow only directions leading to poles, identifying conjugates. Call the first split on that side the root of the retained tree. Its height is nonnegative.
* By J Lemma 5.16, at each $x$-side point $\Pi$, $N_\Pi$ is the pole order of $w$ and $u_\Pi$ the stopping height. The integers $N_\Pi$ sum to $l$. The ramification index of $g$ there is $\mu_\Pi=N_\Pi(u_\Pi-1)\ge2$, with $u_\Pi\ge k/l$. For any corresponding root $y_s$, one has $k=\sum_{s'}\min(u_\Pi,c(s,s'))$ over the $l$ roots on that side, with $c$ the height of first difference, infinite for equality. In particular $r_x=\sum_\Pi(\mu_\Pi-1)\ge\max((k-l)/2,k-2l)$.

Here are the numerical rules on the retained tree, from J Lemma 3.1, Proposition 4.1, Lemmas 5.1, 5.3 and 5.5 and Corollary 5.2. At a split write $P$ as a scalar times $\chi^i$ with the index $i$ of J Lemma 3.1 (the common denominator of the powers subtracted there). Set $a=\deg\chi$, $j=ia$. There is a polynomial $Q$ of degree $b=(1-u)j/m\ge2$, vanishing at all roots of $\chi$, with

$$
 Q'-\frac ba\frac{\chi'}{\chi}Q=\text{nonzero constant},\qquad b\equiv1\pmod v.
$$

Use the numbers

$$
 K=\kappa(1-u),\quad \gamma=Ka/b,\quad M=\gcd(a,b),\quad
 J_* = j/M,\quad e=(b-1)/v,\quad
 z=K(b-1)/(vb),\quad \Delta=jz=i\gamma e.
$$

Here $K,\gamma,e$ are positive integers and $\gcd(K,v)=1$ by the denominator definition for $K,v$. At the root $j=k$, $\Delta=k-l$, $M\ge2$ and $K\le v$ (the preceding truncation is integral by continuation). The identity for $\Delta$ follows also from $m=l-ku$ before the first split.

An internal split $F$ has $\alpha\mid i$ because the subtractions include the power $\beta/\alpha$. Each orbit of roots of $\chi$ of multiplicity $q>\gamma/K$ leads to a child $G$. All other multiplicities are strictly smaller than $\gamma/K$ and are called sides. Set $\varepsilon=v$ for a zero root and $1$ otherwise, so the orbit size is $v/\varepsilon$. With unsubscripted data referring to $F$,

$$
 j_G=iq,\quad i_G\mid i,\quad q\mid M_G,\quad
 \kappa_G/v_G=\kappa_F/\varepsilon,\quad
 \varepsilon z_G=K-\gamma/q,\quad
 \varepsilon\Delta_G=Kj_G-i\gamma. \tag{1}
$$

In particular $J_{*,G}\le i$. If $\tau$ is the total side multiplicity and $L$ counts the individual descending roots, subtracting (1) gives

$$
 \Delta_F-\sum_G\Delta_G=\frac i v\bigl(K\tau+\gamma(L-1)\bigr)>0. \tag{2}
$$

There is a descending root, and if there is just one there must also be a side.

Each leaf is a pole vertex, specified by $(t,s,v)$ with positive integer entries. There

$$
 i=1,\quad j=s\alpha,\quad b=s(\alpha+\beta),\quad M=s,\quad
 K=t(\alpha+\beta),\qquad z=t(\alpha+\beta-1/s)/v .
$$

For $v>1$ either $v\mid\alpha$ and $s\beta\equiv1\bmod v$, or $v\mid\beta$ and $s\alpha\equiv1\bmod v$. The leaf contributes $\lfloor s\alpha/v\rfloor$ poles of order $t\beta$ and, if $v\nmid s\alpha$, one of order $t\beta/v$. Thus $d=\sum ts\alpha\beta/v$, each term at least $\beta$. A tree with just one leaf has $s\ge2$.

**A useful extra restriction.** Every internal split satisfies $J_*\ge2i$. Otherwise $a\mid b$. Put $h=b/a$. The rational function $Q/\chi^h$ has derivative a nonzero constant times $\chi^{-h}$. At infinity it differs from its limiting constant by a term of exact order $b-1$. Yet cancellation at the at least two distinct roots of $\chi$ makes its degree at most $b-2$. This contradicts the local degree bound. In particular a split with $i=\alpha$ has only leaf children by (1).

## 3. The configurations and spacing

The following table gives the full search. In the leaf column $sv$ denotes $(1,s,v)$, and a star replaces $t=1$ by $t=2$. Repeated entries are separate leaves. The last two columns will be justified in Sections 4–5. To generate the first three columns take $2\le\alpha<\beta\le d$ coprime and $v\le\beta$, $s,t\le d$, applying the congruences, coprimality and degree sum above. Enumerate multisets of at most $\lfloor d/\beta\rfloor$ leaves. These bounds follow from the contribution formula and $v\mid\alpha$ or $v\mid\beta$.

| $d$ | $(\alpha,\beta)$ | leaves | $R_x$ | possible $(k,l)$ before final tests |
|---|---|---|---|---|
|9|2,3|32|24|(40,10), (80,32)|
|9|2,3|11 12|24|(40,10), (80,32)|
|9|2,3|12 12 12|24|(42,14)|
|9|3,4|34|18|(36,12)|
|9|3,8|38|9|none|
|10|2,3|53|30|(42,14), (70,42), (84,42), (112,56)|
|10|2,3|11 23|30|(42,14), (70,42), (84,42), (112,56)|
|10|2,3|12 12 23|30|none|
|10|2,5|12 12|18|none|
|10|2,9|59|10|none|
|10|3,4|12 13|21|none|
|10|3,5|23|18|none|
|10|4,5|14 14|18|none|
|10|5,9|29|10|none|
|11|2,3|12 23*|34|none|
|11|2,3|12 23 23|36|(120,50)|
|11|2,5|12 35|22|none|

All leaf values $z_G$ exceed one. Since $z$ at the root is $1-l/k$, every leaf has a parent. We need J's condition (6.1) at each leaf. With $S=\alpha+\beta$, parent $F$ and leaf $G$, write $s,t$ for the leaf parameters and $K,v,\gamma,i$ for the parent's data. The spacing is

$$
 D_G=\kappa_G(u_G-u_F)=v_G K/\varepsilon-tS>0.
$$

We prove $D_G\ge t$. When $\varepsilon=1$ this follows by integrality for $t=1$. For $t=2$ we have $D_G=3K-10>0$, hence $D_G\ge2$.

Suppose $\varepsilon=v>1$. The zero root has multiplicity $q\mid s$. Because $a\equiv q$ and $b\equiv1$ modulo $v$, we have $v\mid Kq-\gamma$, so $qz_G$ is integral. The reduced denominator of $z_G$ is a multiple of $s/\gcd(s,t)$ since $sS-1$ is prime to $s$. Thus $q=s$ except possibly when $t=s=2$ and $q=1$.

In that exception $\gamma/K<1$, so there are no sides and some nonzero sibling must occur. Since $K-\gamma=v z_G=3v$, the sibling has $z\ge3v$. Yet the sibling subtree has just the leaf 12 of value $2$. To see why $z$ cannot increase on going up that subtree, start at this leaf with $M=1$. At each unary parent (one descending orbit), (1) forces $q=1$, hence no sides, one nonzero orbit and $a=v\ge2$, $M=1$. Its $z$ divided by the child's is $e/(1+(e-1)v)\le1$. This gives a contradiction.

Now $q=s$, so $i=\alpha$ and all siblings are leaves. If a side exists then $s>\gamma/K>1$, giving $K/v>z_G s/(s-1)$ and $D_G>t(S-1)/(s-1)\ge t$ by the table. Otherwise a sibling $G'$ must occur. With $s'$ its multiplicity and $z'$ its value,

$$
 K-\gamma/s=v z_G,\qquad K-\gamma/s'=z'.
$$

We give the remaining checks explicitly.

* If $s=s'$, the only integral ratio $z'/z_G>1$ in a common row is $4/2$ for $(2,3)$. Then $v=v_G=2$ and $t=1$, giving integral spacing.
* For $(2,3)$ with different multiplicities, $s=1$ is impossible since then $vz_G\ge4$ would have to be less than $z'\le3$. For $s=2$, $s'=1$, we have $z_G=3t/2$, $z'=2$ or $4$. Thus $K=3vt-z'$ and $D_G=4t-3z'/v$. For $z'=2$ this suffices since $v\ge2$. For $z'=4$ only $t=1$ occurs and positivity requires $v\ge4$.
* For $(2,5)$ the unequal pair has $s=3,z_G=4/3$ and $s'=1,z'=3$, or the reverse. The reverse violates monotonicity in $s$, and the displayed order gives $2K=4v-3$.

This proves the required spacing independently of the degree cutoff in J Lemma 6.1.

## 4. Genus from two functions

Let $H$ be the polynomial part of the monic fractional power $f^{1/\alpha}$ expanded at $y=\infty$ over $\mathbf C[w]$. Its positive $y$-degree is less than that of $f-A$, so it is nonconstant on the general fibre. Here we invoke **J Proposition 6.2** under the spacing condition just proved. In divisor notation

$$
 \beta(H)_\infty\le(g)_\infty,\qquad 1\le h=\deg H\le h_0=\lfloor d/\beta\rfloor\le3.
$$

We first show that $g,H$ generate the function field of a general fibre. Otherwise $h=2$ or $3$ is prime and the tower law gives $g=G_A(H)$ with $h\mid d$. For $d=11$ this is impossible. The other possibilities are few.

* At $d=9$, $h=3$, $\beta=3$, the pole orders of $g$ are $3,3,3$. Thus $H$ has three simple poles there, and $G_A$ is a cubic polynomial.
* At $d=10$, $h=2$, $\beta=3$, the orders are $3,3,3,1$. The two poles of $H$ must be simple over two of the threes. The remaining orders $3,1$ cannot be pulled back from finite poles by a double cover. A ramified fibre gives an even order, an unramified one two equal orders.
* At $d=10$, $h=2$, $\beta=4$, the orders are $4,4,2$. The two fours give simple poles of $H$, leaving at most one finite simple pole for $G_A$. For $\beta=5$ the orders are $5,5$, making $G_A$ polynomial.

In each possible composition a pole of $H$ has full order $t=1$ over a pole vertex. By **J Lemma 6.4**, every fibre then has an arc on which $H$ tends to infinity in modulus. By **J Proposition 7.3** this precludes such compositions of fixed degree at least two with at most one finite pole, simple if present, on general fibres. To justify the generic quantifier, infinitely many exceptions would give a fixed degree by passage to a subset. The condition is constructible in $A$ by quantifying the numerator and denominator coefficients, enforcing coprimality and divisibility of the cleared identity by $f-A$ (the quotient degree is bounded). Thus it would hold on an open set. This proves generation.

**Discriminant estimate.** For any such generating pair with $\beta(H)_\infty\le(g)_\infty$ we have

$$
 p\le (h-1)(d-1)-\frac{\beta h(h-1)}2. \tag{3}
$$

Consider the nonzero rational function on the base of $H$ given by the squared Vandermonde product of the $h$ conjugates of $g$. At a base point use a local parameter $T$ and at infinity first scale every conjugate by $T^\beta$. For a point upstairs of index $e_i$ let $a_i$ be the nonnegative pole order of the locally scaled function, zero at regular points. Their sum over all points is $\delta=d-\beta h$.

In base valuations each pair of sheets contributes at least $-a_i/e_i-a_j/e_j$ to the order of their difference. Within the same cycle of length $e_i$ this bound improves by $1/e_i$. Indeed for a regular function the constants cancel, and at a pole $-a_i/e_i\ge(1-2a_i)/e_i$. Each cycle contributes the improvement $e_i-1$ after squaring. Summing over the base, the unscaled rational function has divisor of degree zero. Restoring the scaling correction at infinity gives

$$
 0\ge \deg\operatorname{Ram}(H)-2(h-1)\delta-\beta h(h-1).
$$

Riemann–Hurwitz proves (3), also immediate for $h=1$. The bound is increasing up to $h_0$ since the increment from $h$ to $h+1$ is $d-1-\beta h$ for $h<h_0$. Denote the resulting upper bound by $p_0$. If $g$ has $r$ distinct poles, those poles use $d-r$ of its ramification. Riemann–Hurwitz for $g$ now gives

$$
 r_x\le R_x=2p_0-2+d+r,\qquad
 \Delta_{\rm root}=k-l\le 2R_x,\qquad k-2l\le R_x. \tag{4}
$$

## 5. Reverse search with a proved stopping rule

We describe the calculation of the final column to allow independent reimplementation. At a node retain exactly $(j,i,M,\Delta,K,v)$. Equal records on the same multiset of leaves may be merged. The following procedure deliberately permits extra records. Only necessity matters.

For each multiset of leaves start with its single leaf if applicable. Otherwise take every partition into at least two nonempty groups and combine one record from each group. After this step close under adjoining a parent with just one child until no new records are found. This covers every tree by removing its initial chain of unary nodes. Strict increase in (2) and the cap $C=2R_x$ prove termination once the parent choices are finite.

For children $G$ use the following loops.

1. Try multiples $i$ of $\alpha$ up to the smallest $j_G$. Require $i_G\mid i$, $i\mid j_G$ and $q_G=j_G/i\mid M_G$. Take $\gamma,e\ge1$ with $\sum\Delta_G<i\gamma e\le C$.
2. When all $\varepsilon=1$, $K$ is determined by (1). It suffices to try $1\le v\le\gamma$. Indeed for $v>1$ the zero coefficient, if present, has side multiplicity $q_0$ (put zero for absence). Then $0<\gamma-Kq_0$ is divisible by $v$, by $Ka=\gamma b$ and the root orbits.
3. Otherwise designate one child as coming from zero with $\varepsilon=v>1$. Any other child determines $K$ by (1). If there is no other child a side is necessary, hence $1\le K<\gamma$. In either case (1) at zero determines $v$. Check all the equalities for $Kj_G$, integrality, positivity and coprimality of $K,v$.
4. Compute $b=1+ev$, $a=\gamma b/K$ integral, $L=\sum v/\varepsilon_G$, $\tau=a-\sum q_G v/\varepsilon_G$. Require $L+\tau\ge2$ and $0\le\tau\le(b-L)\lfloor(\gamma-1)/K\rfloor$, since $Q$ vanishes at every distinct root. For $v>1$ at most $e$ nonzero descending orbits fit. If zero descends require $v\mid\tau$. Otherwise $(\tau\bmod v)K<\gamma$ since the remainder is at most the zero side multiplicity, taken as zero if absent.
5. Store $(ia,i,\gcd(a,b),i\gamma e,K,v)$. At the root take $k=j$, $l=k-\Delta>0$ divisible by $\alpha$, $K\le v$, $M\ge2$, $k-2l\le R_x$.

The script enumerates labelled partitions, which only adds duplicates. No existence of polynomial data for a surviving record is presumed.

For $(40,10),(42,14),(36,12)$ the maximum polynomial degree $\beta(k+l)/\alpha$ is less than 100 in the respective rows, excluded by the degree theorem cited in Section 1. If $k\ge2l$, then $r_x\ge l$. Indeed $u_\Pi>2$ implies $\mu_\Pi-1\ge N_\Pi$ by integrality. Equality $u_\Pi=2$ would require $k=2l$ and agreement of all $l$ roots through heights strictly below two by the contact formula in Section 2. The truncation is then integral by continuation, and the simple final equation at integral height gives $N_\Pi=1$ by the implicit function theorem, contradicting $\mu_\Pi\ge2$. This removes $(80,32),(84,42),(112,56),(120,50)$ since $l>R_x$. Only $(70,42)$ remains, with $(\alpha,\beta)=(2,3)$, $d=10$, $R_x=30$.

## 6. The remaining rectangle

All 42 roots on the $x$-side have the same constant $c_0$ and agree through heights below one. Their coefficient at height one vanishes individually. Indeed if the Jacobian is $c$, then $f\,dg-cw\,dy$ is a closed polynomial differential on the plane and hence exact. Along each branch of the fibre $f\,dg=A\,dg$ has zero residue. The residue of $w\,dy$ at that point, with $w=t^{-N_\Pi}$ in a local parameter, is $N_\Pi$ times the coefficient in question.

There must be a nonzero coefficient before height $k/l=5/3$ after the constant. Otherwise $m$ falls to zero at $5/3$ with $n=0$ and truncation $c_0$. Taking $\eta=0$ shows that the polynomials $f,g$ on the line $y=c_0$ are bounded at infinity and hence both constant, contradicting the Jacobian. Let the first such height be $U=1+a/b$ with $0<a/b<2/3$ in lowest terms. These local letters $a,b$ will refer only to the fractional height. Continuation forces a split into nonzero orbits of length $b$ with common multiplicity $r$ per coefficient within each orbit, together with a possible zero group of size $z$. All sizes are even because $P$ is a square up to scalar.

### A local necessary condition at negative slope ratio

Let $L=42$, $D=28$. Before the split $m(u)=D-L(u-1)$, so $m=m(U)=M_0/b$ with $M_0=Db-La>0$. We claim

$$
 M_0\mid a r \quad\text{for at least one positive multiplicity }r
 \text{ (possibly the zero group size).} \tag{5}
$$

We give the adaptation of the subtraction in J Lemma 3.1 since that lemma is stated for heights below one. In the $(w,\eta)$ chart the Jacobian determinant is $cw^{-U}$. Starting at $\Phi=g$, keep $f_w\Phi_\eta-f_\eta\Phi_w=cw^{-U}$. If the leading term of $\Phi$ is $w^E B(\eta)$ then $E\ge1-U-m$. For strict inequality,

$$
 mP B'-E P'B=0,
$$

so $B$ is a constant multiple of $P^{E/m}$. Subtract the matching multiple of $f^{E/m}$ expanded formally in descending powers of $w$. This preserves the determinant. The leading power of $P$ used at each step is rational as a function of $\eta$ because it equals a multiple of the current rational coefficient. The binomial expansion therefore stays in rational coefficients with poles possible only at roots of $P$, and exponents stay in $b^{-1}\mathbf Z$. The strictly decreasing exponents reach equality in finitely many steps.

At equality put $Q=PB$ and $\lambda=(1-U)/m=-a/M_0$. Then

$$
 Q'-\lambda(P'/P)Q=c/m.
$$

A pole of $Q$ of order $h$ at a root of multiplicity $r$ would require $-h=\lambda r$ by comparing leading terms. Without (5) there are no poles at finite points. A polynomial solution must have degree at most one since $\lambda<0$ precludes cancellation of the top derivative term in degrees at least two. It must vanish at every distinct root of $P$ to avoid a simple pole in the equation. There are at least two roots, a contradiction. This proves (5).

### Cost of a split

After choosing a coefficient with multiplicity $r$, the magnitude of the slope of $m$ is at most $r$ thereafter. Thus $u_\Pi-1\ge a/b+M_0/(br)$ on that group. For a nonzero orbit the sum of the $N_\Pi$ is $br$ and each is divisible by $b$ by continuation. The sum of the indices $\mu_\Pi$ is at least $ar+M_0$, and there are at most $r$ points. Since $\mu_\Pi\ge2$, this orbit costs at least

$$
 \max\left(\left\lceil(ar+M_0)/2\right\rceil,\ ar+M_0-r\right)
$$

in $r_x$. The zero group, if present, costs at least $\max(\lceil W/2\rceil,W-z)$ for $W=(az+M_0)/b$, by the same argument with $\sum N_\Pi=z$ and at most $z$ points. Here $W$ is integral since $L-z$ is divisible by $b$.

Enumerate $2\le b\le L/2$, $1\le a<Db/L$ coprime to $b$, and all nonempty lists of even multiplicities in increasing order allowing repetitions with $z=L-b\sum r\ge0$. With (5) and total cost at most 30 the sole result is

$$
 a=1,\quad b=2,\quad z=14,\quad (r)=(14).
$$

The first lower bound on cost is $14+7=21$. The nonzero orbit alone costs at least 14, leaving **at most 16** for the zero group.

Within that group the truncation is still $c_0$ and now $m(u)=14-14(u-1)$ until the next split. A nonzero term must appear before height two, by the same line argument if none does. Apply the cost calculation with $L=D=14$ and $1/2<a/b<1$. Even without (5), a nonzero orbit alone costs at least

$$
 (a-1)r+14(b-a).
$$

With budget 16 this forces $b=a+1$, $a\ge2$, $a=2$, $r=2$. This orbit uses the entire budget and accounts for only six roots. The others cost strictly positive ramification. This contradiction finishes the conditional proof.

## 7. Reproduction and limits

Run the accompanying Python file with assertions enabled. It prints the pole orders, ramification cap and candidate rectangles for each row, then the surviving first and second splits in Section 6. It uses integer arithmetic only. The checks do not verify the preprint inputs, the discriminant argument or the conversion from branches to integer constraints. For larger degrees new obstructions include nonprime degrees of $H$, possible intermediate function fields and more general spacing configurations. The proof uses no uniform bound in those cases.
