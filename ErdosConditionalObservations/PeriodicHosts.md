# A sequence recurring in every positive host cut out by periodic intervals of finite width entropy

For a real frequency $\lambda\ge1$ and an open arc $J\subset\mathbb T=\mathbb R/\mathbb Z$, call $\{x: \lambda x\bmod1\in J\}$ a periodic deletion. Write $p=|J|$ for its forbidden fraction, and $\chi(p)=p\log(e/p)$ with $\chi(0)=0$.

**Theorem 1.** Every positive null sequence with distinct terms has a subsequence $(a_i)$ with this property. For **every** countable family of periodic deletions, chosen after the subsequence, satisfying
$$
                  \sum_j \chi(|J_j|)<\infty,
                  \qquad
 K=[0,1]\setminus\bigcup_j\{x: \lambda_j x\bmod1\in J_j\},
                  \qquad |K|>0,
                  \tag{1}
$$
the parameter set
$$
     \{(x,t):t>0,\ x\in K,\ x+t a_i\in K\ \text{for every }i\}
     \tag{2}
$$
has Hausdorff dimension two. In fact one can require infinite Hausdorff $g$-measure in every range $0<t<\eta$, $\eta>0$, for a gauge $g$ specified before the subsequence and satisfying $g(r)/r^2\to\infty$ as $r\downarrow0$.

There is no bound on the growth, clustering or arithmetic of the frequencies. Only the fractions are charged in (1). A single periodic deletion may have arbitrarily many components on the unit interval. In particular the theorem permits infinite total entropy of the lengths of the constituent intervals.

For example set $p_j=2^{-j-4}$ and take integer frequencies as large as desired, even with $\log\lambda_j\ge 2^j$. Using one arc in each period satisfies (1), whereas listing each interval separately gives a divergent entropy sum. The conclusion does not follow merely by multiplying a width by the number of terms of the pattern above its spatial mesh. The frequencies can be chosen after the subsequence so that this number exceeds $1/p_j$ at mesh $p_j/\lambda_j$ at every level.

This is a recurrence theorem on a restricted class of hosts. An arbitrary small open subset of the line has no assumed representation of the form (1). The theorem does not settle the general Erdős similarity conjecture. For context see [Jung, Lai and Mooroogen's survey](https://arxiv.org/abs/2412.11062).

The proof combines the [weighted measurable torus inequality](WeightedPeriodicTests.md), based on [Jafari's finite-field argument](https://hexagonmath.org/pdf/2612.04439), with the subsequence method of [Escape from thin periodic strips](PeriodicStrips.md). We need a uniform extension for countably many tests, with arbitrary frequencies, varying forbidden shapes from a compact family in measure, and an initial base constraint. A quantitative interpolation bound in the weighted inequality will keep its lower bound independent of the number of small tests.

## 1. A finite torus property

Put $q=1/100$ and use the cost
$$
    h(\delta)=\delta\left(1+\tfrac12\log_2(1/(3\delta))\right),
    \quad 0<\delta\le1/3,\qquad h(0)=0.
$$
Thus $\delta\le h(\delta)\le\chi(\delta)$ in this range. Fix any family $\mathcal B$ of measurable subsets of the circle compact in the metric of symmetric difference, identifying sets equal up to null sets. Include the empty set. We may assume invariance under translation, by taking all translates of the compact family, since translation is continuous in $L^1$. Each test uses a nonzero integer character of a torus, and forbids in that character a set $B\in\mathcal B$ of measure $\delta\le1/3$. Its cost is $h(\delta)$. All groups below have total cost at most $q$ each.

The weighted torus inequality gives passing probability at least
$$
                   \alpha_r=(2/3)^r/r!
$$
for any finite list of rank $r$ in which every nonempty sublist has total cost strictly below one third of its rational rank. In particular this holds on a coset after translating the forbidden sets.

For a finite set $A$ of slopes, group a finite list of tests into at most one distinguished group per slope $a\in A$, with any number of additional groups. Work on the real span $V$ of their integer characters, with rational coordinates. Require the following.

1. There are real linear functionals $U,W$ on $V$ with $U(v)\ne0$ and $W(v)=aU(v)$ on each distinguished character $v$ assigned to $a$. Put $R\subset V\oplus V$ equal to the span of their vectors $(-av,v)$.
2. For any choice of one character $w$ per additional group, one can choose a vector $(s w,t w)$ from each respective plane, with the chosen vectors independent modulo $R$.

These properties are inherited on deleting tests and empty groups, since a partial representative selection can be extended in the original nonempty groups. In particular at rank $r$ there are at most $2r$ additional groups.

Let $\mathcal P(A)$ mean that for each $r$ there is a positive uniform lower bound on passing Haar probability for all such lists of rank at most $r$. This includes every size of finite list. We have $\mathcal P(\{0\})$. Indeed if a sublist of rank $d$ includes the distinguished group, its $R$ has dimension at least one and so it meets at most $2d-1$ other groups. Otherwise at most $2d$ groups occur as well. Its total cost is at most $2dq<d/3$, giving the claim by the weighted torus inequality.

**Uniformity at bounded total cost.** Under $\mathcal P(A)$, for each fixed finite $M$ there is a positive lower bound $\beta(A,M)$ for every admissible finite list of total cost at most $M$, regardless of rank. Choose $\delta_0>0$ so small that lists with this total cost spend less than $1/2$ in **measure** on tests of size below $\delta_0$. Indeed $\delta/h(\delta)\to0$. Let $V_0$ be the rational span of the characters of tests of size at least $\delta_0$. Its dimension is at most $M/h(\delta_0)$. First satisfy every test whose character is in $V_0$, using the rank bound of $\mathcal P(A)$. Within each coset of the connected subtorus annihilated by $V_0$, each remaining character is nonzero and thus uniform on the circle. The remaining failure probability is below $1/2$ by the union bound. Here and below these subtorus facts follow by extending an integer basis of the saturated lattice of integer vectors in the rational span to a basis of the full lattice. Integrate over cosets to obtain the claimed lower bound.

## 2. Adding a slope with arbitrarily many tests

**Lemma.** If $\mathcal P(A)$ holds then $\mathcal P(A\cup\{b\})$ holds for all but finitely many real $b$.

For a finite list choose a sublist $D$ maximizing
$$
              \operatorname{cost}(D)-\operatorname{rank}(D)/3,
$$
breaking ties by largest cardinality. The maximum is nonnegative by allowing the empty set. Its rank $d$ satisfies
$$
                d/3\le q(|A|+1+2d),
$$
so is bounded by a constant $d_*$ depending only on $|A|$. The total cost is bounded by $M=q(|A|+1+2d_*)$. For any nonempty sublist $J$ outside $D$, maximality and tie breaking give
$$
       \operatorname{cost}(J)<
         \big(\operatorname{rank}(D\cup J)-\operatorname{rank}(D)\big)/3.
$$
The rank difference is precisely the rank on the connected subtorus annihilated by the rational span of $D$. Thus the remaining tests have conditional passing probability at least $\alpha_r$ on each coset if the original rank is at most $r$. It suffices to obtain a positive lower bound on passing $D$.

If the lemma fails, take distinct $b_l$ outside $A$ with lists $D_l$ as above whose passing probabilities tend to zero. Indeed for each failed slope there is no positive lower bound at some fixed finite rank, so the preceding conditional estimate permits arbitrarily bad $D$. Write $\beta=\beta(A,M)$. Discard tests of size below a sufficiently small common threshold so that their total forbidden measure is below $\beta/4$, using again $\delta/h(\delta)\to0$. Now the number of remaining tests is bounded. Pass to a subsequence with fixed number $m$ of tests, fixed group assignments and convergent forbidden sets in $L^1$. If the new group disappears then the passing probability is already at least $\beta$, a contradiction.

On a further subsequence every integer relation among the $m$ characters eventually holds or eventually fails. The lattice $L\subset\mathbb Z^m$ of eventual relations is saturated. The joint Haar image laws converge to Haar probability on the annihilator torus $H$ of $L$, since this holds on every Fourier coefficient. Its coordinate characters $v_j$ are represented by the coordinate vectors in $\mathbb R^m/\operatorname{span}_{\mathbb R}L$. For all sufficiently late $l$ there is a linear map sending these characters to the corresponding characters in example $l$, by using a finite basis of $L$. In particular all $v_j$ are nonzero. Conditions 1 and 2 for the distinguished slopes $A\cup\{b_l\}$ hold on this limiting space by pulling back functionals and projecting any proposed dependence to the example.

Use now only the old distinguished slopes $A$ to define $R$. For a character $v$ of the new group, $(v,0)\notin R$ by evaluation with a functional pair from condition 1 of any sufficiently late example. Hence $(-bv,v)\in R$ for at most one real $b$. Choose one late $b_l$ avoiding these finitely many exceptions. Turn the new group into an additional group. For its chosen representative $v$ take $(-b_l v,v)$, nonzero modulo $R$. The other additional representatives have choices independent even modulo the larger span including all $(-b_l v,v)$ from that group. This proves condition 2 with only $A$ distinguished.

The limiting sets still satisfy the cost bounds by continuity. Thus their passing probability on $H$ is at least $\beta$. This probability is the limit of the passing probabilities of the truncated lists. Indeed every single marginal is Haar both before and after passage to the limit. Replacing the sets by their $L^1$ limits costs vanishing error, and continuous approximations of each limiting test in $L^1$ then allow weak convergence. Reinstating the discarded tests loses at most $\beta/4$, contradicting the choice of examples. This proves the lemma. $\square$

## 3. A simultaneous theorem on real parameters

On the rectangle $D=[1/4,1/2]\times[1,2]$ with coordinates $(x,t)$, a test at slope $a$ with frequency $\lambda$ and forbidden set $B$ requires
$$
                     \lambda(x+t a)\bmod1\notin B.
$$
Fix a sequence of distinct nonzero slopes $b_j$ and supplied positive thresholds $M_j\ge1$ tending to infinity, and a family $\mathcal B$ as in Section 1.

**Theorem 2.** There is a subsequence of the pairs $(b_j,M_j)$ with the following property. At each selected slope prescribe any countable group of tests with $|\lambda|\ge M_j$, total cost at most $q$, and open forbidden sets from $\mathcal B$. Also allow one group with the same cost bound at slope zero and $|\lambda|\ge1$. The parameters passing every test have dimension two and infinite Hausdorff $g$-measure for the gauge specified before selection. It suffices that the open sets represent members of the compact family modulo null sets.

We first choose an auxiliary continuous increasing gauge $h_*$ satisfying
$$
 \frac{h_*(r)}{r^2}\to\infty,\qquad
 \frac{h_*(r)}{g(r)}\to0,\qquad
 h_*(r)=O_s(r^s)\quad(0<s<2)
$$
near zero. For example, with $m(u)=\inf_{0<w\le u}g(w)/w^2$, integrate $2u\min(\sqrt{m(u)},\log(1/u))$ from zero to $r$ for small $r$. The integral is at most $2r\sqrt{g(r)}$ since $m(u)\le g(r)/u^2$ for $u\le r$, and the other bounds follow from the integrand. Extend increasingly to larger radii.

For probabilities on $D$ use
$$
 J(\nu)=\sup_{z\in\mathbb R^2,\ 0<r\le1}
              \nu(\overline B(z,r))/h_*(r).
$$
This is continuous for weak convergence with a common bounded density. The contribution of small radii is uniformly small and on the remaining compact range one has uniform convergence of ball masses. Indeed centers may be restricted to a fixed compact neighborhood, and any converging subsequence of centers and radii allows comparison with slightly enlarged and shrunken limit balls, whose boundaries have zero limiting mass.

Begin with $A=\{0\}$. Allow measurable tests in the family, requiring a bounded probability density carried almost everywhere by their passing region and satisfying $J<C$ for a fixed common constant. The base tests alone remove area at most $3q$ since the length of the preimage in the $x$ interval is at most $(1/4+2/|\lambda|)|B|$. Normalized area on the remaining part has uniformly bounded density, so choose a suitable strict $C$ once.

Suppose the selected finite list $A$ including zero satisfies both $\mathcal P(A)$ and the density requirement for all its allowed groups. We claim that all sufficiently late candidates for the next group preserve the density requirement. Otherwise take failing assignments along a sequence of such candidates. In each group order the tests by decreasing forbidden measure, discarding null tests and padding by empty tests as necessary. The tail after the first $m$ tests in a group has forbidden measure tending to zero uniformly, since each tail size is at most $q/m$ and $\delta/h(\delta)\to0$. The area removed by these tails tends to zero uniformly by the preceding preimage bound.

Pass to a subsequence so that for each fixed test position the forbidden sets converge in measure and the frequencies either converge finitely or diverge in absolute value. Finite-frequency limits occur only in the old groups and satisfy their thresholds. The limiting costs there obey the same bounds by finite partial sums. By induction there is a bounded probability density $f$ passing those limiting finite-frequency tests almost everywhere with $J<C$. Each such test converges in $L^1(D)$ as a function of $(x,t)$, using continuous approximation on the circle and the uniform preimage bound. Together with the uniform tails, this shows that the entire finite-frequency part of the varying assignments costs $o(1)$ under $f$.

**A lower bound for diverging tests.** Write $G_l$ for the indicator of passing all positions whose frequencies diverge. After further extraction $G_l$ converges weak-* in $L^\infty(D)$ to a function $w$. We claim
$$
                  w\ge\beta(A,(|A|+1)q)>0
                  \quad\text{almost everywhere}. \tag{3}
$$
It suffices to prove the lower bound against nonnegative bounded test functions for any fixed finite truncation of those positions, uniformly in its size, since the tails cost vanishing area.

For the finite truncation let $P_l$ denote its column of frequencies and $Q_l$ the column of frequency times slope. After extraction, each integer combination of each column either converges finitely or diverges in magnitude. Let $L$ consist of integer vectors for which both combinations remain bounded. Its annihilator is a connected torus $H$, since $L$ is saturated. The restricted coordinate characters are nonzero because the individual frequencies diverge.

We verify the hypotheses of $\mathcal P(A)$ for these restricted characters, with the varying new group treated as a single additional group. Let $B$ be a matrix with a lattice basis of $L$ as rows. Project $P_l,Q_l$ separately onto $\ker B$, at bounded cost since $BP_l,BQ_l$ remain bounded. The projected columns represent functionals on the real character space of $H$. Their errors in the equations $W(v)=aU(v)$ of the old groups are bounded, since those slopes are fixed. Project the functional pair to the common solution of these fixed linear equations, again changing it by a bounded amount by finite-dimensional linear algebra. The evaluations $U(v)$ on **all** coordinates still diverge in magnitude. Thus at one sufficiently late index the pair meets condition 1 and shows $(v,0)\notin R$ for every new representative. This is condition 2 for a single additional group.

Consequently the limiting tests pass on each coset of $H$ with relative Haar measure at least $\beta(A,(|A|+1)q)$, by the total cost bound and closure of $\mathcal B$ under translations. These coset averages control the tests evaluated at $P_l x+Q_l t$. Indeed for a continuous function on the phase torus, replacing it by its average over translates by $H$ changes the pullback by a weak-* null sequence. This follows for characters since the changed terms have frequency vectors tending to infinity and the Riemann–Lebesgue lemma applies. Use uniform approximation for continuous functions. For the product of the limiting passing indicators approximate the individual factors in $L^1$ by continuous functions in $[0,1]$. This costs uniformly little both on each coset, by the uniform one-dimensional marginals, and in area on $D$ by the preimage bound. The varying forbidden sets likewise cost vanishing area relative to their limits. This proves (3).

Write $F_l$ for the indicator of passing the finite-frequency part. The densities
$$
                        f F_l G_l/w
$$
are uniformly bounded, converge weakly as measures to $f\,dx\,dt$, and have mass tending to one. Indeed $F_l$ can be removed with vanishing error under $f$, and weak-* convergence applies with the fixed bounded factor $f/w$. Normalize to probabilities. Continuity of $J$ now contradicts the failures.

At each step choose a sufficiently late candidate also preserving $\mathcal P(A)$ by Section 2. This gives the subsequence, independently of the subsequent test choices. Finally for any assignment of open tests take a weak limit of passing densities for successive initial segments. Each forbidden region in $D$ is relatively open and eventually receives zero measure. The limit passes all tests almost surely. The bound on $J$ gives mass at most $C h_*(r)$ on every open ball of radius $r\le1$, by weak convergence. The mass bound on fine covers, using $h_*(r)/g(r)\to0$ and the bounds by powers, proves Theorem 2. $\square$

## 4. One deletion family acting at all rows

We first handle a family with
$$
                       \sum_j\chi(p_j)\le q/10,\qquad p_j=|J_j|. \tag{4}
$$
From the supplied positive null sequence take provisional slopes $0<b_i\le 2^{-i^4}$, with $i$ starting at a sufficiently large fixed integer, and thresholds $M_i=i$. We will apply Theorem 2 to a compact family in measure determined only by these provisional pairs. The rectangle $D$ ensures that $y=x+t b_i$ stays in $(0,1)$.

For deletion $j$ and row $i$ with $\lambda_j\ge i$ use the given test at that row. This costs at most $q/10$ per row altogether. When $\lambda_j<i$ and $p_j\ge\sqrt{b_i}$, avoiding a slightly enlarged arc at the base suffices since the difference of phases is at most $2 i b_i$. Use a single base test per $j$, enlarging on each side by the supremum of these displacements over all such provisional rows, or zero if there are none. Starting late enough gives $2i b_i\le p_j/2$ in this case. The total base cost is at most $\sum_j\chi(2p_j)\le q/5$ and covers the original base tests as well. Empty arcs can always be discarded.

The remaining low-frequency deletions at row $i$ have $\lambda_j<i$ and $p_j<\sqrt{b_i}$. Let $D_i$ be the union in $(0,1)$ of these physical deletions. It is open and has length at most
$$
                  3\sum_{p_j<\sqrt{b_i}}p_j
                  \le \frac{3q}{10\log(e/\sqrt{b_i})}.
$$
Use **one** extra test at frequency $i$, forbidding the image $B_i$ of $D_i$ under $y\mapsto iy\bmod1$. This image is open, covers every remaining violation after pullback, and has length at most $i|D_i|\to0$ uniformly over (4). Starting late enough ensures its cost is at most $q/2$.

We check the compactness required for this last test. For each fixed $i$, the possible $D_i$ form a precompact family in measure. Discarding arcs of length below $\delta$ in the definition costs at most $3q/(10\log(e/\delta))$ in measure. There are boundedly many remaining arcs, each giving boundedly many component intervals since $\lambda_j<i$. Unions of a bounded number of intervals are precompact in measure by convergence of endpoints. Taking images under multiplication by $i$ increases symmetric difference by at most a factor $i$. Thus each fixed $i$ contributes a precompact family of $B_i$. Their union is still precompact since their measures tend uniformly to zero. Take its compact closure together with all arcs, the empty set and all translates. This family depends on the provisional pairs and budget alone.

Theorem 2 now gives a subsequence good for every family satisfying (4). In the rectangle $D$ all passing pairs have every required point in the remaining host.

## 5. Localizing positive measure to small entropy

For a family satisfying (1), take a small $L>0$ and a left endpoint $z\in K\cap[0,1-L]$. In the rescaled interval $z+L(0,1)$ those tests with $\lambda_j L\ge1$ are ordinary periodic deletions of the same fractions, translated in phase. Their total entropy tends to zero by summability. When $\lambda_j L<1$ the physical deletion pulls back to at most two open intervals, which can be used as arcs at frequency one on $(0,1)$. Each has width at most
$$
                       w_j=\min(1,p_j/(\lambda_j L)).
$$
Since the initial $z$ is retained, for any such interval to occur $z$ must be within $L$ to the left of an entering endpoint of the periodic deletion. The measure of those $z$ is at most $3\lambda_j L$ by counting endpoints and using $\lambda_j\ge1$. Hence the integral over the available $z$ of the entropy contributed by this test is bounded by
$$
                6\lambda_j L\chi(w_j)\le6\chi(p_j)
$$
and tends to zero for each fixed $j$. Dominated convergence and $|K|>0$ therefore give a choice of $z$ at every sufficiently small $L$ for which (4) holds in rescaled coordinates. Only interior points of the normalized interval are needed.

To retain the original gauge on returning to physical coordinates, before selecting the subsequence apply Theorem 2 with a smaller gauge $g_0$ satisfying $g_0(r)\le g(r/n)$ eventually for each positive integer $n$ and $g_0(r)/r^2\to\infty$. Such a gauge exists. Choose $r_k\downarrow0$ with $r_{k+1}<r_k/2$ so that $g(r/k)\ge k r^2$ for $0<r\le r_k$. Interpolate the values $(k-1)r_k^2$ at $r_k$ linearly in the variable $r^2$ with value zero at zero, starting at $k\ge2$. In this interpolation $g_0(r)/r^2$ lies between $k-1$ and $k$ on the indicated range. Thus the asserted bounds hold.

For fixed $L$ take $1/n\le L$. A similarity of ratio $L$ preserves dimension and takes infinite $g_0$-measure to infinite $g$-measure by pulling covers back. The map $(x,t)\mapsto(z+Lx,Lt)$ is such a similarity. Taking $2L<\eta$ proves Theorem 1. $\square$
