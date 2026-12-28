# Arithmetic and graded sections for the unrestricted comparison proof

## Finding

The required section procedures admit one verified computation for either answer. In particular the unsigned comparison count can use their existence tests without guessing a solution. This conclusion includes variable characteristic, unbounded explicit field degree, variable tensor order with dense arrays, and prescribed products of signed determinant powers. The audit found no arithmetic obstruction to the proposed conversion. The conclusions here concern the section, field and counting interfaces. They assume the group and representation results used to supply the remaining certificates.

Three qualifications matter when transferring these procedures to the new proof.

* In a comparison between two different flags, take determinants of the **actual lift in the given named bases**, including the two changes to adapted coordinates. The self-comparison formula for a fixed flag can hide this correction.
* Keep the same numbering of field embeddings for all actions on a given set of labels. Projections in the graded calculation use prime-field linear maps, while the geometric labels use embeddings fixing the full ground field.
* The leaf-preservation assertion in the orbit argument applies to commuting maps preserving the named graded blocks when the trees are built block by block. The restriction is satisfied in every use here.

Here is a direct verification, including the conventions that realize these qualifications.

## 1. Finite arithmetic with unique certificates

Write $k=\mathbb F_{p^e}$, $q=p^e$, and let $n$ be the sum of the named dimensions. Validate the prime by deterministic primality testing and the dense field polynomial by the finite-field irreducibility test. For a monic degree-$d$ polynomial over a field of size $Q$, test divisibility into $X^{Q^d}-X$ and coprimality with $X^{Q^{d/r}}-X$ for every prime $r\mid d$. The first polynomial is squarefree and contains exactly the irreducibles with degrees dividing $d$. The exclusions leave only degree $d$. Modular powering suffices. The positive degree $d$ is explicit.

For each required integer or polynomial factorization, check a strictly sorted complete list of distinct prime or monic irreducible factors with positive multiplicities and the product, restoring the leading coefficient for polynomials. Bound multiplicities by bit length or degree before multiplying. The empty product covers one. Treat the zero polynomial separately. Use a fixed traversal order, fixed basis and pivot rules, canonical encodings and zero padding. A failed auxiliary certificate invalidates the entire branch. In particular it cannot be used to certify that an earlier candidate failed a test. With these rules an adaptive calculation has exactly one transcript by induction on its calls, including all the failures before a first successful choice. Flatten vector bases and multiplication tables at each extension so field operations cost polynomial time in the current degree and $\log p$.

For a finite-dimensional commutative unital algebra over a field of size $Q$, injectivity of $Q$th powering tests reducedness. Indeed a nonzero nilpotent is killed by some iterate, and a reduced algebra is a product of fields. In a reduced algebra the fixed space has one base-field coordinate per factor. Simultaneously split the multiplication operators of an echelon basis of the fixed space by the certified factorizations. The basis separates the factors, hence the nonzero common eigenspaces are exactly the field ideals. The projections of the unit give their identities. Tensor products of finite fields over a common subfield are reduced by separability.

For a nondefining prime $\ell\le n$ put $a=\max_{1\le i\le n}v_\ell(q^i-1)$. If $a=0$ the only subgroup in question is trivial. Otherwise a root of the first irreducible factor of $\Phi_\ell$ followed by successive $\ell$th roots gives a primitive root of order $\ell^a$. At each step take the first factor of $X^\ell-\zeta$ and use its quotient field with the residue class of $X$, or the actual root for a linear factor. Each new root generates the preceding one by powering. If $\ell^a\mid q^i-1$, every intermediate degree **divides** $i$. The final field has primary unit order exactly $\ell^a$, since its degree is itself at most $n$. This justifies primary normalization of arbitrary nonzero leaf coordinates in that field. For larger polynomially bounded representation dimensions use the dimension of the actual or padded representation in this argument.

### Supplying and coordinating field models

The compatible model rule in the earlier field proof works with degrees already present. When an extra degree is required, as for the common field in the elementary abelian decoration, the following construction from Section 2 of the bounded rank argument suffices. It also gives an order-independent way to number embeddings. Choose a polynomial upper bound on all absolute degrees needed in a comparison, including intermediate fields used as labels. Construct compatible models by prime powers up to that bound, using the same bound for source and target. Only the prime powers and the requested composite degrees need be built.

For the prime $p$ construct each next degree-$p$ extension by $X^p-X-c$ with $c$ the first vector of an ordered $\mathbb F_p$-basis having nonzero absolute trace. Such a vector exists since the trace polynomial on a degree-$d$ field is nonzero of degree $p^{d-1}<p^d$. Frobenius over the current field translates a root by this nonzero trace and has orbit length $p$. Here $p$ is at most the degree bound.

For a prime $b\ne p$ and maximal required $b^a$, set $h=b-1$ for odd $b$ and $h=2$ for $b=2$, and $v=v_b(p^h-1)$. Use the preceding root tower over $\mathbb F_p$ to reach order $b^{v+a}$. The resulting degree divides $hb^a$ and is divisible by $b^a$. Indeed
$$
 v_b(p^{hj}-1)=v+v_b(j)
$$
by binomial expansion, using $p^2\equiv1\bmod 4$ in the even case. Apply this first to $j=b^a$ and then to the degree itself. Take the subfield fixed by $p^{b^a}$ powering and the lower prime-power subfields by nested fixed spaces. The intermediate degrees are at most $hb^a$, and the number of roots taken is polynomial in $h\log p+a$.

Tensor the prime-power pieces in a fixed order over $\mathbb F_p$ for each requested degree. Coprime degrees are linearly disjoint. The inclusions for divisibility commute because they are the inclusions in the nested factors. The intersection of two models has the gcd degree, as seen by placing the individual towers compatibly in an algebraic closure for the proof. No computation uses the composite of all degrees. Identify a presented field with its model by the first factor of their tensor product over $\mathbb F_p$, using the two inclusions as isomorphisms onto the factor. In these models an embedding from degree $d$ to a multiple is standard inclusion after a unique $p^j$ twist modulo $d$, found by comparing bases. If a power lands in the smaller subfield, descend by **undoing** the twist of the given inclusion on that subfield.

Fix the identification of $k$ once. For geometric labels on an extension $E/k$, adjust the initial identification by the first prime-field Frobenius power giving the fixed restriction on $k$. Restriction of Frobenius powers to $k$ is surjective onto its automorphisms. The remaining positions are the $[E:k]$ twists by $q$-powers. Transport on labels compares two maps in a common model of the least common multiple degree, at most the product of the two degrees. In particular the numbering assigned to a source label does not change when a target is appended. In a calculation concerning prime-linear maps, keep the actual prime-field offsets of the two inclusions, even when their restrictions to $k$ differ.

## 2. Scalar equations, including constant values

Let $A=\prod_j E_j$ be a prescribed commutative reduced unital algebra of block matrices. Decompose each block by the idempotents and choose an ordered basis of each summand over its field by greedily extending independent vectors. One variable $x_j\in E_j^\times$ acts on every copy of that field. On a dual copy use the identification $a\mapsto(z\mapsto\operatorname{Tr}_{E_j/k}(az))$. The trace pairing is nondegenerate by the trace polynomial argument and invertibility of multiplication by a nonzero element. Thus the dual multiplier is $x_j^{-1}$.

Distribute over the choices of copies in a tensor and split each resulting product of fields **over $k$**. On each field factor the action is by the product of the images of the slot multipliers. Distinct occurrences of the same variable can have different embeddings and signs. Matching two coordinates requires matching zero patterns, then the equation with right side equal to target divided by source if nonzero. For a named vertex with $m_j$ copies of $E_j$ the determinant is
$$
 \prod_j N_{E_j/k}(x_j)^{m_j},\qquad
 N_{E_j/k}(x_j)=x_j^{(|E_j|-1)/(q-1)}
$$
with the value interpreted through the specified embedding of $k$. Multiply the powers for each prescribed determinant equation in $k^\times$. Signed exponents use inversion and binary powers. The calculation never forms a tensor product indexed by a long determinant equation.

Consider any such system with additional local monomials to test for constancy. Include all variable, row and test fields. For each prime $s$ occurring in their multiplicative orders let $m_d$ be the $s$-part of $p^d-1$ and $M=s^a$ the largest $m_d$, attained at $d=f$. Component extraction in a degree-$d$ field uses powering by an integer congruent to one modulo $m_d$ and zero modulo $(p^d-1)/m_d$. A primary element lies in the intersection with the degree-$f$ model since
$$
 m_d\mid \gcd(p^d-1,p^f-1)=p^{\gcd(d,f)}-1 .
$$
Move it through this intersection into $\mu_M$ in that model. Conversely all elements of $\mu_{m_d}$ there come from the degree-$d$ field. The moves commute with powering, so the Frobenius offsets enter the exponents exactly as in Section 1. Component extraction commutes with each homomorphism, by uniqueness of primary parts. This proves that the problem separates over the primes even for rows landing in proper subfields.

For a variable from degree $d$, use $y^{M/m_d}$ with $y\in\mu_M$. The substitution is onto with constant fiber $M/m_d$, also when $m_d=1$. Let $D$ be the resulting matrix of exponent rows over $\mathbb Z/M$. With invertible row and column operations form
$$
                      U D V=\operatorname{diag}(s^{j_1},\ldots,s^{j_r},0,\ldots).
$$
In the unprocessed rectangle scale a nonzero entry of least valuation by the inverse of its unit part and bring it to the first position. It divides every entry there, so multiples clear the column and row. The process also works for rectangular matrices. Apply $U$ multiplicatively to the right sides and make the substitution on variables given by $V$. A pivot equation with right side $c$ has $s^j$ solutions exactly if $c^{M/s^j}=1$, by cyclicity. Require all zero rows to have right side one. On feasibility the number of original primary solutions for $t$ variables of degrees $d_i$ is
$$
 \frac{M^{t-r}\prod_{i=1}^r s^{j_i}}{\prod_{i=1}^t(M/m_{d_i})}.
$$
This is a division of known integers by the fiber just proved. Multiply over primes, with empty product one after checking zero patterns.

On a nonempty fiber a test row $w$ after primary substitution is constant exactly if $wV$ vanishes on the homogeneous diagonal kernel. This requires divisibility by $s^{j_i}$ in pivot positions and zero elsewhere, since the kernels there have orders $s^{j_i}$ and $M$. Equivalently $wV=zUDV$ for a computable $z$, so $w=(zU)D$. Its value is obtained by multiplying original primary right sides with exponents $zU$, then restoring any known constant. Descend each value through the intersection for the test field and combine its primary components. The proof uses the abstract cyclic structure only. No choice of a generator of any large unit group is encoded.

### Explicit size bounds

Validate the slot lists and dimensions first. A tensor with a zero-dimensional slot has zero-dimensional data space and contributes no constraint. A zero-dimensional determinant equals one. An order-zero tensor is a fixed scalar. For each remaining table of size $D=\prod_i n_i$, the sums of the dimensions of the distributed summands are exactly $D$, and every local tensor product has degree at most $D$ over $k$. Every partial product also has degree at most $D$. Repeated one-dimensional slots cost their listed length. For two local components of tables of lengths $D,D'$ the tensor product for a prime-linear Hom space has degree at most $e^2 DD'$ over $\mathbb F_p$. Summing over pairs is bounded by the square of the total prime-field data dimension. Every integer $p^d-1$ used in the preceding calculation has $O(d\log p)$ bits. There are at most polynomially many primes in the certified lists. The substitutions, operations modulo $M$, primary counts and fiber denominators all have polynomial bit cost. These bounds permit arbitrary explicit arity.

## 3. A section lemma for arbitrary prescribed flags

Fix flags on the named spaces on both sides with matching dimensions at corresponding steps. Choose splitting matrices $S_v,T_v$ whose columns are the source and target adapted bases in the original named coordinates. Let $U$ be the group preserving the source flags and acting trivially on their grades, written in adapted coordinates. Let $A$ be a commutative reduced unital graded block algebra on the source and $r$ an invertible graded reference to the target, in the adapted bases. The following procedure counts graded maps in $rA^\times$ admitting a comparison lift, produces monomial equations defining the successful parameters, and realizes the lift for a specified successful parameter.

Write $S,T$ for the tuples of splitting matrices. Every lift in question has the form
$$
 g=T r u t S^{-1},\qquad u\in U,\quad t\in A^\times.
$$
Indeed the graded diagonal action normalizes the strict triangular kernel. Express the source table as $x=S^{-1}\cdot x_{\rm src}$ and the pulled-back target as $y=r^{-1}T^{-1}\cdot x_{\rm tgt}$ with the given tensor actions, including the inverse transpose on dual slots. For each character $\theta$ with target $\delta$ impose
$$
             \theta(t)=\delta/\theta(T r S^{-1}).
$$
Here $\theta(t)$ uses the product over grades of each named space, since $\det u_v=1$. This equation applies also for distinct flags with the same dimensions. In the self case with $T=S$ the basis determinants cancel. The remaining question is whether $utx=y$.

### The strict triangular kernel

Write $U=1+J$ for the strictly block triangular algebra in those coordinates. Assign levels in reverse flag order on primal blocks and the opposite order on dual blocks, shifting the minimum to zero in either case. Both $u-1$ and its analogue for the contragredient action strictly raise levels on their respective slots, by the triangular inverse formula and transpose. Give tensor coordinates the sum of their slot levels. Expanding the product action shows that $u-1$ raises levels on the entire data space $W=\bigoplus W_i$. The spread per table is at most $\sum_j(n_j-1)$. The diagonal algebra preserves the grading and its units normalize $U$.

Write $U_i(x)$ for the subgroup fixing the table below level $i$. On it
$$
 d_i^x(u)=(ux-x)_i,\qquad D_i^x=\operatorname{im}d_i^x
$$
gives an additive homomorphism with kernel $U_{i+1}(x)$. Indeed $u(vx-x)$ agrees with $vx-x$ through level $i$ when $v$ fixes all earlier levels. All displacement subspaces here are over $\mathbb F_p$.

Refine the successive powers of $J$ by a prime-field complete flag. For successive terms $I>I'$ one has $JI+IJ\subseteq I'$. Consequently $(1+I)/(1+I')$ is additive of order $p$, and ordered lifts of the consecutive basis positions give unique ordered products with exponents from zero to $p-1$. To intersect a subgroup in such coordinates with the kernel of a map to $\mathbb F_p^+$, take the last lift of nonzero image. Clear the images of earlier lifts by right multiplication by powers of this lift and remove it. If all images vanish do nothing. Surviving first positions are unchanged. Ordered products of the survivors are distinct by the first position of difference and lie in the kernel. In the nontrivial case their number has dropped by exactly $p$, hence they exhaust the kernel without any further closure assumption. Apply this to successive prime coordinates of each displacement. Generator images span $D_i^x$, and solving a linear system with free coordinates zero followed by the ordered products gives a fixed lift of any requested displacement.

This computes $|H\cap U|$ for the stabilizer on the source by exhausting all levels. For a prescribed $t$, start with $tx$ and correct it to $y$ one level at a time. With lower levels equal, admissible next corrections are exactly those attained by the displacement space of the current table. Keep the product of the chosen corrections to return an actual lift. A different successful correction at one step differs on the left by an element fixing the updated table through that step. Thus no later possibility is lost. In the order proof the tested equality $H\cap U=P$ ensures that all lifts of a given graded element act identically on coarse quotients, since $P$ acts trivially there. No extra word is needed to specify that action.

### All graded parameters at once

Maintain separate tables $x,y$ obtained by changes in $U$. Let $C_i$ be the set of parameters satisfying the determinant conditions and sending the current $x$ to $y$ strictly below $i$ by $t$ alone. The induction invariant is that this also describes precisely the parameters admitting a lift through those earlier levels. This holds initially. Each change $x'=u_x x,\ y'=u_y y$ preserves liftability with the same parameter, even on any truncation, because the new unipotent correction is
$$
             u_y u (t u_x^{-1}t^{-1}).
$$
The reverse change gives the converse.

Stop if $C_i$ is empty. It is given by monomial equations, so write $C_i=t_0 B$ with $B$ a subgroup of $A^\times$ for the proof. For $t\in C_i$,
$$
 tD_i^x=D_i^y,\qquad
 \text{liftability through level }i\ \Longleftrightarrow\
 y_i-tx_i\in D_i^y .
$$
Indeed if two tables agree below $i$, their difference starts in level $i$, so every $u-1$ kills that difference through level $i$. They have the same subgroup and displacement map at this step. Also $t$ conjugates the subgroup for $x$ to the one for $tx$ and transports its displacements. In particular $B$ preserves $D_i^x$.

Take a fixed prime-linear projection $P$ onto $D_i^x$. Average its conjugates under $B$ to obtain $P_x$ and set $P_y=t_0P_xt_0^{-1}$. The order of $B$ is prime to $p$. Each conjugate maps into $D_i^x$ and fixes it pointwise, hence the average is still a projection onto it. The other projection is onto $D_i^y$, and $P_y t=tP_x$ throughout $C_i$.

To compute these projections without a representative or generators, decompose $W_i$ into the field-coordinate summands of Section 2. Between two such summands $E,F$ use
$$
 F\otimes_{\mathbb F_p}E \longrightarrow \operatorname{Hom}_{\mathbb F_p}(E,F),
 \qquad a\otimes c\longmapsto (z\mapsto a\,\operatorname{Tr}_{E/\mathbb F_p}(cz)).
$$
Trace duality gives an isomorphism. For input multiplier $\lambda$ and output multiplier $\mu$, conjugation acts by $\mu\otimes\lambda^{-1}$. On each split field factor this is a monomial weight with the two actual embeddings. The average retains precisely the weights trivial on $B$ since a nontrivial character sums to zero by translating the sum. Triviality on $B$ means constancy on $C_i$. Section 2 computes this test and its value. Keep the retained coordinates of $P$ for $P_x$ and multiply those by the respective constants for $P_y$. In particular projecting only in the space of $k$-linear maps could discard necessary coordinates.

Use the displacement lifts to change $x$ by $-P_xx_i$ and $y$ by $-P_yy_i$ in level $i$, fixing all earlier levels. The new difference is
$$
                 y'_i-tx'_i=(1-P_y)(y_i-tx_i).
$$
It vanishes precisely for the liftable parameters. Impose its vanishing by matching zero patterns and adding scalar equations for the updated tables. This proves the invariant at $i+1$. At the end the variable tuples correspond bijectively to the successful graded maps. No unipotent choices occur in this count. Each step adds at most one equation per field coordinate of that level and keeps the same variables. The procedure therefore has polynomial cost also for prescribed refinements with no Sylow property.

## 4. Uses in the group certificates

### Closed large-prime codes and translate counts

For $G_0$ the image on prescribed grades, put $L=G_0\cap A^\times$. Section 3 gives $|L|$ exactly. With one step on each space it also gives the ungraded section. Let $D$ be the product of any specified primary parts of $L$. The order test for $A=k[D]$ can use all maximal proper unital $k$-subalgebras. A subalgebra of a product of fields is again reduced. Each ambient projection uses exactly one field factor of this subalgebra. If some projection is proper, it lands in a maximal proper subfield. If all are onto and two use the same factor, those coordinates satisfy an identification by a $k$-isomorphism. Otherwise the inclusion is onto, since every factor is used by injectivity. Thus it suffices to test single maximal subfield restrictions and pairwise identifications, all constructible by Frobenius fixed spaces and the embedding convention. There are polynomially many. The indicated part of the order is unchanged on such a subalgebra precisely when it contains $D$, since $L$ is abelian. This proves both directions of the test, including $D=1$, where the required algebra is $kI$.

Alternatively, raising to the complementary part of a known multiple of $|L|$ maps $L$ onto $D$. Over the algebraic closure restrict these power characters to every geometric coordinate of $A$. Distinct characters are linearly independent by summing against their inverses since $p\nmid |L|$. Hence the number of distinct characters is the dimension of $k[D]$, by matrix rank under scalar extension. Section 2 compares characters by checking whether their ratio is constantly one. For a relative algebra $A_0[D]\subseteq A$ first partition by restriction to $A_0$ and count separately in each class, using the split idempotents of $A_0$. These are alternative implementations of a test and must never become alternative transcript choices.

For a graded comparison set $X_0$, two feasible elements with the same subspace $rA$ differ on the right by $L$, since the ratio preserves the source flags, lifts to a homogeneous automorphism and is a unit of $A$. Conversely right multiplication by $L$ preserves the comparison and subspace. An invertible representative of $rA$ is obtained by summing the first nonzero projected basis element at each primitive idempotent of $A$. After multiplication on the left by $r^{-1}$ the sum is nonzero in every field factor. Verify invertibility, equality of the subspace, and feasibility in the translate by Section 3. The extracted representative may itself fail the comparison. All conjugation tests used on it must be invariant under the right $A^\times$ ambiguity, as they are for objects centralized by $A^\times$.

In the ungraded unsigned count take $L=H\cap A^\times$ and $R=L_\ell$ for a nondefining prime $\ell>n$. The dimension bound on irreducible constituents of an $\ell$-group makes such subgroups abelian. For any Sylow subgroup its span is reduced by simultaneous diagonalization and the primary part of the intersection recovers it by maximality. Requiring $A=k[R]$ gives a single algebra per passing group. The equality $N_H(R)=N_H(A)$ holds since $R$ is characteristic in $L$ and determines $A$. The translate counts for comparison and normalization are therefore $|X|/|L|$ and $|N_H(R)|/|L|$. Independently attach $|L|/|R|$ indices to **each**. This reasoning includes the adjoined prime two if $n=1$ and $p$ is odd. At a defining prime of arbitrary size use triangular digits, with powers computed in binary.

### Residual commuting subgroups

The forest in a small nondefining prime code is built separately in each designated block. A block-preserving map commuting with that subgroup preserves the initial isotypic spaces by the central projectors and all successive children by commuting with the node stabilizer algebra. This includes the other prime factors and $A^\times$. Without block preservation two identical trivial blocks could be exchanged. In each fixed prime's leaf list the image subspaces under an invertible map are distinct, so choosing the least image list determines a unique permutation. Choices for one prime do not affect the other primes' lists.

After this step the leaf kernels form a commuting product $D'$ of abelian groups with primes at most $n$. On $C=\operatorname{End}_A(V)$, conjugation by these elements generates a commutative reduced algebra because their orders are prime to $p$. The commutant of $C$ is exactly $A$ by decomposing $V$ over the field factors and using matrix units. Hence the action of $r$ by conjugation on $C$ determines $rA$. In each field component of the commuting action take a nonzero output coordinate functional on the first field line of $C$, using a fixed order. Trace duality identifies it with a nonzero scalar. Under right multiplication by $d\in D'$ this scalar gains exactly the multiplier of $d$ on the component. The joint stabilizer of these scalars is the kernel of conjugation on $C$.

If a residual scalar image has order $m>1$ and $\ell\mid m$, taking the $m/\ell$ power of the scalar distinguishes exactly the $\ell$ cosets of the kernel of that powered image. Choose the least among them and restrict to the kernel. This is polynomial since $\ell\le n$. For a generator with nontrivial powered image, retain its $\ell$th power and adjust the other generators by its powers to kill their images. Commutativity proves that these generate the kernel and the generator count does not grow. Each step reduces the group order by an index at least two. This proves that the successive field choices remove precisely the residual subspace ambiguity without taking a common splitting field for all small primes.

### Full matrix coordinates for the radical test

The matrix-unit construction also works in an abstract algebra given by structure constants. On a promised matrix factor $M_d(E)$ enlarge a current subfield by an element of its centralizer outside the subfield, choosing the first eligible basis element. Unless the subfield has degree $d$, its centralizer is larger by the endomorphism description over the subfield. A reducible minimal polynomial over the subfield gives a nonzero singular element by evaluating a proper nonconstant divisor, since its complementary divisor also has nonzero value. Otherwise the degree grows.

At degree $d>1$ let $D$ be this maximal field, $r\mid d$ prime and $F$ its subfield of relative index $r$. A nonzero solution of $yx=\sigma(x)y$ on $D$ for a generator $\sigma$ of $\operatorname{Gal}(D/F)$ has the form $a\sigma$ on the one-dimensional $D$-space. Thus $y^r=c=N_{D/F}(a)$. To construct a norm preimage, an $r$th root in $F$ suffices. Otherwise $r\mid |F|-1$ and $1+|F|+\cdots+|F|^{r-1}$ is divisible by $r$, so cyclicity gives a root of $X^r-c$ in $D$. Its degree is $r$ and its norm is $(-1)^{r-1}c$. For the negative sign take successive square roots of $-1$ in $D$ while possible to reach full two-primary order. Its norm has full two-primary order in $F$ by surjectivity of the norm, so a power corrects the sign. All root choices use sorted lists.

For the resulting $z$ of norm $c$, $z^{-1}y-1$ is nonzero singular. The multiplier has norm one and is $w/\sigma(w)$ by comparing the kernel size of this last map with the norm kernel order, giving a fixed vector $w$. The nontrivial $\sigma$ prevents identity. From a singular nonzero $x$ obtain an idempotent $xu$ by solving $xux=x$, then recurse in its smaller corner. Left action on the ideal for a rank-one idempotent gives full matrix coordinates. Check the basis, products and unit. This avoids arbitrary choices of matrix units. For the radical guess check the nilpotent ideal condition and these coordinates in each factor of the quotient. A nilpotent ideal lies in the radical and a semisimple quotient forces the reverse inclusion, so its echelon code is unique.

## 5. Large field multipliers in decorated frames

Assume the group-theoretic Sylow assertion in the frame argument. Let $\ell$ exceed the cutoff, so it exceeds the absolute degrees $e,f$ of the ground field and abstract matrix field, both tested action dimensions, the outer order, and two. For a faithful dimension-$N$ model of the simple group over $\mathbb F_{p^f}$, divisibility by $\ell$ of its order gives $\ell\mid p^{fi}-1$ for some $i\le N$. Thus $c=\operatorname{ord}_\ell(p)\le fN$ can be found by direct tests to this bound. Also $c\mid\ell-1$. In
$$
 M=\mathbb F_{p^h},\qquad h=\operatorname{lcm}(e,f,c),
$$
the degree is polynomial and prime to $\ell$. The primary part of $|M^\times|$ is exactly $m=\ell^{v_\ell(p^c-1)}$ because the quotient of $p^h-1$ by $p^c-1$ is congruent to $h/c$ modulo $\ell$. Use Section 1 to construct this one field for this one decoration. A larger auxiliary field used for other representation checks must not change the primary order used in the determinant test.

Choose one root $\zeta$ of order $\ell$ in $M$, by checking $\zeta^\ell=1$ and $\zeta\ne1$. This supplies exactly $\ell-1$ choices. Use that same root for every eigenspace calculation of the decoration. The eigenvalues are obtained by factoring characteristic polynomials of degree bounded by the pertinent dimension. Each exponent relative to $\zeta$ has one encoding in $[0,\ell)$ verified by powering. No polynomial of degree $\ell$ needs to be constructed.

For $P\simeq(C_m)^r$ and $E=P[\ell]$, faithfulness on $E$ forces the characters of $E$ on the joint eigenspaces to span its dual. Order the spaces by echelon code and take the first independent characters. This selection is unchanged under a basis change of $E$. In the abstract representation the condition of being dual to these characters via $\zeta$ prescribes exactly one basis for $E$. In either tested representation, $P$ preserves the selected spaces since it centralizes $E$, and the determinants restrict to the selected characters raised to their respective dimensions. These dimensions are positive and less than $\ell$, so the restrictions remain a basis. The determinant map on $P$ has trivial kernel since any nontrivial kernel would meet $E$ nontrivially. Its target $(\mu_m)^r$ has the same order, giving surjectivity.

For the normalizer scalar of a map from a selected space to its image, right multiplying by an element of $P$ preserves both echelon bases and multiplies the scalar by its determinant on that space. For a frame, the ordered word basis in the image algebra transforms by simultaneous conjugation. The conjugation action factors through the simple quotient since central elements commute with the entire algebra. As $P$ centralizes $E$, it commutes with the eigenspace projections. The first independent projected words stay at the same positions, and their determinant again transforms by the indicated character. Consequently requiring $z^{(|M|-1)/m}=1$ on each selected determinant retains exactly one orbit member in each of the two free actions. This equation tests triviality of the entire primary part. Only the elementary subgroup is recorded.

Every elementary subgroup of rank $r$ lies in some Sylow subgroup, hence is its killed-by-$\ell$ subgroup. They form one conjugacy class. Fixing a containing Sylow subgroup for the proof contributes no choices. Thus for simple quotient $S$ and automorphism group $\Gamma$ the multiplicity is
$$
 (\ell-1)[S:N_S(E)]\frac{|N_S(E)|}{m^r}\frac{|\Gamma|}{m^r}
   =(\ell-1)\frac{|S|}{m^r}\frac{|\Gamma|}{m^r}.
$$
It is prime to $\ell$ since $\ell$ does not divide the outer order. The determinant argument does not presume a simple or multiplicity-free action of the whole frame.

## 6. Integer and support checks

Write $N$ for the ambient order from the general linear order formulas, $s$ for its binary length, $t$ for the number of distinct prime divisors with two adjoined, and $a=|H|$. Treat $N=1$ directly. On a comparison the top unsigned row at a prime $\ell$ has
$$
 [H:N_H(R)]\,\frac{a}{|R|}\,\frac{|N_H(R)|}{|R|}
   =\left(\frac{a}{|R|}\right)^2
$$
words for a Sylow $R$, counting all its conjugates. The product is $a^{2(t-1)}$. At an arbitrary row $d=\prod_\ell |R_\ell|$ divides $a$ by separate prime valuations. Thus $D/d^{2(t-1)}$ is a positive integer for $D=N^{2s}$, and the top row has size $D$ after tagging. Factorizations determining $t$ belong inside each original word. The binary length bound $m_0$ of these padded words, $D$, the domain sizes and subsequent complements require no factorization oracle.

For a binary base $\beta\ge2$, let $c_i$ count the padded row words. In the domain of size $U_i=D\beta^{m_0+1}U_{i-1}$, use the two disjoint prefix cases of the conversion proof. The earlier word is evaluated once, after validating the domain. With $U_{-1}=1,F_{-1}=0$ this gives
$$
 F_i=DF_{i-1}+c_i(U_{i-1}-F_{i-1}).
$$
At $j=\Omega(a)$ on positives, $F_j=D U_{j-1}$, and later rows multiply by $D$ each. Hence $f=F_s=Q\beta^z$ there, with $Q=D^{s+1}$, $z=(m_0+1)j$. On negatives all $c_i$ vanish because each comparison decoration verifies actual existence. Thus $f=0$.

For the signed decision the cross-flag test of Section 3 enforces support separately for each sign. Alternatively, in the earlier signed construction each local count has an independent comparison decoration, and expanding $1-(1-Z)^c$ with zero constant term preserves support. For the signed order statistic, a highest occupied row of signed sum one kills each lower row via the factor $1-u_j$. Multiplying the resulting signed power by the supported decision gap gives counts $a_+,a_-$ both zero on negatives and differing by $\beta^z$ on positives. Support of the signed order statistic alone is unnecessary.

Finally write $l=(m_0+1)s$, $K=\prod_{i=0}^l Q\beta^i$ and
$$
 R(Y)=\bigg(K-\prod_{i=0}^l(Q\beta^i-Y)\bigg)/Y .
$$
This is coefficient shifting. The sum of the absolute values of the product coefficients is at most $(1+Q\beta^l)^{l+1}$, so their bit lengths are polynomial. Expand $R(f)a_-=u-v$ by signs, coefficient tags and independent words. Choose $T$ to be the padded binary length of the $u$ witness plus the bit length of $Q$ plus two. For $\beta^T=CQ+r$ with $0\le r<Q$, the interval $[0,C)$ contains that entire binary domain. In this interval reject precisely the indices encoding an accepting $u$ word. All other indices count toward $C-u$, including rejected binary words with malformed internal transcripts. This complements a deterministic test on a given word.

The unsigned sum
$$
 r a_+ +(K-r)a_- + f\big((C-u)+v\big)
$$
vanishes on negatives. On positives $fR(f)=K$ and the sum is $(r+CQ)\beta^z=\beta^{T+z}$. No section test has been replaced by a signed subroutine inside the unsigned row, and no complement depends on learning an unknown count.
