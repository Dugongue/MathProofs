# One Pell curve. Exact congruence classes, smooth updates and universal iteration

**Main result.** On a single Pell curve, polynomial equations defining a total function on integral points give exactly the signed arithmetic rules below. For a smooth integral graph closure, point reachability is decidable. A fixed **singular** graph already gives computably enumerable complete reachability, even though every integral graph point is smooth. The proof is elementary given universality of register machines. It uses no conjectural arithmetic input.

This sharpens the distinction in *Rigidity and universal iteration on a product of Pell curves*. The example there uses two Pell coordinates and a smooth finite étale correspondence. Here one coordinate suffices if different branches are allowed to cross over the algebraic closure. The number of Pell coordinates thus matters for the smooth problem.

## Exact classification

Let $T$ be the group $a^2-2b^2=1$, written multiplicatively via $a+b\sqrt2$. Put $\delta=3+2\sqrt2$ and $\Gamma=T(\mathbb Z)=\{\sigma\delta^n: \sigma=\pm1,\ n\in\mathbb Z\}$. Indeed a positive element strictly between $1$ and $\delta$ would have $a=(t+t^{-1})/2=2$, impossible. Division by powers of $\delta$ now proves the description.

Consider a finite system of polynomial **equalities** over $\mathbb Q$ in the coordinates of input $x$ and output $y$ on $T\times T$. Single-valued means at most one integral output per integral input. Total means exactly one. All references to the geometry of the graph concern the reduced Zariski closure of the integral pairs, over characteristic zero.

1. **Normal form.** A total single-valued relation is equivalent on integral points to a finite list of branches
   $$ y^{B_i}=\epsilon_i\delta^{C_i}x^{A_i},\qquad B_i>0\text{ odd},\quad \gcd(A_i,B_i)=1,\quad\epsilon_i\in\{\pm1\}, $$
   where $A_i,C_i$ are integers. The classes $A_i n+C_i\equiv0\pmod{B_i}$ partition $\mathbb Z$ exactly. On its class the rule is
   $$ \sigma\delta^n\longmapsto\epsilon_i\sigma^{A_i}\delta^{(A_i n+C_i)/B_i}. $$
   Every list of this form is realizable. The classification and conversion are effective. A partial single-valued relation has disjoint classes of the same kind plus at most finitely many isolated integral pairs over unused signed inputs.
2. **Geometry.** For total relations the graph is smooth if and only if its projection to the input is finite étale, equivalently if all reduced slopes $A_i/B_i$ coincide. In that case all $B_i=B$, there are $B$ branches and the projection has degree $B^2$. In the general case the projection is still finite flat of degree $\sum_i B_i$. All integral graph points are smooth and the input projection is étale at each of them.
3. **Smooth dynamics.** With smooth graph closure one can compute all hitting times of a point or any Boolean combination of polynomial equations on $T$. They form an ultimately periodic set. A bijective integral update in this smooth case must be $x\mapsto c x^{\pm1}$ with $c\in\Gamma$.
4. **An undecidable iteration problem.** There is a single fixed total polynomial relation on one Pell curve for which reaching $1$ from a given integral point is complete for computably enumerable sets under many-one reductions. Its graph has crossing branches, each finite étale over both input and output, and the update preserves signs. The integer starting point can be restricted to the positive component under the specified real embedding.

**Comparison with generalized Collatz maps.** [Conway’s *Unpredictable Iterations*](https://gwern.net/doc/cs/computable/1972-conway.pdf) encodes register instructions in prime valuations. [Kurtz and Simon, Theorem 1.4](https://people.cs.uchicago.edu/~simon/RES/collatz.pdf) treat an all-starting-points question for a supplied Collatz function. Here we use a fixed update and a varying starting point. An additional constraint is that each branch must occupy the **entire** residue class given by the denominator of its reduced slope. One cannot freely refine such a branch to smaller classes in the polynomial graph. We give a three-step simulation satisfying this constraint. It uses different denominators on different branches. In the common-modulus convention of [Kionke, §1](https://arxiv.org/pdf/1511.05893), relatively prime type requires every numerator to be coprime to a single common modulus. Our construction does not satisfy that stronger condition. No conclusion about the classical $3x+1$ problem or universality under that common-modulus restriction is intended.

## Computing the graph with elementary arithmetic

Over $\mathbb Q(\sqrt2)$, $T$ is the multiplicative group by $t=a+b\sqrt2$, with inverse $a=(t+t^{-1})/2$, $b=(t-t^{-1})/(2\sqrt2)$. For fixed signs, each input equation reduces to
$$
\sum_{j=1}^s d_j\delta^{L_j(v)}=0,\qquad v=(n,m)\in\mathbb Z^2
$$
with nonzero algebraic coefficients and integral affine forms. The following argument works in **any** number of exponent variables with this common base. Thus it also removes the need for the general unit-equation algorithm in items 1–3 of the product-of-Pell-curves argument.

For $s\ge2$ choose an integer $D\ge0$ with $\delta^D>\sum_j|d_j|/\min_j|d_j|$ in the chosen embedding. At a zero the two largest exponents differ by at most $D$, since otherwise a term of largest exponent would strictly dominate the sum of the remaining absolute values. Enumerate ordered pairs $i,j$ and $q=0,\ldots,D$. Impose the linear equality $L_i-L_j=q$ and combine the two terms into $(d_i\delta^q+d_j)\delta^{L_j}$, dropping a zero coefficient. Repeat with strictly fewer terms. A single nonzero term cannot vanish, and an empty sum requires no further tests. Each surviving branch is exact because every combination is an identity under its imposed equality. This proves an effective finite union of systems of linear equalities. Intersect the lists for all equations and split signs. Presburger arithmetic decides functionality and totality.

For a single-valued system, a surviving system of equalities on $(n,m)$ gives an isolated pair or all integral points of a nonvertical affine line. A two-dimensional piece or a vertical line would contradict functionality. By solving the integer system the line is
$$ Bm=An+C,\qquad B>0,\quad \gcd(A,B)=1. $$
The line contains infinitely many integral points and its integral direction is $(B,A)$. With the chosen input and output signs $\sigma,\tau$, put $\epsilon=\tau^B\sigma^{-A}$. The corresponding curve $y^B=\epsilon\delta^C x^A$ is geometrically irreducible. In split torus coordinates its character vector $(-A,B)$ is primitive, so an integral change of character basis identifies the curve with a translated coordinate torus. The infinitely many integral pairs are Zariski dense in it. Consequently the original polynomial equations vanish on the **entire** curve.

If $B$ were even, every such pair would also give $(x,-y)$ on that curve, contradicting uniqueness. Thus $B$ is odd. For every $n$ satisfying $B\mid An+C$ both input signs now occur, with the unique output specified in item 1. If two branches had overlapping classes, they would agree at infinitely many integral inputs by uniqueness. Equality of exponents forces identical rational affine formulas, hence identical reduced $A,B,C$. Evaluating at positive inputs forces identical $\epsilon$. Remove duplicates. A nonempty complement of finitely many residue classes contains a full residue class modulo their least common multiple, so isolated pairs cannot supply totality. This proves the necessary assertions of item 1.

Conversely each branch consists of two polynomial coordinate identities over $\mathbb Z$, since multiplication and inversion on $T$ are integral polynomial operations. A union is expressed by setting to zero every product obtained by selecting one vanishing residual from each branch. If no branch holds, selecting a nonzero residual on each gives a nonzero product. The same construction can incorporate isolated pairs. The signed formula gives the promised functionality directly.

## Geometry and the algorithm for smooth graphs

Work in split coordinates over the algebraic closure. The reduced closure of a total graph is cut out in the torus by the product of the distinct irreducible binomials $y^{B_i}-\epsilon_i\delta^{C_i}x^{A_i}$. As a polynomial in $y$ this is monic of degree $\sum_i B_i$ with invertible constant term over the Laurent coordinate ring of $x$. The quotient is finite free of that rank, so the projection is finite flat, also before base extension by descent. Each individual branch is étale over the input since $B_i y^{B_i-1}$ never vanishes there.

Distinct branches of equal slopes have identical reduced $A,B$ and distinct constants. They are disjoint. Distinct slopes give two character equations with invertible exponent matrix over $\mathbb Q$, hence a simultaneous solution over the algebraic closure by Smith normal form and extraction of roots. At such a point the two branches have distinct tangent directions, given by $B_i\,dy/y=A_i\,dx/x$. The reduced union is singular and cannot be étale over the smooth base. No integral pair is shared by two branches since their input classes are disjoint. These arguments prove item 2. In particular if an original algebraic presentation is finite étale over the input, the integral graph closure is a union of its components in the total case. Every active curve component has dimension one, and the other components of a finite étale cover are disjoint.

For a common reduced slope $A/B$ the exponent update has the form $n\mapsto (An+C_i)/B$ with one branch per residue modulo $B$. Set $C=\max_i |C_i|$.
- If $|A|<B$, an interval $[-R,R]$ with integral $R>C/(B-|A|)$ is forward invariant. Outside this interval the absolute value decreases strictly until entry. Detect repetition on the finite set of signed states inside it.
- If $|A|>B$, beyond an integral $R>C/(|A|-B)$ absolute values grow strictly forever. For a given finite target enlarge $R$ to include all its exponents. Stop upon exit or repetition.
- If $|A|=B$ then $B=1$ by coprimality. The exponent map is a translation or reflection. A reflection squares to the identity, and translation hits a specified exponent by a linear test in the time. The sign update has period at most two in these cases.

A nonidentically zero Laurent polynomial on the split line has only finitely many roots. Compute them and test membership in $\Gamma$ by the Pell coordinates. Thus a Boolean polynomial target is finite or cofinite, and complements give the other hitting-time sets. For bijectivity in the smooth case $A=0$ is impossible. Counting signed states with output exponent in $[-N,N]$, each branch contributes $2(2N/|A|+O(1))$ inputs, since its output exponents advance by $A$ as input exponents advance by $B$. Bijectivity forces $B/|A|=1$, hence $B=1$ and $A=\pm1$. This proves item 3.

## Encoding one register step in three admissible branches

### A fixed machine and a fixed target code

Take a fixed universal register machine with a computably enumerable complete halting set, using increments with jump and zero tests with a decrement on the nonzero branch. Append a cleanup routine that decrements all counters to zero before entering a unique designated final state. Make that final state absorbing. Label the control states and counters by pairwise distinct odd primes $p_j,q_i$. Encode a valid configuration by
$$N=p_j\prod_i q_i^{a_i}$$
for current state $j$ and counter values $a_i$. Put $M=\prod_j p_j\prod_i q_i$. On a valid code the residue modulo $M$ determines the state and which counters vanish. An increment with state change from $j$ to $j'$ multiplies $N$ by $p_{j'}q_i/p_j$. A decrement multiplies by $p_{j'}/(p_j q_i)$, and a zero branch by $p_{j'}/p_j$. On the final state and residues with no unique state prime take multiplier one.

Write $\rho_i$ for the positive multiplier on residue $i$ modulo $M$. The reduced denominator divides both $M$ and $i$ by the divisibility tests. Therefore the induced total map $g$ has the form
$$
g(Mq+i)=U_iq+V_i,\qquad U_i=M\rho_i>0,\quad V_i=i\rho_i,\quad 0\le i<M.
$$
Here $U_i$ is an odd integer and $V_i$ is integral. All prime factors of $U_i$ divide $M$. Starting on a valid code the simulation stays valid and hits the particular integer $H=p_{\rm final}$ exactly when the original machine halts. The cleanup and positive multipliers ensure that a constant branch is unnecessary.

The displayed branches of $g$ cannot simply be read as Pell relations. A common factor of $U_i$ and $M$ would reduce the denominator of the slope and extend the polynomial branch to unwanted inputs. We next resolve this problem.

### Three scales

Choose a fresh odd prime $L>M$ and three further distinct odd primes $a,b,c$ coprime to $ML$. Put
$$
D=ab^2,\qquad E=bc^2,\qquad F=ca^2.
$$
We specify one integer update $f$ by a list of rules
$$r+Bt\longmapsto s+At \qquad(t\in\mathbb Z).$$
Such a rule has an admissible input class precisely when $B$ is odd and $\gcd(A,B)=1$ in this construction. Its Pell equation is $y^B=\delta^{Bs-Ar}x^A$ with positive sign constant. Indeed $An+Bs-Ar$ is divisible by $B$ exactly when $n\equiv r\bmod B$.

Use the following rows, the first two for each $0\le i<M$ and the last one just once.

| Stage | Input $r+Bt$ | Output $s+At$ |
|---|---|---|
| I | $Di+abM\,t$ | $Ei+1+c^2L\,t$ |
| II | $Ei+1+bcL\,t$ | $FV_i+2+a^2U_i\,t$ |
| III | $2+ca\,t$ | $b^2t$ |

**Coprimality.** The denominator and numerator pairs are $(abM,c^2L)$, $(bcL,a^2U_i)$ and $(ca,b^2)$. They are each coprime by the choices of primes and the prime support of $U_i$. They are all odd. Consequently the associated Pell update preserves signs.

**Disjointness.** The classes in stage I are distinct because $D/(ab)=b$ is invertible modulo $M$. In stage II, $E/(bc)=c$ is invertible modulo $L$ and the $M$ indices are distinct modulo $L$. Between stages I and II the residues are zero and one modulo $b$. Between II and III they are one and two modulo $c$. Between III and I they are two and zero modulo $a$. Thus all active input classes are disjoint.

**Totality.** Let $P=abcML$, a common multiple of all input moduli. For every residue $j$ modulo $P$ outside the listed classes add the rule $j+Pt\mapsto t$ with $0\le j<P$. The added rules have coprime pair $(P,1)$ and give an exact cover. Each is a genuine branch on its entire natural domain.

**Simulation.** For $N=Mq+i$, substitute $t=bq$ in I, then $t=cq$ in II, then $t=a\,g(N)$ in III. This gives
$$
DN \ \longmapsto\ E(Lq+i)+1
\ \longmapsto\ Fg(N)+2
\ \longmapsto\ Dg(N).
$$
At the first intermediate time the exponent is one modulo $b$, and at the second it is two modulo $a$. Neither can equal $DH$. Therefore an orbit starting at $DN_0$ for valid code $N_0$ hits $DH$ exactly when the register machine reaches its final state. In particular the padding rules are never used on this computation.

Lift every row to its Pell equation and use the polynomial union construction from item 1. The resulting fixed total update on $\Gamma$ takes the positive start $\delta^{DN_0}$ to the fixed target $\delta^{DH}$ at some time exactly on the complete halting set. Conjugating by $x\mapsto\delta^{-DH}x$ moves the target to $1$ while preserving polynomial definability, branch slopes and signs. All constants are computable and the input reduction needs no bound on their bit lengths. The hitting problem is computably enumerable by iteration. This proves completeness.

The distinct reduced denominators of I and III force distinct slopes, so the graph is singular by item 2. Each projection on each individual branch is finite étale, since both exponents are nonzero. The full projection to the input fails to be étale at the geometric crossings. Integral inputs never give a shared integral pair. This distinction is essential for the smooth decision result.

Finally, on rewriting the rules with any common modulus $P'$ divisible by $B$, a reduced numerator $A$ becomes $A(P'/B)$. For a proper divisor $B<P'$ that numerator is not coprime to $P'$. Thus the branchwise coprimality checked above gives no universality assertion for maps of relatively prime type with a single common denominator. $\square$
