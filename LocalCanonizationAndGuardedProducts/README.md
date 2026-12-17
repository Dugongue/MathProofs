# Local canonization, signed bilinear paths and the cost of sharing a guard

Raw research notes. All arguments below are mathematical. No numerical experiments or formal verification are used. The scope is nonuniform shallow computation and the associated true universal theories. Priority is unverified.

## 1. A sharp locality boundary

Use bits throughout this section, with addition in the two-element field. For $m\ge1$ take four independent strings $y,t,u,x$ of length $m$. Put $x_0=0$. The invariant $F_m$ returns

$$y_i,\qquad a_i=t_i+t_{i-1}\ (i>1),\qquad c_i=u_i+t_i y_i,\qquad b_i=x_i+x_{i-1}+u_i.$$

There are $4m-1$ output bits on $4m$ input bits. Every output sees at most three input bits. Every input is read by at most three outputs. Only adjacent positions interact. Each fiber has size exactly two, since fixing $t_1$ determines all other variables in order. In particular the invariant of a uniform record is uniform. Write $P(y)_i=\sum_{j\le i}y_j$. The other record in a fiber is

$$J(y,t,u,x)=(y,t+\mathbf1,u+y,x+P(y)).$$

The identity follows directly by substitution. The map $J$ is a fixed-point-free affine involution. Equivalently these are orbits of a single affine transformation of order two. The invariant has degree at most two.

A selector chooses one record per fiber and returns it on both records. No computability of this choice is assumed.

**Claim.** For any fixed ordinary circuit depth $A$ and fixed $0\le\delta<1/8$, a size-$S$ ordinary AND/OR/NOT circuit $C$ on a uniform record $v$ satisfies

$$\Pr[\operatorname{dist}(C(v),c(v))\le 4m\delta]\le\tfrac12+\exp(-\Omega_{A,\delta}(m/\log^{O_A(1)}(2S)))$$

for every selector $c$, in the range $\log(2S)=m^{o(1)}$. Distance counts bit positions. The identity achieves exactly one half, since the two records differ in every $t$ bit. For exact agreement the exponent denominator can be taken to be $\log^{A'}(2S)$ with $A'$ the layered depth after padding. Section 2 gives the same power for fixed positive error tolerance. Size includes input and output wires.

Indeed, each fiber gives one chance to succeed on the selected member. Success on the other member requires closeness to $J(v)$. Fix $x,t,u$. The candidate $x$-field, XORed with the fixed $x$, must agree with $P(y)$ on at least a $1-4\delta>1/2$ fraction of positions. Apply Section 2 and average. The chance of producing a common valid representative on the two views is at most twice the exponential term, since at least one view must produce its mate. For a list of $L$ candidates on each view, the excess above one half for inclusion of the selected member is at most $L$ times the mate bound. Fixing independent random coins preserves these estimates.

**Why three is minimal here.** Every exactly two-to-one map from $n$ bits onto $n-1$ bits is balanced in each output coordinate. Every balanced function of at most two bits is affine, since its truth table has even weight and therefore no quadratic term. The linear part has a one-dimensional kernel. Its nonzero vector $k$ is independent of the record. Choose a position $j$ with $k_j=1$ and return $v+v_jk$. This is itself two-local. The conclusion uses the full cube and the one-bit deficit. The canonical map need not have bounded input read count.

**Source distinction.** Ganz, [Invariants versus Canonical Forms, Theorem 4.3](https://hexagonmath.org/pdf/2612.00981v1#page=26), already gives a three-local two-element construction by switching between two inverse problems. The selector argument is inherited from that work. Here the switch is distributed, input occurrences are bounded, the mate is affine, and the estimate concerns near-agreement as well as exact recovery. The longer-string bound below uses all prefixes.

## 2. A direct product with errors and resets

Let $q$ independent blocks of $m$ bits be uniform, $N=qm$. At each position request the parity of the prefix from the start of its own block. Consider a depth-$A$ layered circuit, with $S$ a power-of-two upper bound on layer sizes including outputs. A layer may be ordinary unbounded AND/OR/NOT or arbitrary gates of fan-in $K_j$. Set $K_j=1$ on ordinary layers and put

$$w=\log_2(2S),\qquad K=\prod_j K_j,\qquad p=1/(96^A K w^{A-1}).$$

For fixed $0<\epsilon<1/2$ and $mp\ge C_{A,\epsilon}w$,

$$\Pr[\text{agreement fraction}\ge1/2+\epsilon]\le \exp(-c_{A,\epsilon}Np/w).\tag{1}$$

The factor $q$ occurs in the exponent even when the circuit shares information freely across blocks.

**Restriction step.** We use the common partial decision tree lemma of Håstad in [Servedio and Tan, Theorem 3.4](https://theoryofcomputing.org/articles/v018a004/v018a004.pdf#page=13). For $S$ width-$k$ CNFs the failure probability under live probability $p'$ is at most $S(24p'k)^t$ for a common depth-$t$ tree leaving individual decision depth $w$. Complement DNFs as necessary. The lemma counts formulas, regardless of clause count.

In round one use $p_1=1/(96K_1)$ and subsequently $p_j=1/(96K_j w)$. An AND or OR flattens the preceding decision trees to a CNF or DNF of width at most $w$. An arbitrary gate can follow its input trees successively and hence has width at most $K_jw$. At the first layer replace $w$ in these widths by one. At every round follow the common tree on fresh fair bits. Choose the tree from the restriction alone. Each failure probability is conditional on the exposed past. The remaining bits stay independent and fair. The total failure probability is at most $AS4^{-t}$, with at most $At$ extra queries made. Preassign independent live marks at all layers to every original coordinate. Before accounting for these extra queries, the all-round survivors have independent probability $p$.

**Testing many endpoints.** Take a large constant $D$ depending only on $A,\epsilon$, and set $h=\lceil Dw/p\rceil$. Assume $m\ge 16h/\epsilon$, by increasing $C_{A,\epsilon}$. In each block take $B=\lfloor m/h\rfloor-1$ endpoints at positions $h+jh+r$ for $0\le j<B$, with a common offset $1\le r\le h$. Let $b=qB$. The union over offsets discards fewer than $2h$ positions per block. Thus if overall agreement is at least $1/2+\epsilon$, some offset has endpoint agreement at least $1/2+\epsilon/2$.

For a fixed offset the intervals of $h$ positions ending at those endpoints are disjoint. The number of all-round survivors in each is binomial of mean at least $Dw$. The chance that more than $\epsilon b/16$ intervals have fewer than $Dw/2$ survivors is at most $\exp(-\Omega_\epsilon(Dwb))$, by a binomial tail bound followed by a union bound over subsets of intervals. Take $t=\lfloor bw/A\rfloor$. The common paths and all endpoint output trees together expose at most $2bw$ further bits. This can empty at most $4b/D$ additional intervals with initially at least $Dw/2$ survivors. Choose $D\ge 64/\epsilon$ and large enough for the tail bound. At most $\epsilon b/8$ intervals are now empty except on the stated bad events.

Condition on the marks and revealed history. For each remaining endpoint there is a still free variable in its interval. In block order the corresponding prefix parities have a triangular dependence on one such variable per retained interval, with ones on the diagonal. Across blocks these matrices form a direct sum. Hence the retained true endpoint bits are independent and fair while their predicted bits are fixed. Even counting every discarded endpoint as correct, the required excess has probability $\exp(-\Omega_\epsilon(b))$ by the fair-coin tail bound.

To avoid losing a factor $h$ when $b$ is small, choose an independent uniform offset instead of taking a union bound. On every input with the required overall agreement, the average endpoint agreement over offsets is at least $1/2+3\epsilon/4$ by the discarded fraction. Thus a fraction at least $\epsilon/4$ of offsets reach $1/2+\epsilon/2$. The fixed-offset estimate suffices after division by this constant. Since $b=\Theta_{A,\epsilon}(Np/w)$, and $b$ may be made larger than a fixed multiple of $A$ by the hypothesis, the switching failure is absorbed as well. This proves (1).

## 3. Canonization with arbitrary integral output on two signed paths

Fix any nonzero integral bilinear map $B\colon\mathbb Z^r\times\mathbb Z^s\to\mathbb Z^k$. Choose fixed vectors $e,f$ with $v=B(e,f)\ne0$. Use one disjoint pair of unknowns per vertex and write $Z_j=B(U_j,V_j)$. The signs $Z_j=\pm v$ are easy to distinguish on the promise, even if the realizing vectors are enormous. Fix a nonzero coordinate $v_l$ and use the low $2+v_2(|v_l|)$ bits of the unknowns to evaluate that coordinate modulo the corresponding power of two. The two residues differ. This is a fixed finite lookup for each vertex. Signed magnitude or two's complement works with a fixed low-bit interface.

Build two vertices $(i,0),(i,1)$ at each level $0\le i\le m$. From a label $(y,a,c,b)$ of Section 1 set $a_1=0$, and use the equations

$$Z_{0,0}=v,$$

$$Z_{i,e'}=(-1)^{b_i+c_i+(e'+y_i)a_i}Z_{i-1,e'+y_i}\qquad(e'=0,1).\tag{2}$$

All subscript arithmetic on the second index is binary. Anchor only $Z_{0,0}=v$ and leave $Z_{0,1}$ free. The graph is two disjoint paths, and there is always a solution. Each equation uses at most two terms with coefficients $\pm1$. If one retains only sign-valued solutions, write $Z_{i,e'}=(-1)^{r_i^{e'}}v$. Set $r_0^0=0$, $r_0^1=t_1$, $r_i^0=x_i$, $r_i^1=x_i+t_i$. Then (2) is precisely the recursion for Section 1. Conversely take $x_i=r_i^0$, $t_i=r_i^0+r_i^1$, $u_i=c_i+t_i y_i$. This recovers the two records. For each record the sign table is realized by $(\pm e,f)$ at each vertex using only local operations.

**Hard even with unrestricted choice of the output solution.** The input to a selector is the displayed system in level order together with one of its two standard signed realizations. The output must be a solution chosen solely as a function of the system. It may use arbitrary integral vectors, and it need not have a sign-valued free path. We measure agreement with any fixed mathematical choice. Output coordinates use ordinary signed binary fields with accessible low bits. No bound on the chosen solution is needed beyond the output capacity of a circuit claiming to produce it.

Sample the label uniformly and the two standard realizations with equal probability. Equivalently, sample $y,t,u,x$ uniformly and form the instance and witness by the local formulas. The two possible initial *free values* are $v$ and $-v$ under the two views. Their distinguished residues differ. Consequently on at least one view the selected solution differs in that residue at $(0,1)$. The anchored values agree. Along any edge equality of residues propagates in both directions because multiplication by either sign is invertible. Thus on the differing view, at every subsequent level there is precisely one discrepancy. Its rail index is

$$1+y_1+\cdots+y_i\pmod 2.$$

The indicator of disagreement on rail zero is $P(y)_i$. Comparing low bits therefore recovers the entire prefix vector, without determining the sign or size of the selected free value. Fixing $x,t,u$ leaves uniform $y$. All input formation and residue comparisons have constant local cost depending only on $B$. Equation (1) gives an upper bound of $1/2+\exp(-\Omega(m/\log^{O(1)}(2S)))$ on agreement with any selector. For a list multiply the excess by its size. For a procedure required merely to return the same valid solution on two presentations, the chance of success on a random pair is at most twice the exponential term because one of the two views must exhibit the discrepancy. This last argument also works with shared random coins.

The half baseline for single-view agreement is attainable. Choose the free value $v$ and the standard realizations of all signs. The identity on the supplied solution agrees half the time. The system alone determines these two standard tables. Repeated encodings of the same edge signs cause no ambiguity.

**Finding a solution without a supplied witness.** Fix $a,c,y$ and let $b$ vary uniformly. The anchored path is fixed and its signs encode every prefix of $b$ up to fixed flips. A valid solution recovers these signs by the same residue map. Equation (1) bounds the probability of finding *any* solution by the exponential term alone. In particular the result holds under uniform labels. Every instance is solvable by constant-sized vectors. The value graph consists of two paths, each unknown pair occurs in at most two equations, and consecutive levels give constant-width bags for the graph on individual unknown vectors. In the signed input encoding one slot per level and rail specifies its predecessor and the sign. A permutation into traversal order would already reveal path information.

This uses the language in [Ganz, Manin's bilinear conjecture and the decidability of map extension](https://hexagonmath.org/pdf/2612.00484v2#page=1). No undecidability or frame theorem is used. Decision on this promise is constant. The obstruction concerns producing compatible values in parallel and choosing one solution consistently across presentations.

## 4. Two different measures for a multiplication guard

A general length mask $E$ allows a product at exact lengths $(i,j,k)$ of the two operands and an auxiliary parameter. Its gate returns zero elsewhere. The base language has all nonuniform polynomial-output constant-depth functions, order and the product graph. The base theory consists of all true universal sentences. Write $T_E$ for the extension by totality on $E$. Every length mask has a named nonuniform lookup. For the target one-sided guard $|y|\le g(|z|)$ put

$$G(n)=\min(n,\max_{i\le n}g(i)),\quad L(n)=\lceil\log_2(n+2)\rceil.$$

For triples in $E$ of all lengths at most $(n+2)^k$, let $A_k(n)$ be the largest shorter operand length. Let $B_k(n)$ take the same maximum **only among triples whose longer operand has length at least $n$**. Empty maxima are zero. The index $k$ is existentially quantified, so fixed polynomial overhead is free.

**Claim.** Fix $d\ge0$. Use constant total depth, polynomial size, ordinary AND/OR/NOT layers and at most $d$ successive layers of $E$-products. The criterion for covering the target by a polynomial list is

$$G(n)\le L(n)^C(1+R_k(n))^d\quad\text{eventually for some fixed }k,C.\tag{3}$$

* With polynomially many parallel gates per layer take $R=A$.
* With only a bounded total number of product calls take $R=B$. In this case even $d$ calls in all suffice.

Consequently $T_E$ proves target totality exactly when the second comparison holds for *some* $d$. A first-order proof uses finitely many terms. It does not automatically get polynomially many independent products from one invocation.

**Why finite terms suffice.** Add the guarded product as a function. Every true universal sentence in the expanded language follows in the definitional extension: replace its product subterms in order by fresh variables with graph hypotheses. If no finite list of terms covers the guard, compactness gives a guarded tuple where all terms fail in a model of the true universal expansion. The substructure generated by that tuple still satisfies the expansion and lacks the product. Conversely a finite cover gives a true universal disjunction, hence a proof. A bounded number of nonuniform circuit calls of fixed depth can be unrolled into a fixed term pattern using the named ordinary functions. With polynomial-size lists, the output positions can be bundled into strings, but selecting a correct position need not be ordinary. The sufficiency proof below constructs a single output.

**Upper bound.** Normalize $g$ to $G$ by taking the maximum of the parameter and short-operand lengths, or conversely selecting a parameter witnessing the capped maximum. For an actual input let $n$ bound all three lengths. Apply (3) at $n'=(n+2)^8$, so $G(n')\ge G(n)$. Clip the available short length to $t=\min(n,\max(0,R_k(n')-1))$. The bound on the number of partial-product rows is still $(1+t)^dL(n)^{O(1)}$, using $G(n)\le n$ if clipping occurs. When $t$ is polylogarithmic, ordinary addition of a polylogarithmic number of rows suffices.

For larger $t$ take $a=\lceil\log_2(t+1)\rceil$, $b=\lfloor t/a\rfloor$ and $l=\lceil\log_2(b+1)\rceil$. Count each column of each batch of $b$ rows by placing the bits as digits in radix $2^l$ and multiplying by $\sum_{j<b}2^{jl}$. The middle digit is the count. Neither factor needs more than $bl\le t$ bits for one count. With $A$ use a separate product for each count. With $B$ pack all the vectors in disjoint blocks of $2b$ digits of one long operand. No coefficient reaches the radix. The packed operand has length below $n'$ for large $n$, since the number of rows and the word width stay $O_d(n)$ and each block takes $O(n)$ bits. The chosen triple has enough room in the longer operand.

An allowed exact length $i$ exceeding the desired length is filled by adding $2^{i-1}$, and similarly on the other side. Subtract the two shifted cross terms and the constant high term from the product by ordinary constant-depth arithmetic. The parameter, orientation and shifts are fixed by length lookup. The spare bit on both sides was reserved above.

Rewiring count bits as shifted rows changes $U$ rows to at most $Ul/b+l$. Since $l/b\le2a^2/t$ eventually, $d$ rounds leave polylogarithmically many rows. To finish, count batches of $\lceil\log_2(n+2)\rceil$ rows by ordinary truth tables. A bounded number of rounds leaves $O(\log\log n)$ rows. For $s$ remaining rows, tabulate their raw digit sums in radix $2^{\lceil\log_2(s+1)\rceil}$ and propagate the one-bit overflow by an OR over generators followed by uninterrupted propagation, as detailed next.

**Local cost of a product.** For $s$ shifted rows and radix $D=2^{\lceil\log_2(s+1)\rceil}$ write the raw digit sums as $Dq_i+r_i$. The carry into position $i$ is $q_{i-1}+e_{i-1}$, where

$$e_i=[r_i+q_{i-1}+e_{i-1}\ge D],\qquad q_{-1}=e_{-1}=0.$$

By induction the carry is at most $s-1$. From only two adjacent raw columns one parallel layer of arbitrary gates on $O((1+s)\log(2+s))$ bits supplies the generate and propagate marks and both possible output digits. The one-bit prefix propagation and final choice use ordinary gates. For $s=O(\log\log n)$ the local functions themselves have polynomial truth tables. For the lower bound each product layer with short operand bounded by $s$ therefore costs one arbitrary layer of this fan-in in (1). Sort operand lengths by a multiplexer, and mask disallowed inputs to zero.

**Lower bound.** Fix $k$ large enough to cover all intermediate lengths on inputs of length $O(n^4)$. Suppose (3) fails for this $k$ and every $C$. Pass to lengths where $s=G(n)$ exceeds $(1+R_k(n))^d$ times every fixed logarithmic power along the subsequence. Use $m=\lfloor s/(3\lceil\log_2(s+2)\rceil)\rfloor$, $l=\lceil\log_2(m+2)\rceil$, and $q=\lfloor n^4/(2ml)\rfloor$. At each of $q$ consecutive blocks put $m$ free bits in successive base-$2^l$ digits with block pitch $2m$ digits. Add a high sentinel above the blocks. Multiply by the common short word $\sum_{i<m}2^{il}$ with a parameter of length at most $n$ witnessing $G(n)$. The result contains all $q$ reset prefix parities without carries or overlap. Here $N=qm=\Omega(n^4/\log n)$.

For $A$, the local cost estimate gives $K\le (1+A_k(n))^d L(n)^{O(1)}$ in (1). For $B$, replace every call whose two operand lengths are below $n$ by a guessed output of at most $2n$ bits. Keep the actual product gate on the other branch, with short length bounded by $B_k(n)$ whenever allowed. These choices may depend on values. The circuit checks the branch and uses the guesses only there. A bounded number of calls introduces $2^{O(n)}$ possible advice strings. Now $K\le (1+B_k(n))^d L(n)^{O(1)}$.

In either case $mp/w$ tends to infinity, and $K\le nL(n)^{O(1)}$ on the chosen subsequence. The exponent in (1) is at least $n^3/L(n)^{O(1)}$. The union bound over advice and polynomial lists still tends to zero, contradicting coverage. The same proof rules out inverse-polynomial success on every input even with independent coins. For $d=0$ the estimates use $K=1$.

**Canonization has the same two criteria.** For each length parameter $n$, block length $1\le m\le G(n)$ and arbitrary $q\ge1$, use Section 1 on $qm$ positions with a single tag string $t$ and a single initial free bit. Reset only the $x$ recurrence to zero at each block start. The mate now flips $x$ by the reset prefixes of Section 2. The size parameter is $n+qm$, with unary padding and public dimensions. The uniform probability measure is on the $4qm$ record bits alone, and errors are measured on those bits. Require one common constant-depth bound and polynomial size bound over all dimensions. The lower proof uses the same $m,q$ as above directly on the mate, with $t,u,x$ fixed in the averaging argument. For lists, the success event is that some candidate is close to the common chosen representative. Its conclusion even excludes fixed advantage above half for proximity to any selector. For the upper proof one product of length-$O(m\log(m+2))$ short factor recovers the reset prefixes by the block construction. That extra logarithm is absorbed in (3), and the packing proof applies with total input size in place of $n$. Choose the member with initial tag zero. This gives a single exact canonical form. Thus the same formula measures two resources for a family of three-local invariants.

## 5. A continuum of theories invisible to one-sided tests

Let $h_\alpha(n)=\lfloor2^{(\log_2(n+2))^\alpha}\rfloor$, $0<\alpha<1$. Let $E_\alpha$ allow both operands to have length at most $h_\alpha$ of the parameter length. Use $T_{h_\alpha}$ for the ordinary one-sided theory allowing an unrestricted long operand.

**Consequences of (3).**

* For any fixed $k$, eventually $B_k(n)=0$ for $E_\alpha$ since $h_\alpha((n+2)^k)=n^{o(1)}$. Its one-sided totality consequences are exactly those of the base theory, namely $G(n)\le L(n)^{O(1)}$.
* Nevertheless $T_{E_\alpha}$ is strictly above the base. For a parameter of length $n$ both factors can contain a single packed prefix problem of length $\Theta(h_\alpha(n)/\log h_\alpha(n))$. No fixed list of ordinary terms can cover this by (1). The same comparison for $\alpha<\beta$ excludes coverage of $E_\beta$ by any fixed list of $E_\alpha$ terms. Indeed $\log K=O((\log n)^\alpha+\log\log n)$ while $\log m=\Theta((\log n)^\beta)$. The reverse inclusion is immediate up to bounded input lengths. This proves a strict continuum chain, every member strictly below its one-sided counterpart. Even the union of the chain has only base one-sided consequences by finiteness of proofs.
* Yet $A_k$ already suffices in (3) at $d=1$ for the target $g=h_\alpha$. The distinction is between parallel use and fixed first-order witnessing. A polynomial list of candidate words generated by a bounded number of calls cannot close it.

**How many calls are missing?** Let the input size be $\Theta(n)$, take parameter length $n$, put $s=h_\alpha(n)$, $m=\lfloor s/(3\lceil\log_2(s+2)\rceil)\rfloor$ and use $q=\lfloor n/(2ml)\rfloor$ packed blocks as before. There are $N=\Omega(n/\log n)$ free bits. For canonization use the reset version directly. Each $E_\alpha$ gate returns at most $O(h_\alpha((n+2)^k))$ significant bits for some fixed architecture exponent $k$. Replace all $r$ gates by advice words of this width, allowing arbitrary dependence on the input. Given the guesses, the rest is an ordinary circuit. The union over guesses and any polynomial list, applied to (1) with $K=1$, forces

$$r\cdot h_\alpha((n+2)^k)\ge n/\log^{O(1)} n.$$

This holds for inverse-polynomial product recovery and for inverse-polynomial excess over half in selector agreement. In the latter application one first bounds the probability of mate approximation and only then adds the half baseline. Union bounding the baseline itself would be invalid. Thus $n^{1-o(1)}$ calls are necessary even at any fixed total depth. For the product task splitting the long word into $s$-bit chunks gives $O(n/s+1)$ parallel calls. Combine even and odd shifted chunks separately by wiring and add the two sums. For a parameter shorter than $n$, pad the guard parameter to $n$ using monotonicity and take $s=h_\alpha(n)$.

**Model consequence.** For each $\alpha$, take the true universal expansion by its guarded function. Compactness applied to the failures of all finite term lists gives an elementary extension of the standard expansion with a one-sided guarded input whose exact product is absent from the term hull. In fact require simultaneously that no term give the exact canonical record with first tag zero on a tag-one presentation of the corresponding reset family. Use the same free bits for the prefix product and the $y$ string, with all remaining record data fixed and the tag initially one. Every finite set of these failures holds together by the exponentially small coverage estimate. The hull is generated by the common packed data, including the parameter and record, all ordinary projections or length-dependent constants on these instances. Conversely, the full ambient model has the product and canonical record. Here the constant-depth parallel circuit family still computes both. This isolates exactly why replacing a finite number of first-order witnesses by a parallel layer changes the question.

## 6. What survives a change of Diophantine representation?

The preceding arguments extract designated output bits. Here is a different obstruction that needs no output decoder. It concerns **modular false positives**, not the existence of wrong integer solutions.

For $m$ input bits $y$ put $l=\lceil\sqrt m\rceil$ and

$$D_m(y)=\lfloor |y|_1/l\rfloor\bmod 2.$$

Encode $y$ by a leading one followed by its bits, as a natural number $x$. Fix any integral polynomial $F(x,w)$ of total degree $d$ representing this predicate, with no integer zero on negative inputs. Such honest representations follow from the polynomial-witness theorem in [Ganz, NP = D with polynomial witnesses](https://hexagonmath.org/pdf/2612.01309v1#page=5), since the predicate belongs to P. Only the existence statement needs this input. The argument works for any fixed polynomial and candidate encoding with the stated soundness.

Take a candidate circuit outputting binary integer coordinates, using two's complement or separate positive and negative words. Use the layered parameters $p,w_0$ from Section 2, writing $w_0=\log_2(2S)$ for the decision depth, and $\mu=mp$. Assume $\mu\ge 32l$ and $\mu\ge C_A w_0$. Write $\delta$ for the probability that its output gives an exact integer zero. For **each** prime power $Q=P^a$ satisfying $(Q-1)d w_0<l$, the probability of a negative input on which the very same candidate gives zero modulo $Q$ is at least

$$2^{-3l}\big(\delta-\exp(-\Omega_A(\mu))\big).\tag{4}$$

**Proof.** Use the restriction procedure with one block and common tree budget $\lfloor\mu/(8A)\rfloor$ per layer. The all-round survivor count is binomial of mean $\mu$. Except with probability $\exp(-\Omega_A(\mu))$ at least $\mu/4$ bits remain free and every output bit has decision depth $w_0$. The hidden constants require $C_A$ sufficiently large. On each good history the integer residual $R$ is a multilinear polynomial of degree at most $d w_0$ on the live cube, by expanding paths and reducing repeated Boolean factors.

The indicator of divisibility by $Q$ is represented over the field of $P$ elements by the coefficient of $T^{Q-1}$ in $(1+T)^{R-1}$. Indeed modulo $T^Q$ in characteristic $P$ the base $1+T$ has order dividing $Q$, so reduce $R-1$ modulo $Q$ first, even for negative values. The desired coefficient is one exactly at residue $Q-1$. For the degree bound write $R-1$ as a sum of integer multiples $c_S y_S$ of squarefree monomials. Each factor in the expansion can be written on the cube as

$$1+y_S\big((1+T)^{c_S}-1\big).$$

Every term using a nonconstant contribution from a factor pays at least one power of $T$. Thus the coefficient has Boolean degree at most $(Q-1)d w_0<l$ over this field.

On a good history with at least one exact success this indicator is nonzero. Choose a monomial of highest degree, on a set $I$ of fewer than $l$ variables, and reserve $2l$ other live variables. Fix everything else arbitrarily. Adjust the reserved weight by an integer between zero and $2l-1$ so the total weight before varying $I$ is a multiple of $2l$. Every assignment on $I$ is then negative. The leading coefficient on $I$ has survived every fixing, since it had no strict superset in the multilinear support. Some assignment on $I$ has nonzero indicator. Each outside assignment therefore yields at least one false positive among at most $2^{3l}$ possibilities. Average over histories, whose remaining bits are uniform, to obtain (4).

For subpolynomial guarded factors and polynomial size at constant depth, $\mu=m^{1-o(1)}$. Consequently any candidate with nonnegligible exact success must admit false positives at every prime power up to $m^{1/2-o(1)}$, with the precise cutoff above. The negative inputs may depend on the modulus. The assertion makes no claim about simultaneous divisibility by their product. It also does not give an unrestricted polynomial-time lower bound.

## Boundaries

The finite-depth comparisons use the polynomial-size, nonuniform constant-depth model with named length masks. The two-path result uses a fixed level-order encoding. The modular conclusion concerns a candidate's own residues. Neither the prime-grid rank restrictions of earlier work nor an assumed separation of P from NP enter these arguments. The claims are research deductions subject to independent checking.
