# Exact steering with two primitives per clock slot

Consider the chained system on \((\mathbb Z/m)^3\) with primitive moves
\[
X^\sigma(x,y,z)=(x+\sigma,y,z),\qquad
Y^\tau(x,y,z)=(x,y+\tau,z+\tau x),\qquad \sigma,\tau\in\{-1,1\}.
\]
A clock slot permits at most one \(X\) move and at most one \(Y\) move. When both occur, their order is chosen independently in that slot. The clock cost is one slot whether one or two moves occur. This describes a controller with two actuators and two possible within-slot schedules. All claims concern this exact discrete model without obstacles. The comparisons use the four-primitive sequential controller and the same number of state residues.

Pancanti, Pallottino and Bicchi identify general optimal control for chained systems as open in §II and give a convergent minimum-time algorithm for their quantized model. Here we give a sharp formula and a direct steering construction for the specified finite slot alphabet. The algebra comes from the class-two central interaction \(xy'\), with admissible products and integer intervals tracked before reduction modulo \(m\). [Pancanti–Pallottino–Bicchi, minimum-time quantized steering](https://www.centropiaggio.unipi.it/sites/default/files/quantized-Allerton02.pdf#page=2) · [Bicchi–Marigo–Piccoli, quantized reachability](https://arpi.unipi.it/handle/11568/72629)

## Sharp worst-case horizon

The minimum horizon sufficient for all start and goal pairs is
\[
 D_{\mathrm{slot}}(m)=
 \begin{cases}
  0& m=1,\\
  4& m=4,5,\\
  \lfloor m/2\rfloor+1& m\ge2,\ m\notin\{4,5\}.
 \end{cases}
\]
The moves are right multiplications under \((x,y,z)(x',y',z')=(x+x',y+y',z+z'+xy')\). Left translation therefore reduces all distances to one starting state. We calculate third-coordinate increments on integral lifts. Reflection on either axis changes the sign of the third coordinate, and swapping axes changes \(z\) to \(xy-z\). Both transformations preserve the slot alphabet.

### No gaps at fixed command counts

Fix \(n\) slots and specify independently the \(X\) multiset of commands \(\{+1,-1,0\}\) and the \(Y\) multiset, each with \(n\) elements. A zero means the corresponding actuator is idle. Write \(a_t,b_t\) for the increments in slot \(t\), and \(P_t=\sum_{s\le t}a_s\), \(Q_t=\sum_{s\le t}b_s\). If \(\epsilon_t=1\) places the \(X\) move first and \(\epsilon_t=0\) places the \(Y\) move first, then
\[
 z=\sum_{t=1}^n b_t(P_{t-1}+\epsilon_t a_t),\qquad
 xy-z=\sum_{t=1}^n a_t(Q_{t-1}+(1-\epsilon_t)b_t).
\]
An order change alters the area by at most one. To exchange two neighboring \(Y\) increments in slots \(t,t+1\), first place their \(Y\) moves after the first \(X\) and before the second \(X\), respectively. Both \(Y\) increments now occur at \(x=P_t\), so exchanging them leaves the area unchanged. The second formula gives the same adjacent exchange for \(X\) increments by lining both up at the shared value of \(y\). These exchanges generate all multiset permutations. Thus a sequence of exchanges and order changes connects any two words for the fixed counts, with integer area changing by at most one at each step. Every integer between two attained values is attained.

For fixed sequences \(a_t,b_t\), let \(K\) be the number of slots in which both increments are nonzero. The order choices alone give an interval of width \(K\) centered at
\[
\sum_t b_t\,\frac{P_{t-1}+P_t}{2}.
\]
This follows by independently taking the lower or upper of two adjacent integer contributions in each active slot.

### Upper bound by interval width

We prove that for every \(n\ge4\) and every horizontal lift with absolute coordinates at most \(n-1\), there is an area interval of width at least \(2n-2\) within \(n\) slots. By reflection and swapping axes, assume \(0\le b\le a\le n-1\).

For \(b=n-1\), both coordinates equal \(n-1\). Use \(n-1\) positive commands and one idle slot on each axis. Put the \(X\) idle first and the \(Y\) idle last. In intersecting active slots put \(Y\) before \(X\). The area is \((n-2)(n-3)/2\). Reversing the full word, including the order inside the slots, gives area \((n-1)^2-(n-2)(n-3)/2\). The resulting interval has width \(3n-5\ge2n-2\).

Now let \(b\le n-2\). Use as many nonzero moves on each axis as its net displacement and the slot budget allow. There are \(\varepsilon_x=(n-a)\bmod 2\) idle \(X\) slots and \(\varepsilon_y=(n-b)\bmod 2\) idle \(Y\) slots. There is at least one \(Y\) command of each sign. Put the \(P=\lfloor(n+a)/2\rfloor\) positive \(X\) moves first, followed by the possible idle at the peak and then the negative \(X\) moves. The smallest \(X\) midpoint is \(1/2\), and the largest is \(P-1/2+\varepsilon_x/2\).

Take two \(Y\) assignments that swap a positive and a negative command between these extreme midpoint slots. Their areas as the within-slot orders vary have centers at distance \(2P-2+\varepsilon_x\) and widths at least \(n-\varepsilon_x-\varepsilon_y\). By the fixed-count result there is an interval of width at least
\[
  2P-2+\varepsilon_x+n-\varepsilon_x-\varepsilon_y
  =2n+a-2-\varepsilon_x-\varepsilon_y .
\]
This is sufficient whenever \(a\ge\varepsilon_x+\varepsilon_y\).

The only exceptions are \((a,b)=(0,0)\) for odd \(n\), and \((a,b)=(1,1)\) for even \(n\). In both cases with \(n\ge6\), use two disjoint swaps and the same \(X\) order. For \((0,0)\) the two low midpoints both equal \(1/2\), and two high ones equal \(P-1/2\). For \((1,1)\) take the lows \(1/2,3/2\) and the same two highs. The midpoint slots are distinct. Both signs have sufficient \(Y\) counts since there are at least two commands of each sign. The two-swap center difference is \(2n-6\) in each case. Adding the order interval width of at least \(n-2\) gives total width at least \(3n-8\ge2n-2\).

There are two small exceptions to this construction. For \((a,b,n)=(0,0,5)\), use horizontal increments \((1,1),(-1,1),(-1,-1),(1,-1),(0,0)\). Choose the within-slot orders to make each nonidle \(Y\) contribution equal to one. This gives \(z=4\), and the inverse word gives \(z=-4\) with the same counts. For \((a,b,n)=(1,1,4)\), write a slot as the two moves in execution order, omitting any idle. The following words have the same counts and yield \(-3\) and \(4\), respectively:
\[
  (X^-\,|\,Y^+\,|\,Y^+X^+\,|\,X^+Y^-),\qquad
  (Y^-\,|\,X^+\,|\,X^+Y^+\,|\,Y^+X^-).
\]
The two widths are eight and seven, completing the estimate.

For \(m\ge6\), set \(h=\lfloor m/2\rfloor\) and \(n=h+1\). The nearest signed lifts qualify. Width \(2h\) covers all central residues because \(m\le2h+1\). For \(m=4,5\), the same estimate at \(n=4\) suffices. For \(m=2,3\), use two slots and absolute nearest coordinates in \(\{0,1\}\). Two opposite diagonal slots at \((0,0)\) attain areas \(0,\pm1\). At \((1,0)\), the order of one positive \(X\) and two opposing \(Y\) moves attains the same three values. At \((1,1)\), the two positive commands give \(0,1\). For \(m=3\) the lift \((-2,1)\) adds \(-1\) by executing the positive \(Y\) move between the two negative \(X\) moves. This completes all upper bounds.

The construction is algorithmic. Choose the two words giving the endpoints of a sufficient interval, then use the adjacent swaps to transform one into the other and stop at a representative of the prescribed residue. Naively this takes \(O(n^2)\) exchanges. Each exchange needs a constant number of order changes and an incremental area update. There is no enumeration of the \(m^3\) state graph.

### Matching lower bounds

Write \(m=2h+1\) if \(m\) is odd. At horizontal corner \((h,h)\), a length-\(h\) word must move both axes positively at every slot. The area interval has width \(h\), so it supplies only \(h+1\) of the \(2h+1\) residues. Suppose \(m=2h\) with \(h\) even. One can choose either sign on each axis at this corner, but the area interval \([h(h-1)/2,h(h+1)/2]\) and its negative coincide modulo \(m\), because the sum of the endpoints is \(h^2\equiv0\). It again misses a residue.

For \(m=2h\) with \(h\) odd, use horizontal endpoint \((h,h-1)\). The \(X\) commands all have the same sign. The \(Y\) commands are positive with one idle slot. For positive \(X\), the minimum area is \((h-1)(h-2)/2\), achieved by using early \(Y\) moves before their \(X\) partners. Reversal gives the maximum \(h(h-1)-(h-1)(h-2)/2\), so width \(2h-2\) supplies only \(2h-1\) residues. The negative \(X\) lift gives the same residue interval since \(h(h-1)\equiv0\pmod{2h}\). This also handles \(m=2\).

For \(m=4,5\), a word of at most three slots ending centrally must have zero integral horizontal displacement. Each axis then uses at most one positive and one negative command. Its unit-edge path encloses signed area of magnitude at most one. Therefore the central target \(z=2\) requires four slots.

## Exact central correction

The attainable integral third coordinates at zero horizontal displacement within \(n\) slots form exactly the interval \([-A(n),A(n)]\), where
\[
 A(n)=\max\left\{0,\left\lfloor \frac{n^2}{8}+\frac n2-(n\bmod2)\right\rfloor\right\}.
\]
Consequently the worst pure central correction on \((\mathbb Z/m)^3\) takes exactly the smallest \(n\) with \(A(n)\ge\lfloor m/2\rfloor\). The individual third-coordinate residue \(z\) takes exactly the smallest \(n\) with \(A(n)\) at least its cyclic distance to zero. This gives two distinct time scales. Central correction grows as \(2\sqrt m\), while the full state diameter grows as \(m/2\).

For an integral loop, draw one straight horizontal-plane chord for each nonidle slot. Replacing it by the ordered unit moves increases or decreases signed area by \(1/2\) if the slot is diagonal and has no effect otherwise. In coordinates \(u=x+y,v=y-x\) the chord area is twice its area in \((x,y)\), and each nonidle chord has \(\ell_1\) length two. Let \(p_u,p_v\) be the total positive variations of \(u,v\). If there are \(s\) nonidle slots, closure gives \(p_u+p_v=s\). The range of \(u\) is at most \(p_u\). The signed area \(\int u\,dv\) has magnitude at most \(p_up_v\), by subtracting the minimum of \(u\) and bounding the positive and negative contributions separately. Hence the chord area in \((x,y)\) is bounded in absolute value by \(s^2/8\). For odd \(s\), both types of solo slots and the diagonal slots must each occur an odd number of times. Indeed the parity of the number of active commands on each axis is even, and the three counts sum to \(s\). The diagonal count is therefore at most \(s-2\) for odd \(s\), and at most \(s\) for even \(s\). The resulting integer bound is \(A(s)\). Directly, \(A(0)=A(1)=0\) and the displayed formula is nondecreasing, so \(A(n)\) bounds every shorter loop.

For even \(n=2(p+q)\) choose \(p,q\) as equal as possible. The rectangle of sides \(2p,2q\) in the rotated coordinates is drawn by \(n\) diagonal slots with chord area \(2pq\) in the original coordinates. Choose each within-slot order to add \(1/2\). The total \(2pq+n/2\) attains \(A(n)\). This construction includes the degenerate rectangle at \(n=2\).

For odd \(n\ge3\) start with the rectangle for \(n-1\), with \(p=\lceil(n-1)/4\rceil\) along the positive \(u\) side and \(q=\lfloor(n-1)/4\rfloor\) along the positive \(v\) side. Put that \(u\) side at \(v=0\), with the interior above it. Replace its \(p\) identical chords \((2,0)\) by \((1,-1)\), then \(p-1\) chords \((2,0)\), then \((1,1)\). The new chords at the ends are solo slots in the original coordinates. The extra rotated area is \(2p-1\), so the original chord area increases by \(p-1/2\). The number of diagonals decreases by one, losing \(1/2\) of within-slot correction. The net gain over \(A(n-1)\) is \(p-1\). For \(n=4k+1\) this gives \(2k^2+3k-1\), and for \(n=4k+3\) it gives \(2k^2+5k+1\). These equal \(A(n)\). Every maximizing loop and its inverse have the same signed command counts on each axis, since the horizontal displacement is zero. The fixed-count interval result gives all values between the two areas.

For finite modulus \(m\ge2\), \(A(m)\ge\lfloor m/2\rfloor\). A target central residue can thus be reached by a zero-horizontal integral lift within \(m\) slots. Any strictly shorter plan has fewer than \(m\) slots, so it also has zero integral horizontal displacement. The integral area bound gives the claimed finite distances. The case \(m=1\) is immediate. The diamond follows the standard \(\ell_\infty\) isoperimetric shape, while the parity correction and the exact integer interval use the two allowed orders within each slot. [Strang, the Minkowski isoperimetric problem](https://math.mit.edu/~gs/papers/maxareanewperim.pdf)

## Comparison and verification

Diaconis–Saloff-Coste's Lemma 4.1 bounds the diameter of the same state space using only the four single-axis commands by \(m+2\), with a horizontal lower bound \(2\lfloor m/2\rfloor\). For this synchronous model the horizon is one above the horizontal lower bound \(\lfloor m/2\rfloor\) once \(m\ge6\). Compared with the sequential model's horizontal lower bound, every \(m\ge6\) saves at least \(\lfloor m/2\rfloor-1\) clock slots. The clock comparison assumes both within-slot orders are physically available. [Diaconis–Saloff-Coste, Lemma 4.1](https://pi.math.cornell.edu/~lsc/papers/Modgr.pdf#page=15)

| Modulus | Sequential horizontal lower bound | Exact slot horizon |
| ---: | ---: | ---: |
| 8 | 8 | 5 |
| 9 | 8 | 5 |
| 10 | 10 | 6 |
| 12 | 12 | 7 |
| 14 | 14 | 8 |
| 15 | 14 | 8 |
| 16 | 16 | 9 |
| 18 | 18 | 10 |

The formulas have written proofs. The accompanying independent graph traversal checks full and central horizons for all moduli through \(60\). It also checks the interval construction on the integral graph at small horizons and the central maximum by endpoint dynamic programming through \(100\) slots. The result treats a finite, obstacle-free alphabet with ordered substeps. The cited general question concerns a broader class of controls and objectives. [Replay checker](check-parallel-chained-steering.mjs)
