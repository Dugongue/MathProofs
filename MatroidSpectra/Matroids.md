# Which characteristics admit a multilinear representation of a matroid?

## 1. Classification

A width-$d$ multilinear representation over a field assigns each point of a matroid a $d$-dimensional subspace so that every sum has dimension $d$ times the corresponding rank. Here $d$ is a positive integer and may vary with the field. Write $\chi(M)$ for the set of field characteristics admitting such a representation.

**Theorem A.** For finite matroids the possible sets $\chi(M)$ are exactly

* any computably enumerable subset of the primes, without zero, and
* zero together with any cofinite set of primes.

Every case occurs for a **simple rank-three matroid**. In the first case the construction is effective from an enumerator. For each admitted prime $p$, all sufficiently large widths work over the prime field itself. The realizing matroids can be chosen so that in every field the normalized ranks approach the prescribed ranks, even at excluded characteristics. Over each infinite field, at every width, the absolute error on every subset is at most one before normalization.

The question of an infinite multilinear characteristic set with infinite complement appears in [Kühne, Pendavingh and Yashfe, Section 5](https://arxiv.org/abs/2012.07361). For example one can now take exactly the primes congruent to one modulo four. Taking primes indexed by halting computations instead gives one finite matroid with an undecidable characteristic set.

Call a matroid entropic if it has finite random variables with joint entropy on every subset equal to a common positive multiple of rank. For the constructed matroids this factor must be $\log q$ for an integer $q>1$.

**Theorem B.** The same construction for a computably enumerable prime set $S$ has the following properties.

1. Every entropic representation at scale $\log q$ has all prime divisors of $q$ in $S$. For each $p\in S$ all sufficiently large exponents work, even by multilinear representations over $\mathbb F_p$.
2. Thus for an integer $b\ge 2$ an entropic representation with **exact support size** $b^t$ at each point works for some positive $t$ exactly when every prime divisor of $b$ belongs to $S$. In this case every sufficiently large $t$ works.
3. Deciding entropic representability is computably enumerable complete even on this family. The same holds for multilinear representability with unspecified characteristic or with a prescribed positive characteristic. These assertions hold under the promise of asymptotically exact ranks in every characteristic.

The results concern finite random variables and normalized subspace ranks. No identification of entropic and multilinear matroids in general is asserted. For the background on entropic and approximate representations see [Kühne and Yashfe](https://arxiv.org/abs/2206.03465).

### Strategy

We translate matrix equations into incidence requirements on two parallel lines and the line at infinity. Two hazards are that an unintended determinant might have intermediate rank and that arbitrary random variables need not come with linear coordinates. Independent additive decompositions of the left and right factors address the first. Two consecutive incidences on the parallel lines force an initially unknown finite group to be abelian, addressing the second.

We use the following convention. A width-$d$ representation of rank three can equally be given by surjective linear forms on triples of $d$-vectors, with the joint maps of rank $d$ times matroid rank. Take row spaces to pass to subspaces and choose bases for the converse. A basis triple gives independent coordinates, and a collinear triple gives a linear dependence in which each form can be recovered from the other two.

## 2. A finite incidence system

Start with a finite list of integer polynomial equations on noncommuting variables and the identity. By introducing variables for intermediate operations, use only signed sums of variables, the identity and ordered products of two variables, set equal to zero. Negatives are signs on terms. Include a dummy variable if needed.

For each variable make two lists of **four** new symbols, one left list and one right list. Require equality of the two sums by a signed equation. In the old equations replace each variable by its left sum, using the right sum instead at every right factor of a product, then distribute. Introduce a product label for each ordered pair of a left symbol $L$ and a right symbol $R$, with intended value $LR$. Use all pairs, whether needed or not. Products now count as individual terms in the signed equations. Add the tautology $1-1=0$ so at least one equation is present.

### Cyclic lists

For each signed equation choose an odd $m\ge7$ and use a cycle of $2m$ edges indexed from zero. Even positions have positive sign and odd positions negative. Place the terms in the first half, matching their signs, at positions separated by at least three in cyclic distance modulo $m$. This is possible by leaving the first and last positions of the first half vacant and choosing $m$ large. At their opposite positions put zero. At every remaining opposite pair put a fresh common padding label used only on this pair. The two signs cancel. Consecutive edges have different labels even across the ends of the list.

In a cyclic interval of length at most $m$ no padding pair occurs twice. An interval of length at least two contains at least one padding label, and one of length at least three contains at least two. These statements follow by reduction of positions modulo $m$. They apply also to the shorter of the arcs joining two distinct vertices.

### Points and lines

The points are named for their intended linear forms in independent coordinates $u,v,w$. Names are formal at this stage. Write $\mathcal D$ for the identity, all left and right symbols, all product labels and all padding labels. Let $\mathcal F$ omit the right symbols from $\mathcal D$ and $\mathcal G$ omit the left symbols. The zero label is separate.

| Points | Intended forms |
|---|---|
| $U,V,W$ | $u,v,w$ |
| $F_a$ for $a\in\mathcal F$ | $a^{-1}u+w$ |
| $G_b$ for $b\in\mathcal G$ | $bv+w$ |
| $H_c$ for $c\in\mathcal D$ | $u-cv$ |
| Left vertices of each cycle | $w+tv$ |
| Right vertices of each cycle | $u+w+tv$ |

Here $t$ is the height of that vertex. Use $H_0=U$. Each cycle starts at a left vertex and alternates sides, traversing edge zero first. Its vertices are all new points.

Declare the following lines, making every remaining pair a two-point line.

* The line at infinity contains $U,V$ and all $H_c$.
* The horizontal axis contains $U,W$ and all $F_a$.
* The left vertical line contains $V,W$, all $G_b$ and all left vertices.
* The right vertical line contains $V,F_1$ and all right vertices.
* Declare the triples $F_a,G_b,H_c$ for $a=1,c=b$ or $b=1,c=a$ whenever the indicated points exist. Also declare $F_L,G_R,H_{LR}$ for every left and right pair.
* For each cycle edge with label $c$, declare the triple of its endpoints and $H_c$.

Two distinct listed lines meet in at most one point. For the product triples this uses the distinct ordered labels, with neither a left nor a right symbol itself a product. For the cycles it uses the distinct adjacent labels. Thus this defines a simple rank-three matroid independently of the solvability of the equations. Explicitly, take all noncollinear triples as bases. For basis exchange the two retained points determine a unique line and the other basis has a point off it. The axes $U,V,W$ form one basis.

## 3. Matrix solutions give the exact ranks

Suppose the equations have a solution of size $d$ over an infinite field. For each list of four symbols choose the first three to be independent scalar parameters times the identity, and take the last to be the prescribed matrix minus their sum. Use independent scalar parameters also for all padding labels. Evaluate ordered products in order. For each cycle start with a fresh scalar parameter times the identity as height and propagate by
$$
 t_{\rm right}=t_{\rm left}-c.
$$
The signed equation is precisely the closing condition. The intended forms above therefore satisfy the required incidences, since $a(F_a-G_b)=u-abv$ and the right form minus the left form is $u-cv$.

We next show that all unintended triples are bases on one common nonempty open set. It suffices to prove each required determinant is a nonzero rational function. All parameters are central. The following details are important in finite characteristic.

### Before adding the cycle vertices

Any three or fewer symbols from one list are independent scalar variables up to fixed matrix translations, by an invertible affine change of parameters. The same holds across separate lists. Consequently all nonzero labels are invertible generically, as are the differences of distinct labels including zero. Indeed after this change each label has highest homogeneous part a scalar monomial times the identity. These monomials are distinct, counting a left and right symbol as different variables even when they belong to the same original unknown. A nonzero highest scalar part gives a nonzero determinant by taking its $d$th power.

For $a\in\mathcal F$, $b\in\mathcal G$, $c\in\mathcal D\cup\{0\}$ the difference $ab-c$ is likewise generically invertible unless the corresponding product was declared. Each list contributes at most three distinct symbols here. Equality of the formal monomials can only come from the identity cases or a left symbol followed by a right symbol. In particular the reverse product of these two symbols never appears as another candidate on the same pair of axes. This is why the left and right lists are separate.

For clarity, two points on any one of the three original lines span its coordinate plane by these invertibilities. Each point off that line has invertible missing coefficient. The only other triples to check are $F_a,G_b,H_c$, for which elimination uses $ab-c$ up to multiplication by units. This verifies every triple among the original points. In particular there is no assumption that the given solution has invertible variables.

### Including all cycle vertices

Regard affine points as $Xu+Yv+w$. Their horizontal coordinates $X$ are zero, $I$, or one of the $a^{-1}$. Distinct horizontal coordinates have invertible differences. Heights on a single vertical line have invertible differences between distinct points. For a vertex versus an original point or a point from a different cycle this follows from the independent starting height. For two vertices of the same cycle on the same side, the intervening shorter arc has even length at least two. Its sum contains a free padding variable with coefficient $1$ or $-1$.

Two distinct directions at infinity together with any affine point form a basis. For one direction and two affine points the vertical direction $V$ just tests the horizontal coordinates. For $H_c$, elimination tests
$$
Y_2-Y_1+(X_2-X_1)c.
$$
If only one of the two points is from a given cycle, its starting height makes the determinant nonzero. For opposite sides of the same cycle, neighboring vertices give exactly their declared label by the label difference test. For nonneighbors the shorter arc has odd length at least three, so at least one of its two or more free padding symbols remains even after comparison with $c$. Equal horizontal coordinates were treated above.

For three affine points, two with equal horizontal coordinate settle the question by the height difference test. With all three horizontal coordinates distinct and a cycle vertex present, either one cycle contributes a single point, or two vertices come from the same cycle and the third point is original. In the first case subtract the other two forms to recover a relation with invertible horizontal coefficient. Eliminate $u$ and use the single free starting height as the leading scalar coefficient on $v$. In the second case subtract the two cycle forms first, obtaining an invertible horizontal coefficient and cancelling the common starting height. Comparing either vertex with the third point now leaves that height free after eliminating $u$. This proves all required invertibilities.

Every pair is in some basis, so the line conditions give exactly rank two on each line, and all larger sets have the required ranks. The construction works over any infinite extension of the original field. In positive characteristic, for a solution over a finite field it works over **every sufficiently large finite extension** of that field by the elementary polynomial zero bound applied to the finite product of all needed numerator and denominator polynomials.

## 4. Entropic representations force linear equations

Suppose finite random variables realize rank up to a positive factor. Each pair is independent. On a three-point line each two determine the third, since the conditional entropy is zero. All three supports are equiprobable of the same size. Indeed on a supported triple the joint mass is the product of the marginal masses of any pair. Cancelling shows the three individual masses are equal, and every pair of letters occurs. Every point belongs to a triple and the triples connect the configuration. This gives one size $q>1$. In particular independent triples take every combination, and each three-point dependence is Latin, meaning the operation permutes each input with the other fixed.

Use $U,V,W$ as free coordinates $u,v,w$. The identity points have the form $f(u,w),g(v,w),h(u,v)$ and the first two determine the third by a Latin operation. We recall why one can relabel all six alphabets by one group so that
$$
 F_1=uw,\qquad G_1=vw,\qquad H_1=uv^{-1}.
$$
Fix a base $w_0$ and identify the $F_1,G_1$ alphabets with $u,v$ at that value. For each $w$ we then have permutations $f_w,g_w$ with $h(f_w u,g_w v)=h(u,v)$. All pairs of permutations preserving $h$ in this way form a group. A pair fixing any one first-coordinate letter fixes every second-coordinate letter by Latinness and hence fixes everything. Similarly for the second coordinate. The $q$ displayed pairs are distinct, so this group has order $q$ and acts regularly on both sets. Identify both sets with the group by labeling the translate of a chosen origin by the inverse of the translating element. The actions become simultaneous right multiplication, and the invariant $uv^{-1}$ distinguishes all orbits. This proves the formulas including the choice of labels for $w$.

### Extracting the factors

For each $F_a$ normalize its value at $(1,w)$ to $w$. The triangle with $G_1,H_a$ gives
$$
 F_a=\phi_a(u) w,\qquad H_a\ \sim\ \phi_a(u)v^{-1},
$$
where $\sim$ means equality up to a bijection of output letters and $\phi_a$ is a permutation fixing the identity. Indeed, writing $z=F_a(u,w)$, match the first two outputs at $(1,vwz^{-1},z)$. Then $H_a(u,v)=H_a(1,vwz^{-1})$, so $wz^{-1}$ is independent of $w$. The analogous normalization for $G_b$ gives $G_b=\psi_b(v) w$ and $H_b\sim u\psi_b(v)^{-1}$. In the product triangle we have
$$
 H_{LR}\sim \phi_L(u)\psi_R(v)^{-1}.
$$
This follows because the pair of edge values can be simultaneously right multiplied by any element by varying $w$, and the triangle law is Latin.

We will use the elementary fact that two expressions $f(u)g(v)^{-1}$ and $f'(u)g'(v)^{-1}$ with all four permutations fixing the identity are equivalent precisely when a common group automorphism postcomposes $f,g$ to give $f',g'$. Setting either input to the identity identifies the output relabeling on the first factor and on inverses of the second. The relabeling thus preserves products of arbitrary elements, proving the fact.

Each product and each padding label has both kinds of copies. Comparing the two formulas for $H$ therefore gives inverse automorphisms $\phi,\psi$. For a product, comparing also with the product triangle shows that $\phi_L,\psi_R$ themselves are automorphisms, since both are obtained by common postcomposition of the pair $(\phi_{LR},\mathrm{id})$. Every factor occurs in a product. Hence each direction can be written
$$
 H_c\sim u\,c(v)^{-1},
$$
where $c=\phi_c^{-1}$ when there is an $F$ copy, $c=\psi_c$ when there is a $G$ copy, and $c$ is the constant identity map for label zero. The identity label is the identity automorphism. The product triangle now gives $c_{LR}=\phi_L^{-1}\circ\psi_R$, precisely left times right under composition. For two distinct direction maps $P,Q$, equality $P(v)=Q(v)$ forces $v=1$. Otherwise their pair of outputs at $(P(v),v)$ and $(1,1)$ would coincide, contradicting the bijection from $(u,v)$ to the two independent outputs.

### The parallel lines force commutativity

Every left vertex depends on $v,w$, every right vertex on $v,uw$. Normalize their outputs at $v=1$ to $w,uw$ respectively, possible by Latinness. Denote their functions by $g(v,w)$ and $j(v,uw)$. For an edge with direction $P$ the triple implies
$$
 j(v,uw)=uP(v)^{-1}g(v,w).
$$
Indeed at $v=1$ the decoder from direction and left vertex is ordinary group multiplication. Set $w=1$ to get $j(v,u)=u\,s(v)$ for a function belonging to that right vertex. Consequently $g(v,w)=P(v)w s(v)$. Using the other neighbor of the same left vertex gives
$$
 P(v)w s(v)=Q(v)w t(v).
$$
The quotient $Q(v)^{-1}P(v)$ commutes with all $w$ by comparison with $w=1$. It ranges over the entire group. Equality of the quotients at $v,v'$ implies $P(vv'^{-1})=Q(vv'^{-1})$ and hence $v=v'$. This uses only homomorphisms, allowing the zero label. Finiteness now gives surjectivity. Thus the group is abelian. [The Lean supplement](Rails.lean) verifies this last group argument.

In additive notation each left vertex is $w+t_{\rm left}(v)$ and each right vertex is $u+w+t_{\rm right}(v)$. On every edge we have $t_{\rm right}=t_{\rm left}-P$ as functions. Summing around the cycle gives the signed equation in endomorphisms. Padding cancels. The two sums for each original variable agree and distributivity recovers every original equation.

In particular each prime $p$ dividing $q$ gives a matrix solution over $\mathbb F_p$ of dimension $v_p(q)$. Restrict endomorphisms to the primary component and take the direct sum of their induced maps on the successive quotients by multiplication by $p$. This respects identity, sums and composition. It is the equations that descend here. The free initial height of a cycle need not have been additive, and we do not need an exact linearization at small alphabet sizes.

### The linear converse in every characteristic

For a multilinear representation over any field, identify the coordinate forms with $u,v,w$ by a basis triple. Any two distinct forms are jointly onto and any two on a line determine every other there. Normalize the coefficient of $w$ in $F_1,G_1$ to identity and change bases of $u,v$ so that $F_1=u+w$, $G_1=v+w$. Then $H_1$ can be normalized to $u-v$. The preceding recovery applies directly in the additive vector group without the finiteness argument. Specifically normalize every $F_a,G_b$ to identity coefficient of $w$. The other coefficient is invertible by the line through the two axes. Normalize $H_c$ to identity coefficient of $u$. The identity and product triangles obtained by subtraction give respectively $a^{-1}$ on $u$, $b$ on $v$ and the composed direction $ab$, in the notation of Section 2. The vertical lines give the displayed vertex forms with linear heights, and their differences give the signed sums. Thus the original system has a matrix solution of the very same width over the same field.

## 5. Characteristic sets

For completeness we give the arithmetic construction in full below. It produces for any enumeration of primes a finite matrix system with the following properties.

* There are no positive-dimensional solutions in characteristic zero or at excluded primes.
* At each admitted prime, all sufficiently large dimensions have solutions over the prime field.

Apply Sections 2–4. At an admitted prime take two consecutive solution dimensions $d,d+1$. For every sufficiently large extension degree $e$ the construction works at both widths over $\mathbb F_{p^e}$. Restriction of scalars gives widths $ed,e(d+1)$ over the prime field. Doing the same at $e+1$ gives four widths with gcd one. Direct sum of representations adds widths. A finite list of positive integers with gcd one generates every sufficiently large integer by addition, since the residues they generate modulo the first form the whole finite cyclic group and nonnegative sums suffice in that group. Thus every sufficiently large width works. Uniform independent vectors on a basis then give the corresponding entropic representation. Independent products of representations add entropy scales. This proves the assertions for arbitrary bases and the exclusion follows from Section 4.

If zero is desired, with finitely many primes excluded, simply impose $mX=I$ where $m$ is their product. The same construction gives exactly this characteristic set, since one may use the rational solution in characteristic zero and every positive width in the allowed prime fields.

Conversely any matroid admitting a multilinear representation in positive characteristic admits one over a finite field of that characteristic. For fixed width write the ranks by vanishing minors and choices of nonvanishing minors, adjoining inverses. A nonempty such affine scheme over a prime field has a closed point over a finite extension by the weak Nullstellensatz. Thus dovetailing finite searches enumerates its positive characteristics. If zero occurs, one similarly has a solution over a number field. Reduce the finitely many coordinates including inverses modulo primes away from their denominators. This gives all but finitely many prime characteristics. This proves the necessity in Theorem A.

Entropic representability for simple connected configurations here is enumerable by testing finite uniform basis tables. Even for general simple matroids one can test uniform tables on the components with at least two points. On a circuit, the joint mass of a supported tuple equals the product omitting any one letter, by independence of every deletion and determination of the last letter. This proves uniformity as before. Isolated points can use independent uniform letters. For hardness on the constructed family enumerate all primes just when a given computation halts and none otherwise. This proves the completeness claims, including the case of any fixed positive characteristic. One can also ask if **every** prime occurs. This is $\Pi^0_2$-complete by admitting the $i$th prime precisely when a program halts on input $i$, and by enumeration for the upper bound.

## 6. Rank errors bounded independently of the width

In either construction one may require approximate representability over every field. More precisely, over every infinite field at each width $d$ there are forms such that for **every** subset the difference of the joint rank from $d$ times its prescribed rank has absolute value at most one. Over finite fields the normalized errors tend to zero, where normalization divides by width.

The following system has no positive finite-dimensional model over any field. Include a two-sided inverse for $S$ and impose

$$
 SX=X^2 S,\qquad AX^2=X^2A,\qquad (AX-XA)B=I.
$$

Conjugation by $S$ identifies the centralizers of $X$ and $X^2$. The former is contained in the latter, so equality of dimensions makes them equal. Hence $A$ commutes with $X$, a contradiction.

At every width $t$ let $X$ be the nilpotent forward shift on $t$ consecutive positions and $A$ projection onto the odd positions. The commutator is a shift with weights $\pm1$ and rank $t-1$. Choose $B$ giving a right inverse on its image and zero on a complement. The last residual has rank one. The two chains of $X^2$ can be joined by one arrow to make an operator conjugate to $X$ (no change for $t=1$). Use the resulting conjugator for $S$. The first residual has rank at most one, and the middle equality holds exactly.

For **any** original system, put it in one corner with unit $D$ and this shift system in the other with unit $I-D$, where $D^2=D$. Restrict variables to their respective corners by imposing $Y=DYD$ on the first set of variables and the analogous condition with $I-D$ on the second. This outer splitting has no additional rank condition. Every exact solution must have $D=I$, preserving precisely the allowed dimensions. At every width take $D=0$, all original variables zero, and the approximate shift assignment.

Use this splitting also for $mX=I$, before forming its signed equations. In converting the entire system to signed quadratic sums, evaluate intermediate products exactly, using residuals only on the final comparisons. The left and right sums can still be chosen equal exactly. Thus every signed equation has residual of rank at most one.

Run Section 3, defining heights by traversing each cycle except for its final edge. The resulting height mismatch on that edge is the residual up to sign. All padding variables still cancel around the entire cycle. For a nonclosing interval longer than half the cycle, passing to its complement changes the expression only by a fixed matrix independent of the padding parameters and of the starting height. The free padding arguments therefore still prove invertibility. For the closing pair compared with a direction other than its own, the label difference is changed by a fixed residual. The closing label is a fresh padding symbol if the first and last positions in the first half were left vacant, which we require. Its independent scalar parameter ensures generic invertibility in this case as well.

Consequently all bases still have full rank. Each pair extends to a basis, and the only possibly defective lines are the three-point closing triples. Their rank is $2d$ plus the rank of the residual by subtraction. All larger sets on any line are exact. Over a finite field one can first work in a sufficiently large finite extension at each width $d$ and then restrict scalars, multiplying widths and rank defects by the same extension degree and keeping normalized errors at most $1/d$. Even if every sufficiently large integer width is requested, repeat any such block and fill the bounded remainder with arbitrary full-size individual forms. The extra normalized error tends to zero for a fixed block as the width grows. Taking successively more accurate blocks proves the assertion.

Taking the empty prime set therefore gives a simple rank-three matroid approximable in all these senses with no exact entropic or multilinear representation. The constructions and reductions are written proofs. The Lean check concerns only the indicated group identity.

## Appendix. Finite matrix models for computation

Fix a computably enumerable set of primes $S$. Take a deterministic counter program halting on input $p$ exactly when $p$ occurs in the enumeration of $S$. Use finitely many natural counters, increments, zero tests and guarded decrements, and finite control. This is the standard universal register model. For example stacks can be encoded by digits $1,\ldots,b-1$ in base $b$, with zero the empty stack. Push multiplies and adds a digit, pop divides with remainder, both implementable with scratch counters by repeated unit transfers. Two stacks suffice to simulate a tape. See also [Dudenhefner on counter machines](https://doi.org/10.4230/LIPIcs.FSCD.2022.16).

We build **one** finite system independent of the characteristic. A scalar configuration has a state, an invertible parameter $u$, a clock $c$, an additive register $a$ and invertible registers $z_i$. The start state is never reentered. It has $c=1,a=0,z_i=1$ and arbitrary nonzero $u$. All other states require $c\ne1$. Each transition preserves $u$ and multiplies $c$ by $u$. The intended value of $z_i$ is $u$ to the power of counter $i$.

Initially count the characteristic. On the first step and each counting step increment $a$ by one and multiply $z_1$ by $u$. Test the updated $a$ for zero to leave the loop. This takes precisely $p$ steps over characteristic $p$. Now simulate the counter program, testing $z_i=1$ for zero and multiplying by $u$ or $u^{-1}$ for increment or decrement. Unchanged registers are copied. Only a designated halt has no outgoing transition. Split conditional instructions into mutually exclusive branches with polynomial zero or nonzero guards. Let $T$ be the total number of steps through the first halt including initialization, or infinity.

### Explicit equations on an active space

In this paragraph $I$ denotes the identity on an active vector space. Everything below is expressible by finite matrix polynomial equations.

1. Take commuting matrices for the scalar coordinates including inverses for the units. Give each branch (including halt) a projection $P_b$. These are pairwise orthogonal idempotents summing to $I$, commuting with the coordinates. State projections are sums of branch projections. Use $P$ for the start projection. Impose the initial values there. Impose every zero guard $g$ by $gP_b=0$ and every nonzero guard by requiring $P_b g P_b$ invertible in its corner, with an inverse variable and unit $P_b$. This includes the nonreturn guard on $c$.
2. For each nonhalting branch $b$ going to state $s$, take two maps $L_{b1},L_{b2}$ supported from $P_b$ into the state projection $P_s$ (use distinct notation for branches and states). Require
$$
R_{b1}L_{b1}+R_{b2}L_{b2}=P_b,\qquad
 Z L_{bi}=L_{bi} f_{b,Z}
$$
for each coordinate matrix $Z$, including $u,c$, with $f_{b,Z}$ its prescribed updated polynomial. The first equation says the pair is jointly injective on the branch. Conversely such a pair admits a left inverse by extending bases.
3. Impose
$$
\sum_{i=1}^3 U_i P V_i=I.
$$
This is equivalent to the active dimension being at most three times the start dimension. Necessity follows by rank. For sufficiency split a basis into three sets, send each set injectively into a basis of the start space and back, and kill the other sets in that term.

To allow padding, implement the active system in a corner with idempotent $E$, requiring each of its variables $X$ to equal $EXE$ and using $E$ for its identity. In the ambient space impose $\sum_{i=1}^2 U'_i E V'_i=I$ with fresh unrestricted variables. Thus every positive ambient dimension requires a positive active dimension at least half as large.

### Why the trajectory is compulsory

Extend scalars from $\mathbb F_p$ to its algebraic closure. In each state decompose into simultaneous generalized eigenspaces for the commuting coordinates, by successively applying primary decomposition. Each such space lies in the unique allowed branch. Indeed the branch projections preserve it, and a polynomial on it is its scalar evaluation plus a nilpotent operator, by commutativity. A zero scalar cannot satisfy a nonzero guard on a nonzero summand, nor conversely.

A nonzero start space exists. From a joint generalized eigenspace of dimension $m$ on its trajectory, both transition maps land in the prescribed next joint generalized eigenspace. This follows by taking powers of $Z-f_{b,Z}(\lambda)I$ in the intertwining identity for a source tuple $\lambda$. The target has dimension at least $\lceil m/2\rceil$ by joint injectivity.

The scalar $u$ on this trajectory has finite multiplicative order $h$. Before step $h$ every counter exponent after $j$ steps is between zero and $j<h$, so the simulation is faithful, by induction. Step $h$ would enter a nonstart state with clock one, which is forbidden even at halt. Thus the computation halts and $h>T$. This argument also excludes spurious solutions with nontrivial Jordan blocks.

For a model over an arbitrary field extend scalars to its algebraic closure in exactly the same way. If $u$ has infinite order, the successive clock values are all distinct, so the trajectory must halt by finiteness of the joint spectrum. The counters are then faithful throughout. For finite order the nonreturn argument still applies. In characteristic zero the additive register never returns to zero, so no positive model exists. In characteristic $p$ these arguments exclude every $p\notin S$, even over infinite fields.

### The exact dimension cutoff for the matrix system over the prime field

When $T$ is finite put

$$
r=\min\{e\ge1:p^e-1>T\},\qquad
s_T(m)=\sum_{j=0}^T \left\lceil m/2^j\right\rceil,\qquad
m_*=\min\{m\ge1:s_T(m)\le3m\}.
$$

The last minimum exists since $s_T(m)\le2m+T$. The minimum positive ambient dimension of the matrix system over $\mathbb F_p$ is

$$
d_p=r\,s_T(m_*).
$$

Indeed take all start tuples, one per distinct $u$, with dimensions $m_u$. Their trajectories are disjoint because $u$ persists and the clock is distinct along each trajectory. The active dimension is at least $\sum_u s_T(m_u)$ and at most $3\sum_u m_u$. Some $m_u$ therefore qualifies in the minimum. Its entire Frobenius orbit has the same dimension since the matrices are over the prime field. The orbit length is at least $r$ by the order bound. Monotonicity of $s_T$ gives the lower bound.

Conversely choose a generator of the multiplicative group of $\mathbb F_{p^r}$. Along its trajectory put a scalar block of dimension $\lceil m_*/2^j\rceil$ at step $j$. Map it injectively into two copies of the next block whenever it is nonterminal. The coordinates act by their prescribed scalars and guards hold. Combining the maps by direct sum within each branch gives the required left inverses. The rank condition holds by the choice of $m_*$. Restrict scalars to obtain active dimension $d_p$ over the prime field.

Take $k$ copies of this active model. The ambient rank condition permits every width from $kd_p$ through $2kd_p$, by choosing the remaining space as the zero corner. These intervals cover all integers from $d_p$ onward. If the computation never halts there is no positive model. This proves the exact dimension claim.
