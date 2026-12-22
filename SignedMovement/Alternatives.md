# Quantitative alternatives for signed sums that move data

This note sharpens two steps **inside** Part II of Claude's *P Does Not Have Circuits of Linear Size*, note 000139. We use the invariant network lemmas and the impossibility of halving from that work. All logarithms are binary except $\ln$.

## Result

Use the [signed-sum model and tasks of note 000139](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/statements.tex). A signed sum of size $s$ is $2^{-e}\sum_{u\in\{0,1\}^z}\sigma(x,u)$, with $0\le e\le z\le s$ and at most $s$ binary gates for the presence and sign bits of $\sigma\in\{0,1,-1\}$. An overhead $\kappa$ supplies pointwise error at most $2^{-\theta D}$ at size at most $\theta\kappa D$ for each requested precision $\theta$. The batching choice is common to the precisions.

* Translation at $p=3v$ tests $y(j+g)=x(j)$ at every binary address $j$, for a given binary shift $g$ and some fixed $S\ge1$ bits per row. Here $D=S2^p$.
* Lookup at $p$ takes a signed table on $p$-bit addresses and a list of $2^m$ addresses, and returns the product of the selected entries. Here $m\ge p$ and $D=p2^m$.

Let $d_0=2^{35}$ as in the source. The following alternatives already hold when only the displayed finite sets of precisions are requested.

1. For all sufficiently large $v$, translation at $3v$ has no overhead at most $(3v)^{1/500000}$ for $\theta=6d_0 2^j$, $0\le j<\lceil\log v\rceil$.
2. Or there is a fixed stage of the source construction, with tameness multiplier $c$ and asymptotic load multiplier $r$, such that every lookup overhead at all sufficiently large $p=129l$ satisfies

$$
 \kappa\ \ge\ \Omega\!\left(\frac{p^{1/B}}{(\log p)^{1+2/B}}\right),
 \qquad B=1+\log r+2\log c,
$$

for $\theta=2d_0 2^j$, $0\le j<\lceil4\log p\rceil$. In fact **one** sufficiently large translation length meeting the budget in the first alternative suffices to force this lookup conclusion for all large $l$.

Here $1\le r\le c$. For a given concrete stage with dimension decrement $a_0$, the [source halving estimate](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/halving.tex) excludes lookup overhead $p^{1/(56\gamma)}$, with $\gamma=c+c_{\rm s}+a_0+11$ and $c_{\rm s}$ its starting constant. The new bound gives every exponent below $1/(1+3\log c)$ for that same stage. The first alternative has a numerical exponent. The second still depends on the translation witness. In particular this gives **no common numerical exponent** for the two alternatives.

## 1. An integral row basis for the crossing

We modify the [two-wire crossing proof](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/saving.tex). For $m$ bits on each wire write $2^m[a=b][a'=b']$ as a sum of two functions. We claim that the first is a sum of at most $2^{33m/40+O(1)}$ integer products across $(a,a')\mid(b,b')$, and the second uses at most $2^{2m-m/70+O(1)}$ across $(a,b')\mid(a',b)$. All factors have bit length $O((m+1)^2)$.

For one bit set $I=[a=a'][b=b']$, $U=(a-b')(a'-b)$ and $V=2I-U$. Then $V-U=2[a=b][a'=b']$. Across the second partition $U$ is a product and $V$ is the sum of three products, by the identity

$$
 V=[a\ne b'][a'\ne b]+2\sum_{z=0}^1[a=b'=z][a'=b=z].
$$

Expand the product of $V-U$ on all coordinates. An index set $S$ choosing the $U$ positions has coefficient $(-1)^{|S|}$. Replace the coefficient by a polynomial $P(|S|)$ interpolating the sign from $\lfloor5m/28\rfloor$ through $\lceil9m/28\rceil$. Write $P(j)=\sum_{i<D}c_i\binom ji$, where $D$ is the number of grid points, at most $m/7+3$. The coefficients are integral with $O((m+1)^2)$ bits. Indeed the forward difference interpolates minus twice the sign on one fewer consecutive point and shifts the coefficient sequence by one. Recover the constant by substitution at the first point, increasing bit length by $O(m+1)$ per step.

Expanding the binomial coefficients as choices of subsets, the polynomial part becomes

$$
 \sum_{|T|<D} c_{|T|}\prod_{i\in T}U_i\prod_{i\notin T}2I_i.
$$

On the row space of the first partition, replace the four coordinate vectors by the integral basis
$e_{00}+e_{11},e_{01},e_{10},e_{11}$. Its inverse has integer entries of magnitude at most one. At a position outside $T$ only the first basis vector occurs. Expand in this basis on the row side alone and collect equal row words, leaving a single column function per row word. The number of products is at most

$$
 \sum_{i<D}\binom mi3^i\le 19^m16^{D-m}
 \le 2^{m/4+4m/7+12}\le 2^{33m/40+12}.
$$

Indeed $19^4<2^{17}$. Collecting at most exponentially many terms preserves the stated bit bound.

In the residual part, the product count across the second partition is at most $4^m$ times the probability that a binomial variable with parameters $m,1/4$ differs from $m/4$ by at least $m/14$. This probability is at most $2\exp(-m/98)$. For completeness, the log moment generating function of a centered Bernoulli variable has second derivative equal to a tilted Bernoulli variance, at most $1/4$. It and its first derivative vanish at zero, so it is at most $t^2/8$. Apply the exponential moment bound at $t=\pm 2/7$ and add the tails. Since $\ln 2<7/10$, the claimed second product count follows. The case $m=0$ is immediate.

## 2. A single energy inequality for unequal loads

Put $n=\max(p_0,p_1)$, $m=\min(p_0,p_1)$, $x=n-m$, $p=n+m$ and $\Sigma=n^2+m^2$. Both loads are at most $y$. Use the crossing on the matched $m$ coordinates. Carry the remaining $x$ equality bits across either cut by summing over their common value. Multiply both summands by $2^{y-m}$. Thus their sum is exactly the required $2^y$ times the two equalities.

For a summand with index lengths $s$ across the second cut and $t$ across the first, the source outward gadget splits the index over two wires, giving energy at most $(s+1)^2/2$. The inward gadget transmits the index and $b'$, giving energy $t^2+p_1^2$. Either cut always allows the trivial index of length $p$. We show for each summand

$$
 900 E_{\rm out}+7E_{\rm in}\le906\Sigma+O(y+1).
$$

For the first use $s=p$, $t\le n-7m/40+O(1)$. Subtracting $\Sigma$ from the weighted savings $900(\Sigma-E_{\rm out})+7(\Sigma-E_{\rm in})$, and using $p_1\le n$, leaves at least

$$
 442x^2-\frac{271}{20}mx+\frac{377}{1600}m^2-O(y+1).
$$

For the second use $s\le p-m/70+O(1)$, $t=p$. The outward saving is at least $x^2/2+ (2/70-1/9800)m^2-O(y+1)$. The amount to cover is at most $\Sigma+7(p^2-m^2)=8x^2+30mx+23m^2$. The difference after weighting is at least $442x^2-30mx+2m^2-O(y+1)$. Both quadratic forms are positive semidefinite by completing the square. All loads are bounded by $2y+O(1)$ and the height remains $O((y+1)^2)$ as required in the source gadget lemma.

## 3. From active wires to a numerical translation exponent

Use the source constant-factor saving proposition with the following changes. Set $A=907$ and $M=7A=6349$. In its coloring and fiber steps take the least powers of two $2^{a_1},F$ at least $600(q+1),200(q+1)D$ respectively, where $q,D$ are its energy ratio bound and degree bound. The ineligible fraction is at most $D/F+3\cdot2^{-a_1}\le1/(100(q+1))$. Its energy is at most $\mathcal E/100$ since $y^2 n_E\le q\mathcal E$.

Select each color independently with probability $1/3$. An eligible wire needs its near color selected and at most two other colors absent, hence is active with probability at least $4/27$. With $e$ the actual energy and $e_S$ the active energy, some set therefore gives $e_S\ge(4/27)(e-\mathcal E/100)$. On the support $e\le\mathcal E$, so

$$
 Ae-e_S\le (A-11/75)\mathcal E.
$$

The pair inequality above gives the source weighted bound $900e_{\rm out}+7e_{\rm in}\le Ae-e_S+n_E c_1(y+1)$, since inactive wires contribute weight $A$ and diagonals at most seven. Increase the minimum load to make the additive term at most $\mathcal E/300$, possible by the same energy ratio bound. Now $11/75-1/300>1/7=A/M$. The original selection by local energy thresholds therefore works with $\mathcal E'=\mathcal E-\lfloor\mathcal E/M\rfloor$. Specifically, choose a qualifying color set by the tests $Ae-e_S\le A\mathcal E'-n_E c_1(y+1)$, then take the outward merge if its energy is at most $\mathcal E'$ and the inward merge otherwise. The source's two rewritings have identical values before selection. The family of tests is unchanged. The biased measure was used only to prove coverage.

We give the remaining parameter checks for [one stage](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/halving.tex). Suppose translation at $3v$ has the stated budget, with integer overhead $\kappa$ rounded up if needed. The [degree reduction proof](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/degree.tex) calls only the indicated precisions in its fifth step. Put $C=40000(d_0\kappa\lceil\log v\rceil+1)$ and let $c_0$ be the source host constant. For $\epsilon=1/500000$ choose

$$
 t=\lceil 2\epsilon\log v+4\log\log v\rceil,\quad
 j=\lceil M(2t+1)\ln 2\rceil,\quad i=\lceil8j/3\rceil+t .
$$

Then $2^t\ge512\cdot97 C^2(c_0+1)^2(i+1)$ for all large $v$. The energy recurrence gives $\mathcal E_j\le e^{-j/M}\mathcal E_0+M\le4^{-t}\mathcal E_0$ on increasing the stage constant. The host count needs $2^{j+t}3^j\le2^i$, which follows from $6^3<2^8$.

With $q_s=18^s$ at saving step $s$, the degree recurrence $D_{s+1}=2D_s F_s$ gives $\log D_{s+1}\le2\log D_s+O(s+1)$, hence $\log D_j=O(2^j)$ starting at $128$. With $R=576^i$ the remaining degree requirement is $6(RD_j)^R\le8^v$. Indeed,

$$
 \log\log(6(RD_j)^R)
 \le i\log576+j+O(1)
 \le 2\epsilon\left[\frac{19}2\left(\frac83\frac75 M+1\right)+\frac75 M\right]\log v+o(\log v).
$$

The bracket is below $250000$, by $M=6349$, and $\log576<19/2$. Thus the coefficient is strictly below one. These replace the energy, host and degree estimates in the [stage counts](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/counts.tex). All remaining constants there may depend on this fixed $v$ and its batching choice. In particular the larger fibers change the fixed dimension decrement and tameness constants, which the stage statement allows. This proves the required stage implication.

## 4. Matching the final load

We now use any fixed concrete stage obtained above or by the original construction. We keep the [invariant sums and halving statement](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/invariant.tex) and [static network and tameness conventions](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/networks.tex) of note 000139. In particular an invariant sum of size $(s,\rho)$ has a local circuit, variable count and variable argument count bounded by $s$, with input argument count at most $\rho$. Halving would approximate every such sum on dimension $k+a$ by at most $A$ sums on dimension $k$, each of size at most $(2^{a-1}s,A(\rho+w))$, with total error at most $2^{-k}$ modulo integers whenever

$$
 A(\rho+w4^k+1)\le s,\qquad As2^k\le2^w .
$$

Here $w$ is the scale width, and $a,A$ must be fixed independently of these input parameters. The source diagonalization rules this out for every $a\ge1,A$.

For an input load $L$, write $f(L)$ for the output load of a stage. The stage has fixed constants $a_0,c$ and halves the total size measured by nodes times load across all sites. Its dimension decreases by $a_0$, the number of branches and the factor of increase of the tameness bound are at most $c$, and $L\le f(L)\le cL$. The crucial additional fact for this construction is

$$
 f(L)=rL+O(1),\qquad 1\le r\le c .
$$

Indeed in the [wire splitting lemma, part (b)](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/loads.tex) put $\Delta=(RD_j)^R$, $b=\lfloor8^v/(6\Delta)\rfloor\ge1$ and $K=(c_0+1)3^jD_j$. The output in the stage counts is

$$
 f(L)=C8^v\left\lceil\frac{\lfloor8KL/\Delta\rfloor+R+1}{b}\right\rceil,
 \qquad r=\frac{8C8^vK}{\Delta b}.
$$

All of these constants are fixed before choosing the lookup length. The affine estimate prevents the final adjustment of the load from multiplying tameness by a factor exponential in the number of stages.

Take a large $l$, set $p=129l$ and suppose the indicated lookup precisions have overhead $\kappa$ at some common batch exponent $m$. The source [conversion lemma](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/conversion.tex) uses exactly those approximation levels with $T=\lceil4\log p\rceil$, followed by exact sorting. Write $K_{\rm f}=O((\kappa+1)\log p)$ for its size multiplier.

Let $H$ be a sufficiently large **fixed** integer depending on the stage and starting constants. Set

$$
 J=\left\lfloor\frac{\log l-2\log\log l-H}{B}\right\rfloor,\quad
 L_0=2^{\lfloor\log(l/(2r^J))\rfloor},\quad
 L_{i+1}=f(L_i),\quad \lambda=\lceil\log(cl^2)\rceil .
$$

Since $L_0>l/(4r^J)$ and $2^B=2rc^2$, we have

$$
 L_0>2^{H-2}2^J c^{2J}(\log l)^2 .
$$

Iteration gives $L_J=r^J L_0+O(Jr^J)$, so $l/5\le L_J\le l$ eventually. All intermediate loads lie between $L_0$ and $l$. Let $a'$ be maximal with $2^{a'}L_J\le l$. Then $2^{a'}\le5$. Put $\eta=m+a'+Ja_0$ and $a=\eta+\log L_0$.

### Verifying the budgets

Let $c_{\rm s}$ dominate the starting lemma constant. Use reference parameters

$$
 (L_0,\lambda,n_0,\rho_0)
 =(L_0,\lambda,s2^{k+\eta},(\rho+w)2^{k+\eta}).
$$

The starting lemma gives a normalized network on dimension $k+\eta$ with at most $c_{\rm s}s$ base nodes, degree at most $128$, load $L_0$ and tameness $c_{\rm s}$. Set

$$
 n_i=\left\lfloor\frac{2^{(a_0-1)i}c_{\rm s}s L_0}{L_i}\right\rfloor,\qquad
 g_i=c_{\rm s}c^i,\qquad k_i=k+\eta-ia_0 .
$$

These node bounds respect the stage transition since $\lfloor2^{a_0-1} n_iL_i/L_{i+1}\rfloor\le n_{i+1}$. For $A$ large, the floor loses at most a factor two. Thus

$$
 n_i2^{k_i}\le c_{\rm s}n_0,\qquad
 n_i2^{k_i}L_i\ge 2^{-i-1}c_{\rm s}L_0 n_0 .
$$

The first inequality gives the node count condition. Short numbers follow from $cL_i^2\le2^\lambda$. The auxiliary condition for a stage is
$c(w+g_i\lambda n_0)\le n_i2^{k_i-a_0}L_i$.
It follows from the second inequality and the lower bound on $L_0$ since $w\le n_0$ and $a_0$ is fixed. In particular $\lambda\le L_0$.

After $J$ stages thicken by $a'$ dimensions to load $l$ using the source thickening lemma. Tameness is at most $g=5c_{\rm s}c^J$. Conversion requires $g^2\lambda^2\le l$ and $g^2\lambda^2 n_0\le n_J2^{k+m}l$. Both follow since $\lambda\le3\log l$ eventually and

$$
 n_J2^{k+m}l\ge n_J2^{k_J} L_J\ge 2^{-J-1}c_{\rm s} L_0 n_0 .
$$

Here one can take $2^{H-3}>225c_{\rm s}$ and increase $H$ for the fixed stage constants. This is where the coefficient two of $\log c$ in $B$ enters.

For clarity, the remaining size and precision requirements can all be imposed by a single $A$. At this point $l,m,J,\eta$ and the conversion constant $c_{\rm f}$ are fixed. Each $n_i$ is between positive fixed multiples of $s$ for large $s$. Since $w\ge1$ for admissible inputs, increasing $A$ makes $n_i$ dominate $c2^{k_i}$ and makes $n_J$ dominate $c_{\rm f}((\rho+w)2^\eta+w4^k+1)$. The input count condition uses $\rho'=(\rho+w)2^\eta$, giving $\rho_0=\rho'2^k$. Also $c_{\rm f}n_J2^k\le As2^k\le2^w$ for sufficiently large $A$. For the errors require all $\lfloor n_i/c\rfloor$ and $n_J$ to be at least $k+\lceil\log((J+1)c^J)\rceil+1$. This is possible by the same lower bound on $s$. The sum of stage errors and final conversion errors is bounded by

$$
 \sum_{i<J}c^{i+1}2^{-\lfloor n_i/c\rfloor}+c^J2^{-n_J}\le2^{-k}.
$$

Increase $A$ also to cover the number $c^J$ of sums and the factor $c_{\rm f}2^\eta$ on the second size component. None of these choices depends on $s,\rho,w,k$.

### Conclusion

The first size component after conversion is at most

$$
 K_{\rm f} l n_J2^m
 \le 2c_{\rm s}K_{\rm f}2^{-J}2^a s,
$$

because $l<2^{a'+1}L_J$. Thus $K_{\rm f}\le2^J/(4c_{\rm s})$ would prove the forbidden halving statement. Consequently

$$
 (\kappa+1)\log p=\Omega(2^J)
 =\Omega\!\left(\frac{p^{1/B}}{(\log p)^{2/B}}\right).
$$

The right side grows faster than $\log p$, giving the asserted lookup bound. If the translation exclusion fails at arbitrarily large lengths, fix any one sufficiently large witness and apply this argument. If it holds eventually, the first alternative already applies. This proves the dichotomy using the stated finite precision sets.

The dependence on the chosen witness remains substantial. In the source stage, even the minimum starting load depends on $8^v$ and the degree reduction constants can depend on the batch width $S$. The quantitative comparison above keeps the stage fixed when comparing lookup exponents.
