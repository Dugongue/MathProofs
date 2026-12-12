# Symbolic transport under a split abelian group of large prime divisors

This is a written argument. It concerns transport with a marked abelian action on the labels. The unrestricted reduction from special-linear tensor isomorphism to ordinary tensor isomorphism remains open.

## 1. Statement

Let $E$ be an explicitly presented finite field of fixed characteristic. Let $D$ be a finite-dimensional unital associative $E$-algebra and $M$ a finite-dimensional unital $D$-bimodule. Let $T$ be a subgroup of $(E^\times)^a$ described by monomial equations. Assume that every prime divisor of $|T|$ exceeds $2+\dim_E D+\dim_E M$. Let $\theta$ be a split representation of $T$ on $M$ commuting with both actions of $D$. Its weight spaces and monomial characters are given. We allow a prior coset constraint on $t\in T$ specified by monomial equations.

**Split transport theorem.** For $A,B\in M$ one can describe all solutions of

$$
 p A p^{-1}=\theta(t) B,\qquad p\in D^\times,\quad t\in T
 \tag{1}
$$

in deterministic polynomial time. The output is emptiness or the following data.

* A nonempty coset $C=\tau H\subseteq T$ given by monomial equations. No representative $\tau$ need be found.
* A subalgebra $R\subseteq D$ containing the identity, an explicit $P_0\in D^\times$ and a homomorphism $\rho:T\to D^\times$ given by orthogonal idempotents and monomial characters. The restriction $\rho(H)$ normalizes $R$.
* For every $t\in C$ the exact set of permissible $p$ is $P_0\rho(t)R^\times$. Here $R$ is the centralizer algebra of $A$ in $D$.

Replacing $T$ by any explicitly presented product of cyclic character groups split over $E$ works as well. In the applications one may allow $T$ to be nonsplit over $E$ provided **all input characters of $\theta$ factor through a given split quotient**. For this variant require the prior coset and its image in the quotient to be given, with its image nonempty if the original coset is nonempty, and require the same prime bound for the quotient. Solve there with the induced coset constraints and pull characters back to the original coset. For example, for arrows between spaces $X,Y$, take $D=\operatorname{End}(X)\times\operatorname{End}(Y)$, let $M$ consist of any number of copies of $\operatorname{Hom}(X,Y)$, and multiply the individual arrows by specified characters.

The proof successively reduces simple bimodule quotients. Two points require care. A previously fixed quotient can cause an additive term in the next one. Also, unknown roots of large order may occur even after the feasible parameter coset is known. We eliminate the additive term by a derivation calculation and maintain symbolic products with no root extraction.

## 2. Arithmetic and algebra

Here are details of the deterministic tools. For monomial equations in $E^\times$ put $Q=|E|-1$. Use [Smith normal form with multipliers](https://doi.org/10.1137/0208040) on the exponent matrix. Unimodular operations implement invertible monomial substitutions and exponent combinations of the constants. A diagonal equation $z^b=c$ is soluble precisely when $c^{Q/\gcd(b,Q)}=1$, including $b=0$. A character trivial on the homogeneous kernel has known value on the coset. In diagonal coordinates each of its exponents $u$ is divisible by $\gcd(b,Q)$, so solve $bv=u\bmod Q$ and use $c^v$. Free columns use $b=0,c=1$. Thus one can identify equal restricted characters and evaluate every forced character. No generator of $E^\times$ is needed.

More generally the restriction of characters from $T$ to any subgroup $H$ is onto, viewing the dual groups as taking values in $E^\times$. This follows by embedding both in $(E^\times)^a$ and diagonalizing the equations for $H$. All characters used below already come as such restrictions or products of them. Reduce exponents modulo $Q$ throughout. In particular, projections to weight zero on explicit representations of $H$ can be computed simply by grouping equal restricted characters. For a subquotient stable under $H$, intersect and project the weight spaces by linear algebra. The weight projections preserve every stable subspace, as is seen by averaging with the inverse character.

A sum of monomial terms with known vector coefficients which is constant on $C$ can be evaluated without a point of $C$. Discard terms of nontrivial restricted character and evaluate the others as above. This is the average over $H$, translated to the unknown point of the coset. More generally, if $F(th)=\xi(h)F(t)$ for $h\in H$, divide by an extending monomial $\widetilde\xi(t)$ and evaluate the constant in the same manner.

We use the deterministic finite algebra algorithms of [Rónyai](https://www.sciencedirect.com/science/article/pii/S074771710880017X) with deterministic polynomial factorization in fixed characteristic for radicals, semisimple decomposition and matrix realizations. We use [Brooksbank and Luks](https://ix.cs.uoregon.edu/~luks/ModIso.pdf) for module isomorphism. These applications are over explicit extensions of polynomial degree. No common splitting field of all centers of a semisimple algebra is required.

### 2.1 An equivariant complement

Suppose $R\subseteq D$ is normalized by $\rho(H)$. Put $J=\operatorname{rad}R$ and $S=R/J$. There is a computable $H$-stable algebra section $S\hookrightarrow R$. Indeed lift a section successively modulo $J^u$ to one modulo $J^{u+1}$. The correction is linear because the intervening ideal has square zero. The lifting equations have a solution by separability of the semisimple algebra $S$ over a finite field. To see this directly, for a unital linear lift $f$ and defect $d(x,y)=f(x)f(y)-f(xy)$ the cocycle identity is
$$
 x d(y,z)-d(xy,z)+d(x,yz)-d(x,y)z=0 .
$$
For a separability element $\sum a_i\otimes b_i$ with $\sum a_i b_i=1$ and $\sum x a_i\otimes b_i=\sum a_i\otimes b_i x$, put $v(x)=\sum a_i d(b_i,x)$. The identity gives $xv(y)-v(xy)+v(x)y=d(x,y)$, so $f-v$ works. Such a separability element exists since the enveloping algebra is semisimple, as one sees by scalar extension to an algebraic closure. The multiplication surjection to $S$ therefore splits as a bimodule map. Averaging the solutions gives equivariance since the equations in a lift of the previous section are affine linear. Computationally impose equivariance by preserving weight spaces in the linear solve.

### 2.2 Making the current complement fixed

Write $S=\prod_i M_{m_i}(K_i)$ in this section. The action of $H$ fixes every factor and its center pointwise. Indeed its permutation degrees and the orders of the center automorphism groups are bounded by $\dim_E R$. On each matrix factor the action is by inner automorphisms. Its projective lift can be made into a homomorphism to $\mathrm{SL}_{m_i}(K_i)$ whose image has exponent dividing the exponent $L$ of $H$. One argument is to use the projective homomorphism

$$
 [U]\longmapsto U^{m_i}(\det U)^{-1}
$$

on an abelian subgroup with commuting lifts, then take the power inverse to $m_i$ modulo $L$. The scalar commutator of two lifts is killed by $m_i$ by determinants and by $L$ by taking powers, hence is trivial. Consequently the displayed assignment really is multiplicative there. The image after taking the inverse power has the prescribed projective action. Its eigenvalues are in $E$ since $L\mid Q$.

Here is an explicit computation of this homomorphism without group generators or discrete logarithms. In a single factor take the fixed algebra of the action of $H$ and its central primitive idempotents $e_j$. These are the projections onto the distinct simultaneous character spaces of the lift, since its centralizer is the direct product of the full endomorphism algebras on those spaces. The action on $e_j M_{m_i}(K_i)e_u$ gives the known ratio character $\chi_j/\chi_u$. If $r_u$ is the rank of $e_u$ over $K_i$, then
$$
 \chi_j^{m_i}=\prod_u(\chi_j/\chi_u)^{r_u}
$$
by the determinant-one normalization. Invert the power $m_i$ modulo $L$. An available multiple of $L$ coprime to $m_i$ also suffices, for example the part of $Q$ left after removing all prime divisors at most the dimension bound. Extend these weights to $T$ as above. The idempotents and extended weights give a homomorphism $s:T\to S^\times$ implementing the action on $S$ for $h\in H$. Its values commute with $\rho(H)$.

We will be allowed to replace $P_0\rho(t)$ by $P_0\rho(t)s(t)^{-1}$ because this is a right correction in $R^\times$. The restriction $\rho(h)s(h)^{-1}$ centralizes $S$. Extend this restricted representation to $\rho':T\to D^\times$ by choosing extensions of its weights. Its idempotents are in $D$ by character averaging, and can be found by multiplying and grouping the commuting idempotents on restriction to $H$. Then
$$
 \rho(t)s(t)^{-1}\rho'(t)^{-1}
$$
is constant on $C$ by substitution of $th$ and commutation of $\rho(h)$ with $s(t)$. Evaluate the constant and absorb it into $P_0$. Thus the current section $S$ may always be assumed fixed pointwise by $\rho(H)$ without selecting a point of $C$.

## 3. The reduction invariant

Maintain $R\subseteq D$, $P_0,\rho,C=\tau H$ as above, and an $R$-subbimodule $N\subseteq M$ stable under
$$
 U(h)m=\theta(h)^{-1}\rho(h)m\rho(h)^{-1},\qquad h\in H .
$$
Initially $N=M$, $R=D$, $P_0=1$, $\rho=1$, and $C$ is the prior constraint coset. Whenever the current $P_0$ changes, use
$$
 B_t=\rho(t)^{-1}P_0^{-1}\theta(t)B P_0\rho(t).
$$
The invariants are as follows.

1. Every actual solution is among $P_0\rho(t)R^\times$ for $t\in C$. The original equation for the remaining unknown $r\in R^\times$ is exactly $r A r^{-1}=B_t$.
2. $B_t-A\in N$ for all $t\in C$, and $r A-A r\in N$ for every $r\in R$.
3. $R$ contains the entire centralizer algebra of $A$ in $D$, and $\rho(H)$ normalizes $R$.

The normalization of Section 2.2 preserves these properties. Indeed $R^\times$ preserves $A$ modulo $N$ and preserves $N$, and the action on $N$ is changed only by a correction in $R^\times$. We have $B_{th}=U(h)^{-1} B_t$, so $A$ modulo $N$ is fixed by $U(H)$.

Take a nonzero simple quotient $Z=N/N'$ for the combined bimodule and $H$ action. To construct it first factor out $JN+NJ$. The quotient is nonzero if $N\ne 0$ by nilpotence. On it the $H$ action commutes with both actions of $S$ after Section 2.2. Split into character spaces and take a simple $S$-bimodule quotient of one nonzero space. Thus $J$ acts trivially on both sides of $Z$ and $U(h)$ acts by a scalar character $\psi(h)$ on $Z$. Fix a monomial extension $\psi$ to $T$.

### 3.1 Removing the affine term

Put $A_0$ equal to the weight-zero projection of $A$ for $U(H)$. Then $A-A_0\in N$. In the following calculations use brackets for projection of elements of $N$ to $Z$. Define
$$
 d(r)=[r A_0-A_0 r],\qquad
 a=[A-A_0],\qquad b(t)=[B_t-A_0].
$$
When expanding $b(t)$ into a character sum extend the projection from $N$ to an arbitrary linear map on $M$, since the individual summands need not belong to $N$. Here $d$ is an equivariant derivation on $R$, with conjugation by $\rho(H)$ on $R$ and $U(H)$ on $Z$. Also $b(th)=\psi(h)^{-1}b(t)$. The next condition is
$$
 d(r)+r a-b(t)r=0 . \tag{2}
$$
The image $d(J)$ is a stable subbimodule of $Z$ by the derivation rule and the vanishing of the actions of $J$. It is either all or zero.

If $d(J)=Z$, take an equivariant linear section $j:Z\to J$ of $d$, using weight spaces. Put $u_A=1-j(a)$ and $u_B(t)=1-j(b(t))$. These are units, and conjugating $A$ by $u_A$ or $B_t$ by $u_B(t)$ gives $A_0$ modulo $N'$. Hence the exact solution set for (2) in $R^\times$ is
$$
 u_B(t)^{-1}(\ker d)^\times u_A .
$$
The element $\rho(t)u_B(t)\rho(t)^{-1}$ is constant on $C$ by equivariance of $j$. Evaluate it before taking its inverse. Replace $P_0$ by $P_0$ times the inverse of that constant times $u_A$, replace $\rho$ by $u_A^{-1}\rho\, u_A$, $R$ by $u_A^{-1}(\ker d)u_A$ and $N$ by $N'$. This realizes exactly the required update. In particular the new commutator condition for **all** algebra elements follows from the calculation modulo $N'$, and every old algebra element commuting with $A$ belongs to the new algebra. The kernel of $d$ is stable under conjugation by $\rho(H)$ by equivariance. The new action stabilizes $N'$ since $u_A$ and its inverse are in $R$ and $N'$ is an $R$-subbimodule stable under the old action.

If $d(J)=0$, the derivation descends to $S$. Separability gives $m\in Z$ with $d(r)=r m-m r$. Indeed take $m=\sum_i a_i d(b_i)$ for a separability element as in Section 2.1. Average to choose $m$ fixed by $H$, or solve the linear equations in weight zero. Replace $a$ by $a+m$ and $b(t)$ by $b(t)+m$. The same character rule holds, so now (2) is
$$
 r a = \psi(t)^{-1} b r,\qquad b=\psi(t)b(t) \text{ constant on } C . \tag{3}
$$
Compute $b$ by Section 2. Only the image of $r$ in $S$ matters.

### 3.2 Solving a simple bimodule condition

Every simple $S$-bimodule has the form
$$
 Z=\operatorname{Mat}_{m_i\times m_j}(K)
$$
with the indicated two simple factors acting via chosen embeddings $K_i,K_j\to K$, where $K$ is a field factor of $K_i\otimes_E K_j$. This follows by decomposing $S\otimes_E S^{\rm op}$. The individual fields needed have degree at most the product of the two center degrees.

For $i\ne j$ solve the fixed equation $r_i a=b r_j$ for invertible $r_i,r_j$ over their respective fields. It is ordinary module isomorphism. Explicitly, $\operatorname{Hom}_E(K_j^{m_j},K_i^{m_i})$ under the two factor actions contains one copy of each of these simple bimodules, since the field trace identifies the $E$-dual of $K_j$ with $K_j$. Embed $Z$ by a bimodule map obtained by linear algebra. Use the resulting arrow between the two vertex spaces and pin the center actions by scalar multiplication by field generators. The module equations are exactly the required conditions, with separate vertex projections. Failure rejects the branch. For success choose $r_0\in S^\times$ solving the fixed equation and identity in unused factors. Multiplication of its $i$-th component by $\psi(t)^{-1}$ gives $r_0\delta(t)$ solving (3), with $\delta:T\to S^\times$ a diagonal character representation.

For $i=j$ identify the first embedding with the identity of $K_i$ and the other with an $E$-automorphism $\sigma$ of that field. Regard $a,b$ as $\sigma$-semilinear operators. Then the equation on this component is
$$
 r_i a r_i^{-1}=\psi(t)^{-1} b
$$
as operators, and $r_i$ is linear over $K_i$. Let $v$ be the order of $\sigma$. If either operator is not nilpotent, test the characteristic polynomials of their $v$-th iterates, which are linear over $K_i$. A mismatch of the supports rejects. Otherwise some coefficient of positive index $u$ is nonzero and prescribes $\psi(t)^{uv}$ as the ratio of the corresponding coefficients for $b^v$ and $a^v$. The exponent $uv$ is prime to $|T|$ because both factors are bounded by $\dim_E D$. Thus this prescribes $\psi(t)$ uniquely in its allowed subgroup. Take a power inverse to $uv$ modulo an available multiple of the exponent of $T$ with only large prime divisors, check the equation, and impose the resulting character value on $C$. Reject inconsistent constraints, including a constant outside $E$. On the surviving coset solve the fixed semilinear similarity problem by module isomorphism over $E$ with the field action pinned. Use its solution $r_0$ and $\delta=1$.

If both operators are nilpotent, test fixed semilinear similarity first. Scaling has no effect on this test. Indeed a nilpotent semilinear operator has chains in a $K_i$-basis with $a e_j=e_{j-1}$ and $a e_0=0$. To construct them take bases adapted to the descending filtration $\ker a\cap\operatorname{im}a^j$ and lift each new bottom vector in the $j$-th term modulo the next by $a^j$. The chains are independent by applying the largest power still giving a nonzero bottom coefficient in a putative relation. Their lengths sum to the dimension by rank-nullity on the successive images. Multiplying $e_j$ by $\psi(t)^j$ gives a diagonal representation $\delta(t)$ with $\delta(t)a\delta(t)^{-1}=\psi(t)^{-1}a$, since $\sigma$ fixes $E$. This gives the promised solution $r_0\delta(t)$ whenever the fixed test succeeds.

### 3.3 Updating the symbolic representative

In every successful case of Section 3.2 the new ring is
$$
 R'=\{r\in R:r a=a r\}
$$
using the bimodule actions of (3), and all solutions in $R^\times$ are $r_0\delta(t)R'^\times$. The ring is the kernel of $r\mapsto [r A-A r]$ in the current quotient. Thus it contains the original centralizer and has the required commutator property. The symbol $H$ now denotes the subgroup of the possibly smaller coset.

On $H$ the map $\rho(h)\delta(h)$ is a representation because $\rho(H)$ centralizes the section $S$ and $\delta$ takes values there. Extend it to $\rho'$ on $T$ by its weights. The expression
$$
 \rho(t)r_0\delta(t)\rho'(t)^{-1}
$$
is constant on $C$, since $\rho(h)$ commutes with both $r_0$ and $\delta(t)$. Absorb the constant into $P_0$. The new subgroup action normalizes $R'$. Indeed conjugation by $\rho(h)$ fixes the image of $R$ in $S$, and $\delta(h)$ carries $a$ to a scalar multiple of itself in the bimodule. Also $N'$ is stable under the new action because it is an $R$-bimodule stable under the old one. Replace $N$ by $N'$. This verifies the invariants in the second case as well.

Every step strictly decreases $\dim_E N$. When $N=0$ the invariants give the claimed exact description. All moving expressions are products of a bounded number of character sums of polynomial length. At every step a new representation is stored afresh by mutually orthogonal idempotents and characters. There are at most $\dim_E D$ such nonzero idempotents. A term such as $j(b(t))$ is linear in a known character sum. Inverses depending on parameters are either inverses of diagonal character representations or taken only after evaluating a forced constant. All character arithmetic reduces modulo $Q$. Thus the reduction takes deterministic polynomial time, proving the split transport theorem.

## 4. A field acting on one label space

Here is a consequence using [the descent argument, Section 2](Descent.md). It is a reduction for **prescribed determinants**, with a symbolic answer for the large-prime part of the transporter. It does not extract an arbitrary root to return a label. The later [cyclic solver](Smooth.md) removes the oracle in this case.

Fix $k=\mathbb F_q$ and $E=\mathbb F_{q^d}$. Suppose $V$ is an explicitly presented $E$-space and $A,B:V\to\operatorname{Hom}_k(X,Y)$ are $k$-linear. Consider the triples
$$
 t\in E^\times,\qquad g\in\mathrm{GL}_k(X),\qquad h\in\mathrm{GL}_k(Y),
 \qquad h A(x)g^{-1}=B(tx)\quad(x\in V).
$$

**Field-label corollary.** The set of all triples of $k$-determinants of $(x\mapsto tx,g,h)$ has a deterministic polynomial-time Turing reduction to ordinary tensor isomorphism over $k$. There is no restriction on $d$, either matrix dimension or the spectra of pencils of slices.

### 4.1 The part with only large prime divisors

Choose a polynomial bound $b$ at least $q+2+d+\dim D+\dim M$, with the dimensions from the matrix example in Section 1 over $E$ after scalar extension. Increase it if needed to the polynomial bound of the descent argument. Write $Q=q^d-1=S L$ with $S$ the part supported on primes at most $b$ and $L$ the remaining part. Trial division up to $b$ suffices. Write $\mu_u$ for the order-$u$ subgroup of $E^\times$ when $u\mid Q$.

First prescribe the projection $t_0\in\mu_S$ so $t=t_0 z$ with $z\in T=\mu_L$. Replace $B(x)$ by $B(t_0x)$ and extend scalars to $E$. The decomposition of $V\otimes_k E$ by the embeddings of $E$ gives label weights $z^{q^i}$, using the $E$-action on the first factor. Thus the theorem applies with scalar arrow weights and $p=(g,h)$, the latter now taken over $E$. It returns a coset of feasible $z$ and all split transporters $P_0\rho(z)R^\times$ at each such point.

For every such parameter the original equation over $k$ has a transporter. Indeed for fixed $z$ the two tuples are defined over $k$ in the original coordinates, and the transporter is a torsor under the unit group of the rational centralizer algebra. This is a connected algebraic group, being an open set in an affine space over the algebraic closure. Lang's theorem gives a rational point. For extracting determinants without knowing $z$, use the symbolic descent of [Section 2](Descent.md). Its hypotheses hold because the partial solution here is the **full** transporter at each feasible parameter, its right algebra is defined over $k$, and Frobenius on coefficients preserves each transporter set in the original coordinates. In particular the coset of the normalizing action of each $u\in H$ modulo $R^\times$ is rational. To see this, compare two fibers at $z$ and $zu$ using the same $P_0$ and the homomorphism law for $\rho$.

After descent the representative is a fixed rational map times a rational representation of the large-order group. Its determinants on $X,Y$ are the fixed ones since $|T|$ is prime to $q-1$. Likewise the label determinant is $N_{E/k}(t_0)^{\dim_E V}$. The remaining determinant subgroup from the rational algebra $R_k^\times$ is elementary to compute. Filter each of $X,Y$ by the powers of $\operatorname{rad} R_k$. The radical corrections have determinant one. For a matrix factor $M_a(K)$ of the semisimple quotient count the multiplicities $u,v$ of the natural simple module across the two associated graded spaces. Its contribution is all $(c^u,c^v)$ for $c\in k^\times$ by surjectivity of the field norm applied to a determinant over $K$. Multiply these subgroups. The counts follow from primitive idempotent ranks, and all units of the quotient lift by nilpotence. This computes the entire determinant set for the prescribed projection.

### 4.2 Finding the small-prime projections

A query can prescribe membership of $t$ in any coset $a\,\mu_m$ for $m\mid Q$ in polynomial size. Here are details ensuring the number of tensors in the encoding stays bounded. Pin a copy of $E$ by multiplication and one field generator over $k$. A one-dimensional $E$-module with the field action then admits precisely the scalar maps in $E^\times$. Use another such module to represent a free scalar $s$. An addition chain for $Q/m$ implemented by field multiplications between modules gives the scalar $s^{Q/m}$. A final map from the output module times a pinned copy of $V$ into $V$, given by field action on the source and its multiple by $a$ on the target, imposes exactly the desired $t$. A pinned copy of a vector space uses a first basis vector and a forward shift. The free scalar and powers are existential.

To bundle the chain take the direct sum of the scalar modules with the pinned action of a coordinate algebra $k^r$, pinned by multiplication, first idempotent and shift. Use one direct sum of copies indexed by gates for each of the two inputs and one for the outputs. Pin their summand indices in the same way. Three linear maps to the original sum send each gate slot to its referenced module by the identity, permitting fan-out. One componentwise multiplication enforces all gates. A projection to the final scalar module picks the output. Together with the original tensor equation this is a system of a constant number of spaces and tensors of order at most three. It therefore compiles to a polynomial-size ordinary tensor isomorphism instance by [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135).

Use the subgroup chain in $E^\times$ from $E^\times$ down to $\mu_L$ with successive prime indices dividing $S$. To enumerate the children of a coset $a\mu_m$ with next subgroup $\mu_{m/p}$ one needs a generator modulo the next subgroup. In particular, finding a primitive element of the whole field is unnecessary. Write $m=p^e u$ with $p\nmid u$. Find an element of order $p$ by factoring $X^p-1$ and repeatedly take $p$-th roots in $E$ by factoring degree-$p$ polynomials until order $p^e$ is reached. Such roots exist at every required step by cyclicity. Its first $p$ powers give the children. All indices are polynomially bounded and there are at most $\log_2 Q$ steps. The final representative can be projected to $\mu_S$ by a Chinese remainder exponent.

Obtain one feasible projection of a transporter by this chain, stopping if none exists. To account for all projections, run the chain on source automorphisms. At every level, inside the current subgroup, query each child and complete one feasible projection in each nonempty child down to $\mu_L$. These projections generate the automorphism image modulo $\mu_L$ by successive quotients. Use Section 4.1 on the base projection, the identity projection for automorphisms and every surviving generator projection. The determinant triples from the automorphism tests generate the full determinant subgroup, since lifts with the same projection differ by an element above the identity projection. Translate by a base triple. Since $k$ is fixed this last group calculation has bounded size. This proves the corollary.

A prescribed preliminary $k$-linear change of label coordinates can be absorbed into $B$, with its determinant recorded. Thus the corollary applies in particular to a prescribed alignment of a single Frobenius orbit of basis lines. The possible rational alignments of two such orbits are the cyclic shifts. This gives a Turing reduction whenever such an intrinsic orbit can be recovered from the input. It leaves open a single many-one reduction for arbitrary tensors.
