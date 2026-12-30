# Exact schedules up to a transcendental continued fraction

Let $t=01101001\ldots$ be the Thue–Morse sequence, the fixed word starting in zero of $\sigma(0)=01,\ \sigma(1)=10$. For every sufficiently large integer $A$ put
$$
 \tau=[0; A+t_0,A+t_1,A+t_2,\ldots].
$$
This number is transcendental by Queffélec, *Transcendance des fractions continues de Thue–Morse*, J. Number Theory 73 (1998), 201–211, see also [Adamczewski and Bugeaud, §3](https://arxiv.org/pdf/math/0511677).

**Theorem.** There exist connected finite graphs $G,H$ and an integer $K\ge2$ such that for every $(a,b)\in\mathbb N^2$, writing $n=a+b$ and $X=G^{\boxtimes a}\boxtimes H^{\boxtimes b}$,
$$
 \Theta(X)=K^n,\qquad \alpha(X)=K^n\quad\Longleftrightarrow\quad b\le \tau a,
$$
where the capacity identity is unconditional and the equivalence concerns the independence number. The empty schedule is included. We may require $\alpha(X)\ge(1-C^{-n})K^n$ for any prescribed integer $C\ge2$.

This gives saturated transcendental sectors at the original length in [Shah, Question 1](https://hexagonmath.org/pdf/2612.11774v1#page=17). The proof uses the [permutation transfer and variable expansion](../ExactScheduleRealization/ShahExactTiles31.md) with [simultaneous reading](../ExactScheduleRealization/SimultaneousReading.md). We first describe an arithmetic test on finite paths, then show that all operator mass starting at the input is exhausted by finite paths. The latter is important because an infinite path would evade the arithmetic test.

## 1. A finite matrix test on prefixes

Give each bit an annotation from three choices. The annotations specify that the whole two-letter image under $\sigma$, just its first letter, or nothing is to be appended to a second string. Require a run of whole images, then optionally a single first letter, then only empty images. Require the first input bit to be zero. These restrictions are regular, enforced by a finite state before and after each symbol with designated initial and accepting states.

For a nonempty word of annotated symbols let the first string be its bits. The two strings agree exactly when the first is a prefix of its own substituted word and the annotations cut the image at the correct length. Such a cut exists precisely for prefixes of $t$. Indeed, after the initial bit, bit $i$ is determined by bit $\lfloor i/2\rfloor$ and the parity of $i$, and conversely this recursion gives the stated fixed point.

Encode each string by its base-three integer using digits 1 and 2 for bits 0 and 1. Appending a fixed string of length $k$ multiplies by $3^k$ and adds a constant. Thus the list of monomials of degree at most two in the two encodings, including 1, evolves by right multiplication of a row vector by fixed integer matrices $D_s$ indexed by the annotated symbols. For a fixed initial row $u$ (both encodings zero) and column $v$ extracting the square of the difference, the score
$$
 uD_{s_0}\cdots D_{s_j}v
$$
is a nonnegative integer, zero exactly for equality. Choose $A\ge2$ greater than every maximum absolute row sum of the $D_s$. This choice is independent of all lengths.

## 2. Sectors and seeds

Put $e=(1,0)^T$, $B(c)=\left(\begin{smallmatrix}c&1\\1&0\end{smallmatrix}\right)$ and
$$
 M_i=B(A+i)B(A+1-i),\qquad P_j=M_{t_0}\cdots M_{t_{j-1}},\qquad P_0=I .
$$
The matrices $M_i$ are positive unimodular of determinant one, with both column sums at least $A+1$. Since $\sigma(t)=t$, the slopes (second over first) of $P_j e$ are the even convergents starting with zero. They increase to $\tau$ by the ordinary continued fraction identities.

For each bit $i$ take a finite list of nonzero integral seeds generating all lattice points of the closed cone from $e$ to $M_i e$. Indeed subtract integer parts of the two real coefficients and include the finitely many nonzero integral remainders in the bounded parallelogram, as well as the endpoints. Every desired nonzero schedule is a sum of vectors $P_j w$ with $w$ a seed at bit $t_j$. In fact its slope lies between consecutive even convergents, so applying $P_j^{-1}$ gives a lattice point of that seed cone. Conversely all these vectors have slope below $\tau$.

## 3. Finite rules for a stack of words

Recall that the transfer permits finite label refinements, allowed transitions under permutations, word identities restricted to specified label classes, and semilinear monoid constraints on the counts of labels. Ordinary permutations on a prescribed list suffice for exact attainment. Conversely positive-length attainment yields orthogonal label projections partitioning a finite Hilbert space, unitaries obeying the indicated transitions and conditional identities on their subspaces, and a common fixed unit vector reading the label counts divided by total length as squared masses. When a class maps onto another we require also the complementary rule, so the same correspondence holds on subspaces.

Use two positions for each visible color as in [the position construction](../ArithmeticSchedules/Substitution32.md). The first positions are the initial sites and have their prescribed colors. Second positions are later sites of either internal color, or unused. All but the unused sites are active. We describe ordinary rows by a horizontal permutation $U$. It preserves initial versus later, active versus unused, terminal versus continuing, the annotated symbol and its two automaton states. Initial sites require the starting state and terminal sites require an accepting exit state. An initial row may be terminal. Each active site carries an integer column $z$ of the size of $v$ with entries bounded in absolute value by a fixed $L$ at least $\max_s\|D_s v\|_\infty$ and at least one. Require
$$
                  \sum_{\rm initial} u z=0,
$$
a homogeneous linear constraint on label counts.

A terminal row at symbol $s$ with bit $i$ cycles serial positions of a fixed word of counts a seed $w$ at $i$, preserving the seed type. Its first position has $z=D_s v$, all others zero.

A continuing row at symbol $s$ with bit $i$ consists of consecutive packets. Each packet has a parent color $c$ and a fixed color word of counts $M_i e_c$ where $e_c$ is a coordinate vector. Denote its length by $\ell_{s,c}$. Slots carry their serial index, the parent column $z'$ and the whole list of their columns, subject to
$$
                      \sum_{\rm packet} z=D_s z'.
$$
The data agree along the packet, with the last slot followed by a first slot. Such a list always exists for any allowed $z'$ by splitting each coordinate into $\ell_{s,c}$ integers in $[-L,L]$, since $\|D_s z'\|_\infty\le \ell_{s,c}L$.

A permutation $V$ maps later sites onto the first slots, matching their own color and column to the packet parent data. Each later site records the preceding symbol $s$ including its state data, constant along $U$, required to match the packet and to connect the preceding exit state to its own entry state. On those later sites of color $c$ require
$$
                        VU=U^{\ell_{s,c}} V .
$$
This is a conditional loop by taking the inverse of the right side after the left side. All rules are finite.

For a valid annotated prefix through index $j$, start with the terminal seed cycle and expand backwards one row per earlier symbol by these packets. Send each parent to its first slot. This partial bijection extends to a permutation. The cyclic orders give the word identity, including across each wrap. The initial column sum is $D_{s_0}\cdots D_{s_j}v$, so the score constraint holds. The initial counts are $P_jw$. Since lengths at least double at each expansion, later sites fit in the second positions. Disjoint sums give every required schedule. Unused sites may be fixed horizontally.

## 4. Frequency operators

Work on the $U$-fixed space of the active subspace. Every horizontally preserved class reduces $U$, and its projection acts here. Let $F$ be the compression of the first-color projection to this fixed space. It is a positive contraction commuting with every horizontally preserved label class, since these projections commute both with the color projection and with the fixed-space projection.

For a symbol $s$ let $E_s$ be the continuing subspace of this symbol in the fixed space and $J_s$ the later subspace with preceding symbol $s$ there. Write $T_s$ for restriction of $V^*$ to $E_s$, followed by projection to the later class with preceding symbol $s$. Then $T_s$ is a bijection from $E_s$ onto $J_s$. To see that the image is fixed, take adjoints of the conditional identities. For each parent color projection $Q_c$ within this later class and $h\in E_s$,
$$
 Q_c U^* V^*h=Q_c V^* U^{-\ell_{s,c}}h=Q_c V^*h.
$$
Sum over colors and use horizontal preservation of the class. Conversely given $g\in J_s$, place $VQ_c g$ at first slots and sum all translates $U^k VQ_c g$ for $0\le k<\ell_{s,c}$ over both colors. The sum is fixed because the terms after a full packet add to $VU g=V g$. It maps back to $g$. Injectivity follows since the first-slot components determine every slot of a fixed vector by horizontal propagation.

Write $m(h)$ for the column of the two color masses and $Z(h)$ for the sum of columns $z$ weighted by squared label masses. For $h\in E_s$ and $g=T_s h$,
$$
                  m(h)=M_i m(g),\qquad Z(h)=D_s Z(g).
$$
Indeed all slots of each packet type have the same mass, and the first-slot masses aggregate to the corresponding parent masses by the matching rules. Terminal masses for a fixed vector in a single terminal class are similarly $(w,D_s v)$ times the squared first-position mass.

Write $F_E,F_J$ for the two restrictions of $F$ and put
$$
 d(x)={\bf1}^T M_i(x,1-x)^T,\qquad
 p(x)=e^T M_i(x,1-x)^T,\qquad f(x)=p(x)/d(x).
$$
By polarization of the color equations,
$$
 I=T_s^* d(F_J) T_s,\qquad F_E=T_s^*p(F_J)T_s .
$$
Thus $W_s=d(F_J)^{1/2}T_s$ is unitary from $E_s$ onto $J_s$, and $F_E=W_s^* f(F_J)W_s$. The function $f$ is injective by the nonzero determinant. Consequently an eigenvector of $F$ in $E_s$ goes under $T_s$ to an eigenvector in $J_s$ with a single eigenvalue $x$. On this vector $T_s$ is $W_s$ divided by $\sqrt{d(x)}$.

## 5. No loss into infinite histories

Start with the initial component $h$ of the simultaneous fixed vector. It is $U$-fixed. We track the identities for $m$ and $Z$ by splitting at each step into the continuing classes $E_s$ and terminal classes (including symbol and seed), then applying $T_s$ on each continuing piece. Splitting is additive for these quantities since classes are disjoint label sets. The total contribution to initial color mass of a surviving piece $g$ after a history with product $P$ of bit matrices is $\mathbf1^T P m(g)$.

For the purpose of estimating these color contributions only, one may first split $h$ orthogonally into its $F$-eigencomponents. Indeed distinct eigenvalues stay distinct along any fixed history by §4 and horizontal preservation of the splitting classes. Thus color masses add at every history since the two compressed color forms are $F$ and $I-F$. For an initial eigencomponent and a particular history, the contribution $\mathbf1^T P m(g)$ equals the squared norm obtained along that history by using $W_s$ instead of $T_s$. At every step the eigenvalue on each split piece is unchanged by splitting, and passing to its successor of eigenvalue $x$ multiplies the norm squared by $1/d(x)$ relative to unitary transport. The corresponding normalized color column is multiplied backwards by $M_i$ to $d(x)$ times the preceding normalized column. The factors therefore cancel successively.

Extend each $W_s$ by zero outside $E_s$. The positive map
$$
                    \Phi(B)=\sum_s W_s B W_s^*
$$
on the fixed space satisfies $\Phi(I)=I-I_0$ where $I_0$ projects onto the initial class there, since the $J_s$ partition the later sites. Hence
$$
                    \sum_{k=0}^m\Phi^k(I_0)=I-\Phi^{m+1}(I)\le I .
$$
The traces of $\Phi^k(I_0)$ tend to zero by finite dimension. The sum of outer products of the initial eigencomponents is bounded by $\|h\|^2 I_0$. Applying $\Phi^k$ and taking trace proves that the surviving contributions to the initial color mass tend to zero.

For the auxiliary columns no eigencomponent splitting is needed. Along any history $g$ one has $\|Z(g)\|_\infty\le L\|g\|^2$. Every bit matrix has minimum column sum at least $A+1$, while each $D_s$ has maximum absolute row sum below $A$. Thus the infinity norm of the transported auxiliary contribution is at most $L$ times the corresponding transported color mass. Its sum over surviving pieces also tends to zero.

## 6. Conclusion

Expand the two identities until termination, with the remainders just bounded. Every terminal contribution to the initial score $uZ(h)$ is a nonnegative multiple of its string comparison square. Their sum is zero by simultaneous reading. Every terminal piece of positive mass therefore corresponds to a true prefix, since the finite state rules propagate along each nonzero history. Its transported color vector lies in the desired sector by §2. Summing and taking the limit preserves this closed sector, so $m(h)=(a,b)^T/(2n)$ has the required slope for $n>0$.

The transfer gives connected graphs for the four position colors. Taking the product of the two position graphs for each original color squares the common base, preserves connectivity and gives relative deficit at most $C^{-2n}\le C^{-n}$. This finishes the proof. The theorem does not classify unrestricted additive monoids.

