# From the three-part of an index to the full comparison coset

## 1. Statement

Use based finite-dimensional spaces over $k=\mathbb F_3$ with named linear and bilinear arrows and pins, as in [the ordinary-query conventions](algebra.md). Write $N$ for the total explicit input size. Designate a list of spaces $V_i$ on the source with corresponding target spaces. Let $H_i$ denote the projection of the **actual** source automorphism group to $V_i$, and let $n_i=\dim V_i$. The joint group can be a proper subgroup of the product of the $H_i$. Put
$$
 \delta=\max_i\left\{\nu_3([\mathrm{GL}(V_i):H_i])\right\}
       =\max_i\left\{\binom{n_i}{2}-\nu_3(|H_i|)\right\}.
$$
Here $\nu_3$ is the exponent of three in a positive integer. The second expression follows from the general linear order formula. Take the empty maximum as zero.

**Theorem A.** Given $d\ge0$, one can recognize $\delta\le d$ deterministically using ordinary three-tensor isomorphism decisions in total cost
$$
                   3^{O(\sqrt{d+1})}\operatorname{poly}(N).
$$
On success one can also recover the entire simultaneous projection of the isomorphism set, as empty or as a representative and generators for the projected source group, within the same bound. Neither generators nor invariant spaces are inputs. The threshold may be capped at $\max_i\binom{n_i}2$.

Thus $\delta=O(\log^2 N)$ suffices for polynomial time with an ordinary TI oracle. One can also try successively doubled bounds on $\sqrt{d+1}$ until success. The exponent concerns only the largest **individual** loss. In particular no small index is required for the joint action. Applied to all three slots of a tensor, the output recovers actual comparisons, their joint signs and the answer to the special linear decision problem. Applied to fewer slots it recovers the corresponding partial data. A dual slot contributes the same sign over $k$.

We prove the theorem through a more local condition. For $W\le V$ let
$$
 U_W=1+\operatorname{Hom}(V/W,W),\qquad
 e_G(W)=\log_3[U_W:U_W\cap G]
$$
for $G\le\mathrm{GL}(V)$, viewing the maps as endomorphisms of $V$. This is an additive vector group since products of two of the endomorphisms vanish. Say that $G$ satisfies the flag condition with parameter $b\ge1$ if there is some complete flag $F$ with $e_G(W)\le b^2$ for each term $W$ of $F$. The group need not preserve $F$.

**Theorem B.** Under the promise that each $H_i$ satisfies the flag condition with parameter $b$, the same comparison and generation conclusion holds at cost $3^{O(b)}\operatorname{poly}(N)$. The flags need not be given. Here and below $b$ is an integer. The recognition conclusion of Theorem A is for the numerical index condition.

For the implication used in Theorem A, take $b=\max(1,\lceil\sqrt d\rceil)$. A Sylow three-subgroup of $H_i$ lies in an ambient Sylow three-subgroup $P$, upper unitriangular in some basis by Sylow conjugacy. Then $[P:P\cap H_i]\le 3^d$. Every $U_W$ of its flag lies in $P$ and so has intersection index at most this large. The converse is unnecessary.

## 2. Heredity and deterministic samples

**Heredity.** The flag condition passes to restrictions and quotients by invariant spaces. It also passes to the action of a point stabilizer $G_v$ on $V/kv$, for any nonzero $v$. To see the first assertion, let $D$ be invariant. Intersect the flag with $D$, or project it to $V/D$, and remove repetitions. The subgroup of $U_W$ preserving $D$ maps onto the shear group for $W\cap D$ in $D$, by extending maps from $D/(W\cap D)$ to $V/W$. It also maps onto the shear group for $(W+D)/D$ in $V/D$, by lifting images to $W$ and killing $D$. In the latter construction the lifts fix $D$ pointwise, proving the assertion for $D=kv$ even without original invariance. Restriction to a subgroup and passing to an image cannot increase the relevant intersection index. Both new flags are complete.

**Sampler.** In an arbitrary current basis of a space of dimension $n>0$, take $\varepsilon=3^{-12b-4}$. Use an extension $E/k$ of size the least power of three exceeding $n/\varepsilon$. Take the multiset
$$
 S=\left((\operatorname{Tr}_{E/k}(x y^j))_{j=0}^{n-1}:x,y\in E\right).
$$
Construction costs $3^{O(b)}\operatorname{poly}(n)$, even by trying defining polynomials and trial division. Every affine flat $F$ of codimension $c$ has sample mass within $\varepsilon$ of $3^{-c}$. Indeed the average of any nonconstant additive character on the list has absolute value at most $(n-1)/|E|$. Averaging in $x$ annihilates it except at roots of the nonzero polynomial with the indicated character coefficients, by trace duality. Expanding the indicator of $c$ independent affine equations in characters gives the assertion since the absolute coefficients sum to one. It follows that for $c\le 9b$ the samples in $F$ span it affinely. In positive dimension every proper affine hyperplane in $F$ misses sample mass at least $3^{-c}(1-1/3)-2\varepsilon>0$. Points themselves are hit in this range too.

**Orbit geometry.** Let $G$ be a group obeying the flag condition in dimension $n>10b$. For a hidden flag term $W$ of codimension $t$, write $1+D=U_W\cap G$ with $D\le\operatorname{Hom}(V/W,W)$. For $y\in V$, the orbit contains the affine flat
$$
                          y+D(y).
$$
Call $y$ good for this cut if $\operatorname{codim}_W D(y)\le b$. All other vectors lie in a single subspace of codimension at least $t-b$. In fact for any vectors independent modulo $W$, the sum of their evaluation codimensions is at most $b^2$. Simultaneous evaluation is onto the product of the copies of $W$ before restriction to $D$, and the restricted image lies in the product of the individual images. Thus bad vectors span at most $b$ dimensions modulo $W$. A good vector has a flat of codimension at most $t+b$.

## 3. One projected action without any witness oracle

First test ordinary feasibility. Work on just one designated space. At any stage there are already matched subspaces and prescribed images of a basis **modulo earlier terms** of the growing flag. The remaining space is the quotient by the last matched term. The projected automorphism action there has the flag condition by repeated point stabilization and quotienting. A feasible comparison identifies the current source and target actions by conjugacy. Distinct previous choices require no consistency beyond the pins already imposed.

When $n\le 10b$ use all vectors, and choose any nonzero source vector if $n>0$. Otherwise form the sampler on the source, classify its nonzero points by membership in the same orbit via pinned self-comparisons, and choose a vector $v$ in the most frequent class, counting multiplicities. All mass estimates use the full sample size including zero in the denominator. Write $O=Gv$ for the orbit in the quotient. Three cuts prove the following claims.

1. At $t=2b$ some nonzero vector is good. Its orbit contains a flat of codimension at most $3b$, avoiding zero. Thus the chosen class has mass at least $3^{-3b}-\varepsilon$.
2. At $t=5b$ the bad vectors have mass at most $3^{-4b}+\varepsilon$, strictly smaller. Thus $O$ contains a good vector for this cut and $|O|\ge 3^{n-6b}$.
3. At $t=8b$ at most $3^{n-7b}<|O|/2$ vectors are bad. The same conclusion applies to the corresponding target orbit, since it has the same size and the target also satisfies the flag condition. In either orbit each good point belongs to a flat of codimension at most $9b$ contained in that orbit.

Consequently some target sample point is a feasible image of $v$. Find one by ordinary decisions and pin it on the quotient. Continue to dimension zero. The result specifies full flags with all one-dimensional maps prescribed. Choose basis lifts $e_j$ and $f_j$ on the two sides, so every comparison remaining sends $e_j$ to $f_j$ plus a combination of the earlier $f_i$. Read the coefficients in decreasing order of $i$ by pinning the image modulo the shorter matched prefix. Each step has three alternatives. This finishes an actual matrix on the requested space.

### Obtaining generators without enumerating a large orbit

Perform the source construction along a single chain, using identity images for the continued stabilizers. At a stage let $L$ be the current group on the original designated space, acting possibly unfaithfully on the present quotient, and $L_v$ its stabilizer of the chosen quotient vector. For each feasible point $w$ of the source sample in $O$ get one matrix in $L$ carrying $v$ to $w$ by the preceding search with this pair already pinned. In small dimension take all points. Let $J$ be generated by these matrices together with $L_v$.

We claim $J=L$. Certainly $Jv$ contains the sampled part of $O$. In large dimension, consider a good $y\in O$ for $t=8b$ and the flat $F=y+D(y)$. Its sampled points span it affinely. Fix one such point $u$. Each other sampled point in this flat is reached from $u$ by some $1+A$ with $A\in D$, since $A$ kills $W$. Choose a lift in $L$ of this shear. It belongs to $J$, because some element of $J$ has the same effect on $u$, and $L_u$ is a conjugate of $L_v$ inside $J$. On $F$ the shears act by translations. The sampled differences generate its direction space additively over the prime field. Thus all of $F$ lies in $Jv$. In particular $Jv$ contains more than half of $O$. Now
$$
                         [L:J]=|O|/|Jv|<2
$$
since $L_v\le J$. The all-points case is immediate.

Only the identity branch needs a recursive **generator** call. All other branches use a single greedy search. At the bottom the unitriangular kernel has a stabilizer chain obtained by successively prescribing each column modulo shorter prefixes as above, using its identity image for the continuing branch. At each step complete one representative for every feasible choice. These are stabilizer transversals, so they generate the kernel together. There are polynomially many levels, with sample construction, pair tests and completions costing a fixed polynomial in $N$ and the maximum list size. This proves the one-space assertion.

## 4. What large sections must look like

**Lemma.** If $G$ satisfies the flag condition and $n>32b$, some nonzero $x$ has
$$
       \dim\{f\in V^*: f(x)=0,\ 1+xf\in G\}>n/2 .
$$
In particular $G$ contains a transvection. If $G$ acts irreducibly it contains $\mathrm{SL}(V)$.

**Proof.** In a hidden adapted basis write $V=X\oplus Y\oplus Z$ with $\dim X=\dim Y=m=\lfloor n/8\rfloor$, in that order. The available shears $1+A$ supported on $Y\to X$ lose at most $b^2$ dimensions by the cut at $X$. Likewise those $1+B$ supported on $Z\to Y$ lose at most $b^2$ by the cut at $X+Y$.

For position $i$ of $Y$, let $a_i$ be the dimension of possible columns $i$ of $A$ when earlier columns vanish, and $c_i$ the dimension of possible rows $i$ of $B$ when later rows vanish. By the two successive kernel filtrations,
$$
           \sum_i (m-a_i)\le b^2,\qquad
           \sum_i (\dim Z-c_i)\le b^2 .
$$
Since $m\ge n/10$ and $\dim Z\ge 3n/4$, at most $10b^2/n+4b^2/n<m$ positions have either $a_i=0$ or $c_i\le n/2$. At another position fix $A$ with nonzero column $x$ and vary $B$ as specified. Then
$$
            (1+A)(1+B)(1-A)(1-B)=1+AB=1+xf
$$
where $f$ ranges over the possible rows extended by zero. This proves the dimension assertion. For the irreducible conclusion apply the elementary orbit argument in [Section 6 on large irreducible projections](algebra.md), which uses only this dimension inequality and irreducibility after its first step. $\square$

### Constructing a suitable invariant filtration

Use Section 3 separately on every requested space. We explain how generators of each $G=H_i$ give a $G$-invariant flag whose successive actions have dimension at most $32b$ or contain the full special linear group. This step requires no splitting of extensions of group modules.

Form the matrix algebra $A$ spanned by $G$ by closing a basis under multiplication by the generators, starting at the identity. Let $J$ be its Jacobson radical. For clarity, a deterministic way to compute $J$ in the small characteristic is given here. By the finite-dimensional semisimple algebra structure theorem and the finite division ring theorem,
$$
              A/J\simeq\prod_t M_{r_t}(E_t)
$$
for finite extensions $E_t/k$. Write $m_t$ for the multiplicity of the simple module of factor $t$ in a composition series of $V$. All types occur. Indeed the ideal annihilating the composition factors acts by strict filtration decrease and is nilpotent by faithfulness, so it equals $J$. No such series, fields or multiplicities have to be supplied.

Starting with $I_0=A$, inductively suppose $I_\ell$ is the ideal vanishing at all factors for which $3^\ell$ does not divide $m_t$. For $a\in I_\ell$, the coefficient
$$
 C_\ell(a)=[z^{3^\ell}]\det_V(1+za)
       =\sum_{3^\ell\mid m_t}
          (m_t/3^\ell)\operatorname{Tr}_{E_t/k}
                             (\operatorname{tr}(a_t))
$$
is linear on this ideal. Indeed the determinant factors along a composition series, and for each contributing type the power $3^\ell$ raises the variable degree by that factor via Frobenius. The coefficient of degree one on one copy is the trace over $k$. Take $I_{\ell+1}$ to be the left kernel in $I_\ell$ of $(a,y)\mapsto C_\ell(ay)$ against $y\in A$. The independent simple blocks and their nondegenerate trace pairings show that this imposes exactly vanishing on the additional types of multiplicity with three-valuation $\ell$. Evaluation on bases and ordinary linear algebra suffice. Once $3^\ell>n$ the result is $J$. This avoids assuming nondegeneracy of the original matrix trace on all simple types.

Each layer $J^jV/J^{j+1}V$ is semisimple. To split it into isotypic components, compute the center of $A/J$ and the subspace fixed by cubing on that commutative algebra. This is a linear calculation and the subspace identifies with one copy of $k$ per simple factor. Simultaneous eigenspaces of a basis on the layer, obtained by successive splitting over the three field elements, are precisely the nonzero isotypic components. Refine the radical filtration by these components in any order.

Each component is an invariant subquotient, so its projected group satisfies the flag condition by Section 2. On a sum of $s$ copies of the same simple module every $g-1$ has rank divisible by $s$. In dimension greater than $32b$, the lemma forces $s=1$ and then forces the full special linear group. This proves the assertion about the filtration. The algebra operations above are polynomial in the matrix dimensions.

## 5. Coupling the spaces and recognizing the index bound

If ordinary comparison succeeds, Section 3 supplies a feasible projected matrix for each requested space separately. Carry its constructed invariant filtration to the target by this matrix. **Every** comparison carries it to the same target filtration since any two comparisons differ by a source automorphism. Thus marking all these filtrations simultaneously discards no comparisons, even if the separately obtained matrices have no joint lift.

Apply [Theorem 2 on coupled projective actions](algebra.md) with small dimension bound $32b$. In brief, large factors are separated into diagonal classes of projective special linear groups using paired pins. One representative per class admits independent elementary motions. Fixing those representatives leaves only scalar ambiguity on their partners. The small factors and the kernel on the filtration can then be handled by ordinary stabilizer chains. This proves Theorem B.

For recognition in Theorem A, consider one **source** projection at a time. Run the generator construction on self-comparisons with the stated sample bounds and use its outputs to propose the filtration in Section 4. Reject the index condition on any failure, including a required greedy search with no feasible choice. All stages have explicit list and dimension bounds even off the promise. For the resulting flag $\mathcal F$ use the genuine subgroup
$$
             K=H_i\cap\operatorname{Stab}(\mathcal F)
$$
by marking it in the original source diagram. Require each large graded projection of $K$ to contain the special linear group by testing lifts of the elementary matrices. A failed test rejects the index condition. No assertion of completeness of tentative generators is used to certify success.

Compute $\nu_3(|K|)$ exactly by following the stabilizers in the coupled algorithm.

* On the large class representatives the joint image contains the product of their special linear groups and lies in the product of their general linear groups. Hence add $\binom r2$ for each representative of dimension $r$, then pin all representatives to the identity.
* For each remaining large factor only scalar images are possible, of order dividing two. Fix these as well. On the small factors, fix one basis vector at a time and add the three-valuation of the number of feasible next images, tested exhaustively by pins with previous data fixed at identity.
* With all graded maps fixed to the identity, fix the remaining columns modulo shorter prefixes as in Section 3. Add the three-valuation of the number of feasible values at each step.

All the indices used here are orbit sizes by the stabilizer formula, taken in the projected group. At the end the action on $V_i$ is trivial. The three-part of any automorphism group invisible on $V_i$ was never counted. Accept this space just when
$$
                   \binom{n_i}2-\nu_3(|K|)\le d .
$$
Success is sound because $K\le H_i$. If the original bound holds, the proved recovery procedure succeeds and the flag is invariant, giving $K=H_i$. This proves completeness. After success for every space, Theorem B applies to the original unmarked comparison. This finishes Theorem A. $\square$

## 6. Local losses versus total losses

One may start with a flag of width $a$ and losses at most $b^2$ at its terms. Refine it arbitrarily to a complete flag. At an intermediate $P<W<Q$ between consecutive original terms, the intersections of $U_W$ with $U_P$ and $U_Q$ respectively consist of maps with image in $P$ and maps killing $Q$. Their sum in the additive description of $U_W$ misses just
$$
                   (\dim W-\dim P)(\dim Q-\dim W)
$$
dimensions. Intersecting both with the group costs at most another $2b^2$. Thus the parameter after refinement is at most $\lceil\sqrt{2b^2+a^2/4}\rceil$.

For an example in the opposite direction, take upper unitriangular matrices with entry $(i,j)$ forced to zero for $0<j-i<a$, where $2\le a<n$. These form a group. For the coordinate flag the missing entries across any one cut number at most $\binom a2$. The total loss is instead $\sum_{s=1}^{a-1}(n-s)$. In fact the group contains no full $U_W$ for $0<W<V$. If $r$ is the largest last nonzero coordinate of a vector of $W$, then $r\ge\dim W$. Some functional annihilating $W$ has first nonzero coordinate $s\le\dim W+1$, by dimension. The corresponding outer product has nonzero entry $(r,s)$ with $s-r\le1$, forbidden. This rules out any hidden full triangular radical with more than one block. The action is realized on a diagram by preserving the coordinate flag and fixing the quotients $F_j/F_{\max(0,j-a)}$ pointwise for all $j$.

For a trivial projection in dimension $n$, in contrast, the numerical loss is $\binom n2$ and the middle cut loses $\lfloor n^2/4\rfloor$ dimensions in every complete flag. The sampler argument gives no polynomial bound there. This limits the sufficient conditions. It gives no lower bound on ordinary TI reductions.

## 7. A single mode suffices for all three signs

**Theorem C.** For an ordinary three-tensor put
$$
                 d_*=\min_{1\le i\le3}\nu_3([\mathrm{GL}(V_i):H_i]).
$$
Using ordinary TI decisions one can deterministically recover the set of attainable determinant triples, **with a comparison for each**, at total cost $3^{O(\sqrt{d_*+1})}\operatorname{poly}(N)$. There is no condition on the other two projections. Alternatively Theorem B's flag promise on one specified mode suffices at cost $3^{O(b)}\operatorname{poly}(N)$.

Use Theorem A separately on each mode, doubling the square-root budget until one succeeds. In the promised version use Section 3 on the specified mode. Dualizing any mode preserves the numerical parameter and the flag condition, since inverse transpose carries $U_W$ to $U_{W^\perp}$. It preserves the sign too. The following lifting assertion completes the proof.

### A zero rectangle with two moving quotients

View the tensor as $T:A\times B\to C$. Suppose matched subspaces $X\le A$, $Y\le B$ satisfy $T(X,Y)=0$ and likewise on the target. Work with comparisons respecting the markings. If the subspaces are intrinsic this covers the original problem. Suppose the joint comparison coset on $A/X,B/Y$ is available, including projected source generators. Then all signs with representatives can be recovered in deterministic time polynomial in the tables and the coset description. For Theorem C take $X=0$, $Y=B$, with the qualifying mode in position $A$.

It suffices to lift one comparison, lift each projected source generator once, and recover signs with representatives for the kernel on the two quotients. Indeed the lifts and kernel generate the full source group. Take the binary span of their signs and translate by the comparison sign. Products give actual representatives. We never enumerate the projected group.

Fix the prescribed quotient maps by basing both quotient pairs compatibly. Take lifts $u_i,v_j$ of the quotient bases. Write
$$
 L_j(x)=T(x,v_j),\qquad M_i(y)=T(u_i,y),\qquad c_{ij}=T(u_i,v_j)
 \quad(x\in X,\ y\in Y)
$$
and use primes for the target. In the two-mode compression construction include one scalar line per object and use morphisms
$$
 \begin{pmatrix}F&s\\0&\lambda I\end{pmatrix},\qquad
 \begin{pmatrix}G&t\\0&\lambda I\end{pmatrix},\qquad
 H,\qquad \lambda
$$
on $A,B,C,k$, respectively, subject to
$$
 HL_j=L'_j F,\qquad HM_i=M'_i G,\qquad
 Hc_{ij}=\lambda c'_{ij}+L'_j s_i+M'_i t_j .
$$
These linear equations compose by block multiplication since the new shear columns are $F's_i+\lambda s'_i$ and $G't_j+\lambda t'_j$. For scalar one they are exactly the comparison equations on invertible maps, using the zero rectangle. An invertible morphism normalizes to such a comparison by division by its nonzero scalar, so its inverse is also a morphism.

Form the algebra of two-by-two blocks of morphisms for the object pair, with identity projections $e,e'$. Apply the explicit semisimple quotient algorithm of Rónyai as stated in [Ivanyos and Qiao, Theorem 18 in the linked version](https://arxiv.org/pdf/1708.03495#page=18), deterministic in polynomial time in fixed characteristic. For an isomorphism the two projections must have equal ranks in each matrix factor. Conversely choose mutually inverse maps between their images in each factor. Lift to opposite corners by multiplying arbitrary lifts by the appropriate projections. The composites differ from the corner identities by radical elements, hence are invertible in their corners. This gives an isomorphism and normalization gives an actual lift.

For the kernel take the source endomorphism algebra $R$ alone with the quotient identifications equal to identity. Write $R/\operatorname{rad}R=\prod_i M_{r_i}(E_i)$. All units of this product lift to units. On each module $D=A,B,C,k$ the determinant of a unit with images $h_i$ is
$$
             \prod_i \operatorname{Nm}_{E_i/k}(\det h_i)^{m_{Di}},
$$
where $m_{Di}$ are the simple multiplicities. This follows on the radical layers where one reads multiplicities from dimensions of central factors divided by $r_i[E_i:k]$. The scalar line selects one factor equal to $k$. Set it to one and vary each other factor independently. By norm surjectivity each supplies the binary column $(m_{Di}\bmod 2)_{D=A,B,C}$.

To realize a column put a nonsquare on one diagonal entry of the corresponding identity matrix, retain all other identities, and lift. Its norm is $-1$. Starting at $-1$ take square roots in $E_i$ while possible. Each step doubles the two-power order so at most $\log_2|E_i|$ are needed. For a known nonzero square $a$, solve $w^3=w$ by linear algebra over $k$ in $E_i[z]/(z^2-a)$. The fixed space is $k\times k$ by splitting. An element outside the scalar copy of $k$ separates the roots by taking greatest common divisors with its three scalar translates. The square test itself is exponentiation. Convert every lift, including each projected generator lift, back to the original bases before recording its signs. This proves the assertion and Theorem C. $\square$

### Combining filtrations

Even the full quotients need not have dense actions. It suffices to have matched filtrations on whose **individual successive sections** the projections satisfy Theorem A's bound or Theorem B's promise. Designate all sections together in that theorem. Lift to the two quotients by the unitriangular completion and generation of [Section 4 on coupled actions](algebra.md). This permits arbitrary kernels on the filtrations. For an unmarked conclusion the filtrations must be respected by all original comparisons. The same applies to a filtration on just one mode.

## 8. Descent without increasing any cut loss

Let $m\ge1$ bound all original vertex dimensions. Extend the input to $\mathbb F_{3^e}$ with $\gcd(e,3|\mathrm{GL}_m(3)|)=1$. For an original vertex of dimension $r$ let $G_E$ denote the projection of the actual automorphism group over the field $E$. Keep all logarithms in base three, including those for extension-field shear groups.

**Theorem D.** The numerical loss $\nu_3([\mathrm{GL}_r(E):G_E])$ over the ground field is at most the loss over the extension. Moreover for any extension flag there exists a ground-field flag of the same dimensions with **each** individual cut loss at most the corresponding extension loss. The extension flag need not be invariant or rational. This statement gives upper bounds for the ground-field algorithm without requiring computation of the extension flag.

It suffices to descend one step $E/F$ of prime degree $p$ by peeling off the smallest prime divisor $p$ of the current degree $s$ over $k$. Write $a=s/p$, so $|F|=3^a$. Then $\gcd(a,p-1)=1$ and the order of $3^a$ modulo $p$ equals that of three, greater than $m$. In particular $p>r$ and $p$ divides none of the ambient general linear orders over $F$ or $E$ in these dimensions.

Let $\sigma$ be the Frobenius of $E/F$. Each nonempty lift fiber of a Frobenius-fixed projected matrix has cardinality prime to $p$ and is Frobenius stable, hence contains a fixed lift by orbit counting. Thus $G_E^\sigma=G_F$. The number of Sylow three-subgroups of $G_E$ divides its order, so some such subgroup $S$ is Frobenius stable. A finite three-group in characteristic three fixes a nonzero vector on every nonzero finite module by counting vector orbits. The common fixed space of $S$ has an $F$-basis in the sense of descent by uniqueness of reduced echelon form. Iterating on rational quotients gives a complete $F$-flag with $S$ unitriangular after extension. In this basis
$$
 [U_r(F):U_r(F)\cap S]\le[U_r(E):S]
$$
for the upper unitriangular groups. The left intersection lies in $G_F$ and the right index is the three-part of the extension index. This proves the numerical assertion.

The intersections of $G_E$ with all shear groups of the given extension flag together generate a three-group, being simultaneously upper unitriangular. Conjugate that flag by one member of $G_E$ to put all these intersections inside $S$. This preserves every cut loss. Compare a resulting term $W$ of dimension $j$ with the rational flag term of dimension $j$, denoting the latter after extension by $Y$. Set $u=j-\dim_E(W\cap Y)$. Write $P_W=U_W(E)-1$, and similarly $P_Y$. Put
$$
 D=(S\cap U_W(E))-1,\quad
 L=P_W\cap P_Y,\quad
 M=\{A\in P_W:A(Y)\subseteq Y\}.
$$
Then $D,L\subseteq M$. If $c$ is the extension loss at this cut then $\operatorname{codim}_k(D,P_W)=c$. The projection of $P_W$ into $\operatorname{Hom}_E(Y,E^r/Y)$ has image all maps from $Y/(W\cap Y)$ into $(W+Y)/Y$, by linear extension. Thus $M$ has $k$-codimension $ap u^2$ in $P_W$, giving
$$
                  \operatorname{codim}_k(L\cap D,L)\le c-ap u^2 .
$$
Also $L$ consists of maps killing $W+Y$ with image in $W\cap Y$, hence has $E$-codimension $ru-u^2$ in $P_Y$.

Take entrywise trace $E/F$ in the rational basis. The trace image of $L$ has $F$-dimension at least $\dim_E L$, by projecting onto a full set of independent coordinates and using trace surjectivity. Restricting to $L\cap D$ costs at most $c-ap u^2$ further dimensions over $k$. Each traced matrix from this intersection gives a rational shear in $S$, since the conjugate shears all lie in the additive group $S\cap U_Y(E)$. Therefore the rational loss at this cut is at most
$$
             a(ru-u^2)+c-ap u^2\le c
$$
using $p>r$ when $u>0$. The same rational flag works at every cut. Iterating finishes the proof. $\square$

This descent result cannot turn a bad rational numerical bound into a good one by enlarging the field. Its use is to transfer structural information obtained over extensions without paying a factor for the extension degree.

## 9. Exact counts and indexing the comparisons of a prescribed sign

The Universal Engine distinction between preserving existence, counting witnesses and transporting witnesses in both directions matters here. Projecting to one tensor mode can identify an enormous number of witnesses. We can account for those fibers exactly.

**Theorem E.** Under Theorem C, with the same asymptotic cost, one can compute the exact number of comparisons of every sign and give a deterministic bijection, evaluable in both directions, between each nonempty sign fiber and the integers from zero to its size minus one. The indexing depends on the based pair and deterministic choices. There is no assertion of a canonical form. The statement extends to the two-quotient setting of Section 7 when its projected group is recovered by Theorems A or B, including their filtration variant there. In that setting the source group and comparisons respect the subspace markings, which may be omitted only if they are automatic.

Let $H$ be the full source group, $P$ the simultaneous projection used in Section 7, and $K$ the kernel. Write $\chi$ for the three signs in additive binary coordinates, $B=\chi(K)$ and $D=\chi(H)$. Fix an actual cross-comparison $t$ if one exists. Otherwise all counts vanish. Given a sign vector $s$, the count is zero outside $\chi(t)+D$ and otherwise equals
$$
                          |P|\,|K|/|D|.
$$
Indeed the comparison set is $tH$ and the fibers of a homomorphism on a finite group are cosets of its kernel. We detail the data required for this formula and its stronger indexing version.

### Coordinates for the projection

Retain the description of the projection by successive stabilizers from the proof of Theorem B, using that proof also on one designated space. More explicitly, the image on one large representative per projective class contains the product of their special linear groups. Its quotient by that product is a binary sign space with a computed basis. Thus one coordinate is an arbitrary tuple in the product of special linear groups, and there is one bit per basis vector, represented by its diagonal sign tuple. These coordinates are unique once the product is written with the diagonal part on a fixed side. The image order is
$$
                    2^h\prod_i |\mathrm{SL}_{r_i}(3)|,
$$
where $h$ is the binary dimension and the product uses one factor per class.

For any specified tuple in this image, the paired-element tests, graded pins and triangular completion of [Section 4 of the coupled proof](algebra.md) supply a deterministic lift to $P$. Fix all trial orders in advance. The remaining kernel in $P$ has the successive stabilizer transversals of that proof, each of size at most $3^{O(b)}$. This includes the final triangular kernel and any extra triangular steps in Section 7. For each transversal choose elements of $P$ completing each feasible next image with all earlier images fixed at identity. Thus $|P|$ is the displayed order times the product of the transversal sizes. The same reasoning covers the empty list of large representatives.

The resulting coordinates are unique. Given a matrix tuple, remove the chosen lift of its large image by left division. At each successive stabilizer read the next image and remove its chosen representative by left division. Conversely multiply the indicated lifts in that order. Every step uses only the projected matrices and ordinary decisions.

For explicit indexing of $\mathrm{SL}_r(3)$ choose the first $r-1$ columns successively outside the span of those already chosen. Use a deterministically completed basis, indexing the nonzero quotient vector and the arbitrary remaining coordinates. The last column runs through the affine hyperplane yielding determinant one. Echelon operations invert these choices. The analogous general linear construction over a based extension field uses a nonzero determinant for the last column. This also derives the familiar product formulas for the orders.

### Coordinates for the kernel

With $R$ and its factors from Section 7, put $J=\operatorname{rad}R$ and omit the scalar-line factor in the following product. Then
$$
                     |K|=3^{\dim_k J}\prod_{i\ \mathrm{remaining}}
                                      |\mathrm{GL}_{r_i}(E_i)|.
$$
Each choice in the product, together with identity on the omitted factor, lifts by a fixed linear section of the quotient map plus an arbitrary element of $J$. Every such lift is a unit with scalar one. These are distinct tensor automorphisms since the three mode matrices and the scalar determine the morphism. The construction works also when the two quotients vanish. All cardinalities here have polynomial bit length.

For each field factor use one bit for the norm of its determinant. Conditional on this bit, index the nonzero determinant itself by squaring representatives of
$E_i^\times/\{1,-1\}$ and, for a negative bit, multiplying by the fixed nonsquare of Section 7. Representatives have first nonzero ternary coordinate one. This parametrization is bijective, with inverse by extracting a square root and normalizing its first nonzero coordinate. Given the determinant, the last column again lies in an affine hyperplane. Thus the factor's remaining coordinates have the same range size for either bit. The sign of a kernel element depends linearly on these bits by the multiplicities of Section 7. Solve that binary system for a requested attainable kernel sign and use a basis of its nullspace for the free bits. This indexes every such kernel fiber in both directions with cardinality $|K|/|B|$.

### Imposing a sign without enumerating the projection

Define
$$
 \bar\chi:P\longrightarrow\mathbb F_2^3/B,\qquad
                p\longmapsto \chi(\widetilde p)+B,
$$
where $\widetilde p$ is any lift to $H$ by Section 7. This is well defined and additive under multiplication. We must index the $p$ of label $s-\chi(t)+B$.

The initial large-image lift to $P$ need not be a homomorphism. For this step choose lifts in $P$ of the diagonal basis tuples and of all elementary generators in each independent special linear factor. Lift the diagonal part by multiplying the chosen lifts in basis order. Lift a special linear matrix by writing it deterministically as a product of elementary matrices by elimination. **Replace each elementary generator in that word by a commutator of two elementary generators** on the same factor, using a third coordinate. Lift the commutator as the commutator of their chosen lifts. This still projects to the prescribed matrix and always has zero $\bar\chi$ because the label group is abelian. This change of section preserves uniqueness of the division procedure. There is only one layer of commutator substitution.

Consequently all coordinates now have independent label tables. The large special linear coordinates have label zero. For each diagonal bit and each remaining transversal entry evaluate its label once by Section 7. Count suffixes by their label in the group of at most eight elements, starting with one empty suffix of label zero. At each stage sum the suffix counts for the residual labels over the choices for this coordinate. A whole special linear coordinate contributes its order as a multiplier. Indexing in either direction uses these counts to skip consecutive blocks, with ordinary mixed-radix division for the identically labeled large coordinates. This takes polynomial work in the lengths of the tables and the bit sizes of the orders.

Finally lift the chosen $p$ deterministically to $H$. For this $p$ index the $|K|/|B|$ choices of $z\in K$ with
$$
                 \chi(z)=s-\chi(t)-\chi(\widetilde p).
$$
Return $t\widetilde p z$. To invert, remove $t$, read the projection, reconstruct the same lift and divide it out. Every step has a unique inverse on the specified fiber. No TI queries are needed after preprocessing. Store the chosen projected lifts of elementary matrices and sign basis elements, all transversal tables and the algebra data. All projected words then lift by the stated product rules. For the final lift store full lifts of the same generators and transversal entries and multiply them in the same order, using that deterministic choice in both directions. This proves the theorem. $\square$

The explicit count and witness conversion here use the structure of the projected action and its kernel. Signed counting for general input tensors supplies a decision bit without this indexing data.
