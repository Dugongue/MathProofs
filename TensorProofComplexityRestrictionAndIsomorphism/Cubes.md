# Integral tensor cubes, principality and unambiguous certificates

Consider ordered $2\times2\times2$ tensors under $GL_2(\mathbb Z)^3$, with entries given in binary. Write **Cube** for this decision problem and **PIP** for principality decision for ideals in real quadratic orders, including nonmaximal orders. The comparison in [Grochow, Qiao, Stange and Sun, Theorem 1.7](https://arxiv.org/pdf/2611.00735#page=9) motivates the following results. We keep the common field identification and the multiplicative relation between the three lattice multipliers throughout.

* **Unconditionally**, Cube is in NP and SPP. Cube is in coNP if and only if PIP is in coNP. In particular the extra coupling condition has short certificates of failure, without a fundamental unit, an oracle or GRH.
* **Under GRH**, Cube and PIP belong to $\mathrm{UP}\cap\mathrm{coUP}$ for arbitrary conductors. In fact there is a polynomially verifiable certificate carrying the answer, with exactly one valid string on every input. No factorization oracle is required.
* A constant number of ordinary PIP questions suffice deterministically when any one of the three multiplier conductors divides the least common multiple of the other two. This includes all cases supported on at most two rational primes. The criterion uses only lattice arithmetic, even to recognize the hypothesis.
* Outside that case an explicit residual index measures what is missed by all three tests that merge two slots. It can be arbitrarily large on primitive integral cubes with **identical** three forms, isomorphic over every completion.
* For arbitrary conductors there is also a reduction with factored discriminant to principality **decision** in orders of $K\times K$ for one real quadratic field $K$. It uses randomized polynomial time only for modular square roots. This last target is a product of two fields of total dimension four. A general deterministic polynomial-time reduction to PIP in quadratic fields alone remains open here.
* For $2\times n\times n$ integral pencils with squarefree binary determinant, $n\ge3$, there is a full deterministic polynomial-time decision equivalence with principality of full ideals in orders of commutative étale algebras of dimension $n$. For irreducible determinants this specializes to degree-$n$ number fields.

UP means at most one accepting computation on each input. SPP can be defined by a polynomial-time nondeterministic machine whose accepting-path count minus rejecting-path count equals the characteristic function. All complexity bounds concern binary bit length. The arguments below extend the lattice and compact-certificate methods for cubes and use the unambiguous-query principle of [Arvind and Kurur, Lemma 1.3](https://doi.org/10.1016/j.ic.2006.02.002).

## 1. Reduction to a signed triple of fractional ideals

Read a cube as a bilinear map and write its pencil in the first input as $M(x)$. If the determinant is not identically zero, choose a unimodular basis $x_0,x_1$ with $M(x_0)$ invertible over $\mathbb Q$, using one of the two standard vectors or their sum. Put $T=M(x_0)^{-1}M(x_1)$. Unless $T$ is scalar there is a cyclic vector, again among these three choices. Identify the second space with $K=\mathbb Q[T]$ using this vector, the output by additionally applying $M(x_0)$, and the first space by $a x_0+b x_1\leftrightarrow a+bT$. In these rational coordinates the map is multiplication on three full lattices $L_1 L_2\subseteq L_3$ in $K$. All data have polynomial bit length.

For the comparison to $L'_1,L'_2,L'_3$ every rational isomorphism has the form
$$
 (\lambda_1\phi,\ \lambda_2\phi,\ \lambda_1\lambda_2\phi)
$$
with one algebra isomorphism $\phi:K\to K'$ and invertible multipliers. Indeed evaluate $c(xy)=a(x)b(y)$ at $x=1,y=1$ separately. Both $a(1),b(1)$ are units by surjectivity, and dividing the respective three maps by $a(1),b(1),a(1)b(1)$ gives one multiplicative map fixing 1.

For a real quadratic field the two identifications, if any, are obtained by rational square testing. Fix one. Put $M_i=\phi L_i$, $O_i=(M_i:M_i)$, and reject this branch unless $(L'_i:L'_i)=O_i$ for all $i$. Colons denote multiplier lattices, $(A:B)=\{x:xB\subseteq A\}$. Each lattice in a quadratic field is invertible over its multiplier order. To see this directly, scale it to $I=\mathbb Z+\mathbb Z\theta$ with primitive relation $a\theta^2+b\theta+c=0$. Its multiplier order is $\mathbb Z+\mathbb Za\theta$, by multiplying a general element by $\theta$ and using $\gcd(a,b,c)=1$. Further $aI\bar I$ equals that order, since it contains $a,b,c,a\theta$ and lies in the order. Define
$$
 J_1=L'_1 M_1^{-1},\qquad
 J_2=L'_2 M_2^{-1},\qquad
 J_3=M_3 (L'_3)^{-1}.
$$
Inverses are taken over the respective orders. The reversed third ratio absorbs the sign. We seek generators $\nu_i$ of $J_i$ over $O_i$ such that $\nu_1\nu_2\nu_3=1$.

Write $R$ for the maximal order, $O_i=\mathbb Z+f_iR$ and $R^\times=\{\pm\epsilon^a:a\in\mathbb Z\}$ with $\epsilon>1$ at a chosen embedding. Put $k_i=[R^\times:O_i^\times]$. Thus $O_i^\times=\pm\epsilon^{k_i\mathbb Z}$. The lattice operations above and sums and intersections of orders do not require finding $R$. In particular the sum has conductor the gcd and the intersection has conductor the lcm.

### The other rational algebras

If the pencil determinant vanishes identically, its two slices share a kernel or cokernel unless both vanish. Indeed two rank-one matrices with independent left and independent right factors have invertible sum. For a scalar $T$ the first flattening has rank one. In any deficient nonzero case the corresponding primitive line factor can be made a coordinate line by the Euclidean algorithm, reducing to Smith equivalence of matrices. Compare flattening ranks first.

In an imaginary quadratic field a principal $J_i$ is generated by any shortest nonzero vector in its complex embedding, since an integral element has positive integer norm. Gauss reduction and enumeration of the bounded set of shortest vectors give every generator. In $\mathbb Q\times\mathbb Q$ the two possible identifications permute the factors. Each component of each multiplier is determined up to sign by projection of the lattices, so check all signs. These operations are polynomial time.

For clarity, in $K=\mathbb Q[e]/e^2$ the field-identification argument must allow $e\mapsto t e$ with $t\in\mathbb Q^\times$. Write each lattice in the basis $a+be,ce$ with $a,c>0$ rational. For the map $(u+ve)\phi$ equality requires $ua=\pm a'$ and $utc=\pm c'$ and then exactly $va+utb-(ua/a')b'\in c'\mathbb Z$. Enumerate signs on all three slots with common $t$ and $u_3=u_1u_2$. The remaining conditions on $v_1,v_2,v_3=u_1v_2+u_2v_1$ are rational linear lattice constraints. Substituting the first two progressions into the third gives a single gcd test after clearing denominators. This also proves polynomial time for the nonreduced case.

## 2. Certifying failure of coupling without computing fundamental units

First check $J_1J_2J_3 O=O$ where $O=O_1+O_2+O_3$. If the individual ideals are principal, choose **any** generators $\nu_i$ and put $w=\nu_1\nu_2\nu_3$. The check makes $w$ a unit in $O$ and hence in $R$. Let $n_i$ be the least positive $n$ such that $w^n O_i=O_i$. Then
$$
 \boxed{\text{coupling is possible}\quad\Longleftrightarrow\quad
             \gcd(n_1,n_2,n_3)=1.}
$$
Indeed $w=\pm\epsilon^m$ and $n_i=k_i/\gcd(k_i,m)$. Failure means precisely that some prime divides all $n_i$, by taking valuations in $\gcd(k_1,k_2,k_3)\nmid m$. Equivalently if the gcd is one, Bézout expresses $w$ as a product of powers of $w^{n_i}$, one unit from each slot. The criterion works for any finite number of slots in a common real quadratic field.

Each order $n_i$ is bounded by $f_i^2$ by reduction of units modulo $f_i R$, with value one for $f_i=1$. One can certify it by its sorted prime factorization, the identity at $n_i$ and the failure at $n_i/p$ for each prime divisor $p$. There is no need to know the conductor to check these identities. For $w O_i$ multiply $O_i$ by the three compact generators successively as in §3, then exponentiate the resulting principal fractional $O_i$-ideal. All powers lie between $f_iR$ and $R$ since $w$ is a maximal-order unit. In particular their lattice bases have polynomial bit length. On a no branch one can even supply just a common prime and three multiples of the respective orders, each of which ceases to work upon division by that prime.

Thus, after the individual principality tests, both answers admit short certificates. For a no instance give a failed preliminary check, a nonprincipality certificate or a coupling obstruction for **each** identification. In the other direction an integral invertible ideal $I$ of $O$ is principal exactly when the multiplication cubes $(O,I,I)$ and $(O,O,O)$ are isomorphic. Both automorphisms preserve $O$, so conjugation creates no extra yes instances. Rational scaling clears denominators. A nonzero noninvertible ideal cannot be principal and invertibility is checked by a colon product. This proves the coNP equivalence once §3 is established.

## 3. Canonical compact certificates in real quadratic orders

We give details because unambiguity requires more than short representations. Use base-two logarithms in this section. Fix an order $A$ of discriminant $D>0$ and the two ordered real embeddings. For a fractional ideal $I=xA$ we need $x$ only up to sign, which we fix by positivity in the first embedding. Assume the coordinates of $I$ have polynomial bit length and $|\log_2 x|$ is at most singly exponential in the input length. Norms have polynomial bit length by covolumes. These bounds suffice for the fundamental units and generators below.

**Deterministic reference chain for an integer $r$.** Choose $k$ minimally nonnegative with $|r|\le 2^k$, and $t_j=2^{j-k}r$. Construct $y_0=1,\ y_j=c_j y_{j-1}^2\in A$ with the logs of the two absolute embedding values within $O(1+\log D)$ of $(t_j,-t_j)$. Maintain $I_{j-1}=y_{j-1}A$ by ideal multiplication. For $c_j$ take a short nonzero vector in $I_{j-1}^{-2}$ with the two embeddings weighted respectively by
$$
 |\sigma_1 y_{j-1}|^2 2^{-t_j},\qquad
 |\sigma_2 y_{j-1}|^2 2^{t_j}.
$$
Its weighted lattice has covolume $\sqrt D$ because the weights cancel $|N y_{j-1}|^{-2}$. Take a vector within a fixed constant of shortest length and normalize the sign. The two weighted lengths of its coordinates are exactly the scaled embedding sizes of $y_j$. They are at most $C D^{1/4}$ by the plane lattice bound, and their product is a positive integer, giving the lower bounds as well.

All choices can be deterministic on $A,r$. Indeed the two weights have logarithms $O(1+\log D)$ by $t_j=2t_{j-1}$. Approximate those logarithms to within $1/8$ by adding the previously stored small-factor logs with the indicated binary multiplicities, then round to integer exponents by a fixed rule on the rational approximations. It suffices to use $k+O(\log(k+2))$ fractional bits for each log. Logs of small real quadratic numbers are obtained by isolating the embedding, scaling to $[1,2]$ up to constant margins and using the geometrically convergent series for $\log z$ in $(z-1)/(z+1)$. The norm and conjugate bounds prevent loss of more than polynomially many bits in isolation. On the weighted lattice approximate the resulting positive definite Gram matrix by a rational one within a factor two as quadratic forms. Its entries are polynomial-bit bounded in magnitude and its determinant bounded below by $2^{-\mathrm{poly}}$ by the covolume calculation. Thus successive precision doubling until the error is less than one fourth of a certified lower bound for the smallest eigenvalue terminates in polynomial time, using determinant divided by trace for the approximate matrix. Ordinary deterministic plane reduction works for this rational form. Use fixed Hermite bases and fixed tie rules. The resulting absolute constant in the short vector bound suffices. The ideals $I_j$ have index at most $C^2\sqrt D$ in $A$, and each $c_j$ has polynomial bit length by its embedding bounds and denominator dividing $|N y_{j-1}|^2$. The claim for $j=0$ holds with error one.

**Unique encoding.** For each $r$ let $Y_r$ be the last chain value. At a given $r$ the candidate representation of $x$ is the pair $(r,z)$ with $z=x/Y_r$ in reduced rational coordinates. Check $z I_k=I$ and positivity, and accept the location provisionally if a deterministic approximation to $\log_2 x$ with error at most $1/16$ differs from $r$ by at most one. The nearest integer always works. Every potentially working $z$ is small by both embedding bounds and the containments $x\in I$ and $Y_r^{-1}\in (N Y_r)^{-1}A$. Retain only the smallest passing $r$. To check minimality try $r-1,r-2,r-3$. The exact ratios $Y_r/Y_{r'}$ are available by padding the shorter chain with initial ones and applying the squaring recurrence to the ratios. Aligned targets differ by at most three, with uniformly bounded targets for any padded initial steps. Each quotient therefore has polynomially bounded embedding logs and denominator dividing the norm of its denominator element. This checks all possible smaller locations for the **same** $x$ without expanding it. This convention also avoids arbitrary choices when $\log_2 x$ lies extremely close to an integer.

For a lattice $B$ over a different order $A'$ we can form $xB$ by running the same recurrence on $y_j A'$ starting at $A'$, then multiplying by $z$ and $B$ if $B$ has multiplier $A'$. The intermediate ideals are contained in $R$ with index $[R:A']|N y_j|$. Fixed-length products of such generators acting on a small lattice still have polynomial bit length by denominators and norms. In particular these procedures justify all checks in §2. For residues of an integral chain, writing $c_j=a_j/b_j$ in an integral order basis, start modulo the desired modulus times $\prod b_j$, square and multiply the numerator, and divide both coordinates and the modulus by $b_j$ at that step. Integrality makes this exact.

**Existence bounds.** The log of the fundamental unit greater than one of $A$ is singly exponential. One elementary argument uses boxes with successive targets $(t,-t)$ as above and bound $2D^{1/4}$ on the scaled sizes. Minkowski gives integral elements of index at most $4\sqrt D$. There are only polynomially many in $D$ such Hermite ideals, so at targets spaced $10(1+\log_2 D)$ apart two agree within polynomially many steps in $D$. Their ratio gives a nontrivial unit of the claimed size. Any principal fractional ideal has a positive generator in the interval $[1,\epsilon_A)$, where $\epsilon_A$ is the positive fundamental unit. Hence §2 proves unconditional NP membership.

## 4. Unconditional SPP

Use the principle that a deterministic polynomial-time procedure making adaptive NP queries with at most one accepting path on each query it actually asks decides a language in SPP. This is the unambiguous-query lemma cited above. A unique witness can also be recovered by prefix queries, using fixed injective padded encodings.

First find $\epsilon_A$ for any given real quadratic order directly. Ask for a canonical compact positive unit whose approximate base-two log is between $1/4$ and $B$, beginning at $B=1/2$ and multiplying $B$ by $3/2$ until the first yes answer. Use a fixed deterministic approximation of error at most $1/64$. The true fundamental log $R_A$ is at least $\log_2((1+\sqrt5)/2)>2/3$ by integral trace and norm. All queries through the first success have at most one witness since the first successful threshold is at most $(3/2)(R_A+1/64)$, safely below $2R_A-1/64$. Recover the canonical string by prefixes. The existence bound gives polynomially many questions.

For a fractional ideal $I$ ask for its canonical positive generator in $[1,\epsilon_A)$. The endpoints can be checked with polynomial-bit precision. If $B_0 I\subseteq A$ and $z\in I$ is a possible generator, then $|Nz|$ is known. For $z$ near 1, either $z=1$ or
$$
 |z-1|\ge B_0^{-2}/(1+2|Nz|),
$$
by the nonzero norm of $B_0(z-1)$ when $1/2\le z\le2$. The same bound applies to $z/\epsilon_A\in I$. Approximate the logs with error smaller than one hundredth of this gap or $1/100$, whichever is smaller, treating values within twice the error of zero as equality. Thus this is an unambiguous query even at an endpoint.

Finally obtain the orders $n_i$ of §2 by unique witnesses (sorted factorizations, checking primality deterministically). All queried predicates have polynomial bounds, with oversized arithmetic rejected. Both cube branches and the remaining deterministic cases can now be decided. This proves the unconditional SPP bound, including nonmaximal orders.

## 5. One checkable answer string under GRH

We use two classical consequences of GRH, namely [Bach's generation bound](https://arxiv.org/abs/1607.02430) and approximation of a quadratic Dirichlet $L$-value by a [short Euler product](https://deepblue.lib.umich.edu/bitstream/handle/2027.42/43498/39_2003_Article_438.pdf). We give the verification argument to specify precisely what is required from analytic number theory. Return to natural logs for the analytic formula.

Guess the sorted prime factorization of the discriminant, verified by deterministic primality tests, so the maximal order $R$, its fundamental discriminant $\Delta$ and conductors are known. Form a deterministic list of the prime ideals of norm at most $12\lceil\log_2\Delta\rceil^2$ by factoring quadratic polynomials over these polynomially small prime fields. Append all full maximal-order ideals $J_iR$ required by the two branches, in fixed order. Call the resulting list $P_1,\ldots,P_s$. The map from $\mathbb Z^s$ to the ordinary ideal class group is onto by Bach's bound.

**Class and unit certification.** Guess a column Hermite basis $B$ of a full-rank sublattice of relations, and a canonical compact positive unit $u$ of $R$ greater than one. Require a base-two log estimate greater than $1/4$ with error at most $1/64$. For each column, check that the indicated product of ideal powers is principal by the following deterministic reduction and one more guessed canonical generator.

At each multiplication of classes, scale the product ideal $I$ to an integral ideal of small index in the same class by multiplying by a deterministically chosen short element in $I^{-1}$. The same plane reduction as in §3 works with the unweighted metric, giving index $O(\sqrt\Delta)$ since the covolume of $I^{-1}$ is $\sqrt\Delta/N(I)$. Use deterministic binary powering and known inverse ideals, reducing after every product. This avoids writing exponentially long ideal powers. Check the final ideal using a guessed positive generator, with the additional interval test $[1,u)$ of §4. At this point only principality is needed for soundness.

Let $H=|\det B|$. The actual class number $h$ divides $H$ and the regulator $\mathcal R=\log\epsilon$ divides $\log u$ in the sense of integral multiples. By the [real quadratic class number formula](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/0281428A50D346C43649541C8232ADC3/S000497270002030Xa.pdf),
$$
 h\mathcal R=\tfrac12 \sqrt\Delta\,L(1,\chi_\Delta).
$$
Approximate both $H\log u$ and the right side to relative error at most $1/20$. Require the ratio of approximations to lie in $[3/4,5/4]$. For the right side one may use the sum of $\Lambda(n)\chi_\Delta(n)/(n\log n)$ up to a sufficiently large constant times $(1+\log\Delta)^{10}$ for $\log L(1,\chi_\Delta)$. The GRH estimate $\sum_{n\le x}\Lambda(n)\chi_\Delta(n)\ll\sqrt x\log^2(\Delta x)$ and partial summation bound the tail by $O(\log^2(\Delta x)/\sqrt{x})$ for $x\ge3$. Thus a fixed sufficiently large cutoff constant and ordinary polynomial precision suffice. The left side uses the compact recurrence and the positive lower bound on the unit log.

An accepted ratio forces **both** integral multiples to be one. Hence $B$ must be the unique full relation Hermite basis, and $u=\epsilon$. All the auxiliary relation witnesses are now unique by the interval test. Conversely the genuine basis and fundamental unit pass, and the basis entries have polynomial bit length by the class number formula and the elementary lower regulator bound. Principality of each appended maximal ideal is decided by whether its coordinate vector lies in the relation lattice. This supplies a unique transcript with the maximal-order answers.

**Descent to an arbitrary order.** For a slot $J$ over $A=\mathbb Z+fR$, if $JR$ is principal give its unique positive generator $\alpha\in[1,\epsilon)$ in canonical form. Compute $Y=\alpha^{-1}J$ by acting with the conjugate chain and dividing by the signed norm. Then $YR=R$ and $fR\subseteq Y\subseteq R$, the first inclusion following from $fRY\subseteq Y$. We need to solve $Y=\epsilon^a A$. No choices arise when $f=1$.

For each $p^e\parallel f$, the image of $Y$ modulo $p^eR$ is a line over $\mathbb Z/p^e$ generated by a unit $y$. Indeed invertibility gives a generator over the local order at $p$, and extension to $R$ forces that local generator to be a unit of the larger ring. Concretely take the first basis element of $Y$ with norm prime to $p$ using its deterministic lattice basis. Such an element exists since the reductions span a line generated by a unit. Its multiples give that line at every level. Equivalently the required exponent satisfies
$$
 [\epsilon]^a=[y]\quad\text{in}\quad
 G_j=(R/p^jR)^\times/(\mathbb Z/p^j)^\times,\qquad j=e .
$$
The chain residue rule computes $\epsilon$ here. At $j=1$ the group is cyclic of size $p-1,p+1$ or $p$, respectively for a split, inert or ramified prime. These follow by taking the quotient for a product of fields, a field, or dual numbers. Determine the order $n$ of $[\epsilon]$ using the unique verified factorization of the group size. If $[y]^n\ne1$ the answer is no. Otherwise guess the unique $0\le a<n$ and check the equality directly. There is no primitive-root choice.

To lift a solution modulo $p^j$ to $p^{j+1}$, the kernel $G_{j+1}\to G_j$ is canonically additive $R/(pR+\mathbb Z)$ in the sense of additive quotients, with coordinate read by normalizing the scalar coefficient to one and reading the other coefficient divided by $p^j$ modulo $p$. Indeed the cross term is divisible by $p^{2j}$. Solve
$$
 b[\epsilon^n]=[y\epsilon^{-a}]
$$
in this one-dimensional additive space. When the coefficient vanishes, either fail or retain $a,n$. Otherwise replace $a,n$ by $a+bn,pn$ with $0\le b<p$. This works also at $p=2$. Intersect the resulting exponent congruences by the generalized Chinese remainder theorem. The resulting modulus is the order of $\epsilon$ modulo $A^\times$. A compatible exponent gives the required generator $\alpha\epsilon^a$ of $J$. Its action on any of the other lattices is computed by the compact action of $\alpha$ and binary powering of $\epsilon A'$ over the receiving order $A'$.

All choices of factoring, bases, reductions, order tests and interval conventions are fixed or uniquely verifiable. Use a fixed traversal, stopping failed branches at the first failed test, and require no extraneous certificate fields. Apply §2 for the coupling. This provides exactly one accepting transcript carrying the correct Boolean answer on every input, and proves the claimed $\mathrm{UP}\cap\mathrm{coUP}$ result under GRH.

## 6. What ordinary principality tests solve

Assume individual principality and the product check of §2. For each pair $i,j$ and remaining index $l$ set
$$
 A=O_i+O_j,\qquad X=J_iJ_j A,\qquad Y=J_l^{-1},\qquad B=A\cap O_l.
$$
Test if $Z=X\cap Y$ extends back to $X,Y$ in the respective orders, and is principal over $B$. The latter is a single PIP question after clearing denominators. These tests are equivalent to the existence of $\lambda$ with $\lambda A=X,\ \lambda O_l=Y$. In one direction the intersection is $\lambda B$, and in the other use the generator of $Z$.

Write $k_{ij}=[R^\times:(O_i+O_j)^\times]$. The pair test is exactly $\gcd(k_{ij},k_l)\mid m$ for $w=\pm\epsilon^m$ as in §2. In particular all three tests together see exactly the divisor
$$
 h_0=\operatorname{lcm}_{\{i,j,l\}=\{1,2,3\}}\gcd(k_{ij},k_l)
 \quad\text{of}\quad g=\gcd(k_1,k_2,k_3).
$$
Together with the initial product check there is a slightly more precise description. The latter requires $k_*=[R^\times:O^\times]$ to divide $m$. Since $k_*$ divides every term defining $h_0$, this condition is already included once $w$ is known to be a maximal-order unit. The untested obstruction therefore lies in $h_0\mathbb Z/g\mathbb Z$.

**The conductor criterion.** If some $f_i\mid\operatorname{lcm}(f_j,f_l)$ then $h_0=g$. Indeed
$$
 O_i=(O_i+O_j)\cap(O_i+O_l),
 \qquad
 k_i=\operatorname{lcm}(k_{ij},k_{il}).
$$
The order identity follows by taking conductor valuations, and the second follows by taking units. Every prime power dividing $g$ therefore divides one of $k_{ij},k_{il}$, and also the remaining slot index in either case. This proves equality with $h_0$. The conductor criterion itself can be checked by $O_j\cap O_l\subseteq O_i$, with no factorization. It fails only if every slot has a prime at which its conductor valuation is strictly largest of the three. In particular two primes never suffice to make it fail. The two branches, three individual tests and three pair tests now give a constant-size truth-table reduction to quadratic PIP on this class. Conversely the PIP reduction of §2 has all three orders equal.

**Even the unrestricted case has a deterministic small-residue regime.** Suppose the index $[R:O_3]$ is at most polynomial in input length. Compute $R$ by trying possible overorders of $O_3$ of those indices. More explicitly a basis $1,\theta$ gives the candidate $\mathbb Z+\mathbb Z(\theta-a)/d$ with $0\le a<d$ at index $d$. Check closure and choose the largest valid index in the promised range. After testing individual principality, try all homotheties at this auxiliary conductor as follows. For each $i=1,2$ put $B_i=O_i\cap O_3$. Its index in $O_i$ is at most $f_3$. If $J_i=\nu_i O_i$, the sublattice $\nu_i B_i\subseteq J_i$ has that same index. Enumerate the polynomially many sublattices of that index by Hermite forms, retaining those principal over $B_i$ and extending to $J_i$ in $O_i$. Call a retained pair $X_1,X_2$. Test the equality $X_1 X_2 O_3=J_3^{-1}$. It holds precisely when the corresponding generator product works, since $B_i\subseteq O_3$. This argument actually needs only the computable indices $[O_i:B_i]$, so the preliminary search for $R$ can be omitted. It gives a polynomial-size truth-table reduction whenever the two indicated indices are polynomially bounded, for any permutation of the slots.

## 7. Arbitrarily many primitive cubes missed by all pair tests

Take $K=\mathbb Q(\sqrt5)$ and $\epsilon=(1+\sqrt5)/2$. This is a fundamental unit of norm $-1$ since the general lower bound for a unit greater than one is attained. Given $s\ge3$ take distinct primes $p,q,r$ each congruent to $-1$ modulo $2^s$ and to $2$ modulo 5, by Dirichlet's theorem. All are inert by quadratic reciprocity. Write $O_p=\mathbb Z+pR$ and similarly for the others. In the cyclic quotient $\mathbb F_{p^2}^\times/\mathbb F_p^\times$ the class of $\epsilon$ has order divisible by $2^s$. Indeed the norm $-1$ is a nonsquare modulo $p$, so $\epsilon$ is a nonsquare in the extension. The scalar subgroup lies in the squares. Thus the image is a nonsquare in the cyclic group of order $p+1$ and has full 2-part. The same holds for $q,r$.

Use the cubes of multiplication
$$
 T_a \colon\quad O_p\times O_q\longrightarrow r^{-1}\epsilon^{2a}O_r,
 \qquad 0\le a<2^{s-2}.
$$
Use fixed integral bases on the inputs and the image of one fixed basis of $r^{-1}O_r$ under $\epsilon^{2a}$ on the output. The span of products $O_pO_q$ is $R$ since it contains $O_p+O_q=R$ and lies in $R$. The target contains $R$ with index $r$. Hence the cube is integral and primitive, since divisibility by an integer $b>1$ would force $b^2\mid r$. Relative to $a=0$, output coordinates of products are obtained by multiplication by $\epsilon^{-2a}$ of determinant one. The two input determinant forms are unchanged. For the third, pulling a linear functional back by this multiplication has the same effect as multiplying the first input by $\epsilon^{-2a}$ over $\mathbb Q$, again of determinant one. This proves literal equality of all three forms.

Away from $r$ the output lattices coincide locally, so use identity on the underlying algebra. At $r$ both input orders become maximal, so multiplication of the first input and output by $\epsilon^{2(b-a)}$ identifies $T_a,T_b$. All local determinants are one in the chosen bases, including at the real place. On the other hand the two field identifications require respectively
$$
 2(b-a)\equiv0\pmod g\quad\text{or}\quad 2(b+a)\equiv0\pmod g
$$
by §2, since conjugation inverts $\epsilon^{2a}$. For distinct indices both are impossible by $2^s\mid g$. All merged orders equal $R$, giving $h_0=1$. Every individual and every pair test passes. This rules out recovering the orbit by supplementing forms with content, all local comparisons and these three merged principality tests.

## 8. Gluing two slots into a single decision ideal

Assume the cube discriminant is factored. This gives $R$ and the prime powers dividing each conductor, since the discriminant of the determinant form is the order discriminant times a square. For example on the first slot the form is a rational multiple of the norm restricted to the lattice. For $I=\mathbb Z+\mathbb Z\theta$ of §1 the primitive norm form is $ax^2-bxy+cy^2$ of discriminant $b^2-4ac=\operatorname{disc}(\mathbb Z+\mathbb Za\theta)$. Scaling the lattice changes only the common factor. The same argument works on the second slot and on the third by trace duality, which preserves the multiplier order. The three determinant forms have equal discriminants, also obtained by direct expansion.

Check individual principality, and require $J_1J_2J_3 R=R$. All these tests are possible with quadratic PIP and lattice operations. For $p^e\parallel f_3$ set $A_p=\mathbb Z+p^eR$ and $Z_p=J_3^{-1}A_p$. It suffices to solve the comparison separately with $O_3$ relaxed to each $A_p$ and $J_3^{-1}$ replaced by $Z_p$. Indeed put $b_p=[R^\times:A_p^\times]$. Intersection of the $A_p$ gives $k_3=\operatorname{lcm}_p b_p$. Consequently
$$
 \gcd(k_1,k_2,k_3)=\operatorname{lcm}_{p\mid f_3}\gcd(k_1,k_2,b_p).
$$
The integer $m$ for the original generators is unchanged in all relaxed tests. For $f_3=1$ there is nothing further to check.

Fix one prime power. Write $X=J_1,\ Y=J_2^{-1}$ and $Z=Z_p$, so $XR=ZR\cdot YR$. We require generators $\alpha,\beta$ of $X,Y$ such that $(\alpha/\beta) A_p=Z$. At $p$ take $z\in Z$ generating $Z$ over $A_p$ locally. One can take the first of a lattice basis satisfying this condition, checked by the determinant of the inclusion $z A_p\subseteq Z$ being prime to $p$. Indeed the local order has residue field $\mathbb F_p$, and a generating set of a free module of rank one contains a generator over a local ring. The scalar
$$
 c=(\alpha/\beta)/z
$$
must be a local $A_p$-unit, i.e. a scalar unit modulo $p^eR$ in the localization. Thus its rational scalar residue $a$ satisfies
$$
 a^2\equiv\pm\,\frac{\operatorname{covol}(X)/\operatorname{covol}(O_1)}
 {(\operatorname{covol}(Y)/\operatorname{covol}(O_2))\,N(z)}
 \pmod {p^e}.
$$
Here each covolume ratio is an absolute norm and the unknown sign allows either signed ratio. The rational number on the right is a $p$-unit by the extended ideal equality and individual principality. Use all roots for both signs. There are at most eight. For odd $p$, a quadratic residue test, square-root extraction by Tonelli–Shanks with a random nonsquare and simple Hensel lifting suffice. For $p=2$ try all lifts at each stage, retaining at most four roots per sign since odd square roots of one modulo $2^e$ number at most four. These are Las Vegas steps with polynomial expected cost.

For each root use the order and lattice in $K\times K$
$$
 S=\{(s,t)\in O_1\times O_2:s-t\in p^eR\},
 \qquad
 I_a=\{(x,y)\in X\times Y:x-az y\in p^e XR\}.
$$
Here $p^e XR$ is an ordinary lattice in $K$. Since $z Y\subseteq XR$ this is a finite-index sublattice, and multiplication shows $S I_a\subseteq I_a$. Check $I_a(R\times R)=XR\times YR$. If this holds, ask whether $I_a$ is principal over $S$. Fractional ideals can be scaled by rational integers, and noninvertible candidates may be rejected by a colon product.

If there is a required generator pair, the corresponding residue gives $\alpha-az\beta\in p^e XR$. This congruence is local at $p$ because both terms lie in $XR$ globally. Every element of $X\times Y$ has form $(\alpha s,\beta t)$ with $s,t$ in the respective orders. Since $\alpha R=XR$, the defining congruence becomes precisely $s-t\in p^e R$. Thus $I_a=(\alpha,\beta)S$ and the extension test holds.

Conversely let $I_a=(\alpha,\beta)S$ pass both tests. Then $\alpha\in X,\ \alpha R=XR$ imply $\alpha O_1=X$. In fact $X=\nu O_1$ by individual principality, and $\alpha/\nu\in R^\times\cap O_1=O_1^\times$, the last equality following from conjugation and norm $\pm1$. Likewise $\beta$ generates $Y$. The congruence now says $(\alpha/\beta)/z$ is a scalar unit modulo $p^eR$ locally at $p$, giving the required local equality there. Elsewhere $A_p$ is maximal and the extended equality gives it automatically. Thus $(\alpha/\beta)A_p=Z$.

All calls are decision calls. Quadratic PIP itself embeds in the indicated rank-four oracle by taking a direct product with a free rank-one ideal over $R$. The proof uses the extra copy of $K$ to remember two separate multipliers. Reducing this gluing test to quadratic PIP without the extra component would go beyond the conclusion here.

## 9. A decision equivalence for integral pencils with squarefree determinant

There is another application of the intersection test where it gives a full decision reduction. Let the two slices of an integral $2\times n\times n$ tensor have a squarefree binary determinant form over $\mathbb Q$, with $n\ge3$. Then isomorphism of these pencils is polynomial-time equivalent under truth-table reductions to principality of ideals of orders in **commutative étale $\mathbb Q$-algebras of dimension $n$**. For irreducible determinant forms, replace the target by orders in degree-$n$ number fields. Both assertions hold with variable $n$. The reduction to principality has polynomially many nonadaptive queries and accepts if any answer is yes. The reverse reduction is many-one.

**Simultaneous multiplier lemma.** Suppose $M_i,N_i$ are lists of full lattices in a commutative étale algebra $K$. Set
$$
 A=\bigcap_i(M_i:M_i),\qquad I=\bigcap_i(N_i:M_i).
$$
Then $A$ is an order and $I$ a full fractional $A$-ideal. A single $\lambda\in K^\times$ with $\lambda M_i=N_i$ for every $i$ exists if and only if $IM_i=N_i$ for all $i$ and $I$ is principal over $A$. Indeed a common multiplier forces $I=\lambda A$. Conversely $I=\lambda A$ implies $\lambda$ is invertible by fullness and $IM_i=\lambda M_i$. The original lattices need not be invertible ideals. Intersections and colons are integer linear lattice operations. For instance each inclusion $\lambda M_i\subseteq N_i$ is a set of rational linear forms taking integral values, giving the dual lattice of the span of those forms. Standard Hermite algorithms give polynomial bit time.

**Pencils to ideals.** As in §1 choose a primitive first direction with invertible slice, now among $(1,j)$ for $0\le j\le n$. In these coordinates $T$ has squarefree characteristic polynomial of degree $n$. The algebra $K=\mathbb Q[T]$ is étale of dimension $n$, and the second and output spaces identify with $K$ via a cyclic vector as before. One may find such a vector deterministically by taking the vectors $(1,t,\ldots,t^{n-1})$ for $0\le t\le n(n-1)$, since each of the $n$ distinct eigenprojections excludes at most $n-1$ values. Determinants and these rational changes of basis have polynomial bit length by minors. Writing $\theta=T$, we have the model $U\times L_2\to L_3$ with $U=\mathbb Z+\mathbb Z\theta$.

There are only polynomially many possible changes $g$ on the first mode. It must match the two sets of $n$ determinant roots in the projective line. Fix three distinct roots on the first side and try all ordered triples of distinct target roots. A projective map on three points is unique. Compute it by rational and algebraic arithmetic, discarding nonrational classes. This procedure has polynomial bit complexity even for variable $n$. One can successively adjoin at most six roots, factoring the defining polynomials over the successive number fields by the standard polynomial-time number-field factorization theorem. The total degree is at most $n^6$ and only a constant number of extension steps are used. For each rational projective map clear denominators, remove common content, and keep both signs of the primitive matrix if its determinant is $\pm1$. These are the only possible unimodular representatives. Test the root-set match by binary polynomial substitution.

For a candidate $g$ let $a$ be the corresponding map from $U$ to $U'$ and let $u=a(1)$. Discard it unless $u$ is a unit of the rational target algebra $K'$. The multiplication identities force the other maps to be $\lambda\phi,u\lambda\phi$, where $\phi$ sends $\theta$ to $a(\theta)/u$. Indeed evaluating at 1 and $\theta$ shows the second map intertwines multiplication by these two generators, and the equations then hold for all their powers. Check directly that $\phi$ is a rational algebra isomorphism. Conversely these data satisfy the rational equations. The remaining test is precisely the simultaneous multiplier lemma in $K'$ for
$$
 (M_1,M_2)=(\phi L_2,\ u\phi L_3),\qquad
 (N_1,N_2)=(L'_2,L'_3).
$$
Thus a single principality decision suffices for each surviving first-mode candidate. This closes the decision direction on the entire stated class.

**Ideals to pencils.** Let $A$ be an order, with a full ideal $I$. Take a primitive element $\theta\in A$. It can be found by trying sums $\sum_{j=1}^n t^{j-1}e_j$ over an integral basis for $(n-1)\binom n2+1$ different integer values of $t$. Each pair of distinct embeddings into the algebraic closure agrees on at most $n-1$ values. A minimal polynomial of degree $n$ certifies success. Compare multiplication on $(\mathbb Z+\mathbb Z\theta,I,I)$ with multiplication on $(\mathbb Z+\mathbb Z\theta,A,A)$. The determinant is the squarefree binary norm form, irreducible in the field case. Principality gives an immediate comparison. Conversely a comparison yields $\lambda\phi(I)=A$. When $I$ is invertible over $A$, its multiplier order is $A$, hence $\phi(A)=A$ and $I$ is principal. Noninvertible full ideals are automatic no instances, detectable in advance by the colon product. To make the reduction total, one may send these no instances to the pencil with both large lattices $A$ and its scalar double, whose entry contents differ. This proves the reverse reduction.

The distinct-root count explains the restriction $n\ge3$. A quadratic conjugate pair alone admits an infinite projective stabilizer over $\mathbb Q$, and the simultaneous multiplier argument for fixed $g$ does not eliminate the additional moving slot in the cube problem.

**Consequence for cubes.** Combining §§8–9, integral Cube with factored discriminant reduces in Las Vegas polynomial time to integral $2\times4\times4$ isomorphism with a squarefree binary determinant splitting over $\mathbb Q$ into two distinct irreducible quadratics defining the same quadratic field. Indeed the primitive element in $K\times K$ has one nonrational component in each factor with disjoint conjugate pairs. Individual quadratic principality questions can be included by taking the direct product with a free ideal in the same field. The target restriction matters because simply padding a cube with zero slices would make the determinant identically zero.
