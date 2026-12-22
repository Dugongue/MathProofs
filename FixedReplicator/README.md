# Undecidable attraction with fixed action sets and fixed strict preferences

**Main result (F3).** There are two fixed finite action sets and one fixed list of strict payoff orders against each pure opponent action for which uniform attraction of the unique sink content under bimatrix replicator dynamics is $\Sigma^0_1$-hard under many-one reductions. The same reduction works for minimal attraction and Lyapunov stability. Only integer payoffs vary. The sink omits exactly one corner. All forward trajectories except that corner approach the content pointwise, and there is no local source in the sense of Yuan and Sun.

These informal proofs address the fixed-dimension question at the end of Section 8 of Ruixue Yuan and Zhenyu Sun, [Undecidability of attraction in bimatrix replicator dynamics](https://hexagonmath.org/pdf/2612.05984v1), hereafter YS. We rely on their clock construction and analytic theorems including the strict variant. The key is to bound the number of switches of the real computation independently of the simulated transition table. A universal machine on a prescribed input would leave the problem of spurious infinite computations from arbitrary states.

## F1. A fixed real interpreter for arbitrary-start immortality

There is a computable construction from a deterministic tape machine to a compact domain $D$ in seven dimensions and globally Lipschitz rational piecewise affine maps $F,J$ satisfying all three conclusions of YS Lemma 5.1 with seven in place of four. The numbers of affine and absolute-value tests and of positive parts of affine forms are fixed. In particular $JF$ is the identity on **all** of $D$. A two-sided orbit in $D$ exists exactly when the machine has some infinite run. In that case a compact shift-invariant family of such orbits has uniform positive test and switching margins.

**Proof.** Use binary tape machines. To convert a larger alphabet, take fixed-length binary blocks, decode all blocks surjectively onto the alphabet and write a canonical representative. A finite acyclic sequence of read, write and move states implements each instruction, with the head at a block start at instruction boundaries. Any infinite run from an intermediate state reaches a boundary, and its current alignment defines the block partition thereafter. Conversely encode a genuine tape.

Number the binary machine states from $0$ to $s-1$. Write a finite program with one record per state. A header token encodes both instructions (one per bit), giving halt or the write bit and direction. Follow it by two unary target words, in bit order, each terminated by a delimiter. A halt target can be empty. The token alphabet is fixed. Let $m$ be the total token count.

Use two tape stacks, a program stack, a state counter, a timer and a finite control. The seventh coordinate records history. Encode stacks as

$$
d_0+d_1/b+d_2/b^2+\cdots
$$

with distinct positive integer digits up to a fixed $M$ and fixed integer $b>100(M+1)$. A top digit $d$ has closed band $[d-1/10,d+1/10]$. Restrict each stack to its allowed top bands. Pad the program forever with a fresh end token and denote its rational value by $P$. Stack operations are push $z\mapsto d+z/b$ and pop $z\mapsto b(z-d)$. For left and right tape values $l,r$, tops $a,d$ (current cell $d$) and write digit $w$, the right, stationary and left updates respectively are

$$
(w+l/b,b(r-d)),\qquad(l,r-d+w),\qquad(b(l-a),a+(r-d+w)/b).
$$

These are invertible on each branch as in YS Section 5.1.

The state counter is restricted to $[-1/10,1/10]$ or $[9/10,s+1]$, called zero and positive. The timer lies in $[-1/10,m+3]$. Finite control labels have disjoint bands of radius $1/10$ about consecutive integers, and changes of label translate by the difference. Unmentioned registers stay unchanged.

* At reset, enter header mode. Replace the program value $z$ by $P+\lambda z$ and the timer $t$ by $\lambda t$. Choose rational $\lambda>0$ with $\lambda (M+m+5)b^{m+1}<1/100$.
* Each nonreset step consumes one token by popping the program and adds one to the timer. In header mode with a positive counter, subtract one and skip the next two unary words, then return to header mode. With a zero counter, select the instruction by the scanned bit. Halt has no branch. Otherwise perform the tape update and remember the selected bit in finite control. For bit zero read the first word and reset immediately after its delimiter. For bit one skip the first word and read the second, resetting after its delimiter. Each unary stroke in a read word adds one to the counter.
* Skipping and reading use separate control labels for the indicated continuations. A skip consumes strokes without changing the counter. Header mode accepts only headers, word modes only strokes or a delimiter. No end token is consumed.

Each branch is an invertible affine map on the six coordinates. Allow exactly the boxes on which a branch is specified. An image may leave the domain. The timer forces a reset in every infinite tail. After each reset, through the first $m$ pops the error relative to the true program suffix is less than $1/100$. Thus every completed scan from reset follows the actual table. A scan must find a zero counter to return to reset. Even if its initial value was nonintegral, the number of records skipped identifies a valid state. The new counter is within $1/10$ of the target state. Thereafter the number skipped is exactly that state since the offset is preserved. The tape is consistent even from noncanonical stack values. Each push puts the new digit in its band, a pop undoes it exactly, and rewriting preserves the residual tail. Assign previously unseen digits on first exposure and fill unread cells arbitrarily. This produces an infinite machine run.

Conversely compactness of centered finite run windows gives a two-sided machine run from immortality. Expand it into control steps with integer counters and genuine tape stacks. Timer and program registers have a unique bounded realization from the infinite past. Indeed the maps between successive post-reset instants preserve the timer interval $[0,1/100]$ and program interval $P+[-\lambda(M+1),\lambda(M+1)]$, respectively, and have slopes at most $\lambda b^m<1/2$. This follows by the suffix estimate and the bound $M+1$ on the pre-reset stack magnitude. Hence they depend continuously on the past. All box boundaries have positive slack on these realizations. The expanded runs and all their shifts form a compact family by the bounded scan lengths and continuity.

To realize the domain, separate the boxes by a scalar rational linear functional $u$. Order the band coordinates lexicographically with the counter last, ignoring timer and history. Starting with counter weight one, choose each preceding weight so its smallest inter-band gap times the weight exceeds the entire weighted range of the later coordinates plus one. The projected intervals are disjoint. Impose the individual band unions and bounds, then the union of the projected intervals for allowed tuples enlarged by a tenth on both sides. These restrictions are exact since even the counter bands have gap $4/5$. Each union requires two endpoint inequalities and finitely many excluded open gaps expressible by absolute-value tests. Translate endpoint tests to positive thresholds. All numbers of bands and allowed tuples are independent of the program.

Give each allowed tuple a distinct positive integer history digit $h$. Append $H\mapsto h+H/B$ with $H\in[-1,h_{\max}+1]$ and $B>100(h_{\max}+2)$. Infinite pasts supply this stack by a convergent series. The inverse affine branch is selected by the resulting history band alone, even on images of points that leave the domain.

On the forward boxes use $u$ as selector, and on the image boxes use the new history coordinate. To switch from one affine formula to the next across a gap choose $v$ equal to the selector minus the gap midpoint. For each scalar difference $L$ of consecutive formulas use

$$
[L+C v]_+ - [C v]_+ .
$$

On the entire relevant compact union take rational $C$ so large that $C|v|>|L|+1$. This term is zero below the gap and $L$ above. Adding successive differences to the first formula gives the claimed global maps with effective margins and fixed feature counts, including zero differences. This proves F1.

## F2. Fixed dimensions, including the certificate problem

With fixed action counts the three decision problems in F3 are simultaneously c.e.-hard under its dynamical promises. Absence of the tropical path of YS Section 10 is c.e.-complete already at those dimensions for strict one-corner tables.

**Proof.** Apply Hooper's reduction in [David Ganz, Theorem 8.13](https://hexagonmath.org/pdf/2612.00734v1#page=92) to the empty-input halting problem. F1 supplies the inverse, features and tests used in YS equations (10) and (11). The error after one alternating update is bounded by $\rho^2\operatorname{Lip}(J)$ times the preceding error by subtraction and $JF(x)=x$. This works in seven coordinates. YS Lemma 5.2 uses one shifted coordinate per component in each batch, singles or opposite pairs for the listed features and tests, and fixed copies, complements and second realizations per output. No multiplicity depends on coefficient size. Keep every slot even for zero coefficients. Section 6 adds one reference per unit and two slow groups. Hence the group count $n$ is fixed before choosing the gain $g$. The large gain, small scaling, penalties and final small parameter affect coefficients only. The strict modifications of Section 9 preserve these counts. There are three core actions per group, stars and the prescribed dummy.

The backward extraction of YS Theorem 4.1 and Lemma 6.1 therefore gives a bounded F1 computation whenever the obstruction occurs. In the other direction the compact family in F1 gives the compact shift of visit words required in YS Section 8 by recording signs, continuous by the strict margins. Both slow groups are marked as there. Their Theorem 7.1 then supplies an exterior orbit approaching the content in backward time. The forward convergence and exclusion of local sources use only the payoff construction. Thus Sections 8 and 9 give precisely the asserted dichotomy. The same extraction for the inclusion in YS Proposition 10.3 uses the very same tested units, giving the certificate equivalence, and Lemma 10.1 gives enumeration. Clearing denominators rescales time, including time in the homogeneous velocity inclusion.

## F3. Freezing every strict preference

Here is a general finite-color principle. Let a total computable reduction from empty-input halting produce objects of finitely many computable colors. There exists a many-one reduction with just one color, obtained by selecting outputs of the original reduction.

Indeed, for a tuple of program indices $v=(v_1,\ldots,v_k)$ construct effectively a program with index $e(v)$ that runs $v_i$ on empty input where $i$ is the color of the reduction on $e(v)$. For explicit self-reference, let $s(a,v)$ compile a nullary program calling program $a$ on $(a,v)$. Take $a$ to be the index of the routine that on $(b,v)$ computes the color at $s(b,v)$ and runs the indicated program. Put $e(v)=s(a,v)$. Write $c(v)$ for the color of the reduction at this index. Some color $i$ has every natural number as the $i$th coordinate of a tuple of that color. Otherwise the vector of one missed number per color contradicts its own color. Fix such an $i$. On input $x$ search tuples with $v_i=x$ until $c(v)=i$. This terminates and gives the desired reduction. The choice of color is existential.

Apply this to F2 with colors the complete lists of strict orders. All conclusions hold together, including c.e.-completeness of path absence within one order type. In particular even on that type no computable bound in the input bit length can bound the first infeasible certificate level on positive instances, since finite levels are decidable. This does not classify unrestricted attraction.

## Further results

* [Catalytic copying and matrix rank](Geometry.md)
* [Independent sink pairs in symmetric games](Transfer.md)
* [Computability of the complementary attractor](Classification.md)

