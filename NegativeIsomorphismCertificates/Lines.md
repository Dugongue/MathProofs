# Certifying nonisomorphism by paired projective lines

Let $A_0,A_1$ be dense trilinear forms of the same ordered format $(n_1,n_2,n_3)$ over an explicit finite field $k=\mathbf F_q$. Use positive dimensions and a binary prime $p$ with a dense irreducible polynomial for the field. In this chapter choose either ordinary comparison or comparison by three determinant-one maps. The choice applies throughout, including to self-comparisons.

The certificate concerns a group acting on the **pair**. It pins two projective lines as an unordered set, leaving a possible exchange of the two objects available at every step. One version needs lines in just one mode. It has no bound on the dimensions or multiplicities on the other two modes. A second version has no need to pin a projective frame, and permits large free groups of diagonal scalings.

The idea of checking omitted images with low-degree identities and selecting representatives by suffix minimization comes from [complete flag tables](../UniqueComparison/Coverage.md). The earlier construction uses Sylow flags over a fixed field. Here we use ordinary projective lines over fields of arbitrary size, a different group and two different terminal calculations. The condition is on the pair, including on negative inputs. We make no assertion that all pairs satisfy it.

## 1. The group and the domain

Let $H$ consist of a permutation $\sigma$ of the two objects together with independent comparisons from each $A_b$ to $A_{\sigma(b)}$. Composition follows the objects. A comparison from $A$ to $B$ is a triple $(g_1,g_2,g_3)$ satisfying
$$
 B(g_1x,g_2y,g_3z)=A(x,y,z).
$$
The group acts on lines in the two tagged copies of each mode. An exchange occurs precisely when the given forms are isomorphic. If there are $h$ actual comparisons from $A_0$ to $A_1$ and $h>0$, each self-group also has order $h$, whence $|H|=2h^2$.

Use standard bases or bases chosen by a fixed deterministic polynomial-time rule before beginning. Work in those coordinates. In the special-linear case use bases of determinant one relative to the inputs, adjusting one vector by a scalar if needed. We use either list below. Each entry is the unordered pair consisting of a line and its counterpart on the other side.

* **One mode.** In the first mode take the coordinate lines, then the line of the sum of all basis vectors.
* **All modes.** Take all coordinate lines in the three modes in order. Impose the small-divisor condition of Section 3 on both forms.

Write $P_i$ for entry $i$ and $H_i$ for the pointwise stabilizer of the first $i$ entries, with $H_0=H$. Pointwise refers to the entries, so the two lines of each pair may still be exchanged. Let $t$ be the list length and
$$
 \mathcal L_i=H_{i-1}P_i .
$$
Every image is encoded by one line on each side, in order of the **output** side. Use coordinates with first nonzero entry one and a fixed ordering of the field encodings.

Fix a polynomial bound $B$ in input size and a constant $D$. The domain requires the indicated terminal condition, $|\mathcal L_i|\le B$ for every $i$, and the degree-$D$ test of Section 2 to succeed for the actual list at every step.

**Theorem.** For either list, recognition of this domain belongs to $\mathsf{UP}$. On a pair in the domain there is a unique polynomial-time verifiable transcript returning the number of actual comparisons, including zero. Outside the domain there is no transcript. In particular both isomorphism and nonisomorphism conjoined separately with domain membership are in $\mathsf{UP}$, and on the promise of membership comparison is in $\mathsf{UP}\cap\mathsf{coUP}$. The same statements hold for the intersection of the ordinary and special-linear domains, with both counts.

No group generators, orbit counts or preferred comparison are supplied. Only the individual orbit lengths are bounded. The product of the lengths may be exponential.

## 2. Excluding a missing image

Use matrix variables and inverse matrices for the two triples, indexed by target side. Require both inverse identities. With a Boolean variable for exchange impose the correct tensor equations in each orientation by multiplying by its indicator. For special-linear comparison also impose determinant one via fixed division-free polynomial-size determinant circuits, introducing variables and defining equations for the gates. For example, for a square matrix $M$ of size $n$ write its last column and last row as $(b,d)$ and $(c,d)$ with complementary block $U$. The formal Schur complement gives
$$
 \det(I-tM)=\det(I-tU)\left(1-td-t^2 c\sum_{j=0}^{n-1}t^j U^j b\right)\pmod{t^{n+1}} .
$$
Recursing on the one smaller block gives a polynomial-size circuit for the coefficient of $t^n$, which is $(-1)^n\det M$. Every group element satisfies these equations over $k$.

Include the following redundant equations. The centroid of a form is the linear space of triples of endomorphisms giving equal forms when applied in the three respective slots. Compute bases and membership equations by linear algebra. For each orientation require conjugation of each source centroid basis triple by its comparison matrices to give a member of the target centroid, using the inverse variables. Multiply by the orientation indicator. These identities hold by substitution. Canonical choices of bases and equations suffice.

Require each preceding pin to be fixed. These are linear constraints on the images of the two designated vectors, since the same coordinate vectors are used on both sides. At position $i$, for a proposed image $W$ let $a_W$ be the pair of images of the current designated vectors reduced modulo the two proposed target lines. Thus $a_W=0$ expresses the proposed image. For each listed $W$ introduce an independent dual vector $\lambda_W$ and impose
$$
 \lambda_W(a_W)=1.
$$
If a group element realizes an omitted image, every one of these equations is solvable over $k$ simultaneously.

Require that 1 be in the span over $k$ of the monomial multiples of the equations, written with right side zero, having total degree at most $D$. This is a deterministic linear algebra test of polynomial size for fixed $D$. It proves the absence of an omitted image. It need not be complete. No field equations of degree $q$ are needed. The test excludes omissions from a supplied list. To exclude false inclusions we will verify actual realizations.

## 3. The all-mode terminal test

For an orientation and a proposed image of every pair, the columns of each map are specified up to independent nonzero factors. For each object take the normalized column representatives as matrices $C_i$ in the given orientation. Reject singular matrices. The maps have the form $C_i\operatorname{diag}(z_i)$ with one vector $z_i$ of column factors for each mode.

Evaluate the target form on the columns of $C_i$. Its support must equal that of the source. At each occupied triple the product of the three factors must be the ratio of the source coefficient to this evaluated target coefficient. For special-linear maps add one equation per slot prescribing the product of its factors to be $(\det C_i)^{-1}$.

The exponent matrix $M$ depends only on the source support and the choice of action. It has a row with three ones per occupied triple and, in the special-linear case, the three slot rows. Compute a Smith form with unimodular operations, using [polynomial-time integer normal forms](https://doi.org/10.1137/0208040). Fix deterministic choices. For each positive Smith pivot $d$ require
$$
 \gcd(d,q-1)\le B .
$$
This is the small-divisor condition. There is no bound on the number of free coordinates or on the product of these gcds.

The operations act on equations and variables by invertible monomial substitutions. Zero rows require right side one. Each equation $z^d=c$ has either no solution or $\gcd(d,q-1)$ solutions, according as $c^{(q-1)/\gcd(d,q-1)}$ differs from one or equals one. Every free variable gives $q-1$ choices. This proves the count and the emptiness test without choosing a generator of $k^\times$.

When feasible, supply the sorted list of all distinct roots of each pivot equation. Its known size and powering checks give exactly one certificate. Choose the first root and set free variables to one, then undo the substitutions. This gives a uniquely specified lift of the proposed line images and orientation. We can compute its action on all lines. There can be exponentially many different lifts, and a general lift might act differently on other lines. Section 5 accounts for this.

**A convenient basis condition.** If each nonzero form has all coefficients on the three coordinate axes through $(1,1,1)$ nonzero, the ordinary pivots are all one. Indeed subtract the row for $(1,1,1)$ from the other axis rows. They give all differences within slots, leaving only the sum of three reference generators. The remaining support rows impose nothing further in the quotient. For special-linear maps, after these eliminations the three slot rows impose $n_i$ times the respective reference generators. The torsion order divides $n_1n_2n_3$. Thus a polynomial $B$ of at least this size suffices for the pivots. One can arrange the axis condition by taking a nonzero coefficient as the reference, and adding the first vector to each other vector with vanishing axis coefficient. The basis changes are invertible and determinant adjustment preserves nonvanishing. The choice can affect the orbit and degree conditions.

## 4. The one-mode terminal test

Prescribe an orientation and the images of all frame pairs. Consider one source $A$ and its prescribed target $B'$. Let $C$ be the matrix of normalized images of the coordinate lines and $y$ a representative for the image of the line of the sum. Require $C$ invertible and every entry of $C^{-1}y$ nonzero. All possible first maps are then exactly
$$
 aF,\qquad F=C\operatorname{diag}(C^{-1}y),\qquad a\in k^\times .
$$
In particular the action on **every** line of this mode is already known.

Regard a slice $A(x)$ as a map from the second space to the dual of the third, and similarly for $B'$. The equations for the remaining two maps $g,k_3$ become
$$
 B'(Fx)g=h A(x),\qquad k_3=(a h)^{-T}.
$$
One needs an invertible simultaneous pair $(g,h)$. Use the deterministic constructive [module isomorphism theorem of Brooksbank and Luks](https://www.sciencedirect.com/science/article/pii/S0021869308003748) on the two direct sums of the second space and the dual of the third. Use the two vertex projectors and the block arrows for the slices on the basis vectors, with $B'(Fx)$ on the target. Commuting with the projectors forces block form, and intertwining the arrows gives precisely the displayed equations. The field operations in this polynomial-time procedure have polynomial bit cost in the field presentation here.

If there is no pair the count is zero. Otherwise fix the returned pair $(g_0,h_0)$. The full set of pairs is
$$
 (g_0u,h_0v),\qquad (u,v)\in R^\times,\qquad
 R=\{(u,v):v A(x)=A(x)u\text{ for all }x\}.
$$
This is a finite-dimensional unital algebra given by linear equations. A pair invertible in both spaces has inverse in $R$ by the same relation. The ordinary count is $(q-1)|R^\times|$. In the special-linear case impose
$$
 a^{n_1}\det F=1,\qquad \det g_0\det u=1,\qquad
 a^{n_3}\det h_0\det v=1.
$$

### Unit orders and both determinants

Write $J$ for the Jacobson radical. By the Artin-Wedderburn theorem and the finite division ring theorem,
$$
 R/J\simeq\prod_{r=1}^{l} M_{b_r}(k_r),\qquad [k_r:k]=d_r.
$$
We require the numerical data of this decomposition, without a choice of isomorphism to matrix blocks. The two spaces carrying $u,v$ are left $R$-modules. Write $m_{2r},m_{3r}$ for the multiplicities of the simple module $k_r^{b_r}$ in these spaces. For a unit let $z_r$ be the norm to $k$ of the determinant in block $r$. Then
$$
 |R^\times|=q^{\dim_k J}\prod_r\prod_{j=0}^{b_r-1}
 (q^{d_r b_r}-q^{d_r j}),\qquad
 \det u=\prod_r z_r^{m_{2r}},\qquad
 \det v=\prod_r z_r^{m_{3r}} .
$$
Indeed units surject onto the quotient units with kernel $1+J$ by nilpotence of $J$. Counting bases gives the product. On a composition series the determinants multiply, and restriction of scalars takes the determinant to its norm, as is seen by extending to a splitting field and multiplying over the embeddings. The $z_r$ are independently surjective onto $k^\times$ by diagonal matrices and surjectivity of finite field norms. Every tuple has $|R^\times|/(q-1)^l$ lifts.

Substitute the displayed products into the three constraints. Count the resulting solutions in $a,z_1,\ldots,z_l$ by the Smith calculation of Section 3 and multiply by the common lift count. There is **no** small-divisor condition here. Only the number of solutions is needed. We never need to extract roots or choose lifts in order to act on first-mode lines.

### Unique verification of the algebra data

For completeness the radical can be found deterministically by the following regular representation calculation, even in small characteristic. Write $m_r>0$ for the multiplicities in the left regular module, positive since it maps onto the regular module of the quotient. Start at $s=0$ with $I=R$. Maintain $I$ as the inverse image of the product supported on precisely the factors with $p^s\mid m_r$.

For $x\in I$ take the unique $p^s$-th root of the coefficient of $t^{p^s}$ in $\det(1+tL_x)$, where $L_x$ is left multiplication on $R$. Inverse Frobenius on $k$ computes this root. The resulting function is the linear functional
$$
 \phi_s(x)=\sum_{r\,:\, p^s\mid m_r}(m_r/p^s)\,
 \operatorname{Tr}_{k_r/k}\operatorname{tr}(x_r).
$$
Indeed the determinant factors over a composition series. A block absent from the support contributes one. Each remaining simple determinant occurs to a power divisible by $p^s$, so the desired coefficient is the $p^s$-th power of the linear coefficient after dividing all these multiplicities by $p^s$. This gives the formula.

Replace $I$ by the space of $x\in I$ with $\phi_s(xy)=0$ for all basis elements $y$ of $R$. The trace pairing on each block is nondegenerate by matrix units and separability of finite fields. The images of $y$ span the full product, hence this replacement enforces exactly the support condition for $s+1$. Evaluate on basis products and solve linear equations to make the replacement. When $p^s>\dim_k R$ the remaining space is $J$. All determinant polynomials needed have degree at most $\dim_k R$ and can be obtained by the recurrence of Section 2.

In the center of $R/J$ compute the dimension over $k$ of the fixed space of $x\mapsto x^q$. This is $l$, since the center is the product of the $k_r$. Guess the sorted list of $l$ nonzero mutually orthogonal central idempotents summing to one. They must be exactly the primitive central idempotents, since each uses a disjoint nonempty subset of the $l$ blocks. Use fixed quotient coordinates and a fixed order, giving exactly one list. For each idempotent its central summand has dimension $d_r$ and its algebra summand has dimension $d_r b_r^2$. On each module $V$ use the layers $J^i V/J^{i+1}V$. They are quotient modules over $R/J$, so any lift of the idempotent acts unambiguously there. Sum the ranks of these actions over the layers and divide by $d_r b_r$ to get the multiplicity. The series terminates within polynomially many steps by nilpotence and strict dimension decrease before zero.

Thus the only guesses here are uniquely verified lists. All other linear algebra uses deterministic choices. Orders and multiplicities have polynomial bit length. If a test returns zero early, use a fixed order of checks and allow no unused certificate data.

## 5. Verifying and canonically selecting the table

Guess sorted lists of at most $B$ distinct images at each position. Run Section 2 on each. For each listed $W$ at $i$, guess an orientation and the entire sequence of images of the pins for a putative $u_{i,W}$ fixing the earlier pairs and mapping $P_i$ to $W$. Verify those entries and require a positive count by the terminal test on both sides independently.

Every record now comes from an actual group element. Hence there are no extraneous images and the omission tests force the lists to be exactly $\mathcal L_i$. In the all-mode case use the selected lifts of Section 3. In the one-mode case any lift gives the same action on tagged first-mode lines, known by Section 4. Accordingly one can compose the actions needed below without recording arbitrary extra data.

The records so far may have many choices. Require each record to be lexicographically least in its remaining pin images and then its orientation, with identity before exchange. The following procedure checks this without assuming any other record has already been minimized.

For the record at $(i,W)$ the full set of realizations of its prefix through $i$ is $u_{i,W}H_i$. Start with $v=u_{i,W}$. At a step $j>i$ the remaining set is $vH_{j-1}$. The possible images are exactly
$$
 v\mathcal L_j .
$$
Take the least, with its unique preimage $W'$ under $v$. Replace $v$ by $v u_{j,W'}$. The remaining set is now precisely $vH_j$, since the elements of $H_{j-1}$ taking $P_j$ to $W'$ form $u_{j,W'}H_j$. At the end select the least available orientation in $vH_t$. Whether $H_t$ allows exchange is known by the terminal test with every pair fixed and orientation exchange. Compare the computed minimum with the guessed record.

This procedure depends only on the actual cosets at each stage. Even a change of lifts acting differently on other lines gives the same minimum. Thus the least records exist simultaneously and are uniquely forced. All auxiliary data in the terminal tests are unique with the conventions above. Use canonical encodings with exact lengths and reject unused bits. There are polynomially many records and the procedures have polynomial total cost.

Finally the order of $H_t$ is the sum over the two orientations of the product of the two terminal counts for fixed pairs. Orbit-stabilizer gives
$$
 |H|=|H_t|\prod_i|\mathcal L_i| .
$$
The selected representatives and $H_t$ generate $H$ by the successive coset decompositions. An exchange therefore exists exactly when one representative exchanges or $H_t$ permits it. Return zero if none exists and otherwise the integer square root of $|H|/2$. This finishes the proof of the theorem. On the intersection of the two domains concatenate the two unique transcripts in fixed order.

## 6. A family with large permutation and scaling groups

Take $q=2^f>2$, $n\ge 2$, and the pair of diagonal forms
$$
 A_0(x,y,z)=\sum_{i=1}^n a_i x_i y_i z_i,\qquad
 A_1(x,y,z)=\sum_{i=1}^n b_i x_i y_i z_i
$$
with all coefficients nonzero. Use the all-mode list in the displayed coordinates. We prove membership in **both** domains with $B\ge n^2$ and $D=16$, uniformly in $q$.

The centroid is precisely the triples of identical diagonal matrices. Testing on two equal and one different basis vector forces all off-diagonal entries to vanish. Testing on three equal vectors identifies the diagonal entries. Conjugation by a comparison permutes the primitive idempotents, so each comparison is monomial with the same permutation in the three slots. Every permutation works in ordinary comparison, by putting the necessary coefficient ratios in one slot. In special-linear comparison the criterion is
$$
 \prod_i a_i=\prod_i b_i .
$$
Indeed every permutation has sign one in this characteristic. Multiplying the coefficient relations proves necessity and putting all ratios in the last slot proves sufficiency for every permutation. In particular both self-groups realize every permutation. Ordinary self-comparisons have two freely chosen nonzero scalars per index, with the third determined. Special-linear self-comparisons retain two independent tuples of scalars of product one.

Every positive Smith pivot is one. Use the support rows to eliminate the third set of generators. In the special-linear case the first and second slot sums are primitive on disjoint sets, and the third sum is then redundant. In the first mode at position $i$ the images are exactly the $(n-i+1)^2$ pairs of remaining indices, since each self-permutation can be chosen independently subject to the earlier pins. Later lists are singletons because the permutations are already fixed. These lists are the same whether or not a special-linear exchange exists. Thus even fixing the first pair leaves all permutations of the remaining indices on both sides and does not distinguish the two answers by the orbit list.

It remains to check the degree bound, since a description of the actual group alone would not establish it. Work on each output side with matrices $G_s$ and inverse variables $U_s$ for slot $s$. Set $E_i=E_{ii}$ and
$$
 Q_{si}=G_s E_i U_s,\qquad r_{ki}=(Q_{1i})_{kk}.
$$
Use primes to distinguish the second output side. On both orientations the centroid equations for the triple $(E_i,E_i,E_i)$ have the same target membership condition. By linear combinations of the basis equations and addition of the two indicator multiples we obtain
$$
 Q_{si}=\operatorname{diag}(r_{1i},\ldots,r_{ni})
$$
in degree at most three. The inverse equations and these relations yield
$$
 \sum_k r_{ki}=1,\qquad
 r_{ki}(G_s)_{li}=0\ \ (l\ne k),\qquad
 r_{ki}r_{kj}=0\ \ (i\ne j).
$$
For the first take the trace using $U_1 G_1=I$. For the second replace $r_{ki}$ by $(Q_{si})_{kk}$ and use $(Q_{si})_{kk}(G_s)_{li}=(G_s)_{ki}(Q_{si})_{lk}$ by direct expansion. For the third use $Q_{1i}Q_{1j}=0$ by the inverse equations and substitute the diagonal descriptions, multiplying each relation by terms of degree at most two. These derivations use degree at most five.

A previously fixed first-mode index $j$ gives $r_{kj}=0$ for $k\ne j$ by the column equations, then $r_{jj}=1$ by the sum. Thus $r_{ji}=0$ for any other current index $i$, by orthogonality. For the first-mode step the sum of $r_{ki}$ over remaining $k$ is therefore one. In later modes only $r_{ii}=1$ remains for the current index. The same holds on the primed side.

For each allowed pair $(k,l)$ multiply its omission equation by $r_{ki}r'_{li}$. The terms involving the dual variables vanish by the column relations, since reduction modulo a coordinate line uses only off-line coordinates. This forces $r_{ki}r'_{li}=0$. Summing over the listed pairs now gives $1=0$ by the two restricted sums. Explicitly the column relations use degree at most four and are multiplied by another quadratic entry and one dual variable. The restricted sums use degree at most five and are multiplied by at most a quadratic sum. All the displayed deductions thus expand into linear combinations of monomial multiples within degree 16. This verifies the omission test even on the negative special-linear pairs.

This family illustrates the criterion with unbounded field sizes, factorially many projective permutations and unbounded scaling groups. Its direct product test is of course already efficient. The general theorem requires neither monomial comparisons nor diagonal forms, and makes no unrestricted complexity claim.
