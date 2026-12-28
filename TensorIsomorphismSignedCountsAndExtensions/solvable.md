# Isomorphism and comparison cosets in solvable groups of bounded derived length

## Statement

Use finite groups with unique encodings of length at most $b$, polynomial-time recognition of valid encodings, multiplication and inversion, and ordered generating lists. One may instead use an oracle for these operations. Charge the encoding bounds and list lengths. All claims about black boxes are promise claims relative to the operations. The data need not include the group order, a presentation or a matrix representation.

Write $G^{(0)}=G$ and $G^{(i+1)}=[G^{(i)},G^{(i)}]$. A comparison is an isomorphism $f:G\to G'$ encoded by its values on the supplied generators. A comparison test accepts a subset $X$ of the isomorphisms which is empty or has the form
$$
 X=f H,\qquad H\le\operatorname{Aut}(G),
$$
where composition acts first on the right. Assume only a polynomial-time test on genuine isomorphisms. Neither $f$ nor $H$ is supplied. The test need not have meaningful behavior on other tuples.

**Theorem.** Fix $d$ and a polynomial bound $P$ in the input length. Suppose both groups have derived length at most $d$ and all prime divisors of their orders are at most $P$. Then $[X\ne\varnothing]$ has a polynomial-time signed witness predicate of integer sum exactly the answer bit. In particular the following problems belong to promise $\mathrm{SPP}$.

* Isomorphism of the two groups.
* Nonemptiness of an arbitrary tested coset in $\operatorname{Aut}(G)$, or of a tested comparison coset between two groups with no reference isomorphism given.
* Simultaneous satisfaction of a polynomial list of such comparison tests, including prescribed images of elements and of generated subgroups.

There is no bound on the nilpotency class, exponents, sizes of elementary abelian sections or number of distinct primes within these hypotheses. In particular the theorem applies to metabelian groups of arbitrary nilpotency class at each fixed prime.

The following supplementary-input version permits large primes. Write each derived factor $A=G^{(i)}/G^{(i+1)}$ in the form
$$
 A=\bigoplus_{p,a}(\mathbb Z/p^a)^{m_{p,a}}.
$$
For $p>P$ with all $m_{p,a}\le 1$, allow a supplied ordered generating list for $\mathbb F_p^\times$. More generally one can supply generators for the combined solvable product of the large-prime residue groups when that product is solvable. The theorem also permits a fixed number of further large primes per layer, each supplied with a field model and multiplicative generator in every degree $1$ through $\sum_a m_{p,a}$ over its prime field. Compare additive types before using such data. The supplementary inputs are promises in matching types. Solvability of a residue group alone is not used to infer availability of a generating list.

The extension principle is classical. Compare [Grochow and Qiao, Section 1.3 and Main Lemma 3.7](https://arxiv.org/pdf/1309.1776#page=11). The issue here is that even one table indexed by the quotient elements can be exponentially large. We give a relation-based lifting argument using polynomial-size data that never requires generators for the automorphism groups of the nonabelian quotients.

## 1. Signed predicates and group coordinates

We use two accompanying results.

1. *Group-structured witnesses and canonical coset representatives*, Sections 2–3, gives a preferred subnormal series with prime cyclic factors and unique product coordinates in a generated solvable group. The series, coordinates and generated-subgroup membership are available by signed bit tests. An empty or coset predicate in such an ambient group admits an exact signed nonemptiness test.
2. *Matrix cosets from tests on products of fields*, Theorem 1 and Section 6, gives the corresponding test for an arbitrary coset in a product of general linear groups over fields of polynomially bounded characteristic. This is a **joint** test, including subgroups coupling distinct fields. Its single-field supplied-generator version allows arbitrary binary characteristic.

An available bit is the sum of polynomial-time signs over polynomial-length strings, equal to zero or one on the promise. Results defined by available bits may be used by a polynomial computation by guessing its transcript. Multiply by a fresh copy of the corresponding signed predicate for every claimed one and of its complement for every claimed zero. At the first wrong guess after a truthful prefix the associated sum vanishes. This works inside another signed predicate with disjoint private witnesses for each factor. Fix polynomial bounds on every branch, including malformed guesses, and use unique padding. Only a bounded number of successive substitutions is asserted to have polynomial total size. See also [Fenner, Fortnow and Kurtz, Section 5](https://www.cse.sc.edu/~fenner/papers/gaps.pdf).

The preferred series is built by refining the derived series, retaining the derived boundaries. These can also be recovered from the generators by the commutator and normal-closure procedure of the first result. Let $x_1,\ldots,x_s$ be its successive generators, with prime indices $r_i$ and tails $D_i=\langle x_i,\ldots,x_s\rangle$, $D_{s+1}=1$. Thus $D_{i+1}\triangleleft D_i$. We have $s\le b+1$. Write every power $x_i^{r_i}$ and conjugate $x_i x_j x_i^{-1}$ for $j>i$ in the coordinates of $D_{i+1}$ and impose the corresponding relations. All these words use binary powers and have polynomial total size.

These relations present $G$. The abstract group maps onto $G$. Inductively its subgroup on the later letters has order at most $\prod_{j>i}r_j$ by the later relations. Conjugation by $x_i$ maps that subgroup into itself and hence onto itself by finiteness. Its index in the enlarged subgroup is at most $r_i$ by the power relation. This bounds the order of the whole presentation by $|G|$, proving the assertion.

For a derived tail $N=D_{t+1}$, the initial $t$ digits are unique coordinates on $G/N$. Multiplication and inversion there are performed on the chosen lifts followed by truncation. The quotient presentation is obtained by killing the tail letters. A derived abelian layer has an additive presentation obtained by abelianizing its block of relations after killing deeper letters. Indeed the tail presentation itself is exact by the same order proof. Smith normal form with transformations gives cyclic coordinates in both directions, using [Kannan and Bachem](https://doi.org/10.1137/0208040). The primes are already recorded by the series. Changes between primary and cyclic coordinates use the Chinese remainder theorem. The initial generating list can be expressed as words in the new letters by their product coordinates, so tests on the original generator images remain available.

Perform this preprocessing once for both groups. Every successive quotient used below kills a derived boundary of the original group, since the derived series commutes with projection. Thus all quotient operations can use the original black boxes and their coordinate tests directly.

## 2. A joint test on the automorphisms of an abelian layer

Let $A$ have the decomposition in the theorem. There is a surjection
$$
 \rho: \operatorname{Aut}(A)\longrightarrow
 M=\prod_{p,a}\mathrm{GL}_{m_{p,a}}(\mathbb F_p)
$$
by reducing equal-length diagonal blocks. In a primary block, maps from length $a$ to length $c$ have entries divisible by $p^{\max(0,c-a)}$ in $\mathbb Z/p^c$. Thus any round trip through a different length is zero modulo $p$, proving multiplicativity. Entrywise block diagonal lifting is a section of sets.

The kernel has explicit generators even for large binary primes. For each $p$ write it as $1+J_p$ on that part, where diagonal blocks of $J_p$ vanish modulo $p$ and all other blocks are the allowed homomorphisms. Give a matrix digit at $p^u$ from length $a$ to length $c$ weight
$$
 2u+a-c .
$$
Every allowed digit in $J_p$ has positive weight. Weights add in a nonzero product of digits and a carry can only increase them. Hence $J_p$ is nilpotent, and all matrices with invertible diagonal reductions are invertible by first dividing by a diagonal lift. The matrices $1+p^u E$ on individual allowed digit positions in $J_p$ generate the kernel at $p$. In increasing weight order one can cancel each digit by a power of its lift without changing earlier digits. The kernel has prime-power order by the digit count. Together the lists generate one solvable kernel $\prod_p(1+J_p)$ of polynomial description length.

For an empty or coset test $Y$ in $\operatorname{Aut}(A)$, use the solvable-group theorem on that kernel with test $k\mapsto[s(m)k\in Y]$, for the chosen lift $s(m)$ of $m\in M$. This is a coset or empty since it is the intersection in one fibre. The resulting predicate on $M$ tests $\rho Y$, itself empty or a coset. Apply the joint matrix theorem. This proves the abelian-layer claim.

Under the supplementary hypotheses, collect all the large solvable residue factors into one generated solvable group. For each of the boundedly many other large primes collect its factors into one matrix product over that prime field. There remain the joint small-characteristic product and only boundedly many additional groups. In a direct product, testing the fibre over one coordinate gives the projected predicate on that coordinate by testing a coset in the remaining factors. Applying this observation a bounded number of times and using the supplied-generator matrix theorem proves the same claim. No splitting of the *tested* subgroup across primes is assumed.

For two isomorphic additive types, the ordered cyclic bases give a fixed additive comparison. Translation by this comparison gives the same result for tests in $\operatorname{Iso}(A,A')$. Different types give the empty set.

## 3. Lifting a fixed pair of endpoint maps

Take the last nonidentity derived terms $N$ and $N'$ of the two groups, after rejecting unequal derived lengths. They are characteristic and abelian. Write $Q=G/N$, $Q'=G'/N'$. Fix genuine endpoint comparisons
$$
 \alpha:Q\longrightarrow Q',\qquad \beta:N\longrightarrow N'.
$$
The next test decides whether any comparison in $X$ induces exactly this pair.

Use the presentation of Section 1 with $t$ generators preceding $N$. Lift the images under $\alpha$ of their projections to fixed elements $y_i$ of $G'$ by zero tail coordinates. On the tail generators use exactly their prescribed images under $\beta$. The possible images of the first generators are
$$
 z_i y_i,\qquad z_i\in N',\quad 1\le i\le t .
$$
For each defining relator evaluate the substituted word at zero shifts. Its value is in $N'$ because the quotient relations hold. As a function of $z=(z_i)$ its value in $N'$ is affine additive.

To see this, at an intermediate word store its constant value $g\in G'$ and its displacement $L(z)\in N'$ on the left, so the value is $L(z)g$. Products with another such pair $(h,M)$ give constant $gh$ and displacement $L+g\cdot M$ under conjugation. Inversion gives constant $g^{-1}$ and displacement $-g^{-1}\cdot L$. The initial displacements are coordinate projections or zero. This proves additivity by induction, including straight-line binary powering. The linear parts can also be read from evaluations at zero and the cyclic basis elements of $(N')^t$.

The relators are therefore a system of affine congruences in the cyclic coordinates. Write them as $Bz=c$ modulo the diagonal output moduli $D$. Solve the integer system $Bz-Dw=c$ by Smith transformations. In the consistent case obtain $z_0$ and generators of the homogeneous group $L$ by projecting an integer kernel basis onto the $z$ coordinates and reducing modulo their input orders. This projection is onto the homogeneous solutions since every congruence solution has a slack lift. No slack variables enter the signed sum.

Every solution gives a homomorphism by the presentation. Its kernel lies in $N$ by injectivity on the quotient and is trivial by injectivity on $N$. It is surjective by surjectivity at both endpoints. Conversely every lift occurs uniquely.

If a first lift $f_0$ exists, the kernel of the endpoint action on $\operatorname{Aut}(G)$ is the additive group of crossed homomorphisms $\delta:Q\to N$ satisfying
$$
 \delta(qr)=\delta(q)+q\cdot\delta(r).
$$
Indeed such an automorphism sends $g$ to $\delta(gN)g$. The displacement is independent of the representative because the automorphism fixes $N$ pointwise, and composition adds the displacements since it induces the identity on $Q$ and $N$. Conversely the displayed rule gives an automorphism by the crossed identity and the endpoint argument. The action of $Q$ on $N$ is well-defined because $N$ is abelian. For the lift $f_0$ with shift $z_0$, right composition by this automorphism adds the tuple $(\beta\delta(x_iN))_i$. Consequently this assignment identifies the crossed homomorphism group bijectively and additively with $L$.

If the affine system is inconsistent return zero. Otherwise the predicate on $\ell\in L$ evaluating the given test on the lift with shift $z_0+\ell$ defines an empty set or a coset of a subgroup of $L$. Indeed for $X=fH$ meeting the fibre at $v$, its intersection with the fibre is $v(H\cap K)$, where $K$ is the endpoint kernel. Evaluate the images of original generators by their recorded words. The generated solvable-group theorem on the abelian group $L$ gives the desired bit. Membership in $L$ is simply the homogeneous congruence test. No evaluation of the external comparison test on a nonisomorphism is needed along a truthful transcript.

## 4. Order of the projections and the depth bound

Project genuine comparisons to the pair of endpoint maps. When $X$ contains $f$, its image is the endpoint pair for $f$ times the image of $H$ under the homomorphism
$$
 \operatorname{Aut}(G)\longrightarrow
 \operatorname{Aut}(Q)\times\operatorname{Aut}(N).
$$
This homomorphism need not be onto. For a fixed genuine $\alpha$, the set of $\beta$ passing Section 3 is empty or a coset in the abelian-layer comparison space. If one pair $(\alpha,\beta_0)$ works, the others are exactly $\beta_0$ times the second components of image elements whose first component is the identity. Section 2 therefore gives a signed membership test on $\alpha$. Its accepted set is precisely the projection of $X$ to $\operatorname{Iso}(Q,Q')$, again empty or a coset. Apply the theorem recursively to these quotients **with this projected test**, using the initial series letters as the quotient generating lists. At derived length zero the unique comparison is tested directly. A mismatch of additive layer types or derived lengths gives zero.

There is one recursive comparison stage per derived layer. Each layer adds only a fixed number of signed substitutions to the cost of evaluating the current comparison predicate. In particular no call is nested once per cyclic factor, prime or relation. With $d$ fixed, composition of the polynomial bounds is polynomial in the original input size. The matrix and solvable-group predicates may reject ill-formed encodings before invoking their tests. On each truthful prefix the next invoked comparison test has the promised coset property and is evaluated only at genuine comparisons. On other branches the first incorrect signed transcript factor already has sum zero independently of later calls. This proves the claimed promise bound.

Finally the intersection of comparison cosets with a common member is that member times the intersection of their underlying subgroups. A prescribed element image is such a constraint. For generated subgroups check equality of the image and prescribed subgroup by membership and orders in the preferred coordinates. The underlying constraint group in the nonempty case is the setwise stabilizer. This gives the simultaneous version. The proof supplies an exact decision gap and requires neither an initial comparison nor a search procedure recovering an arbitrary nonabelian comparison. $\square$
