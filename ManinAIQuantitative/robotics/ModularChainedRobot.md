# Exact steering horizons for modular chained-form robots

Consider the quantized chained system with two horizontal controls \(X,Y\). Its updates are
\[
X^\sigma(x,y,z)=(x+\sigma,y,z),\qquad
Y^\tau(x,y,z)=(x,y+\tau,z+\tau x),\qquad \sigma,\tau\in\{-1,1\}.
\]
The three coordinates are read modulo positive integers \(M,N,d\), respectively, with \(d\mid\gcd(M,N)\). Each unit command costs one time step. The model has no state obstacles. We compute the shortest command schedule between all pairs of states and the worst-case length. The equal-period case is the standard four-generator metric on the finite Heisenberg group.

These controls are exact flows of the two coordinate vector fields for unit time, with \(z\) changed by \(x\) only during the \(Y\) flow. The same bilinear term \(xy'\) governs both their commutator and the group law
\[
 (x,y,z)(x',y',z')=(x+x',y+y',z+z'+xy').
\]
The divisibility assumption makes this law well defined. The finite central coordinate is the interaction output analogous to the finite-image branch of Manin's bilinear problem. For this steering problem, the key extra fact is that a fixed horizontal command budget realizes an entire interval of integral interaction outputs. [Manin's bilinear problem](https://arxiv.org/html/2007.10632v3#S7) · [Quantized chained-form reachability](https://arpi.unipi.it/handle/11568/72629) · [Motion planning with chained-form lattices](https://www.centropiaggio.unipi.it/sites/default/files/quantized-icra04.pdf)

## Exact point-to-point distance

For a start \(g\) and a goal \(h\), use the relative endpoint \(g^{-1}h=(x,y,z)\). In coordinates, subtract horizontal positions and set the relative third coordinate to \(z_h-z_g-x_g(y_h-y_g)\). Left translations preserve control edges. Write \([t]_m\) for the least nonnegative representative of \(t\) modulo \(m\).

For each sign pair \(\sigma,\tau\in\{-1,1\}\), compute
\[
 a=[\sigma x]_M,\qquad b=[\tau y]_N,\qquad w=[\sigma\tau z]_d.
\]
For a candidate horizon \(L\), discard this sign pair if \(L<a+b\). Otherwise set
\[
 s=\left\lfloor\frac{L-a-b}{2}\right\rfloor,\qquad
 F=\max_{0\le i\le s}(a+i)(b+s-i).
\]
The target is reachable within \(L\) commands exactly when, for at least one sign pair, the integer interval
\[
 [ab-F,F]
\]
contains an integer congruent to \(w\) modulo \(d\). The test uses a constant number of arithmetic operations. The product is a concave quadratic in \(i\), so its maximum is at one of the two integers nearest \((b+s-a)/2\) after clamping to \([0,s]\). Testing a residue reduces to checking whether \(ab-F+[w-(ab-F)]_d\le F\). A horizontal path followed by a central loop gives an upper bound \(\lfloor M/2\rfloor+\lfloor N/2\rfloor+2\lceil 2\sqrt{\lfloor d/2\rfloor}\rceil\), as shown below. Binary search up to that bound takes \(O(\log(2+M+N+d))\) integer operations on integers of \(O(\log(2+M+N+d))\) bits. A shortest schedule is returned in at most six run-length blocks, and six is sharp.

### Area interval for given command counts

First work with integral coordinates. Changing horizontal signs \(\sigma,\tau\) also changes the sign of \(z\) by the factor \(\sigma\tau\). For nonnegative integral endpoint \((a,b)\), suppose the command counts are \(a+i\) positive and \(i\) negative \(X\) commands, and \(b+j\) positive and \(j\) negative \(Y\) commands. Write \(P=a+i\) and \(Q=b+j\). Across the trajectory the smallest \(x\) is \(-u\) for some \(u\ge0\). The difference of largest and smallest \(x\) is at most \(P\), since the positive and negative horizontal command counts are each at most \(P\). Thus
\[
 z=\sum_{Y^+} x-\sum_{Y^-}x\le Q(P-u)+ju\le PQ.
\]
The endpoint of the reversed command word has third coordinate \(ab-z\), since each product of one signed horizontal \(X\) increment and one signed horizontal \(Y\) increment is counted exactly once between the two words. Consequently \(z\ge ab-PQ\).

To realize any integer \(t\) between \(0\) and \(PQ\), place the \(j\) commands \(Y^-\) at \(x=0\), all positive \(X\) commands before the negative ones, and the \(Q\) commands \(Y^+\) at one or two consecutive \(x\) coordinates on the positive \(X\) segment. For \(Q>0\), writing \(t=kQ+r\) with \(0\le r<Q\) places \(Q-r\) commands at \(x=k\) and \(r\) commands at \(x=k+1\). If \(Q=0\), there is only \(t=0\). This word has at most seven runs, and its reverse realizes all \(t\) between \(ab-PQ\) and \(0\) by choosing the original third coordinate \(ab-t\). Thus the whole interval is attainable, with the exact command counts. With \(i+j\le s\), increasing either count pair cannot shrink the interval. Taking the maximum product over \(i+j=s\) gives the stated formula at a fixed lift.

### Why four lifts suffice

Every modular command word lifts to the integers. Fix the signs of its lifted horizontal endpoint so the normalized lift has \(a,b\ge0\). If \(a\ge M\), replace \(a\) by \(a'=a-M\). If \(b>0\), use \(\lfloor M/2\rfloor\) extra \(X\) pairs and no extra \(Y\) pair. The length is at most \(a+b\), and the new interval width is
\[
 (a'+2\lfloor M/2\rfloor)b\ \ge\ d-1.
\]
Thus every third-coordinate residue is available. If \(b=0\) and the wanted third-coordinate residue is zero, the straight path suffices. If \(b=0\) and that residue is nonzero, the original lifted word used at least two \(Y\) commands. Use one \(Y\) pair and \(\lfloor M/2\rfloor\) extra \(X\) pairs after replacing \(a\) by \(a'\). The length is at most \(a+2\), and the interval width is \(2(a'+\lfloor M/2\rfloor)\ge d-1\). This covers the same residue. The argument interchanges \(a\) and \(b\) in the interval formula, so the same reduction removes windings in \(b\) using \(N\). Applying the reductions until \(a<M\) and \(b<N\) proves that each sign pair needs only its least nonnegative lifts. Sign changes on the constructed command word give the original endpoint.

In particular, for a central target \((0,0,z)\), all four choices give the integral lift \(a=b=0\). The largest available absolute central coordinate at length \(L\) is \(\lfloor\lfloor L/2\rfloor^2/4\rfloor\). Exact worst-case central steering therefore takes
\[
 C(d)=2\lceil 2\sqrt{\lfloor d/2\rfloor}\rceil
\]
steps. It is attained at the residue \(\lfloor d/2\rfloor\). This gives the central-loop upper bound used for binary search.

## Sharp run-length compression

The construction for a fixed lift uses at most seven runs. Six are enough at a shortest horizon. Indeed the only possible seven-run word in the construction has a positive \(X\) run followed immediately by a negative \(X\) run at the end, or the corresponding reversed pair at the beginning. If both are nonempty, removing two consecutive opposing commands preserves the endpoint, contradicting shortest length.

Six runs are necessary at the central target \((0,0,11)\) whenever \(d\ge24\). The exact horizon there is \(14\). With at most \(13\) commands the central area magnitude is at most \(9\), and seven cancelling pairs permit absolute area up to \(12\). The horizontal periods are at least \(24\), so a shortest word has zero horizontal displacement even as an integral word. Its lifted area must equal \(11\), since every other representative has magnitude above \(12\). A shortest word cannot contain adjacent opposing commands, even after cyclic rotation, because rotation preserves a central endpoint. A shortest word with at most five runs therefore has at most four cyclic runs. The axes must alternate around the cycle, including after merging its first and last runs when they have the same direction. A nontrivial closed four-run path is a rectangle, so its area magnitude is the product of two side lengths whose sum is seven. The possible products are \(6,10,12\). The analytic construction therefore uses all six runs for this target.

## Forward-only controls

If the command alphabet is reduced to \(X^+,Y^+\), write \(x=[x]_M,y=[y]_N,z=[z]_d\) for the relative endpoint representatives. At any lifted nonnegative horizontal endpoint \((a,b)\) the reachable areas are exactly the integers from \(0\) to \(ab\), with each word having length \(a+b\). Consequently the shortest forward plan is the minimum of \(a+b\) over
\[
 (a,b)\in\{x,x+M\}\times\{y,y+N\}\qquad\text{with}\qquad ab\ge z.
\]
When \(xy\ge z\), no winding can improve on \(x+y\). If \(xy<z\), then \(z>0\). Each choice that winds a coordinate yields enough area as soon as both lifted coordinates are positive. This follows from \(z<d\le\min(M,N)\). If a zero coordinate is left unwound, its product remains zero. The first winding therefore suffices on each axis that needs one, proving the four-choice formula. The interval construction returns the corresponding forward plan in at most five run-length blocks.

The exact forward-only worst-case horizon is \(M+N\) for \(d\ge2\). A nonzero central target with both horizontal coordinates zero requires winding both axes. To prove the matching upper bound, take \(xy<z\), since a direct horizontal plan fits the budget when \(xy\ge z\). If exactly one horizontal representative is zero, wind that axis. If both vanish, wind both. If \(x,y>0\), then \(xy\ge x+y-1\) implies \(x+y\le\max(M,N)\), because \(xy<z\le d-1\). Wind the smaller-period axis to obtain length at most \(M+N\). For \(d=1\), the forward horizon is \(M+N-2\), the diameter for the two independent directed cycles. For equal periods \(m\ge2\), the forward horizon \(2m\) sharpens the bound below \(4m\) in the proof of Lemma 4.1. [Diaconis–Saloff-Coste, Lemma 4.1](https://pi.math.cornell.edu/~lsc/papers/Modgr.pdf#page=15)

## Effective central image

The same formulas depend only on the subgroup generated by the interaction. Suppose the third state lies in an abelian group \(W\) and a unit \(Y^\tau\) command adds \(\tau x c\) for a fixed \(c\in W\) of finite order \(d\) dividing both horizontal periods. A goal with third coordinate \(z'\) is reachable from a start with coordinate \(z\) if and only if \(z'-z\) belongs to \(\langle c\rangle\). Each coset carries precisely the preceding modular instance, by writing the third displacement uniquely as \(t c\) for \(t\in\mathbb Z/d\). The formulas give the exact forward or reversible distance from the same horizontal and central data. For example, with a register modulo \(q\) and interaction coefficient \(\lambda\), use the effective central modulus \(q/\gcd(q,\lambda)\). The ambient register size can exceed the modulus controlling the steering horizon.

## Sharp equal-period horizon

When \(M=N=d=m\),
\[
 D(m)=\max\{\,2\lfloor m/2\rfloor,\ 2\lceil 2\sqrt{\lfloor m/2\rfloor}\rceil\,\}.
\]
In particular \(D(m)=m\) for even \(m\ge8\) and \(D(m)=m-1\) for odd \(m\ge9\). A residual horizontal corner forces the first lower bound, and the central target above forces the second. The following area estimate proves the matching upper bound.

**Area estimate.** Let \(K\ge2\) and \(0\le a,b\le K\). At horizon \(2K\), the integral third-coordinate interval has width at least \(2\lfloor K^2/4\rfloor\).

To prove the estimate, assume \(a\le b\) and write \(a+b=2q+r\) with \(r\in\{0,1\}\). The two factors in the maximizing product for \(F\) sum to \(T=K+q\), their lower bounds being \(a,b\). If \(b\le\lceil T/2\rceil\), the balanced product \(\lfloor T^2/4\rfloor\) is feasible. Here \(ab\le q(q+r)\). If \(q=0\), then \(ab=0\) and \(T=K\). If \(q\ge1\), recall that \(2\lfloor t^2/4\rfloor=(t^2-\epsilon_t)/2\) for a parity bit \(\epsilon_t\). The difference between the width \(2F-ab\) and \(2\lfloor K^2/4\rfloor\) is at least \(q(K-r-q/2)-1/2\). This is nonnegative since \(q\le K-r\) and \(K\ge2\). If \(b>\lceil T/2\rceil\), then \(F=b(T-b)\), so the width is \(b(2K-b-r)\). We have \(K/2\le b\le K\). The concave expression in \(b\) has minimum on this interval at an endpoint. The two endpoint values \(3K^2/4-rK/2\) and \(K^2-rK\) both exceed or equal \(K^2/2\) for \(K\ge2\). This proves the estimate.

For \(m\ge2\) take \(K=\max(\lfloor m/2\rfloor,\lceil 2\sqrt{\lfloor m/2\rfloor}\rceil)\) and choose closest horizontal lifts with suitable signs. The interval at horizon \(2K\) has width at least \(2\lfloor m/2\rfloor\ge m-1\), so it contains every residue. The trivial group gives \(D(1)=0\). For \(\lfloor m/2\rfloor\ge4\), the horizontal term dominates because \(2\sqrt{\lfloor m/2\rfloor}\le\lfloor m/2\rfloor\).

Diaconis and Saloff-Coste's Lemma 4.1 gives \(m-1\le D(m)\le m+2\) with the same commands and an idle command, which has no effect on the shortest length. The formula gives two fewer steps than that upper bound for all even \(m\ge8\) and three fewer for all odd \(m\ge9\). It determines all small cases as well. Blachère gives the exact word metric for the integral covering group, where there is no modular wrap. [Diaconis–Saloff-Coste, Lemma 4.1](https://pi.math.cornell.edu/~lsc/papers/Modgr.pdf#page=15) · [Blachère, integral word distance](https://doi.org/10.4064/cm95-1-2)

| Modulus \(m\) | Published upper bound \(m+2\) | Exact schedule length \(D(m)\) | Steps saved |
| ---: | ---: | ---: | ---: |
| 8 | 10 | 8 | 2 |
| 9 | 11 | 8 | 3 |
| 10 | 12 | 10 | 2 |
| 12 | 14 | 12 | 2 |
| 14 | 16 | 14 | 2 |
| 15 | 17 | 14 | 3 |
| 16 | 18 | 16 | 2 |
| 18 | 20 | 18 | 2 |

## Sharp rectangular horizon

For general periods let \(A=\min(\lfloor M/2\rfloor,\lfloor N/2\rfloor)\) and \(B=\max(\lfloor M/2\rfloor,\lfloor N/2\rfloor)\). Then
\[
 D(M,N,d)=
 \begin{cases}
 A+B,&d=1,\\
 \max(4,B+2),&d\in\{2,3\},\ A=1,\\
 \max(A+B,C(d)),&A\ge2,\ d\ge2.
 \end{cases}
\]
If \(d=1\), the horizontal projection is the whole state and gives the first case. In the other cases we can assume \(A=\lfloor M/2\rfloor\) by swapping the horizontal coordinates and replacing \(z\) by \(xy-z\), which exchanges the roles of the commands. Horizontal projection and central steering require \(A+B\) and \(C(d)\) respectively.

Suppose \(A\ge2\). Take nearest horizontal lifts \(a\le A\), \(b\le B\), with their signed coordinates. If \(b\le A\), the area estimate works with \(K=\max(A,C(d)/2)\), since \(2K\le\max(A+B,C(d))\). The interval width is at least \(d-1\). If \(b>A\) and \(a\ge2\), only positive commands already give width \(ab\ge 2(A+1)>d-1\), because \(d\le M\le 2A+1\). For \(b>A\) and \(a\le1\), horizon \(A+B\) admits \(i=\lfloor (A+B-a-b)/2\rfloor\) extra \(X\) pairs. The width \((a+2i)b\) is at least \((A-1)(A+1)\ge2A\) for \(A\ge3\). For \(A=2\), if \(a=0\) then \(i\ge1\) and the width exceeds \(d-1\). If \(a=1\) and \(b\ge4\), the width is at least \(4\ge d-1\). The only other case requiring extra width has \(a=1,b=3,d=5\). Here \(M=5\) and \(B\ge3\) implies \(N\ge10\) by divisibility, so \(i\ge1\) gives width at least \(9\).

Finally \(A=1\) and \(d\ge2\) imply \(d\in\{2,3\}\). If \(B\ge2\), choose horizontal residues \(x=0\) and \(y\) at distance \(B\) on its cycle, and a nonzero third-coordinate residue. The four-lift theorem gives \(a=0\), \(b\ge B\). At horizon \(B+1\) there is no room for an extra pair, so the third coordinate is zero. This proves the \(B+2\) lower bound when it can exceed the central lower bound \(4\). For the upper bound, use nearest lifts. The central target needs at most \(4\) commands. If \(a=0,b\ge1\), one extra \(X\) pair gives width at least \(2\) within \(b+2\) commands. If \(a=1,b=0\), one extra \(Y\) pair gives width \(2\) within \(3\) commands. If \(a=1,b\ge1\), the shortest horizontal budget already gives width \(b\). Only \(d=3,b=1\) needs an extra pair, for a budget of \(4\). In each case the budget is at most \(\max(4,B+2)\).

At \((M,N,d)=(2,100,2)\) the exact horizon is \(52\), while the maximum of the horizontal and central lower bounds is \(51\). At \((M,N,d)=(5,10,5)\) the exact horizon is \(7\), including every central residue at the horizontal lower bound.

## Several chained control pairs sharing one central coordinate

Suppose there are \(k\ge2\) horizontal pairs \((x_i,y_i)\), all coordinates including \(z\) have common period \(m\), and one command changes one \(x_i\) or one \(y_i\) by a unit. Changing \(y_i\) also changes \(z\) by the same signed unit times \(x_i\). The group law uses the interaction \(\sum_i x_i y_i'\). The exact worst-case horizon is
\[
  D_k(m)=2k\lfloor m/2\rfloor.
\]
The horizontal corner gives the lower bound. To reach an arbitrary target, write \(h=\lfloor m/2\rfloor\) and let the closest signed lifts have absolute values \(a_i,b_i\le h\). Concatenating words on the individual pairs adds their third coordinates, so the available integer intervals add and their widths add. This remains true with either horizontal sign. The case \(m=1\) is immediate. For \(h\ge4\), use the equal-period theorem on one pair to supply any required central residue at cost at most \(2h\). The other pairs use straight horizontal paths of cost at most \(2h\) each.

For \(1\le h\le3\) let \(S=\sum_i(a_i+b_i)\) and \(P=\sum_i a_i b_i\). The straight horizontal command counts supply combined interval width \(P\). Assume \(P<m-1\), so \(P\le2h-1\). The available spare commands total \(2kh-S\).

- If \(h=1\) and \(P=0\), then \(S\le k\), so at least two spare commands are available. On a nonzero pair, a single cancelling pair of commands on its zero axis supplies width two. When every pair is zero, the central loop costs at most four. If \(P=1\), only \(m=3\) needs consideration. With at least two spare commands, add one cancelling pair on the \((1,1)\) pair for width three there. The case of fewer than two spare commands forces \(k=2,S=3\), since \(S\le k+1\). In that case use the opposite sign lift of magnitude two for one coordinate of the \((1,1)\) pair. The spare command pays for this lift, and the resulting pair supplies width two using only horizontal command counts.
- If \(h=2\), the inequalities \(a_i b_i\ge2(a_i+b_i)-4\) give \(S\le2k+1\), leaving at least three spare commands. No pair can sum to four because its product would be four. A pair summing to three supplies width six with one cancelling pair on its smaller axis. If no pair sums to three, then \(S\le2k\), leaving at least four spare commands. Two cancelling pairs on a nonzero horizontal pair supply width at least four. For \((1,0)\) or \((1,1)\), use one on each axis. For \((2,0)\), use both on the zero axis. These cases also cover their swaps. If every pair is zero, the central loop costs at most six.
- If \(h=3\), the inequalities \(a_i b_i\ge3(a_i+b_i)-9\) give \(S\le3k+1\), leaving at least five spare commands. If a pair sums to at least two, two cancelling pairs give width at least seven. For the minimal \((1,1)\) choose one on each axis, and for the minimal \((2,0)\) choose both on the zero axis. The width is nondecreasing in either absolute horizontal coordinate at fixed cancelling counts. If every pair sums to at most one, then at least \(5k\) spare commands are available. Four cancelling pairs on one pair, two on each axis, give width at least eight.

In every case an interval of width at least \(m-1\) supplies the target central residue within the claimed budget. In particular for \(2\le m\le7\) the bound saves \(C(m)-2\lfloor m/2\rfloor=2\) steps compared with reserving the one-pair worst-case horizon for a designated central-correction pair and taking the horizontal worst case on all others.

## Growth polynomials and the first wraparound coefficient

The same interval formula answers a growth question posed by Mikhail Evseev. For a modulus \(m\), the growth polynomial records the number of elements at each distance from the identity. For fixed horizontal residue \((x,y)\), let \(I_L(x,y)\subseteq\mathbb Z/m\) be the union of the at most four projected intervals from the point-to-point theorem, with the sign factor restored to each third coordinate. The radius-\(L\) ball size and growth polynomial are

\[
V_m(L)=\sum_{x,y\in\mathbb Z/m}|I_L(x,y)|,\qquad
G_m(T)=(1-T)\sum_{L=0}^{D(m)-1}V_m(L)T^L+m^3T^{D(m)}.
\]

This is an explicit coefficient formula using interval union lengths. A projected interval of integral width at least \(m-1\) is the entire center. Any shorter interval splits into at most two ordinary intervals in \([0,m-1]\). There are \(O(m^2)\) interval operations per coefficient. The same construction works for the rectangular groups by summing over \(M N\) horizontal residues and using the central modulus \(d\), with \(MNd\) elements at the final horizon.

For \(k\) shared-center pairs, fix all horizontal endpoints. Initialize \(J_0(L)=\{0\}\) for \(L\ge0\), and define

\[
J_i(L)=\bigcup_{t=0}^{L}\left(J_{i-1}(L-t)+I_t(x_i,y_i)\right),
\]

where the plus sign is the set of pairwise sums modulo \(m\). Commands on distinct pairs have independent horizontal coordinates, and their central contributions add. Every word therefore gives one term of this recurrence, and concatenation realizes every element of that term. Summing \(|J_k(L)|\) over the horizontal residues and taking consecutive differences gives every coefficient in higher dimensions. The top degree is \(D_k(m)\) for \(k\ge2\).

The first degree at which the growth polynomial over modulus \(m\) differs from the infinite growth series is exactly

\[
L_0(m)=\min\{\lceil m/2\rceil,\lceil2\sqrt{m}\rceil\}.
\]

Indeed a quotient is injective on the integral radius-\(L\) ball exactly when its kernel has no nonidentity element of length at most \(2L\). A collision gives such an element by taking the difference. Conversely split a short kernel word into two words of at most \(L\) commands. The first word and the inverse of the second give distinct elements with the same image. Every quotient ball is the image of the corresponding integral ball. Thus the first failure of injectivity gives the first unequal sphere coefficient. A kernel element with nonzero horizontal displacement requires at least \(m\) commands, and a single-axis move attains \(m\). A nonzero central kernel element needs absolute area at least \(m\). The fixed-lift area theorem gives shortest length \(2\lceil2\sqrt m\rceil\), attained at area \(m\). For several pairs with zero horizontal displacement, let \(s_i\) be the number of cancelling command pairs allocated to pair \(i\). The absolute area is at most \(\sum_i\lfloor s_i^2/4\rfloor\le\lfloor(\sum_i s_i)^2/4\rfloor\). Allocating all commands to one pair attains this bound, so \(L_0(m)\) is the same in every dimension. In particular it is \(\lceil2\sqrt m\rceil\) for every \(m\ge15\), proving the numerical breakpoint reported in the question. [Evseev, finite Heisenberg growth polynomials](https://mathoverflow.net/questions/466094/polynomials-of-growth-for-finite-heisenberg-groups)

## Verification and scope

The formulas above have written proofs. The portable checker compares forward and reversible distances to independent breadth-first search for all 292,286 endpoints over 84 modular graphs. It simulates every returned reversible schedule, checks nine additional large-period schedules, exhausts five-run schedules at the sharpness example, and checks the higher-dimensional horizons across 2,113,349 states in 20 graphs. Independent integral graph search checks the first wraparound coefficient for moduli 2 through 64. [Node.js checker](check-modular-chained-robot.mjs)

The comparison in the table uses the published Lemma 4.1 bound for the same group and generating set. Manalang and Vidar describe word-length formulas for the prime-modulus groups in their abstract, and Manalang's earlier dissertation abstract also places its finite construction in the prime-modulus setting. Their full texts were unavailable for equation-by-equation comparison. The table uses composite moduli, and priority remains unverified for the exact composite, rectangular and higher-dimensional formulas. [Manalang–Vidar, journal abstract](https://old.dlsu.edu.ph/research/publishing-house/journals/manila-journal-of-science/volume-17-2025/mjs17-2-2/) · [Manalang, dissertation abstract](https://animorepository.dlsu.edu.ph/etd_doctoral/555/)
