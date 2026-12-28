# A nilpotent commutator subgroup and unbounded large primes

## 1. Results

Use groups given by ordered generating lists, unique encodings, recognition of valid elements and efficient group operations. The bounds are relative to the operations in the black-box model. Charge the lengths of the lists and the encoding bounds. Fix a polynomial cutoff $s$ at least two and at least both encoding lengths, increased by one if variable-length encodings are used. In particular $|G|,|G'|\le 2^s$. Call a prime small if it is at most $s$.

**Theorem 1.** Fix an integer $d$. Isomorphism of finite groups with nilpotent commutator subgroup whose small-prime Sylow subgroups in the whole group have derived length at most $d$ belongs to promise $\mathrm{SPP}$. No bound is imposed on the derived lengths of the large-prime Sylow subgroups. No normal series, orders, factorization or generators of Sylow subgroups are required as input.

This includes all metabelian groups by taking $d=2$. The nilpotent kernel can be nonabelian at every prime. If the small-prime derived length bound is instead given for Sylow subgroups of the kernel, the bound in the whole group increases by at most one since the quotient is abelian.

**Theorem 2.** Isomorphism of finite solvable groups all of whose prime divisors exceed $s$ belongs to promise $\mathrm{SPP}$, with no derived length restriction.

We prove the structural assertion needed for Theorem 2 at the end. We use the [signed solvable coordinates](groupy.md), [bounded derived length coset theorem](solvable.md), [finite abelian diagram theorem](rings.md) and [shared-word Lie construction](metabelian.md). A signed test is an integer sum of polynomial-time signs over polynomial-length witnesses equal to the requested bit on the promise. Polynomially many adaptive queries to a fixed signed test can be implemented by guessing the transcript, multiplying by each queried bit or its complement, and using independent private witnesses. The first false bit on a truthful prefix kills that transcript. Fix polynomial caps even off the promise. We use bounded nesting of this rule.

## 2. Three auxiliary lemmas

**Lemma 1 (choosing a complement).** Let $U$ be a generated finite solvable group with a given normal Sylow $p$-subgroup $M$, and $D=U/M$. With the above coordinates one can obtain by signed bits a section $\ell:D\to U$ which is a homomorphism, specified on generators and evaluable on elements. Every two such sections are conjugate by $M$. The number of nested signed constructions is bounded independently of the class of $M$.

**Proof.** Existence and conjugacy are the normal Sylow case of Schur–Zassenhaus, proved by elementary abelian averaging in [the matrix coset proof, Section 2](matrix.md). We detail the effective selection.

Use the [prime-series presentation](solvable.md) of $D$. Its power and conjugation relations have polynomial total length in straight-line notation. Every required element has a word in these letters from its coordinates. Write $M_1=M$ and $M_{i+1}=[M_i,M]$. To compute the latter take commutators of generators of $M_i$ and $M$ and close under conjugation by $M$. This gives the required subgroup since after killing the normal closure the two generating sets commute. Retain entries only on strict growth and process the retained list by a queue. Each list and the number of strict lower central steps are bounded by the order bit length. All membership queries can use the same coordinates of $U$. Quotients use representatives cleared at subgroup pivots. An abelian section has cyclic coordinates by Smith reduction of its prime-series relations.

Starting with the identity section modulo $M_1$, lift a section modulo $M_i$ to one modulo $M_{i+1}$. Take arbitrary lifts of its generator images. Correct them on the left by variables in $A_i=M_i/M_{i+1}$. The relator values lie in $A_i$ and are affine additive functions of these variables. Indeed for a word with displacement $u$ on the left of its constant value $g$, multiplication by a word with displacement $v$ adds $g\cdot v$ to $u$. Inversion replaces $u$ by $-g^{-1}\cdot u$. These rules apply because $A_i$ is normal abelian at this step. Values at zero and on cyclic generators determine the system. Solve by integer linear equations with slack variables for the cyclic moduli, using [Smith transformations](https://doi.org/10.1137/0208040).

Every step is consistent. A full complement exists, and its image modulo $M_i$ is conjugate to the current section image by an element of $M/M_i$. Lift that conjugator to $M$. The two sections then agree elementwise modulo $M_i$, since the projection of a complement onto $D$ is bijective. Choose a deterministic Smith solution at each step. The subgroups and section coordinate systems are computed inside the same original group model. The successive lifts use ordinary linear solves with coordinate queries and do not invoke a new signed section construction at each step. $\square$

**Lemma 2 (coprime action).** Suppose a $p'$-group acts on a finite $p$-group $K$ preserving a normal subgroup $M$. Among the induced automorphisms, equality on $K/M$ and $M/\Phi(M)$ implies equality on $K$, where $\Phi(T)=T^p[T,T]$.

**Proof.** The kernel of $\operatorname{Aut}(K)\to\operatorname{Aut}(K/\Phi(K))$ is a $p$-group. Indeed any tuple lifting a basis generates $K$. Otherwise it lies in a maximal subgroup, which is normal of index $p$ and contains $\Phi(K)$. For the maximal subgroup fact, a proper subgroup of a finite $p$-group is properly contained in its normalizer, by counting fixed cosets in its left action on the coset space. Apply this to a maximal subgroup and then use maximality in the quotient. The automorphism kernel acts freely on the tuples lifting a fixed basis, whose number is a power of $p$.

On $K/\Phi(K)$ an automorphism in the simultaneous kernel fixes the image of $M$ pointwise since $\Phi(M)\le\Phi(K)$. It acts trivially on the quotient by that image. These linear transformations form a subgroup of a block unitriangular $p$-group. Hence the simultaneous kernel in the stabilizer of $M$ is itself a $p$-group. Its intersection with the given image of order prime to $p$ is trivial. $\square$

**Lemma 3 (small representations).** Let $R$ be a finite $r$-group acting over an algebraically closed field of characteristic other than $r$ on a space of dimension less than $r$. Every irreducible summand is one-dimensional.

**Proof.** Complete reducibility follows by averaging. Pass to the faithful image on one irreducible summand. If this image is nonabelian, choose a noncentral element central modulo the center, using the nontrivial center of the quotient by the center. Together with the center it generates an abelian normal subgroup. Its distinct simultaneous eigenspaces are permuted by the image. Their number is less than $r$, so the $r$-group fixes them individually. Irreducibility leaves just one eigenspace, making the chosen element scalar, a contradiction. An irreducible representation of an abelian group here is one-dimensional. $\square$

## 3. Primary extensions

Let $N=[G,G]$ and $B=G/N$. The group $N$ is nilpotent on the promise and $B$ is abelian. In particular $G$ is solvable. Use primes on letters for the corresponding target data. Obtain the derived group, its generators and the quotient by the signed coordinate proof. Check equal orders for $N,N'$ and equal abelian types for $B,B'$. Extract the primary factors $M_p=N_p$ and $P_p=B_p$ by coprime powers of generators in the two nilpotent groups, using the factored orders from the prime series.

For every prime $p\mid |G|$, including primes absent from $N$, put
$$
 E_p=G/N_{p'},\qquad
 M=M_p,\quad P=P_p,\quad D=B_{p'},\qquad
 K=\pi^{-1}(P)\le E_p,
$$
where $N_{p'}$ is the product of the other primary factors of $N$ and $\pi:E_p\to B$ is the quotient map. We identify $M$ with $\ker\pi$. The group $K$ is a normal Sylow $p$-subgroup of $E_p$ and is isomorphic to a Sylow $p$-subgroup of $G$, since the projection is injective on that Sylow subgroup and preserves its order. Generate $K$ by $M$ and lifts of generators of $P$. Likewise generate $\pi^{-1}(D)$ by $M$ and lifts of generators of $D$. All lifts may use the representatives for $B$ in $G$ followed by projection to $E_p$.

The canonical homomorphism
$$
 G\longrightarrow\{(e_p)_p\in\prod_p E_p: \ \pi(e_p)\text{ is independent of }p\}
$$
is injective since the $N_{p'}$ have trivial intersection. The order of the group on the right is $|B|\prod_p|M_p|=|G|$. Handle the trivial group separately. Consequently comparisons of all $E_p$ covering one common comparison of $B$ give an isomorphism of $G$ and $G'$. Every isomorphism induces such comparisons.

Apply Lemma 1 to the preimage of $D$ to write
$$
 E_p=K\rtimes L,\qquad L=\ell(D).
$$
Fix the target sections analogously. A comparison over a quotient isomorphism takes $L$ to a complement over $D'$. Postcomposition with inner conjugation by an element of $M'$ aligns it with $L'$ without changing the quotient map. Thus for a specified comparison of $B$ it suffices and is necessary to compare $K,K'$ over the prescribed map on $P$ while intertwining the actions from the prescribed map on $D$. For sufficiency use the semidirect product law.

## 4. Character constraints without choosing a quotient isomorphism

Write $B=Q\times C$ for its small and large primary parts. For each $p$ use
$$
 C^{(p)}=\prod_{\substack{r>s\\r\ne p}}P_r,\qquad
 V_p=M_p/\Phi(M_p).
$$
Conjugation induces a well-defined action of $B$ on $V_p$ since $N$ acts trivially there. Obtain $\Phi(M_p)$ from commutators and powers of generators modulo the commutator subgroup. The restriction to $C^{(p)}$ is simultaneously diagonalizable over the algebraic closure since the acting group is abelian of order prime to $p$.

List its distinct geometric characters and inflate them to $C$ by the projection to $C^{(p)}$. Use the disjoint union $\Omega$ of these lists, with tags $p$ and absolute field degree. The list has size at most $\sum_p\dim V_p$. As in [the character construction](extensions.md), split the reduced commutative algebra generated by the matrices. Each field factor contributes its embeddings, since the representation of this algebra is faithful. Record eigenvalues on a generating list in common [finite-field models](fields.md) of the tagged degrees. A character generates its value field by its values on the generators, so precomposition by an isomorphism preserves the degree. For $M_p=1$ the list for $p$ is empty.

Fix a proposed comparison $\alpha:Q\to Q'$ and a tag-preserving bijection $\sigma: \Omega\to\Omega'$. Define
$$
 j(c)=(\chi(c))_{\chi\in\Omega},\qquad
 j'(c')=((\sigma\chi)(c'))_{\chi\in\Omega}.
$$
Use as common codomain $W$ the abelian subgroup of the product of the value groups generated by the two image lists. It has polynomial-length tuple encodings and given generators. Use generated-subgroup coordinates with straight-line provenance and Smith reduction to express both maps additively. The matching condition on a quotient comparison $a:C\to C'$ is exactly $j'a=j$. Write $j_r:P_r\to W_r$ and $j'_r:P'_r\to W_r$ for the primary components at $r>s$. The condition splits into these separate equations.

For each generator $c$ of a large factor $P_r$ choose any $c'\in P'_r$ satisfying $j'_r(c')=j_r(c)$, rejecting if none exists. These are linear congruences in cyclic coordinates. **No compatibility of these choices with the relations of $P_r$ is required.** Use $\alpha$ on generators of the small factors. For each $p$ this gives pairs $d,d'$ for comparing the actions of $D$ and $D'$ on $K$ and $K'$. The $d$ form a generating list of $D$ by adjoining the lists for its factors. Their paired elements need not generate $D'$.

If a genuine quotient comparison covering $(\alpha,\sigma)$ exists, the action on $K'$ of its value at $d$ is exactly that of the chosen $d'$, using the fixed section $\ell'$. For a small factor the values agree. For a large factor $r\ne p$, the ratio of the two values is killed by every character tagged by $p$ on the target. It therefore acts trivially on $V'_p$. It acts trivially on $K'/M'=P'_p$ since $D'$ centralizes $P'_p$ in $B'$. Apply Lemma 2 to $D'$ acting through $\ell'$. This proves independence, including cases of trivial kernel or trivial quotient factor.

## 5. Local tests and assembly

Let $T_d$ denote conjugation by $\ell(d)$ on $K$, and $T'_{d'}$ the corresponding operator for the chosen target element.

**Small primes.** Write $\alpha_p$ for the restriction of $\alpha$ to $P$. Test for an isomorphism $f:K\to K'$ satisfying
$$
 \pi' f=\alpha_p\pi,\qquad f T_d=T'_{d'} f
$$
for every generator pair. Here the projections are restricted to the indicated Sylow groups. The first equation forces $f(M)=M'$. For a proposed genuine isomorphism the equations need only be tested on generators, expressing their images under $T_d$ by words in the supplied list using the preferred coordinates and their construction words. The solution set is empty or a coset. Indeed through a solution $f_0$ the solutions are precisely $f_0 h$ for automorphisms $h$ satisfying $\pi h=\pi$ and commuting with all $T_d$. This argument remains true if the choices on the target do not respect the relations of $D$. The bounded derived length coset theorem applies by the Sylow promise and $p\le s$.

**Large primes.** Here $K$ and $K'$ have class strictly less than $p$ by the order bound. Apply the [shared-word construction, Section 1](metabelian.md) for the [Lazard correspondence](https://www.sciencedirect.com/science/article/pii/S0021869311007009). Test the following paired finite abelian diagrams.

* Include the Lie additive group of $K$ and its bracket, paired with those of $K'$.
* Include the quotient homomorphism $K\to P$ with the additive group $P$, and its counterpart. This arrow is additive by functoriality.
* Include the action operators $T_d$ and their partners $T'_{d'}$ as named endomorphisms of the Lie additive groups.
* Include the map $j_p:P\to W_p$ paired with $j'_p:P'\to W_p$, marking a generating list of $W_p$ pointwise on both sides.

The finite abelian diagram theorem decides this comparison. An isomorphism gives precisely a group comparison $f:K\to K'$ intertwining the paired actions and inducing some isomorphism $a_p:P\to P'$ with $j'_p a_p=j_p$. Both directions follow from the correspondence and the named arrows. The bracket table uses only a polynomial number of additive generators. No restriction on the action of $P$ on $M$ is needed.

**Assembly.** If all local tests succeed, take the resulting $a_p$ for every large prime, including those absent from $|N|$. Together with $\alpha$ they give a genuine quotient isomorphism realizing $\sigma$. By Section 4 its induced actions on the target Sylow groups agree with the chosen operators. Thus every local comparison extends to a comparison of the associated semidirect products over this one quotient map. Section 3 gives an isomorphism upstairs. Conversely any isomorphism gives all local comparisons after aligning complements as above.

It follows that the accepting pairs $(\alpha,\sigma)$ are precisely the image of the isomorphism set. The map on characters is $\chi\mapsto\chi\circ a^{-1}$, so it respects composition. This image is empty or a coset under the image of $\operatorname{Aut}(G)$ in the product of the two comparison spaces after identifying source and target coordinates. For fixed $\alpha$ the fibre is therefore empty or a permutation coset. Use the [permutation coset test](groupy.md) on the tagged lists, rejecting mismatched tags. The resulting projected test on $\alpha$ is itself empty or a coset and the bounded derived length theorem applies to the small-prime abelian groups $Q,Q'$.

The argument has bounded signed depth. The primary tests run in parallel in the sense that their signed bits are multiplied with independent witnesses. Quotients, complements, character data and Lie operations use a fixed number of coordinate constructions on polynomial-length models. In particular neither the lower central iteration nor the number of distinct primes contributes a recursive layer. The two outer projections use fixed signed predicates on every truthful prefix. This proves Theorem 1. $\square$

## 6. When all prime divisors exceed the encoding bound

**Lemma 4.** Let $G$ be finite solvable. Suppose all prime divisors of $|G|$ exceed the dimensions of all chief factors, measured over their respective prime fields. Then $[G,G]$ is nilpotent.

**Proof.** A chief factor of a solvable group is elementary abelian and irreducible under conjugation over its prime field, by minimal normality. Take one in characteristic $p$, extend scalars to an algebraic closure and take any irreducible constituent in a composition series there. Write $L$ for the faithful image on that constituent. Its dimension is smaller than every prime divisor of $|L|$.

A normal $p$-subgroup of $L$ is trivial. It has a nonzero fixed vector in characteristic $p$, and its fixed space is $L$-invariant. For the fixed-vector assertion one may take the kernel of $z-1$ for a central element of order $p$ and induct on the quotient. For $r\ne p$ every normal $r$-subgroup acts by scalars. Indeed Lemma 3 gives its decomposition into linear characters, and $L$ permutes the distinct weight spaces. There are fewer spaces than any prime divisor of $|L|$, so this permutation action is trivial. Irreducibility leaves just one weight.

Thus every nilpotent normal subgroup of $L$ is central, by applying these statements to its characteristic Sylow subgroups. If $L/Z(L)$ were nontrivial it would contain a nontrivial abelian normal subgroup by solvability. The preimage would be nilpotent of class at most two, normal and noncentral, a contradiction. Hence $L$ is abelian.

It follows that $[G,G]$ acts trivially on all composition factors after extending scalars. Its image on the original chief factor is a $p$-group, since it acts unitriangularly in an adapted basis over a finite extension field. This normal $p$-group fixes a nonzero vector over the original prime field, and irreducibility there forces the action to be trivial. Consequently $[G,G]$ centralizes every chief factor. Intersecting a chief series with $[G,G]$ gives a central series of $[G,G]$, as required. $\square$

For Theorem 2 each chief factor has dimension at most $\log_2 |G|\le s$, and likewise on the target. Apply Lemma 4 and then Theorem 1 with no small-prime tests. The structural argument uses the solvability promise. No conclusion for unrestricted finite groups or for arbitrary small-prime Sylow groups of growing derived length is required. $\square$
