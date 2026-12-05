# Binary observations of a scalar affine strip

Consider the stationary strip
\[
 qv_{n+1}=pv_n+s+r b_n,\qquad v_n\in\mathbb Z,\quad b_n\in\{0,1\},\quad n\in\mathbb Z.
\]
Its entire literal binary observation language is effectively classified. It is empty, full, a finite set of periodic streams, or, up to time reversal, the product of a full future with \(\{0,1\}^*P\) on the past read backwards. Here \(P\) is a computable nonempty finite set of periodic one-sided words. The last language is dense, proper and effectively \(\Sigma^0_2\)-complete. The algorithm returns the finite cycles and exact state recovery in the nonunit cases.

For a primitive rational slope with nonunit numerator and denominator and nonconstant forcing, two distinct forcing digits always give periodic lifts. Three digits suffice for a computable Cantor family of uniquely lifted words with distinct and aperiodic positive tails. The same behavior with one literal bit and one scalar state per phase has minimum period two, when the reduced slope over the full period has nonunit numerator and denominator.

## Primitive reduction and residue stripping

When both \(p,q\) are nonzero, let \(g=\gcd(p,q)>0\). Discard every digit \(b\) for which \(g\) does not divide \(s+r b\), then divide the equation by \(g\). If both survive, this divides \(s,r\) individually. If just one survives the input is constant. If neither survives the language is empty.

For a fixed digit or for \(r=0\), a nonunit coefficient in the primitive equation forces a constant state. Adjacent differences satisfy \(q\,\Delta v_{n+1}=p\,\Delta v_n\). Forward iteration gives \(|q|^k\mid\Delta v_n\) for every \(k\), and backward iteration gives \(|p|^k\mid\Delta v_n\). If either coefficient is a nonunit the difference vanishes. Test \((q-p)v=s+r b\). When both coefficients are units, choose any \(v_0\) and solve each way for all allowed input bits, constant or otherwise. When exactly one coefficient is zero, every state participates in only one equation and the allowed digits are those for which the nonzero coefficient divides \(s+r b\). When both coefficients are zero, the allowed digits solve \(s+r b=0\). These cases give the empty, singleton or full languages.

Suppose both bits survive, \(pqr\ne0\), and \(|q|>1\). If \(q\mid r\), all states of a full solution share the residue \(t\) determined by \(pt+s\equiv0\bmod |q|\). Substitute \(v_n=t+q w_n\) at every time. The equation becomes
\[
 q w_{n+1}=p w_n+\frac{(p-q)t+s}{q}+\frac rq b_n .
\]
This is an exact change of integral states and preserves the visible word. Repeat while \(q\) divides the new nonzero digit coefficient, whose absolute value decreases each time. At termination the two digits give distinct residues modulo \(q\). Each state then has at most one integral successor together with its digit. Reversing time exchanges \(p,q\) and negates \(s,r\), so the same normalization can force determinism in the reverse direction when \(|p|>1\).

## Two nonunit coefficients

Orient time so \(|p|>|q|>1\) and normalize to make the forward direction deterministic. In the new coordinates set \(D=\max(|s|,|s+r|)\). A predecessor satisfies
\[
 |v_n|\le\alpha |v_{n+1}|+\beta,\quad
 \alpha=|q/p|<1,\quad\beta=D/|p|.
\]
Every full past eventually enters the integer interval \([-K,K]\) for \(K=\lceil D/(|p|-|q|)\rceil+1\), and stays there in the negative direction. This follows by iterating the bound \(\alpha^j|v_0|+\beta/(1-\alpha)\). Repeated states occur arbitrarily far in the negative tail. Determinism forward from each repeated state forces a cycle on its whole forward tail, with all digits determined. Any two such cycles agree once their tails overlap. Thus the whole solution is periodic.

Enumerate the cycles of the deterministic graph on the \(2K+1\) states. Every possible cycle lies in that box by the predecessor estimate applied repeatedly around the cycle, and every enumerated cycle gives a full solution. Include every phase and undo the affine normalization. The lift of a specified word is unique: the homogeneous difference of two lifts has \(q^j\) dividing each entry for every \(j\).

## One unit coefficient

Orient time so \(q=\pm1\), and write \(v_{n+1}=A v_n+c(b_n)\) with \(A=p/q\) and \(|A|>1\). Every forward digit is allowed at every integer state. For \(r\ne0\) apply the residue normalization in reverse. In the normalized coordinates the forward denominator remains a unit, the reverse step is deterministic, and the contraction factor backwards is \(1/|A|\). Every infinite past therefore enters an explicit finite box and eventually follows a cycle of the reverse graph there. The finite reverse cycle list gives \(P\), including phases and their integer states. Any finite prefix in backwards read order can precede any member of \(P\), by starting from the appropriate cycle state and applying the bits in forward order. Every future is free. These two operations give all lifts. A past determines \(v_0\) uniquely because the difference of two candidate states is divisible by \(A^k\) for every \(k\). The constant-forcing case was covered in the primitive reduction.

If \(P\ne\varnothing\), the past language \(\{0,1\}^*P\) is countable, dense and proper. It is effectively \(F_\sigma\) by enumeration of its elements. To prove completeness, fix \(z\in P\) and a common multiple \(L\) of all periods. Flip its bit at \(j(L+1)\) iff the input \(x(j)\) is one. On an eventually-zero input the result is eventually \(z\). If there are infinitely many flips it cannot be eventually \(z\). It cannot eventually follow any other aligned periodic word in \(P\) either, since it agrees with \(z\) on arbitrarily late blocks of length \(L\) with no flips. This reduces the effective \(\Sigma^0_2\)-complete eventual-zero set. For this latter completeness fact, represent an effective \(F_\sigma\) set as an increasing union of effectively closed sets \(C_i\). At step \(j\) select the least index \(i\le j\) not excluded by the first \(j\) finite cylinder tests, with fallback \(j+1\). Emit one when the selected index changes. The selected index is nondecreasing and stabilizes exactly on membership in the union.

## Finite affine lattice marks

With two nonunits, filter the finite cycle list. The zero or two-unit cases reduce to finite bit blocks and ordinary integer equations. In the one-unit case, enumerate bit blocks on a finite interval covering all marked coordinates, with left endpoint \(a\). In the normalized coordinates, each relevant hidden state is an affine integral function of the single state \(v_a\) on a fixed block. Convert marks back through the known affine normalization when passing to those functions. Integer Smith normal form then gives the allowed \(v_a\) as empty, a singleton, a residue class or all of \(\mathbb Z\).

For a singleton and nonzero digit coefficient, follow the deterministic reverse transitions until a failure or a repeated state. This terminates by the contraction box and returns an exact eventually periodic past when one exists. For a residue class modulo \(m\), read the finite past prefix backwards and compute both \(A^j\) and \(\sum_{i=0}^{j-1} A^i c(b_{a-1-i})\) modulo \(m\). A finite automaton can choose a tail entrance and a cycle state, check the resulting residue at time \(a\), and follow that periodic tail forever. For all states the check is unnecessary. This gives an explicit Büchi description, with the remaining future unrestricted once the finite bit block is fixed. When the forcing is constant, use the constant-state test and filter the marked coordinates directly.

## Sharpness with three digits or two phases

Take \(2v_{n+1}=3v_n+d_n\) with \(d_n\in\{0,1,2\}\). Use the zero past up to \(v_0=0\), then use \(d_0=2\) to enter \(v_1=1\). At each positive even state choose either \(0\) or \(2\). At each positive odd state use \(1\). Positive states strictly increase. An all-odd tail would make the nonzero value \(v_n+1\) multiply by \(3/2\) at every step, which requires the initial \(v_n+1\) to be divisible by every power of \(2\). Thus there are infinitely many free choices. The resulting Cantor map and its inverse read finitely many symbols per requested position, since the even-visit digits are precisely \(0,2\) after the fixed start. If the positive digits were eventually periodic with period \(\ell\), the state differences \(v_{n+\ell}-v_n\) on that tail would obey the homogeneous recurrence. Divisibility by every power of \(2\) would contradict strict increase. The same homogeneous difference argument gives unique full lifting of these words.

For one bit per phase alternate
\[
 v_{2n+1}=v_{2n}+b_{2n},\qquad
 2v_{2n+2}=3v_{2n+1}+b_{2n+1}.
\]
The grouped slope is \(3/2\), and the four possible forcing values are \(3b_{2n}+b_{2n+1}\in\{0,1,3,4\}\). Use the zero past, exit via \(4\), choose \(0\) or \(4\) at positive even grouped states and \(1\) at positive odd grouped states. The same proofs show infinitely many choices, aperiodicity and unique full lifting. The grouped forcing value determines its pair of literal bits. Eventual periodicity of the literal bit stream would imply eventual periodicity of the grouped forcing stream. The stationary binary classification proves minimality of period two.

## Scope and sources

The earlier affine-strip theorem gives a general effective \(F_\sigma\) bound. The present result resolves the full stationary scalar binary class, with exact cycle recovery and a sharp aperiodicity threshold. Rational-base numeration and fractional-multiplication traces study related division recurrences, including richer alphabets and different time domains. The arithmetic argument here uses residue stripping and the two-sided trajectory requirement. [Frougny and Klouda, Rational base number systems for p-adic numbers](https://www.numdam.org/item/10.1051/ita/2011114.pdf) · [Kopra, On the trace subshifts of fractional multiplication automata](https://arxiv.org/abs/2005.05112)

PaperLib gives the general rational solve-from-window and uniqueness background. The integer residue change, contraction cutoff and sharp examples are proved directly here. The result is a proof in prose. [PaperLib TwoSidedDifference](https://github.com/google-deepmind/formal-papers/blob/642cfe616ff9cac7357068d0bb3f4043ef4a7be6/PaperLib/Algebra/LinearRecurrence/TwoSidedDifference.lean)
