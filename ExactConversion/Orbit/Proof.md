# Dense matrix orbits with an undecidable exact locus

## 1. The results and the external input

Fix a prime $p$ and $R_p=\mathbf Z[1/p]$. Write $E=(1,0)^t$, $S=(0,1)^t$, $D=\operatorname{diag}(p,1)$. For the conclusions about undecidability we assume the local instruction result of [Quartz, Shevchenko, De Sterck and Liu](https://arxiv.org/abs/2611.06562v1) in the precise form of Proposition 5.1 of [Peng, Hexagon 2612.02002v1](https://hexagonmath.org/abs/2612.02002v1). We specify the input below. The Hexagon record lists primarily AI-generated text and a human-understanding field of 'none'. These applications are conditional. We give the intervening arguments, including the changes to the program and the matrix filter. This note does not certify those external instruction tables or claim priority.

**Theorem A.** A single fixed finite subset of $\mathrm{SL}_2(R_p)$ generates a semigroup $\Gamma$ of nonempty words with the following properties.

* The identity is absent and $\Gamma$ is dense in $\mathrm{SL}_2(\mathbf R)$.
* There is an explicit computable sequence of distinct matrices $T_\rho$ on one rational affine line. The following four questions about $\rho$ have **identical answers**, and their common positive set is computably enumerable complete under computable many-one reductions:
  1. Does $T_\rho$ belong to $\Gamma$?
  2. Does the orbit of the single rational vector $E$ contain $T_\rho E$?
  3. Does the orbit of $i\sqrt p$ in the hyperbolic plane contain $T_\rho(i\sqrt p)$?
  4. Does the congruence orbit of $D$ contain the ray of $T_\rho D T_\rho^t$?
* For **every** $\rho$, including every negative instance, $T_\rho$ lies in the closure of the diagonal image of $\Gamma$ in the product of the groups at **all finite places**, including $p$. It also lies in the closure for **all places except $p$**, including the real place. Closures here use product topologies. In either case one word suffices for each finite list of requested precisions. On any collection containing both $p$ and the real place, closure membership of the matrix is equivalent to actual membership.
* The hyperbolic-plane targets lie on one horocycle in the orbit of a fixed point under integer translations. On one fixed abelian surface, a finite collection of expanding étale self-maps of one degree yields the same undecidability for pullback of ample rays. Even the target line bundles can be taken in one automorphism orbit.

The affine vector claim is stronger than membership with two prescribed columns. The semigroup can have arbitrarily many words with the same first column a priori. The argument needs both a denominator filter and a sign restriction on the extra paths. The closure conclusions also apply to the vector and the actual symmetric matrices by continuous evaluation. They give no decision procedure for the exact locus.

**Theorem B.** With the same instruction input, there are fixed probabilistic finite automata having a single accepting state, an input consisting only of the initial rational distribution, and the following computably enumerable complete problems. The threshold is the equilibrium value $1/d$ in dimension $d$.

| Question about the acceptance probability of some word | States |
|---|---|
| Equal to the threshold | 3 |
| At least the threshold | 4 |
| Strictly greater than the threshold | 5 |

All transitions are invertible, rational, strictly positive, doubly stochastic and as close as desired to the uniform averaging matrix. The initial distributions lie on one rationally parametrized curve, a line in the first case. The exact test has minimum possible dimension in this doubly stochastic setting. There is no small-alphabet assertion. For related fixed-automaton results see [Rote](https://arxiv.org/abs/2412.05198).

## 2. A program with a second family of exits

Set $w=p^2$, $s=w^2$, $P=p^r$ for a sufficiently large even $r$. A local column is $(a,c)^t$ with $c\equiv1\bmod P$. Put
$$
 x_m=(P^m,1-P^{m+1})^t,\qquad
 M_{\delta,k}=\begin{pmatrix}\delta&0\\ Pk&1\end{pmatrix},\qquad
 D_e=\begin{pmatrix}1&-e\\0&P\end{pmatrix}.
$$
Use the edge $T=M_{\delta,k}D_e M_{1,h}$ with $\delta=\pm1$ and $h,k$ integral polynomials evaluated at $P$. It checks $a\equiv e\bmod P$ and outputs $T(a,c)^t/P$. The possible checked digits are in $\Delta=\{-1,0,1,2,3,4\}$.

**External input.** On unary lengths $m+1$ encoded by $x_m$, finite graphs of these instructions implement increment, fixed residue tests, division by $2$ or $3$ on multiples thereof, and multiplication by $2/5$ or $3/5$ on multiples of five. At every prime base at least seven the successful paths are exactly as specified on unary lines and every legal prefix has its next residue in $\Delta$. This last assertion includes failed guesses. The finite graphs and edge polynomials are independent of the base and length. This is the substantial external hypothesis.

For clarity, the specialization argument of Peng, Lemma 5.2, works by using formal polynomials with variable $P$. When $a(0)=e$, write $c'=c+Pha$ and $u=a-ec'$. The update $(\delta u/P,c'+ku)^t$ is polynomial with second constant term one. Thus every formal prefix is legal at every large prime. Its next constant digit belongs to $\Delta$ by reduction at infinitely many primes. A first formally invalid edge fails at every integer base greater than five because the mismatch is between one and five in absolute value. This gives the same path sets. Primitivity of columns is preserved by applying the adjugate of $T$ to the new column, which returns the old one up to sign. Hence unary lines at the primes give the exact unary columns since the second entry is one modulo the prime. Polynomial identity gives the column assertions at $P$.

Use the reversed two-counter program of Peng, §6.1. A fixed universal machine on input $(\rho,0)$ has a computably enumerable complete halting set. In a forward run start at length $2^\rho$. The valuations at two and three store the counters. An increment multiplies by the relevant prime $\ell$, a positive decrement multiplies by $5/\ell$, and a zero branch tests indivisibility by $\ell$. Permit decrement of the length down to one in the halt state. Reverse all transitions on their ranges. The resulting operations are exactly among those listed above. From length one at halt, reaching length $2^\rho$ at the initial state is equivalent to halting, since reversing any such path gives a valid run. Intermediate instruction states are private. At the initial state allow a full unary scan, deleting $n$ zeros and then the marker one on $x_n$. This returns $x_n$. Apply $M_{1,1}$ on the marker edge after deletion to give $(P^n,1)^t$ at a fresh sink. These are all the outputs of this exit.

**Additional exit.** Add a separate branch from length one which uses increment arbitrarily often to prepare $x_m$. Delete $\ell\ge1$ zeros with $D_0/P$, applying $M_{1,1}$ immediately after the last such deletion. Then delete $k\ge1$ further zeros, landing at the same sink on the last deletion. Each positive repetition count is implemented by a loop and a final edge, with the choice of phase change made by the final edge. All legal prefixes have digit zero or one during these deletions. In fact the first coordinate at the end is $P^n$ with $n=m-\ell-k\ge0$, and the second is
$$
 c=1-P^{m+1}+P^{m-\ell+1}
   =1+P^{n+k+1}(1-P^\ell)<-1. \tag{1}
$$
All $n\ge0$, $k,\ell\ge1$ occur. No such column is an original output, even as a line, since its two coordinates have opposite signs. But for any fixed $n$ and any modulus $N$, one can have $c\equiv1\bmod N$. Increase $k$ for the $p$-part and choose $\ell$ divisible by the order of $P$ modulo the prime-to-$p$ part, ignoring a trivial part.

**Single start.** Double states by signs, taking an edge of determinant $\delta P$ from sign $\epsilon$ to $\delta\epsilon$. Use the positive copy $f$ of the sink. From one fresh positive start at $x_0$ allow a choice of either initial sign on either program. A positive edge $D_1$ and a negative edge $M_{-1,2}D_1M_{1,2}$ both fix $x_0$ after dividing by $P$. Thus every successful path can terminate at $f$ by choosing its initial sign appropriately. There are no edges back to the fresh start or out of the sink.

## 3. Turning the paths into exact matrix products

Here are details of the adaptation of Peng, §§2–5. Give each signed state $y$ a nonnegative integer $b_y$ with distinct labels separated by at least nine. For sign $\epsilon$ put
$$
 \Phi_y=\begin{pmatrix}\epsilon s&1+s b_y\\0&1\end{pmatrix},
 \qquad F=\Phi_z T\Phi_y^{-1}
$$
on an edge $y\to z$. Choose $r\ge14$ even so every nonzero difference among the numbers $b_y+\epsilon d$, $d\in\Delta$, has $p$-valuation at most $r-12$. These numbers distinguish both label and digit. They do not depend on $r$.

The $F$ are integral with determinant $P$, bottom row divisible by $P/s$, and first row congruent to $(1,-1-s(b_y+\epsilon e))$ modulo $P/s$. This follows by multiplying the matrices, since the bottom row of $T$ is divisible by $P$ and the top row is $\delta(1,-e)$ modulo $P$. At a reached encoded column $Y=\Phi_{y'}(a,c)^t$ the ratio of its entries is $1+s(b_{y'}+\epsilon' d)$ modulo $P$ for digit $d$. Thus at a wrong state or digit
$$
 4\le v_p((FY)_1)\le r-8. \tag{2}
$$
At a matching step $FY/P$ is exactly the next encoded column. Every legal encoded column is primitive by the determinant of $\Phi_y$ away from $p$ and by $c\equiv1\bmod P$ at $p$. It is congruent to $E+S$ modulo $s$.

Let $Y_{\rm start}$ be the encoded starting column. Write
$$
 z_n=1+s(b_f+P^n),\qquad Y_n=(z_n,1)^t.
$$
For $n=2^\rho-1$ the column $Y_n$ occurs exactly on halting. Indeed its residue forces state $f$ and (1) excludes the added branch. Even **line** reachability under the raw integer generators $F$ from $Y_{\rm start}$ to $Y_n$ has this equivalence. After the first wrong step, division by the largest common power of $p$ gives a column with first coordinate a unit at $p$ and second divisible by $p^4$, by (2) and the bottom row bound. All later $F$ preserve that condition. This excludes the required line. Legal paths preserve the exact normalized column, whose second entry is one modulo $P$, excluding its negative.

### Full matrices and a small-denominator filter

Call $U=[W,Y]\in\mathrm{SL}_2(\mathbf Z)$ a completion if $W\equiv E\bmod s$ for the reached $Y$. These exist by Bézout and addition of multiples of $Y$. Choose $U_0=[W_0,Y_{\rm start}]$ with $(W_0)_2$ divisible by $P/s$ in the same way. Add the step $F_{\rm loop}=U_0\operatorname{diag}(1,P)U_0^{-1}$. It fixes the start after division by $P$ there, has the same row bounds modulo $s$ and $P/s$ as needed, and satisfies (2) elsewhere. Indeed it maps $Y$ to $\det[Y,Y_{\rm start}]W_0+P\det[W_0,Y]Y_{\rm start}$ and the distinct signed labels give the valuation bounds on the first determinant. Only the start is in its own state.

Define
$$
 Q=\begin{pmatrix}w&2\\0&1\end{pmatrix},\quad
 R=\begin{pmatrix}w&0\\-1&1\end{pmatrix},\quad
 H_j=\begin{pmatrix}P&0\\s j&1\end{pmatrix},\quad
 D_0'=[W_0,PY_{\rm start}].
$$
Use the following generators divided by the positive square root of their determinants:
$$
 G_F=QFQ^{-1},\qquad K_j=R^{-1}H_j R\quad(-1\le j\le P-2),
 \qquad A=QD_0'R/w^2.
$$
The last two generators, also normalized, are
$$
 L_b=\begin{pmatrix}1&-1\\p^{2b}&0\end{pmatrix},\qquad b=3,4. \tag{3}
$$
All normalized matrices are in $\mathrm{SL}_2(R_p)$. Write $\Gamma$ for the resulting semigroup.

Every completion $U$ of a reached column gives
$$
 B(U)=QUR/w\in\Gamma. \tag{4}
$$
Indeed, for a computation write $D'$ for the product of its steps starting on the right with $D_0'$, and $m$ for the factor count. Then $D'S=P^m Y$, $D'E=W+bY$ with $s\mid b$ by determinants and reduction modulo $s$. Extra start loops increase $m$ leaving $b$ unchanged. The product $H_{j_m}\cdots H_{j_1}$ fixes $S$ and sends $E$ to $P^m E+s\sum_{a=1}^m P^{a-1} j_a S$. The digit sums cover the intervals from $-(P^m-1)/(P-1)$ to $P^m-1-(P^m-1)/(P-1)$ by translation of standard digits. Thus one can cancel $b$ exactly. The corresponding product of step, start and correction generators normalizes to (4).

**Converse.** For every $\gamma\in\Gamma$, the least valuation of an entry in its **first column** equals the least valuation of any entry. It is at most $-2$. If it is $-2$, then $\gamma=B(U)$ for some completion of a reached column.

Here is a proof including the extra generators (3). Work with integral representatives primitive at $p$, removing positive powers of $p$ when needed. Let $d$ be the determinant valuation of such a representative, so normalization gives minimum entry valuation $-d/2$. Write $\lambda_i$ for the line of $(i,1)^t$ modulo $w$, and use $E,S$ also for their lines. The types, with pending representatives $A(M)=QMR/w^2$, are as follows.

| Type | Image modulo $w$ | Kernel modulo $w$ | $d$ |
|---|---|---|---|
| $G_F$ | $E$ | $\lambda_2$ | $r$ |
| $K_j$ | $S$ | $\lambda_1$ | $r$ |
| $L_b$ | $E$ | $\lambda_1$ | $2b$ |
| $QUR$ | $\lambda_2$ | $\lambda_1$ | $4$ |
| $A(M)$ | $E$ | $S$ | $r-4$ |
| Failed update | $E$ | $\lambda_1$ | $>4$ |

For $G_F$ use the row congruences and $P/s$ divisibility to get $E(1,-2)$ modulo $w$. The second row of $K_j$ is $(P+wsj-1,1)$. The row of $U$ at the bottom is $(0,1)$ modulo $s$, giving $QUR\equiv (2,1)^t(-1,1)\bmod w$. In $A(M)$, $M$ is the start $D_0'$ or $FU$ from a step on the left of $QUR$. Its determinant is $P$, its first row $(x,y)$ reduces to $(1,0)$ modulo $s$, and its bottom row is divisible by $P/s$. The top-row contribution to $A(M)$ is $E(x-y/w,y/w)$ and the other contribution vanishes modulo $w$.

The only adjacent matches of left kernel with right image are $G_F(QUR)$ and $A(M)K_j$. The first gives $A(FU)$ after extracting $w^2$. The second is $QMH_jR/w^2$. In the start or legal case $MH_j/P$ is a completion, by its columns and determinant. Thus the result reduces to the fourth row of the table. Otherwise $e=v_p(y)$ satisfies (2). The first row of $MH_jR$ is $(wPx+(wsj-1)y,y)$. Dividing $A(M)K_j$ by $p^{e-2}$ therefore gives $E(y/p^e)(-1,1)$ modulo $w$. The bottom-row contribution vanishes since $r-4-(e+2)\ge2$. The determinant exponent becomes $2r-2e>4$. This proves the final row. The new $L_b$ never participate in a match.

Replace matches until none remain. At any remaining join, write each factor of exponent at least four as an outer product modulo $p^3$ by pivoting on a unit entry. The inner pairing across the join has valuation zero or one since the lines do not match modulo $p^2$. After dividing the product by this power of $p$, the primitive result retains the left image and right kernel modulo $p^2$ by the outer product formula. Its determinant exponent drops from the sum by at most two. Iteration gives at least $4+2(k-1)$ for $k$ factors. Equality at four requires a single $QUR$ factor. The surviving right kernel is always one of $S,\lambda_1,\lambda_2$, whose reductions modulo $p$ all exclude $E$. Thus the first column attains the minimum valuation as claimed. Only positive scalars were removed. This also excludes the identity.

## 4. Exact orbit and local closure

For $n=2^\rho-1$ put
$$
 T_\rho=B([E,Y_n])=\frac1w
 \begin{pmatrix}w^2-w z_n-2&w z_n+2\\-1&1\end{pmatrix}.
$$
The first column has minimum valuation $-2$. By (4) a halting computation realizes the matrix. Conversely suppose $\gamma E=T_\rho E$. The converse filter yields $\gamma=B([W,Y])$. Comparing first columns gives
$$
 w W-Y=wE-Y_n,\qquad \det[wE-Y_n,Y]=w. \tag{5}
$$
Write the reached column as $Y=(\epsilon s a+(1+s b_y)c,c)^t$. Then
$$
 \epsilon a=(b_f+P^n-b_y)c+(1-c)/w .
$$
Since $c\equiv1\bmod P$, reduction modulo $P/w$ and the label separation force $y=f$ and the corresponding digit. At that sink $a$ is a positive power of $P$ or one. If $c<-1$, the right side $(P^n-1/w)c+1/w$ is negative. Thus $c=1$ and the genuine exit has exactly the requested index. This proves the vector and matrix equivalences. Also $-T_\rho$ is impossible, since the filter would require a completion $-[E,Y_n]$, whose second column has second entry $-1$ rather than $1$ modulo $s$.

The stabilizer of $i\sqrt p$ in $\mathrm{SL}_2(R_p)$ is just $\{\pm I\}$. Indeed its elements have rows $(a,-pc)$ and $(c,a)$ with $a^2+p c^2=1$. Clearing a common denominator $p^j$ with $j>0$ forces both resulting integers divisible by $p$, first by reducing modulo $p$ and then by dividing by $p$ and reducing again. Thus $a,c$ are integral and the conclusion follows. This is also the stabilizer of the ray of $D$ under congruence, since determinants force the scalar to be one and the inverse matrix formula gives the same rows. Applying this argument to $T_\rho^{-1}\gamma$ proves the remaining equivalences. The matrix $T_\rho$ is an integer translation by $-z_n$ after a fixed fractional linear map, as can be seen by setting $z_n=0$ and adding $-z_n$ times the second row to the first. Hence the horocycle assertion. The decision problems are computably enumerable by exact word evaluation. Allowing **all** integer translation parameters in place of this sparse sequence preserves completeness, since the displayed reduction still applies.

**Finite places.** For any modulus $N$ choose $k,\ell$ in (1) so that $c\equiv1\bmod Ns$. The auxiliary exit at $f$ gives a primitive $Y'=(z',c)^t$ congruent to $Y_n$ modulo $Ns$. There exists a completion with $W'\equiv E\bmod Ns$. Starting with any determinant-one column, add multiples of $Y'$ to kill its second coordinate modulo $Ns$, then use the determinant to obtain the first coordinate. Equation (4) now realizes a matrix differing from $T_\rho$ by an element of $N\mathbf Z^{2\times2}$. This works simultaneously at all finite places with precision prescribed at finitely many.

**Real place with the other primes except $p$.** Each normalized (3) is elliptic of infinite order. Its trace $p^{-b}$ lies strictly between $-2$ and $2$ and cannot be a sum of roots of unity since it is rational and nonintegral. Its positive powers are dense in the circle stabilizing its center, as are the powers with exponent divisible by any prescribed integer. The two centers are distinct, since they satisfy $p^{2b}z^2-z+1=0$ for distinct $b$. The circles generate a dense subgroup of $\mathrm{SL}_2(\mathbf R)$. For example conjugate the first center to $i$ and rotate about it to put the other at $it$ with $t>0$, $t\ne1$. The two Lie algebras are spanned by the matrices with off-diagonal entries $(-1,1)$ and $(-t,1/t)$ and zero diagonal. Together with their bracket they span $\mathfrak{sl}_2$. The closure is therefore the connected group. Equivalently one can use the inverse function theorem on three circle directions, taking a conjugate of the second direction by a small rotation in the first to obtain the third.

Given any modulus $M$ coprime to $p$, take powers of both generators which equal the identity modulo $M$ by finiteness of the group. These still generate a real-dense semigroup by the circle argument. Begin with a word realizing the desired finite congruence modulo $M$ as above and multiply it on the left by such a word to meet any real tolerance. This proves simultaneous approximation away from $p$. In contrast, a nonzero element of $R_p$ has product of its real and $p$-adic absolute values at least one. Hence simultaneous entrywise errors strictly below one at both places imply equality. This proves the precise closure dichotomy, also for the vector and actual congruence matrices.

## 5. One expanding system on an abelian surface

Fix an elliptic curve $C$ over $\mathbf Q$ and let $A=C^2$. Each integral column $v$ gives a map $v^t:A\to C$ using the group law. The numerical class of its pullback of the origin divisor is represented by $vv^t$. More explicitly this identifies symmetric integral matrices with a subgroup of numerical classes. Pullback of a generator of $H^2(C,\mathbf Z)$, written as the wedge of a basis of $H^1$, gives exactly a linear expression in the entries of $vv^t$ on $A(\mathbf C)$. These matrices span the symmetric lattice. Equal matrices thus give equal numerical classes, and restriction along $x\mapsto u x$ for integer columns $u$ has degree $u^t vv^t u$, proving injectivity. Pullback by an integral matrix $B$ acts as $H\mapsto B^t H B$.

For each normalized generator $g$ use the map with matrix $B_g=p^b g^t$, now choosing one common large $b$. These are integral, with determinant $p^{2b}$ and degree $p^{4b}$, by the index on first homology. They are étale and can all be made expanding in a common flat metric by increasing $b$ until the least singular value exceeds one for each. The same conclusion holds for every nonempty composition. The class $D$ is ample by the product polarization. The targets can be taken to be
$$
 w^2 T_\rho D T_\rho^t,
$$
pullbacks of this polarization by the isogenies $wT_\rho^t$. As $T_\rho$ varies by left multiplication by an integral shear, these target line bundles are pullbacks of one fixed bundle by automorphisms, so have a common Hilbert polynomial with respect to their own powers. The semigroup of pullback operators on rays is exactly the congruence action of $\Gamma$. Therefore deciding whether a given target ray is reached from the fixed one is computably enumerable complete even with all the restrictions above. Taking rays is essential here. On actual classes the determinant grows by a fixed factor at every step, giving a length test.

**Actual curves, without passing to classes.** Use instead the finite raw $F$ from §3 before the optional loop. A common large positive integer multiple $mF$ makes every map expanding and all have the same degree $m^4P^2$. Write $C_v$ for the image of $C$ by the column $v$ in $C^2$, for nonzero integral $v$. Two such elliptic subgroups coincide exactly when the rational lines coincide, by tangent spaces in one direction and surjectivity of multiplication by nonzero integers in the other. The image of $C_v$ under $mF$ is $C_{Fv}$. Hence exact reachability of $C_{Y_n}$ from $C_{Y_{\rm start}}$ is computably enumerable complete, even though all these smooth curves lie in one $\mathrm{SL}_2(\mathbf Z)$ orbit by primitivity. In particular this also tests whether a supplied rational point of infinite order on the target subgroup lies on any reachable curve. For example one can supply the point $Y_n P_0$ with $P_0$ as below. Distinct rational lines give elliptic subgroups meeting in a finite group by the determinant isogeny.

**Actual points with finite correspondences.** Take a curve $C$ with a rational point $P_0$ of infinite order. For example on $y^2=x^3-2$ one can take $(3,5)$ by the Nagell–Lutz criterion. For each normalized generator $g$ of §3 take the correspondence $[d]y=(dg)x$ on $C^2$, with a common $d>0$ clearing denominators. It is finite étale over either factor by base change of isogenies. Allow each directed step to use any one of these fixed correspondences, and ask whether a chain over $\overline{\mathbf Q}$ connects $w E P_0$ to $w T_\rho E P_0$. The endpoints are rational. Modulo torsion the group of algebraic points on $C$ is a rational vector space, so necessity follows from Theorem A. Conversely fix a word realizing the vector and take a single division point $P'$ with $[d^m]P'=P_0$, where $m$ is its length. Use at each stage the corresponding partial product applied to $w E$, multiplied by $d^m$, as integral coefficients of $P'$. These points satisfy the equations exactly and give the requested endpoints, since the final coefficient vector before clearing denominators is integral. This proves the same completeness for this point problem. Intermediate points need not be rational.

For another consequence within the geometric realization framework, take the finite projective diagram consisting of $\mathbf P^1$ and the graphs of the fixed projective generators as correspondences in $\mathbf P^1\times\mathbf P^1$, with the two projections. Include a fixed marked point $i\sqrt p$ after extension to $\mathbf C$. Under the separate simultaneous stable-bundle Quot realization for finite projective diagrams, these fixed correspondences and incidence projections can be realized on one chosen polarized smooth projective complex surface. Reachability by their finite compositions is then undecidable on the transported targets when supplied by their parameters via these fixed identifications. This observation is conditional on that realization and concerns repeated use of a finite diagram. It gives no hardness for a single application or for intrinsic equations of arbitrary Quot schemes.

## 6. Exact, weak and strict acceptance by fixed automata

Use just the fixed raw integer generators $F$ of §3 before the optional loop. For $z=z_n$ the integer
$$
 q_F=(1,-z)F_{i_m}\cdots F_{i_1}Y_{\rm start}
$$
vanishes for some word exactly on halting by the line argument of §3. The empty word is never a witness by the label separation.

For the three tests first construct rational linear representations of dimensions two, three and four. Each has a variable column $v_z$, fixed invertible transition maps, and a fixed nonzero linear functional $\varphi$.

1. Start with the column $(1,-z)^t$, apply the maps $F_i^t$ and evaluate against $Y_{\rm start}$. This gives $q_F$ with reversed word order, immaterial for existence.
2. Use symmetric matrices $H$ of order two, start at $-(1,-z)^t(1,-z)$, apply $H\mapsto F_i^t H F_i$, and evaluate at $Y_{\rm start}^t H Y_{\rm start}$. This gives $-q_F^2$.
3. Adjoin a single unchanged coordinate initially $1/2$ and add it to the second output. This gives $1/2-q_F^2$ and is positive exactly when $q_F=0$, by integrality.

For each representation of dimension $d-1$ let $V\subset\mathbf Q^d$ be the zero-sum hyperplane. Choose a rational linear isomorphism $J$ to $V$ for which the first coordinate is $\varphi$. This is possible by completing nonzero functionals to dual bases. Extend the transported transition maps on $V$ by zero on the all-ones direction, calling these extensions $A_i$. Put
$$
 P_i=\mathbf1\mathbf1^t/d+\eta A_i,\qquad
 \pi_z=\mathbf1/d+\frac{\alpha}{z^a}J v_z ,
$$
with $a=1$ in the first case and $a=2$ otherwise. Here $z\ge1$. Sufficiently small fixed positive rationals $\alpha,\eta$ make every initial column and transition strictly positive by boundedness of $v_z/z^a$ and finiteness of the alphabet. Each transition is invertible by the direct sum and doubly stochastic since the perturbation kills the constant and has zero column sums. Its deviation from uniform averaging can be arbitrarily small. After $m$ letters, the first coordinate minus $1/d$ is exactly the corresponding linear output times $\eta^m\alpha/z^a$. Take the first state as the sole accepting state. Equality, weak inequality and strict inequality in the three cases give Theorem B. With two doubly stochastic states the centered space is a line, and a centered scalar vanishes along a word exactly when the initial scalar vanishes or a zero multiplier occurs. This proves the stated minimality.

In the strict example, a negative instance has supremum exactly $1/5$ but never attains it, since all scores are strictly negative before adding the threshold and the centered products tend uniformly to zero for sufficiently small $\eta$. In the weak example the supremum is always $1/4$, and attaining it is undecidable. In all cases no computable bound in the encoded initial distribution can bound the shortest successful word on all positive inputs. Otherwise finite search would decide the corresponding problem.

## 7. Scope of the checks

The tests in Check.py use exact arithmetic for the added exits, the signed fork, the determinant and column comparisons, the inert matrices and the stochastic embedding on samples. They do not test universal computation or replace the external local instruction result. The matrix filter, orbit transfers and stochastic argument apply to any supplied instruction family satisfying the hypotheses of §2.
