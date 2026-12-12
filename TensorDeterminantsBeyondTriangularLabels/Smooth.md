# A single extension field on the label space

**Theorem.** Fix $k=\mathbb F_q$, let $E=\mathbb F_{q^d}$ be explicit, and let the label space $V$ be an $E$-space. For two $k$-linear tensors $A,B:V\to\operatorname{Hom}_k(X,Y)$ consider
$$
 h A(x)g^{-1}=B(t x),\qquad t\in E^\times .
$$
The full set of determinant triples of the rational transporters can be computed in deterministic polynomial time **without an isomorphism oracle**, with no restrictions on $d$, the matrix dimensions or the spectra. The result is a decision and determinant theorem. It does not require finding a point of an arbitrary large-order coset.

This improves the single-field Turing reduction in [the split calculation](Torus.md). It handles the small-prime part by manipulating a single generator and solving one scalar pencil at a time. The argument does not cover arbitrary label transformations by a general linear group.

**Split cyclic version.** More generally over $E$ one may take any finite-dimensional unital algebra $D$, any unital $D$-bimodule $M$ and any explicitly weighted split $E^\times$-action $\theta$ commuting with both sides. For $p A p^{-1}=\theta(t)B$, $p\in D^\times$, the algorithm returns the entire feasible parameter set and the symbolic family (1) of Sections 2 and 7. The smooth projection is specified by a base and a subgroup generator, the large projection by monomial constraints. One may start with any parameter coset given by monomial equations. Project these constraints to each primary part by coprimality, solving the smooth part by discrete logarithms there. This version is used in [the many-field argument](Arbitrary.md).

## 1. Two parts of a cyclic group

Use $Q=|E|$. Work over $E$ on the scalar extensions of $X,Y$ and the arrows, with the split algebra $D$, bimodule $M$ and weight action $\theta$ of [the split calculation, Section 1](Torus.md). Thus $D$ is the product of the two endomorphism algebras, acting on $W=X_E\oplus Y_E$. The equation is $p A p^{-1}=\theta(t) B$, where $p=(g,h)$ and the split label multipliers are the successive Frobenius powers over $k$. For the split cyclic version take $W=D$ with its faithful left regular action instead. All steps through the final symbolic family use only this faithful module, the algebra and the two bimodule actions.

As in [the descent calculation](Descent.md), take a polynomial cutoff greater than $q,d$ and all ambient dimensions in this argument. Split $E^\times$ as $T_s\times T_l$, where $T_s$ has order supported on primes up to the cutoff and $T_l$ has only larger primes. Trial division gives the complete factorization of $|T_s|$. An element generating $T_s$ is constructed one prime at a time by taking roots of degree that prime as in Section 4.2 of the split calculation. Discrete logarithms in this group take polynomial time. For a cyclic group of order $p^a$ compare the $p^{a-1}$-st powers with all $p$ possibilities to learn the exponent modulo $p$, divide out that digit and repeat in the subgroup of $p$-th powers. Combine the answers by the Chinese remainder theorem.

Use the following convention throughout. For a known finite order bound $L$ divisible by the order of a matrix $w$, write its part supported on a specified list of small primes as $L_1$ and its coprime part as $L_2$. Powering $w$ by an integer congruent to one modulo $L_1$ and zero modulo $L_2$ projects to the indicated primary part, without factoring $L_2$. The order of an appropriate general linear group gives such a bound with polynomial bit length. If the image of $w$ in a quotient already has order supported there, the projection leaves that image unchanged.

## 2. Invariants and commuting lifts

Maintain $R,N$ as in Section 3 of the split calculation. The candidate parameter set is the product
$$
 (t_s\langle\lambda\rangle)\times C,\qquad C=\tau H\subseteq T_l
$$
where $t_s,\lambda\in T_s$ are explicit and $C$ is given by monomial equations. Write $m=\operatorname{ord}\lambda$. For a parameter $(t_s\lambda^j,t)$ the candidate maps are
$$
 P_0\rho(t)u^j R^\times . \tag{1}
$$
Here $\rho:T_l\to D^\times$ is a split representation given by its weights and $u\in D^\times$ is explicit. Both $u$ and $\rho(H)$ normalize $R$, their mutual commutators belong to $R^\times$, and $u^m\in R^\times$. Right corrections by $R^\times$ are always allowed in the representative at a given parameter. Put
$$
 U(h)x=\theta(h)^{-1}\rho(h)x\rho(h)^{-1},\qquad
 U_s x=\theta(\lambda)^{-1}u x u^{-1}
$$
for $h\in H$ and $x\in M$. The subspace $N$ is stable under both actions and is an $R$-bimodule. The precise remaining test for $r\in R^\times$ is
$$
 r A r^{-1}= B_{t,j},
 \qquad
 B_{t,j}= u^{-j}\rho(t)^{-1}P_0^{-1}
 \theta(t_s\lambda^jt)B\,P_0\rho(t)u^j .
$$
All actual solutions are among the candidates. We maintain $B_{t,j}-A\in N$ and $rA-Ar\in N$ for all $r\in R$. The ring $R$ contains the centralizer of $A$ in $D$. Initially take $N=M$, $R=D$, $u=P_0=1$, $\rho=1$ and both full parameter groups. Without loss we can take the order of $u$ supported on primes dividing $m$ by the projection in Section 1, since $u^m\in R^\times$. For $m=1$ take $u=1$.

### 2.1 Normalization lemma

We may assume that $u$ commutes with all $\rho(T_l)$ and that a semisimple complement $S\subset R$ of $J=\operatorname{rad}R$ is $u$-stable and fixed pointwise by $\rho(H)$.

First normalize $\rho|_H$ as in Section 2.1 of the descent calculation, using $R$ in place of its $D$ and the faithful action on $W$. Namely twist off the action on an invariant section of $R/J$ by the unique determinant-one inner lifts of large-prime order. Also normalize the determinant on the total multiplicity space of each simple factor of $R/J$ on $\operatorname{gr}_J W$ to one. The latter changes the section lift only by central characters. For clarity, these changes preserve the representative description. Together they have the form $\rho(h)s(h)^{-1}$ where $s:H\to S^\times$ commutes with $\rho(H)$. Extend $s$ to $T_l$ by its weights, using the same projectors. Extend the modified lift from $H$ in the same way. The constant-correction formula of Section 2.2 of the split calculation applies. The extra right factor $s(t)^{-1}$ is harmless before $u^j$, since $u$ normalizes $R$.

The two lifts $u\rho(h)u^{-1}$ and $\rho(h)$ now differ by a unit of $1+J$. Indeed their quotient belongs to $R^\times$. On the graded module both centralize the semisimple quotient, and both have determinant one on each multiplicity space. For the conjugated lift this follows because the action of $u$ permutes isotypic components over the algebraic closure, by a tensor product of a simple-module identification with a multiplicity-space identification on each component. This description follows by composing with an implementing isomorphism of the matrix factors and using their commutant. Thus the quotient acts by scalars on each component. Those scalars have order dividing both the multiplicity dimension and the exponent of $H$, so all are one.

The two representations of $H$ are therefore conjugate by $1+J$. In fact their difference cocycle in each successive layer $J^i/J^{i+1}$ is $c_h=x-hx$ by averaging over $H$ as in the descent calculation, where the action is conjugation by $\rho(h)$. Conjugate the first lift by $1-x$ using any lift of $x$ to $J^i$ and repeat. This left-multiplies $u$ by radical units without changing its coset. Project $u$ back to the primes of $m$, preserving commutation and its coset. As $\rho$ extends by the same weight projectors it commutes with $u$ on all $T_l$.

Finally take a common invariant section for the two commuting groups of order prime to the characteristic. The lifting equations in Section 2.1 of the split calculation are linear with these equivariance conditions and soluble by averaging. For $u$ impose the equations just on that generator. Since $\rho(H)$ acts trivially on $R/J$, the new section is fixed by it. This proves the normalization lemma.

## 3. One quotient at a time

Take a simple quotient $Z=N/N'$ for the bimodule actions and $U_s,U(H)$ together. As before, first kill $JN+NJ$. The resulting bimodule is semisimple. An invariant subbimodule has an invariant complement by averaging a bimodule projection over the prime-to-characteristic group of the two actions, which normalize the bimodule operators. Thus one can take a simple constituent by ordinary finite algebra decomposition of the algebra generated by the two $S$ actions, $U_s$ and the weight projectors of $U(H)$. The latter commute with the other actions, so on $Z$ the large-prime action is a single scalar character $\psi$ of $H$. Extend $\psi$ to $T_l$.

Average $A$ under both actions to get $A_0$. The average under $U_s$ is the projection onto $\ker(U_s-1)$ along $\operatorname{im}(U_s-1)$ by semisimplicity. The images of $A,B_{t,j}$ modulo $N$ agree and are fixed, since $B_{th,j+i}=U(h)^{-1}U_s^{-i}B_{t,j}$. Apply Section 3.1 of the split calculation with
$$
 d(r)=[rA_0-A_0r],\quad a=[A-A_0],\quad b(t,j)=[B_{t,j}-A_0] .
$$
Here brackets mean the quotient projection on $N$, linearly extended when expanding terms.

If $d(J)=Z$, use a linear section equivariant for both actions. With the notation of that calculation the updated representative arises from
$$
 P_0\rho(t)u^j u_B(t,j)^{-1} u_A .
$$
The conjugate of $u_B(t,j)$ by $\rho(t)u^j$ is constant by equivariance. Evaluate at $j=0$ by forced characters. Conjugate both $\rho$ and $u$ by $u_A^{-1}$ and take the new ring $u_A^{-1}(\ker d)u_A$. The required power condition follows since $u^m$ commutes with $A_0$ by $U_s$-invariance and $\lambda^m=1$. Thus all invariants persist with residual space $N'$.

Otherwise remove the inner derivation with a jointly invariant implementer. We obtain exactly
$$
 r a r^{-1}=\psi(t)^{-1} U_s^{-j}b,\qquad r\in S^\times , \tag{2}
$$
where $a,b\in Z$ are fixed and $b$ is obtained by evaluating the forced expression at $j=0$. In (2) only the image of the old correction in $S$ matters.

## 4. Turning the smooth action on one quotient into a scalar

Here $U_s$ need not have a scalar action or even fix the simple factors of $S$. Nevertheless there is a positive integer $f$ of polynomial magnitude and a unit $c$ of $S$ fixed by conjugation by $u$ such that on $Z$
$$
 U_s^f=\alpha\,\operatorname{Ad}(c),\qquad
 \alpha\in E^\times,\quad \text{all prime divisors of }\operatorname{ord}\alpha\text{ divide }m .
 \tag{3}
$$
Here $\operatorname{Ad}(c)z=c z c^{-1}$ uses the two bimodule actions.

To prove (3), decompose $Z$ by the left and right central idempotents of the rational simple factors $M_a(K)$ of $S$ over $E$. The nonzero pairs form one orbit under $u$ by simplicity. Thus at most two orbits of factors are incident. For each of them take its length times the degree of its center over $E$, and let $f_0$ be the product of these numbers over distinct incident orbits. This has polynomial magnitude. The automorphism $\gamma=\operatorname{Ad}(u)$ to the power $f_0$ preserves each incident factor and fixes its center pointwise.

On a vertex of orbit length $v$, the return $\gamma^v$ is implemented by a semilinear map $P$ of its natural $K$-module. This is computed by composing out the center automorphism, then solving the inner matrix-unit equations. The map $P^{f_0/v}$ is $K$-linear, implements $\gamma^{f_0}$ there and is fixed by the return. Project it to the primes dividing $m$ by Section 1. The action is unchanged since $\gamma$ has order supported on those primes. Propagate this implementing element around the orbit by $\gamma$. The result, with the identity at unused vertices, is $c_0\in S^\times$ fixed by $\gamma$.

Now $L=\operatorname{Ad}(c_0^{-1})U_s^{f_0}$ commutes with both actions of $S$ on $Z$, with $U_s$ and with $U(H)$. Its order is supported on the primes of $m$, by commutation and the construction. The algebra of endomorphisms of this simple module for the combined actions is a division ring by Schur's lemma, so the minimal polynomial of $L$ is irreducible. In particular $E[L]$ is a field of degree $v_0\le\dim_E Z$.

Write $e=v_0(Q+1)_2$, using the largest power of two dividing $Q+1$. Then $L^e$ is scalar over $E$. Indeed every prime $\ell$ of its order before powering divides $Q-1$, and for odd such primes
$$
 v_\ell(Q^{v_0}-1)=v_\ell(Q-1)+v_\ell(v_0).
$$
For $\ell=2$ and $Q$ odd the extra valuation is at most $v_2(Q+1)+v_2(v_0)$ by the same lifting-the-exponent formula. Hence the remaining order divides $Q-1$. The factor $(Q+1)_2$ is at most $q+1$, since for $q$ odd an even $d$ gives $Q\equiv1\bmod 8$ and an odd $d$ gives $v_2(Q+1)=v_2(q+1)$. Thus $e$ is polynomially bounded. Set $f=f_0e$, $c=c_0^e$ and read the scalar $\alpha=L^e$. This proves (3).

## 5. A uniform scalar test

For each $0\le j_0<f$ write $j=j_0+fi$ with integer $i$. Equation (2) is equivalent by left multiplication of the unknown by $c^i$ to
$$
 s a s^{-1}=x b',\qquad b'=U_s^{-j_0}b,\qquad
 x=\psi(t)^{-1}\alpha^{-i},\qquad s\in S^\times .
 \tag{4}
$$
The following observation gives an exact list of possible $x\in E^\times$ unless all values are possible.

Take the polynomial matrix of $s\mapsto s a-x b's$ on the vector space $S$ with values in $Z$. Compute its generic rank and a nonzero minor of that size. Use the constant one for rank zero. If a unit solution exists at a point of generic rank over the algebraic closure, one exists on an open nonempty set. Indeed a kernel basis on a neighborhood is obtained by pivoting on a nonvanishing minor. Keeping the coordinates of the unit fixed in that basis gives a unit near the point, since invertibility is open. The parameter set is empty or a coset of a subgroup of the multiplicative group by composition of transports. A coset containing a nonempty Zariski open subset of the multiplicative group over an algebraically closed field is the whole group, since any two translates of that open subset intersect.

A unit test is deterministic over any explicit extension. Use the representation of an $S$-bimodule in a sum of spaces $\operatorname{Hom}_E(K_j^{m_j},K_i^{m_i})$ from Section 3.2 of the split calculation, with one copy per simple summand. Put all arrows between their indicated vertices and pin all center actions. Module isomorphism imposes the **same** factor matrix at all its occurrences. It gives the desired unit when it exists. Solubility over an algebraic closure descends to a finite field of definition, since given one geometric solution the linear solution space is a unit times the centralizer algebra of $a$ after base change. The regular-module generator argument in Section 2.3 of the descent calculation supplies the descent.

Consequently we may test any one nonzero generic-rank point, using a polynomial-degree extension with more elements than the degree of the chosen minor plus one. If successful all $x$ are possible. Otherwise test only the nonzero $E$-roots of the chosen minor. This list has polynomial length.

For a finite successful value of $x$, project to the smooth and large parts. The smooth equation $\alpha^{-i}=x_s$ gives a congruence $i=i_0\bmod\operatorname{ord}\alpha$ by Section 1 or rejects. The large equation $\psi(t)^{-1}=x_l$ gives one further monomial constraint. Test for consistency. The possible $j\bmod m$ for this case form a coset of the subgroup generated by $f\,\operatorname{ord}\alpha$ with representative $j_0+f i_0$. If all $x$ are possible, retain all $t\in C$ and all $j=j_0\bmod f$ reduced modulo $m$. Reduction modulo $m$ is legitimate even if $f$ does not divide $m$, because replacing $j$ by $j+m$ multiplies the representative on the right by an element of $R^\times$. No equality of actual values of $x$ at those representatives is needed.

## 6. Merge immediately and continue

It is important that the above alternatives do **not** branch into separate recursive calls. We justify the merge and describe how to resume (1).

At the current step the active parameters after (2) form a coset of a subgroup of $H\times\mathbb Z/m$ relative to any one feasible pair. Indeed after the right corrections by $S^\times$, varying $h\in H$ and $j$ acts on the set of $S^\times$-orbits in $Z$ by $\psi(h)$ and $U_s^j$. These actions commute, and $U_s^m$ acts by a unit of $S$ since $u^m\in R^\times$. The stabilizer of the orbit of $a$ gives exactly the subgroup of differences. Since the two groups have coprime orders every subgroup is the product of its projections. Thus absence of a surviving alternative rejects, and otherwise all feasible large parameters occur over any one feasible smooth exponent $j_*$. The subgroup of smooth differences is generated modulo $m$ by the differences of the listed representatives and the generators of the listed subgroups. Compute its positive step $d_*$ by a gcd including $m$.

At $j_*$ use the split transport theorem with algebra $S$, bimodule $Z$ and scalar action $\psi^{-1}$ on $U_s^{-j_*}b$. This computes the entire new large coset $C'=\tau' H'$ and a representative $s_0\delta(t)$ in the section $S^\times$ solving (2) on $C'$. Use
$$
 R'=\{r\in R:r a=a r\}
$$
as before. The representative at the base exponent is $P_0\rho(t)u^{j_*}s_0\delta(t)$. The restriction $\rho(h)\delta(h)$ to $H'$ is a homomorphism, since $\rho(H)$ centralizes $S$. Extend it by its weights to $\rho'$ on $T_l$ and absorb the constant
$$
 \rho(t)u^{j_*}s_0\delta(t)\rho'(t)^{-1}
$$
into $P_0$. Constancy follows by substituting $th$, since $\rho(H)$ commutes with $u$ and $S$. The new $\rho'(H')$ normalizes $R'$, because $\delta(h)$ sends $a$ to $\psi(h)^{-1}a$ in the bimodule.

For the new smooth generator solve $v a v^{-1}=U_s^{-d_*}a$ for $v\in S^\times$ by the fixed module test. Such $v$ exists by the orbit-stabilizer description. Set $u'=u^{d_*}v$, $t_s'=t_s\lambda^{j_*}$ and $\lambda'=\lambda^{d_*}$. This new lift preserves $A$ modulo $N'$ with its corresponding label action. To see this explicitly, write $A=A_0+w$ with $w\in N$. Before the correction by the inner derivation, the condition for an automorphism over $d_*$ in the quotient is $d(v)+v[w]-U_s^{-d_*}[w]v=0$. The jointly fixed implementer makes this exactly the displayed equation for $a$. The analogous statement for $\rho'(h)$ follows by the same calculation with $\psi(h)$. Thus each of the new lift actions fixes $A$ modulo $N'$, and each preserves $N'$.

These lifts normalize $R'$ since they normalize $R$ and preserve the commutator condition $rA-Ar\in N'$. Their commutators belong to $R^\times$ by the old commutation and normalization properties, and hence to $R'^\times$ by the commutator condition for $A$ just verified. The same applies to the $\operatorname{ord}(\lambda')$-th power of $u'$. This proves all required group properties. At every surviving parameter, multiplying the base representative by the appropriate power of $u'$ gives an allowed old candidate solving the additional quotient equation, and all other candidates there differ by $R'^\times$. Thus the representation (1) remains exact for the updated search. The ring $R'$ contains the original centralizer and the residual space decreases to $N'$.

## 7. Determinants and complexity

The number of quotients processed is at most $\dim_E M$. There is no accumulated branching. The bound $f$ in (3), the minor degree in (4), and the degree of each temporary extension used in the split argument or the scalar test are polynomial. Both the smooth exponents and character exponents have polynomial bit length. Averaging uses explicit weight projections, or for a single smooth generator the kernel and image of its difference from the identity. Matrix powers with large binary exponents use repeated squaring. All split operations therefore take deterministic polynomial time.

At termination $N=0$. There is now an exact family of all split transporters (1) with $R$ the centralizer of $A$. This proves the split cyclic version. Return now to the tensor application. For the final smooth base and large coset apply the rational descent of [Section 2](Descent.md) exactly as in Section 4.1 of the split calculation. Every label is rational as a multiplication on $V$ and each fixed-parameter transporter space is defined over $k$ in the original coordinates. The resulting determinant set for this base includes all large parameters. To account for the final smooth subgroup, the single generator lift $u$ is an automorphism of the source with label $\lambda$, defined so far over $E$. Solve the ordered isomorphism with this fixed rational label over $k$ by module isomorphism. A rational lift exists by the same descent for a single transporter. Multiply the base determinant set by the subgroup generated by its determinant triple. This is exact because two lifts of a fixed label differ by an ordered automorphism. This proves the theorem.

In particular, when the label space admits an intrinsic recoverable basis of projective lines forming one Frobenius orbit, every rational matching is a shift. Try the linearly many shifts and adjust determinants for the fixed alignments. The resulting prescribed-determinant decision procedure gives a polynomial-time many-one reduction on that class to ordinary tensor isomorphism over the same field, by returning a fixed yes or no pair according to the decision.
