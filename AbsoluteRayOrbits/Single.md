# Interpolation on almost half the fibres with a single ray value

For the first two theorems let $K\subset\mathbf C$ be a number field with $K\not\subset\mathbf R$ and put $G=\operatorname{Gal}(K^{\rm ab}/K)$. Include all real signs in the ray field $L_m$ and write $G_m=\operatorname{Gal}(L_m/K)$. Throughout we use just
$$
F_m(g)=g(\alpha_m),\qquad \alpha_m=V_{m,S_*,1}(1)
$$
of Howe, Huffman, Kohlmeyer and Kruer, [*Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1). In particular each $\alpha_m$ is a normal generator. We use the Fourier formula and summability from (27), (37), (41) and the normality input of Proposition 5.1 there.

## Theorem 1. Simultaneous interpolation and escape

Fix an initial divisor $m_0$, a finite set $D\subset G$, and an odd prime $\ell\ge5$ prime to the ordinary class number. Put $r=(\ell-3)/2$. There is a surjection $\pi:G\to\mathbf F_\ell$ killing $D$, independent of $G_{m_0}$ in the sense that the joint map is onto, with the following property.

Given **any finite list** of functions $u_i:G_{m_0}\to\mathbf C$, sets $J_i\subset\mathbf F_\ell$ of size at most $r$, and $\epsilon,M>0$, there are successively divisible moduli $n_i$ above $m_0$ with strictly increasing fields, such that
$$
\begin{aligned}
|F_{n_i}(g)-u_i(g)|&<\epsilon &&(\pi(g)\in J_i),\\
|F_{n_i}(g)|&>M &&(\pi(g)\notin J_i).
\end{aligned}
$$
Taking $M>\epsilon+\max_i\|u_i\|_\infty$ gives every original ray class exactly the same prescribed fraction of successful lifts. The same lifts work for all translates by elements of $D$.

At the auxiliary finite levels in the proof, the maximum number of whole fibres permitting arbitrary complex interpolation by the real span of non-self-inverse Fourier pairs is exactly $(\ell-1)/2$. Requiring surjectivity after deletion of any one pair reduces this maximum to **exactly** $r$. These sharp bounds refer to that linear interpolation problem.

## 1. Ramification separates valuations

Choose infinitely many rational primes splitting completely in a finite Galois extension $B/\mathbf Q$ containing $K,\mu_\ell$ and $\ell$th roots of generators of the global units. Avoid the support of $m_0$ and $\ell$. At one place over each such prime $p$, the residue group has a character of order $\ell$ trivial on global units. By the ray exact sequence and the class number assumption it extends to an order-$\ell$ character $\delta_p$ of the ordinary ray group at that place. Indeed the $\ell$-primary subgroup of the ray group is contained in the residue image. Choose two such primes $q<p$ with identical character values on $D$ by the pigeonhole principle. We may take $p$ arbitrarily large, in particular larger than $|G_{m_0}|$ and a bound depending only on $\ell$ specified below. Write
$$
\delta=\delta_p\delta_q^{-1}=\zeta^\pi
$$
for a primitive $\ell$th root $\zeta$. Inertia at the chosen $\mathfrak p$ above $p$ maps onto $\mathbf F_\ell$ and is trivial at the initial level.

Start at $m=m_0\mathfrak p\mathfrak q$ for the two chosen places. Allow further squarefree additions away from $p$ with prime norms unequal to one modulo $p$. At each such level $H=G_m$ has order prime to $p$ by the ray exact sequence, since the first kernel has order dividing $(p-1)(q-1)$. Write
$$
C_\chi=|H|^{-1}\sum_{h\in H}h(\alpha_m)\chi(h)^{-1},
\qquad D_\chi=\overline{C_{\chi^{-1}}}/C_\chi .
$$
All coefficients are nonzero by normality.

Fix a place over $\mathfrak p$ in an algebraic closure and its valuation $v$. For every $\chi$ the $\ell$ numbers
$$
v(D_{\chi\delta^i}),\qquad i\in\mathbf F_\ell,
$$
are **pairwise distinct**. In fact, with $\iota$ complex conjugation, the $\iota^{-1}$-translate of the chosen place on $B$ restricts to a different place on $K$. Otherwise some element fixing $K$ would carry that translate back to the original place, forcing $\iota$ to fix $K$ by triviality of the decomposition group. Consequently $\iota(L_m)$ is unramified locally after base change to $B$, which is split at $p$. Inertia fixes this field and $\mu_{|H|}$ and contains a lift inducing $d\in H$ with $\delta(d)\ne1$. It sends $D_\eta$ to $\eta(d)^{-1}D_\eta$ by the displayed sum. If two valuations were equal, the quotient would be a unit multiplied under inertia by a nontrivial $\ell$th root of unity. Reduction is fixed by inertia and injective on $\mu_\ell$, a contradiction.

We take $p$ large enough that every square minor of $(\zeta^{ij})_{i,j\in\mathbf F_\ell}$ is a unit at $v$. To see this, for exponents $0\le j_1<\cdots<j_s<\ell$ divide $\det(X_a^{j_b})$ by the Vandermonde in the $X_a$. This is an integral polynomial whose value at all ones is
$$
\det\left(\binom{j_b}{a-1}\right)_{a,b=1}^s
=\frac{\prod_{b<c}(j_c-j_b)}{\prod_{a=1}^s(a-1)!},
$$
by taking the lowest alternating degree after $X_a=1+Y_a$ and using the leading coefficients of the binomial polynomials. This integer is nonzero modulo $\ell$. Substitution of distinct $\ell$th roots gives a quotient nonzero modulo $1-\zeta$ and a nonzero Vandermonde. Thus the finitely many nonzero minors exclude only finitely many rational primes by their norms.

## 2. The exact restriction ranks

On $H$ take the real span $V$ of the pairs
$$
C_\eta z\eta+C_{\eta^{-1}}\bar z\eta^{-1},\qquad \eta^2\ne1,\quad z\in\mathbf C .
$$
Write $S=\pi^{-1}(J)$ on $H$, $s=|J|$. Allow deletion of any $e$ inverse pairs, $0\le e\le(\ell-1)/2$. Suppose $2s\le\ell-1-2e$. A real functional $\operatorname{Re}\sum_{h\in S}a_h y_h$ annihilating the remaining pairs satisfies
$$
\sum_{h\in S} a_h\eta(h)+D_\eta\sum_{h\in S}\bar a_h\eta(h)=0
$$
for each retained $\eta$, by testing all $z$. In an orbit $\eta=\chi\delta^i$ there is at most one self-inverse character, so at least $2s$ equations remain. Take any $2s$ of them. The unknowns are the sums of $a_h\chi(h)$ and of $\bar a_h\chi(h)$ over each of the $s$ fibres. The matrix is
$$
[\,U\ \ \operatorname{diag}(D_{\chi\delta^i})U\,],
\qquad U=(\zeta^{ij})_{i\ {\rm chosen},\,j\in J}.
$$
In the Laplace expansion on the last $s$ columns each term is a signed product of two unit minors and $s$ of the $D$'s. The unique term of least valuation uses the $s$ smallest valuations. Thus the determinant is nonzero. All the sums vanish, giving $a=0$ by Fourier inversion over all orbits. This proves surjectivity.

For sharpness average on each chosen fibre. Only characters in $\langle\delta\rangle$ survive, contributing at most $\ell-1$ real parameters, or $\ell-1-2e$ on deleting $e$ pairs within that cyclic group. Arbitrary averages require $2s$ real parameters. This proves both thresholds.

## 3. Producing actual marks

Let $s\le r$. Prescribe mean zero and coefficients $C_\eta$ at all nontrivial quadratic characters of a function $w$. Add a vector of $V$ to make $w$ vanish on $S$. In this affine space one can arrange simultaneously that

* all nontrivial Fourier coefficients are nonzero,
* $w(h)\ne0$ at every $h\notin S$.

Indeed any one pair can be assigned freely by surjectivity after its deletion. Any single outside value can be assigned freely by adjoining its whole fibre and using the undeleted threshold. Thus finitely many proper real affine subspaces suffice to describe the forbidden choices.

Write $b_1=C_1$, independent of the level. Choose $v_0\in V$ with restriction $u_i-b_1$ on $S$. For sufficiently large $R>0$ the function
$$
b_1+Rw+v_0
$$
agrees with $u_i$ on $S$ and has modulus $>M+1$ elsewhere. Its coefficient ratios to $C_\chi$ off the identity are $R$ times a conjugate-symmetric array approaching nonzero entries, positive at quadratic characters. Choose bounded conjugate-symmetric logarithms of this latter array, zero at the identity. Fourier inversion writes them as $\sum_h t_h(1-\chi(h)^{-1})$ for bounded real $t_h$ of sum zero. Adding $\log(R)/|H|$ to every $t_h$ realizes the desired ratios by exponentiation and makes all parameters positive.

For clarity, the prime choice implementing these parameters respects the restriction on norms. The extension $K(\mu_p)/K$ is totally ramified at a second place above $p$ where $L_m$ is unramified, so the fields are disjoint over $K$. Chebotarev gives divergent reciprocal norm sums in every class $h$ with norm unequal to one modulo $p$ by prescribing a nonidentity cyclotomic component. Use fresh primes of norm above $Y$ in each class to approximate $t_h$ by reciprocal sums within $1/Y$. For their product $b$, the Fourier formula multiplies old coefficients by factors
$$
\frac{1-\chi(h)^{-1}/N\mathfrak l}{1-1/N\mathfrak l}
$$
whose logarithms sum to the desired exponents up to $o(1)$ as $Y\to\infty$. All Euler products are bounded uniformly for fixed parameters by the bounded reciprocal sums. Every new character has conductor involving a fresh prime, so absolute summability of the primitive coefficients makes the new contribution uniformly $o(1)$. This gives the required strict inequalities for $F_{mb}$. Strict field growth can be ensured by including an extra arbitrarily large prime splitting in the extension adjoining square roots of the units, still of norm unequal to one modulo $p$. This extension is unramified above the odd prime $p$ and hence disjoint from $K(\mu_p)$ over $K$. The residue image at that extra prime has even order in the ray kernel by the ray exact sequence. Its effect on the approximation tends to zero. Replace $m$ by $mb$ and repeat for the finite list. This proves Theorem 1.

## Theorem 2. Uniform empirical laws in space and time

Put $X=\mathbf C\cup\{\infty\}$ with the sphere topology. Fix a countable subgroup $\Gamma\subset G$. Suppose $g\mapsto\nu_g$ is a weakly continuous family of probability measures on $X^{\Gamma\times\mathbf Z}$ satisfying
$$
\nu_{g\beta}=(T_{\beta,s})_*\nu_g,\qquad
(T_{\beta,s}z)_{\gamma,t}=z_{\beta\gamma,s+t}
\qquad(\beta\in\Gamma,\ s\in\mathbf Z).
$$
Thus the laws are stationary in time and equivariant under spatial translations. There is a cofinal divisibility chain $n_j$ such that for **every** continuous test $\Phi:X^{\Gamma\times\mathbf Z}\to\mathbf R$,
$$
\frac1N\sum_{j=1}^N \Phi\big((F_{n_{j+t}}(g\gamma))_{\gamma,t}\big)
\ \longrightarrow\
\frac12\int\Phi\,d\nu_g+\frac12\Phi(\boldsymbol\infty)
$$
uniformly in $g$. Here $\boldsymbol\infty$ is the constant infinite configuration and we use zero for entries with $j+t\le0$.

In particular any stationary process on $\mathbf C^{\Gamma\times\mathbf Z}$ can occur as the finite part, with no moment hypothesis. For a continuous complex target $u$ take $\nu_g$ concentrated on $(u(g\gamma))_{\gamma,t}$. For each fixed positive tolerance the proportion of times when the mark approximates $u$ simultaneously on any fixed nonempty finite window of translates and time offsets then tends to one half uniformly in $g$. Indeed continuous cutoffs in the maximum error on the window bound the indicator above and below and agree on both limiting configurations. These cutoffs depend continuously on $g$, so uniformity follows by a finite net of tests.

**Proof.** Fix finitely many continuous tests bounded by one using coordinates in $D\times[-T,T]$ for finite $D\subset\Gamma$, and $0<\rho<1$. Choose $L$ so that $2T/L<\rho/8$. We first build a finite list of strings
$$
(u_{i,0},\ldots,u_{i,L-1})
$$
of locally constant complex functions on $G$. For each $T\le a<L-T$, the equal-weight averages over $i$ of the tests on $(u_{i,a+t}(g\gamma))_{\gamma,t}$ will approximate the integrals under $\nu_g$ within $\rho$ uniformly in $g$. Only the tested coordinates are needed.

Take a finite ray quotient $A$ so fine that the integrals vary by less than $\rho/4$ on its fibres. We may further refine $A$ so it admits a disjoint packing by translates of boxes in the finitely generated group $\Lambda=\langle D\rangle$, with a fraction $>1-\rho/8$ of all points interior in the sense that adding $D$ stays in the same box with the prescribed indices. Indeed write $\Lambda=\mathbf Z^d\times U$ additively with $U$ finite. For $d=0$ use cosets. Otherwise use boxes $B_h=\{0,\dots,h-1\}^d\times U$. For $\eta>0$ small choose finitely many decreasing lengths with the smallest sufficiently large for interior loss $<\eta$, successive ratios so small that $(1+h_{\rm next}/h)^d-1<\eta$, and the number $k$ so large that $(1-2^{-d})^k<\eta$. Refine $A$ to separate all required box elements, differences and translates by $D$. At each length greedily take maximal disjoint translates avoiding previous boxes. If uncovered fraction was $a$, a fraction at least $a-\eta$ of centers is available since thickening earlier boxes by $-B_h$ adds at most $\eta$ times their total volume. Maximality covers those centers by translates of $B_h-B_h$, so newly covered fraction is at least $2^{-d}(a-\eta)$. Uncovered fraction ends below $2\eta$, proving the assertion for small $\eta$.

Translate the entire packing uniformly over $A$. In each translated box lift its center to $x\in G$, draw $z$ with law $\nu_x$, and label the position indexed by $b$ at time $j$ by $z_{b,j}$ for $0\le j<L$. Give unused positions zero. For every fixed $g$ the probability of missing an interior point is $<\rho/8$. On the interior the expected test at time $a$ conditional on the packing is the integral for $\nu_{xb}$ by the hypothesis with shift $(b,a)$, with $xb$ in the same fibre as $g$. The expectation thus has error at most $\rho/2$. This random labelling gives a probability on compact $X^{A\times\{0,\ldots,L-1\}}$. Approximate it on the finitely many tests at all positions of $A$ and all interior times by a rational finite mixture of complex labellings, using density and uniform continuity. Repeating labels according to multiplicity gives the claimed list.

Apply Theorem 1 with $D$ and $\ell$ arbitrarily large. For each string in turn use all $\ell$ translates of one $r$-element set $J$ as the success sets, repeating the entire string for each translate and keeping that translate fixed for its $L$ entries. At every interior time of each string, every $g$ sees exactly $r$ successes for the entire tested window, and on the remaining occasions every tested coordinate has modulus $>M$. By uniform continuity choose $\epsilon$ small and $M$ large so that the error on each such test compared with the prescribed window or the infinite configuration is $<\rho$. The discarded time boundaries occupy a fraction $<\rho/8$ regardless of adjacent strings. Hence the average over the entire block differs from the mixture with weights $r/\ell$ and $1-r/\ell$ by at most $3\rho$ uniformly in $g$. The weights approach one half.

Finally take successive accuracies tending to zero on increasing initial segments of a countable dense family of cylinder tests in the unit ball. Each block length is fixed in advance by the finite list, $L$ and $\ell$, independently of the preceding modulus. Repeat blocks at each accuracy sufficiently often that the next block length is at most $1/j$ times the elapsed length before entering accuracy stage $j+1$. Each repetition uses fresh auxiliary primes with initial divisor containing the previous output, the required finite quotient and $(j!)$. Complete block errors tend uniformly to zero and an incomplete final block has negligible relative length. Density proves the claim. $\square$

## Theorem 3. Simultaneous interpolation at several embeddings

Now let $K$ be **any** number field of degree at least two. Choose a conjugation-stable set $I$ of $k\ge2$ distinct embeddings of $K$ into $\mathbf C$. Lift each to an embedding $\sigma_v$ of $K^{\rm ab}$, choosing conjugate lifts at paired nonreal places. At a real place define $c_v\in G$ by $\overline{\sigma_v}=\sigma_v c_v$. Write
$$
F_{m,v}(g)=\sigma_v(g\alpha_m).
$$
Call targets compatible when $u_{\bar v}(g)=\overline{u_v(g)}$ at nonreal places and $u_v(c_v g)=\overline{u_v(g)}$ at real places.

Theorem 1 holds **simultaneously for all $v\in I$**, with compatible tuples of targets, the same $J_i$ in every component, and the following changes. Use cyclic intervals $J_i$ of consecutive residues and take
$$
r=\left\lfloor\frac{\ell-3}{k}\right\rfloor.
$$
At the auxiliary levels the exact maximum interval length for surjectivity after any $e$ pair deletions is $\lfloor(\ell-1-2e)/k\rfloor$ for $0\le e\le(\ell-1)/2$. The upper bound applies to arbitrary sets of residues.

**Proof.** Use the same primes, characters, finite levels $H$ and restrictions on additional primes as in Section 1. For each $v$ write $C_{v,\eta}$ for the Fourier coefficient of $F_{m,v}$. They are nonzero and algebraic by the [simultaneous Fourier formula](Absolute.md), multiplied here by $\sigma_v(b_1)$. For each $v$ there is an absolute Galois automorphism $\tau_v$ which fixes the character values and all rows $C_{w,\eta}$ for $w\ne v$, while
$$
\tau_v C_{v,\chi\delta^i}=\chi(d_v)\zeta^i C_{v,\chi\delta^i}
$$
for some $d_v\in H$. Indeed take inertia at a place above $p$ pulling back under $\sigma_v$ to the chosen ramified prime. All other embeddings pull back to distinct places by complete splitting, so their fields are unramified there. Since $p\nmid |H|$, inertia fixes the character values. Choose a lift inducing $d_v$ with $\delta(d_v)=\zeta$, using surjectivity on inertia. Applying this lift in the Fourier sum proves the formula.

Complexify the real interpolation problem of Section 2 with a common multiplier $z$ at $\eta$ and $\bar z$ at $\eta^{-1}$ across all embeddings. After complexification these multipliers vary independently. Compatible tuples complexify to all tuples, since compatibility is the fixed space of a conjugate-linear involution preserving the chosen fibres. For each orbit $\chi\langle\delta\rangle$ the restriction argument therefore requires independence of the rows
$$
(C_{v,\chi\delta^i}\zeta^{ij})_{i\ {\rm retained}},
\qquad v\in I,\quad j\in J.
$$
Indeed a row dependence of the full restriction matrix would give a relation among these rows with coefficients $\sum_{\pi(h)=j}a_{v,h}\chi(h)$, where $a_{v,h}$ are the coefficients of the dependence. Vanishing for every orbit forces $a=0$ by Fourier inversion.

Let $s=|J|>0$, let $b$ be the number of missing indices in this orbit, and suppose $ks\le\ell-1-2e$. Thus $b\le 1+2e$ and $\ell-b\ge ks$. Rows for a single embedding are independent by the minor argument in Section 1. If there were a relation, take one over the algebraic numbers, and choose a participating embedding $v$. Its row span meets the span of the others in a nonzero vector of the form
$$
\left(C_{v,\chi\delta^i}\sum_{j\in J}a_j\zeta^{ij}\right)_{i\ {\rm retained}}.
$$
Apply $\tau_v^t$ for $0\le t\le\ell-s$. All vectors obtained still belong to the span of the other embeddings. Yet they have rank at least $\ell-s+1-b$. To see this, first restore the missing coordinates using the displayed formula. Divide by the common diagonal $C_{v,\chi\delta^i}$ and discard the scalar $\chi(d_v)^t$. In the Fourier basis the supports are translates by $t$ of the same nonempty subset of $J$, with coefficients $\tau_v^t(a_j)$. After rotating $J$ to start at zero these supports do not wrap, so the first nonzero positions are strictly increasing. Deleting $b$ coordinates costs at most $b$ in rank. This contradicts the dimension bound $(k-1)s$ for the other embeddings. The case $s=0$ is vacuous. Averaging on each fibre as in Section 2 requires $ks$ real parameters for compatible averages, proving sharpness.

For escape we need nonvanishing at every outside point. With no pair deleted and $ks\le\ell-3$, the complexified restriction remains onto on adjoining **one** outside point in **one** embedding. Indeed enlarge $J$ by its residue just for this embedding in the row test. If there is a relation involving an unexpanded embedding, apply the same argument to it. The other rows now number at most $(k-1)s+1$, still strictly below $\ell-s+1-b$ since $b\le1$. A relation confined to the expanded embedding is excluded by the minor argument. Thus the complexified kernel of restriction to the original set does not vanish identically at the new point. The same follows for the real kernel by complexification.

Now use Section 3 with common multipliers. The mean vector is $(\sigma_v(b_1))_v$. The fixed quadratic coefficients give compatible data, and surjectivity after one deletion guarantees that each pair can vary freely while solving the restrictions. The outside nonvanishing just proved allows avoidance of the other forbidden affine subspaces. The common positive logarithmic parameters are realized by the same prime choices, using the house estimate in [Deforming every embedding](Absolute.md) to bound every tail. The second place over $p$ used for cyclotomic disjointness exists since $[K: \mathbf Q]\ge2$. This proves the assertion. $\square$

## Corollary. Simultaneous empirical laws

Use the setup of Theorem 2 with alphabet $X^I$, including every $c_v$ for real $v\in I$ in $\Gamma$. Require $\nu_g$ to be supported on compatible arrays, so the components at $(\gamma,t)$ for paired places are conjugate, and at a real place the entries at $(\gamma,t)$ and $(c_v\gamma,t)$ are conjugate. For a single cofinal chain, the empirical laws of the tuples $(F_{n_j,v})_{v\in I}$ converge uniformly as in Theorem 2 to
$$
\frac1k\nu_g+\left(1-\frac1k\right)\delta_{\boldsymbol\infty}.
$$

**Proof.** In the packing proof include all $c_v$ in $D$. They belong to the finite torsion factor of $\Lambda$, so every box and the unused set are stable under them. Take the quotient fine enough to distinguish the elements of this torsion factor. The sampled labellings are compatible. They admit approximation by finite complex compatible labellings since one can replace all infinite coordinates by a common large real number. In the final step use Theorem 3 with translates of an interval of length $\lfloor(\ell-3)/k\rfloor$. The success fraction tends to $1/k$, and all time-boundary and uniformity estimates are unchanged. $\square$
