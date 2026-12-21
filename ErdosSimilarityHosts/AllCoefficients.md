# Simultaneous scale fibres for every finite list of coefficients

**Theorem.** Fix any countable collection $\mathcal U$ of real sequences $u=(u_i)_{i\ge1}$ with $u_i\ne0$ and $u_i\to0$. Take any Hausdorff gauge $g$ with $g(r)/r\to\infty$ at zero and $\epsilon>0$. There are a compact $E\subseteq[0,1]$ of length greater than $1-\epsilon$ and a full-measure subset $E_*\subset E$ such that, writing
$$
 S_x(u)=\{t\ne0:x+t u_i\in E\text{ for all }i\},
$$
we have the following conclusions simultaneously.

* For each $u$, $\bigcup_x S_x(u)$ is Lebesgue null and even null for a common gauge $f$ with $f(r)/r\to\infty$.
* For every $u$ and every $t\ne0$, the set of bases $x$ with $t\in S_x(u)$ is Lebesgue null.
* For **every** finite $m$, **every** choice of $u^{(1)},\ldots,u^{(m)}\in\mathcal U$, **every** $x_l\in E_*$ and **every** nonzero $c_l\in\mathbb R$, the set
$$
 (0,\eta)\cap\bigcap_{l=1}^m c_l^{-1}S_{x_l}(u^{(l)})
$$
has infinite Hausdorff $g$-measure and dimension one for every $\eta>0$.

There is no exceptional coefficient list. The statement permits repeated bases, repeated sequences, both signs, arbitrarily disparate coefficients and arbitrarily fast gaps. In particular at a single typical base the remaining scales contain a scaled copy of **every finite subset of the punctured line**, arbitrarily close to zero.

We use the [cross-section construction](../ErdosSimilarityFibres/CrossSections.md), keeping its notation and proving the strengthened replacement for its periodic test. The main idea is to make a deletion require simultaneous agreement in several periodic coordinates. For exclusion of a typical dilation all those coordinates must work. To preserve a particular tuple of copies it suffices that one coordinate works. The number required is controlled by the number of free coefficients, regardless of the number of probes left after localization.

## A finite-dimensional fact

Let $\mathcal L$ be a finite family of linear forms on $\mathbb R^m$ and $0<\alpha<\beta$. Choose $m+1$ positive numbers $Q_1,\ldots,Q_{m+1}$, each sufficiently large after its predecessors. Then for every $c\in\mathbb R^m$ there is some $j$ such that
$$
 |Q_j L(c)|\notin[\alpha,\beta]\quad(L\in\mathcal L).
$$
Indeed fix $C\ge1$ bounding the sum of absolute coefficients of one chosen expression for each form in the span of any subset of the family, using that subset. There are only finitely many choices of the subset and form. Require $Q_{j+1}>C\beta Q_j/\alpha$. If every level failed, choose a witnessing form $L_j$ at each level. It cannot lie in the span of the later witnesses, since $C\beta/Q_{j+1}<\alpha/Q_j$. The last witness is nonzero. Thus all $m+1$ forms are independent, a contradiction.

## One safe coordinate

At stage $h$ of the cross-section construction, handle all lists of size $m\le h$, all $1/h\le |c_l|\le h$ and the first $h$ sequences. The gate and its buffer leave at most $N$ relevant velocities $v=(c_l u_i^{(l)})$ for any tuple. Pad with zeros to length $N$. At this point $p,N$ are fixed. Put
$$
 a=p/4,\qquad \Phi(z)=\prod_{i=1}^N(1-\|z_i\|/a)_+
 \quad (z\in\mathbb T^N).
$$
The Fourier coefficients are nonnegative, absolutely summable and have constant term $a^N$. This follows in each coordinate by convolving the indicator of the interval of length $a$ centred at zero with itself and dividing by $a$. The sum of the coefficients is one. Truncate to a finite set of characters including zero with omitted sum below $a^N/8$. Use a safe fraction $c_*=a^N/2$, fixed before the starting depth $b$ is chosen.

After choosing $b$, take the finite family consisting of all forms $c\mapsto k\cdot v$ for retained characters $k$, over all tested tuples of sequences, extending to $h$ coefficient variables by zero padding. Use $\alpha=1/16$ and $\beta>8\cdot 2^{2b}/a^N$. Choose $h+1$ increasing integer frequencies with the preceding separation. For each coefficient tuple the fact gives a single safe frequency $Q_j$. On any dyadic interval of length $2^{-b}$ in $[1,2]$ and for $1\le d\le b$, average
$$
 \Phi(Q_j2^{-d}u v)
$$
over $u$ in that interval. For a retained character with $|Q_j k\cdot v|<\alpha$ the real part of the integrand of that character is nonnegative since $2^{-d}u\le1$. If the absolute frequency exceeds $\beta$ the normalized integral has absolute value at most $2^{2b}/\beta$ by direct integration. The constant term therefore gives an average larger than $c_*$. On at least that fraction all the phases in this common coordinate are within $p/4$ of zero.

In the periodic part of the deletion now use
$$
 V\cap\bigcap_{j=1}^{h+1}\{z: \|Q_j z\|<p\}.
$$
Require the typical bases to lie eventually outside **all** stripes with threshold $2p$ at each stage. The extra excluded length at stage $h$ is at most $4(h+1)p$, summable by choosing $p=p_h$ accordingly. For these bases the safe coordinate protects every relevant position from the periodic deletion, with room to enlarge the phase tolerance to $3p/4$. The safe coordinate can depend on the coefficient tuple.

## Excluding almost every scale through all coordinates

The gate is as in section 1 of the cross-section proof. We verify that the frequencies can also be chosen to exclude all translations for almost every scale, in the sense of the summable stage estimates there. Write $B$ for the number of arcs of length $p$ in a fixed grid so every arc of length $2p$ contains one. Take $n$ large and $L=\lfloor pn/2\rfloor$ so
$$
 (4n+1) B^{h+1}(1-p^{h+1})^L<2^{-h}/(8h).
$$
Take $n$ also large enough for the gate estimates, including the second list of probes as in that proof. Independent uniform points on the $(h+1)$-torus indexed by any fixed subset of at least $L$ indices have probability at most $B^{h+1}(1-p^{h+1})^L$ of missing some product of the grid arcs. This event is closed, so use continuous majorants and trigonometric approximations for all the finitely many subsets with arbitrarily small additive errors in that estimate.

Select the $n$ probes $a_i$ from each null sequence with successive gaps large enough to make every nonzero integer vector of probe coefficients occurring in a single frequency coordinate of those approximants have nonzero dot product with $(a_i)$. Include the gate approximants as well. Choose the gate first, exactly as in the cross-section construction. For its periodic component $\|qz\|<p$, partition the scale interval $[-h,h]$ into finitely many intervals on which the possible subsets of gated probes over all translations are fixed, ignoring endpoints. This is the partition by the circular order of the endpoints of the $n$ gate arcs. Outside the gate exception of length $2^{-h}$ there are at most $4n+1$ subsets, each of size at least $L$.

For each nonconstant character in the approximating polynomials the frequency of the integral in $t$ is
$$
 \sum_{j=1}^{h+1} Q_j \sum_i k_{ij} a_i .
$$
The last nonzero column has nonzero inner sum by construction. Make each $Q_j$ large enough after its predecessors that when it is last, the absolute frequency is as large as required for all the finitely many character and partition tests. This imposes only lower bounds, compatible with the safe-coordinate condition. The normalized integral then differs from zero by as little as needed on every positive-length partition interval. The same union bound over gate subsets shows the additional exceptional length is below $2^{-h}$ per sequence. Outside these exceptions every translation has a gated point reaching all $h+1$ stripes at once, by applying the grid box condition to the common translation vector $(Q_j x)_j$.

## Remaining choices and proof of the theorem

In the second, random fine deletion of the cross-section proof, use $c_*$ for the fraction bound. For each mesh box in the bases and velocities select one actual tuple in it if possible. Test the successful set for its own safe coordinate. At each tested $u$ at most $9N$ marked-cell choices could prevent the required clearance, and each individual mark changes the length test by $O(\Delta)$, where $\Delta$ is the fine grid mesh. The constants are uniform at fixed stage since the finitely many nonzero probe magnitudes and the allowed coefficient band give a positive lower speed. Thus the same bounded differences and polynomial-size net argument works. For a nearby tuple use the representative's safe coordinate, regardless of which coordinate the finite-dimensional fact selects for the nearby tuple. The phase discrepancy is bounded by $Q_{h+1}$ times the velocity mesh error, made less than $p/4$ by taking $\Delta$ sufficiently small after all frequencies. The starting fraction for every depth-$b$ interval is now $\sigma_h=c_*(1-p)^{9N}/4$. As before it was known before choosing $b$. The final subdivision, uniform fixed-dilation estimate using the second probe list, and construction of $f$ are unchanged.

To summarize the quantifiers, fix the whole stage's probe counts and choose the gate before computing $N$. Use $N$ to choose $\sigma_h$ and then $b$, with $\inf_{r\le2^{-b}}g(r)/r\ge h\prod_{k=2}^h\sigma_k^{-1}$ and with the previous endpoint neighborhoods summably small. Choose the frequencies, the fine random grid and then the final binary subdivision. The enlarged gates, enlarged stripes and endpoint neighborhoods cost a summable amount for the almost-everywhere statements. The deleted length itself is bounded by the gate lengths, whose sum can be below $\epsilon$. Every fixed finite coefficient list belongs to the tested ranges eventually. No exceptional coefficient sets are used at any stage.

For any such tuple of bases and coefficients start sufficiently late at stage $H$ with common dilation $2^{-b_H}u$. As in the cross-section proof, earlier deletions do not interfere, and the allowed descendants at every subsequent stage carry a probability with uniform interval mass $o(g(r))$. This proves infinite Hausdorff $g$-measure arbitrarily near zero. Using the smaller gauge $\min(g(r),r\log(1/r))$ near zero gives dimension one simultaneously. $\square$

This supplies a large host with many copies for each prescribed sequence. Universality of one fixed sequence would require a copy in **every** positive-measure host. Conversely the existence of this host does not preclude a different host with no copies.
