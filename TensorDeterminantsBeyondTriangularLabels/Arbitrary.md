# Prescribed determinants with one commutative semisimple label algebra

**Theorem.** Fix $k=\mathbb F_q$. Suppose the permitted label maps in a comparison of two tensors $A,B:V\to\operatorname{Hom}_k(X,Y)$ are a fixed isomorphism times the units of a supplied product of finite extension fields acting on $V$. Then one can compute the complete set of simultaneous determinant triples in deterministic polynomial time, **without an isomorphism oracle**. The number of fields, their degrees, their multiplicities and the other two dimensions are arbitrary. This computes the determinant image and need not find a parameter in a large multiplicative coset.

The result improves the Turing reduction of [Descent.md](Descent.md) for fixed label data. It does not assert that the permitted label maps of arbitrary tensors can be restricted to such an algebra. The issue of choosing an alignment is separate.

The proof handles possibly noncommuting lifts of an abelian parameter group. It uses the single cyclic calculation in [Smooth.md](Smooth.md), the vertex lemma in [Vertex.md](Vertex.md), the split calculation in [Torus.md](Torus.md) and the descent and character operations in [Descent.md](Descent.md).

## 1. The two parts of the parameter group

Absorb the fixed map into $B$ and record its determinant. Work over $k$, with
$$
 D=\operatorname{End}_k(X)\times\operatorname{End}_k(Y),
 \qquad M=\operatorname{Hom}_k(V,\operatorname{Hom}_k(X,Y)).
$$
Use left action on the output and right action on the input. The equation is $p A p^{-1}=\theta(t)B$ where $\theta$ is precomposition by the label map. This action commutes with both actions of $D$ and has explicit weights in the individual label fields.

Split the parameter group into its smooth part $T_s$ and its remaining part $T_l$. The smooth primes are at most the polynomial cutoff of Section 1 of the descent proof, enlarged if needed to exceed all local dimensions and degrees below. Use this one cutoff for all calls of the split cyclic algorithm, including the calls over the local fields in Section 4. Trial division suffices. On $T_s$ use actual field elements and exponent coordinates. For each prime power use successive roots of polynomials of degree the prime to produce a generator, and extract logarithms one digit at a time by trying the possible prime-order values after powering. Products, subgroups, preimages and cosets are handled by integer Smith form. On $T_l$ use the symbolic weight operations of the descent proof. No factorization of the remaining orders is needed, and no simultaneous splitting field of all label coordinates is used.

## 2. Inductive data

We give an invariant to specify what is meant by merging branches. In the product of the parameter and unit groups, keep a subgroup $G$ of allowed source corrections, projecting onto $H_s\times H_l\subseteq T_s\times T_l$ with kernel $R^\times$ for a unital subalgebra $R\subseteq D$. Let $N\subseteq M$ be an $R$-bimodule. Each $(h,u)\in G$ acts by
$$
 U_{h,u}(x)=\theta(h)^{-1} u x u^{-1},
$$
preserving $N$ and fixing $A$ modulo $N$. Each $u$ normalizes $R$. Require $[R,A]\subseteq N$ and that $R$ contain the full centralizer algebra of $A$ in $D$.

The current comparison is a translate $g_0G$ containing every true solution, all its elements satisfying the comparison modulo $N$ in source coordinates. Store one smooth base parameter $t_s^0$ and a coset $C_l=\tau H_l$ given by monomial equations. At these parameters representatives are
$$
 p=P\rho(t),\qquad t\in C_l,
$$
with $P$ explicit and $\rho:T_l\to D^\times$ a weight representation lifting $H_l$ on restriction. Store a lift $u_i$ for each generator of $H_s$, with large-prime parameter one. Products of these lifts suffice since ambiguity is in $R^\times$. Initially $G$ is the whole product, $R=D,N=M$ and all lifts and representatives are identities.

We normalize as follows. Choose an invariant section of $S=R/J$ for $J=\operatorname{rad}R$, with respect to $\rho(H_l)$. Arrange that $\rho(H_l)$ centralizes the section and has determinant one on each total geometric multiplicity space of $\operatorname{gr}_J W$, where $W=X\oplus Y$ is the faithful module. Section 2.1 of the descent proof applies, with $R$ playing the role of the right algebra there. Extend the resulting lift from $H_l$ by its weights. To update $P$, take the constant right-translated space of Section 2.3 of that proof over $k$. This only changes representatives in the prescribed cosets.

Every smooth lift can now be chosen to commute with $\rho(H_l)$. For $h\in H_l$ the conjugate $u_i\rho(h)u_i^{-1}$ differs from $\rho(h)$ by an element of $R^\times$ because the parameter group is abelian. On the graded module conjugation by $u_i$ permutes the geometric simple factors and transports their multiplicity maps by similarity. This follows by implementing the induced matrix algebra isomorphisms on the simple spaces, leaving a commuting map on the multiplicities. Thus both lifts centralize the graded semisimple algebra and have determinant one on each multiplicity space. As in the descent proof their discrepancy is in $1+J$. To remove it, average $u_i\rho(h)u_i^{-1}\rho(h)^{-1}$ over $h$. The average $v$ lies in $1+J$ and intertwines the two representations, so $v^{-1}u_i$ commutes with $\rho(H_l)$. The average is computed from weights. Extending the normalized large-prime representation from the same weight projectors ensures commutation also with $\rho(T_l)$. We do not require the different smooth lifts to commute with one another.

## 3. One quotient and its affine term

Choose a simple quotient $Z=N/N'$ for the two actions of $R$ and the operators $U$ from $G$. For this, first divide by $JN+NJ$ and use the associative algebra generated by the two $S$ actions, the smooth generators and the rational algebra of the large-prime weight action. The quotient before choosing a simple factor is nonzero if $N\ne0$ by nilpotence. For the weight algebra use one field per Frobenius orbit of distinct weights as explained in Section 3 of the descent proof. A simple quotient is obtained by taking the head of this finite module and using matrix units in the semisimple quotient of its acting algebra. In particular $J$ kills $Z$ on both sides. The large-prime action on $Z$ commutes with the two $S$ actions and with every smooth lift. It therefore lies in the **finite field** $F$ of endomorphisms commuting with all the combined actions, by simplicity, Schur's lemma and Wedderburn's little theorem. Compute $F$ by linear equations. It has degree at most $\dim_k Z$. Denote this action by $\psi:H_l\to F^\times$. It can be extended to $T_l$ keeping values in this same field. Indeed choose one embedding of $F$ into the algebraic closure. Read its weight from the corresponding eigenspace of $Z$ and extend it by Section 1 of the descent proof. Every active cyclotomic part of the weight has index dividing $[F:k]$. On conjugate embeddings take the conjugate extensions.

Use brackets for projection $N\to Z$. Consider the derivation
$$
 d(r)=[rA-Ar].
$$
On $J$ it is equivariant since $U(A)-A\in N$ and $J$ kills $Z$. The image $d(J)$ is a subbimodule by the derivation rule, so is all or zero.

If it is all, every coset choice lifts across this layer. Indeed a discrepancy in $Z$ is removed by a correction $1+j$ with $j\in J$ by solving a linear equation using $d(j)$. To retain a symbolic large-prime representative, use the surjective case of Section 3.1 of the split proof with the smooth base fixed. That calculation uses only equivariance for $H_l$ and surjectivity, not simplicity after forgetting smooth lifts. On $J$ replacing $A$ by its $H_l$-average does not change $d$. For each smooth generator choose its correction by the same linear equation at large parameter one on the source. Proceed to the update in Section 5.

If $d(J)=0$, choose $m\in Z$ with $d(r)=r m-m r$ by separability of $S$. We can and do choose it to satisfy
$$
 U(m)-m=[U(A)-A]\quad\text{for every }(h,u)\in G. \tag{2}
$$
Indeed the difference between the two sides commutes with $S$, as is seen by conjugating the identity for $d$. It is a one-cocycle in the space of central vectors $Z^S$. The kernel $R^\times$ acts trivially on that space and has zero discrepancy by the formula for $d$. Hence the cocycle factors through $H_s\times H_l$, whose order is prime to the characteristic. Averaging makes it a coboundary. Correct $m$ by a central vector, solving the linear equations on smooth generators and equating large-prime weight coefficients. As usual one may extend the bracket projection arbitrarily linearly to $M$ to compute expansions, since only the sums being projected must lie in $N$.

For any candidate $(t_{\rm all},p)$ in the current coset define
$$
 b_p=m+[p^{-1}\theta(t_{\rm all})B p-A].
$$
Right multiplication by $(h,u)\in G$ changes this vector to $U_{h,u}^{-1}b_p$ by (2). In particular the remaining comparison for a right correction $r\in R^\times$ is $r m r^{-1}=b_p$ on $Z$, an equation using only $S^\times$. On the base representatives its right side is $\psi(t)^{-1}b$ with $b$ constant, using any extension of $\psi$ to $T_l$ and the forced character calculation.

## 4. Polynomially many scalar problems

Suppose $d(J)=0$. Apply the [vertex lemma](Vertex.md) to the smooth subgroup, $R$ on its faithful module $W=X\oplus Y$, and the combined simple quotient $Z$. The hypotheses used there hold. The smooth lifts act on the graded module by normalizers of $S$, with commutators modulo $R^\times$ trivial. The action on $Z$ of a lift with its label is compatible with the two actions of $S$. Corrections from $R^\times$ act on $Z$ by the corresponding inner bimodule maps. The commuting large-prime action fixes the geometric vertices and acts in the commuting field $F$.

We obtain a subgroup $K\subseteq H_s$ of polynomial index and a generating list $k_i$ with adjusted lifts $v_i$ whose actions on $Z$ are multiplication by $\lambda_i\in F^\times$ of smooth order. Corrections specified in the quotient algebra lift through the chosen section. If necessary commute the lifts with the large-prime action by the averaging operation of Section 2, which only changes them by radical units and does not affect $Z$.

Enumerate a transversal of $K$ in $H_s$. For one representative $h_0$ with lift $w$, take smooth choices $h_0\prod_i k_i^{j_i}$ with lifts $w\prod_i v_i^{j_i}$ in a fixed order. For each $i$ use exponents modulo $\operatorname{lcm}(\operatorname{ord}k_i,\operatorname{ord}\lambda_i)$. They need not be independent in $K$. The condition is now precisely
$$
 s m s^{-1}=x b',\qquad
 x=\psi(t)^{-1}\prod_i\lambda_i^{-j_i}\in F^\times,\quad
 b'=U_{h_0,w}^{-1}b,\qquad s\in S^\times . \tag{3}
$$
Repeated ways of describing the same smooth element give equivalent tests, since the lifts differ by a unit of $R$ and this is exactly the freedom on the left side. In particular there is no assumption of a homomorphic section of the smooth parameter group.

**Solve for the scalar first.** For the two fixed vectors in (3), temporarily allow all $x\in F^\times$. Over the field $F$, use $F\otimes_k S$ and $F\otimes_k Z$. The scalar action on the original $Z$ splits after extension into the successive Frobenius powers of $x$, since the multiplication field on $Z$ is $F$. This is one cyclic instance of the split cyclic algorithm of [Smooth.md](Smooth.md), with arbitrary algebra and bimodule. The output needed is just its feasible parameter coset. For each fixed $x$, a solution after extension exists if and only if there is one in $S^\times$ over $k$. Indeed the linear solution space for $s m=x b's$ is defined over $k$ and, when soluble over the extension by a unit, is a unit times the centralizer algebra of $m$ there. Use the regular-module generator argument of Section 2.3 of the descent proof. This local use of the cyclic algorithm is nonrecursive. Its proof uses the split and descent lemmas alone.

Pull its coset back by the formula for $x$. Smooth components give linear congruences on the $j_i$ by smooth logarithms. The other components give monomial constraints on $t\in C_l$ since $\psi$ has only large-prime order. Project the smooth exponent coset to $H_s$, including the shift $h_0$. Thus each transversal element gives either emptiness or a product of two explicit cosets, with no need to find a point in the large-prime one.

## 5. Combining the cosets and keeping representatives

Here is the reason the number of branches does not grow. Within the previous comparison coset, requiring the comparison modulo $N'$ gives either emptiness or one left coset of the subgroup
$$
 G'=\{(h,u)\in G\mid U_{h,u}(A)-A\in N'\}.
$$
Indeed $N'$ is stable under $G$, and two members of the old coset differ by an element of $G$. The projected parameter set is therefore a single coset, a product across the coprime smooth and remaining parts. If any branch survives, they all give the same nonempty large-prime coset $C_l'=\tau'H_l'$ because each branch was defined solely by a smooth restriction. Pick one actual smooth base from a surviving branch. The subgroups of the surviving smooth cosets, together with differences of their representatives from the chosen base, generate the new smooth subgroup $H_s'$. Recompute a generator list in the fixed smooth coordinates. When $d(J)=Z$ both parameter sets are unchanged.

The new right algebra is
$$
 R'=\{r\in R:r A-A r\in N'\}.
$$
This is a unital subalgebra by the bimodule rule. Its units give exactly the kernel of $G'$ and it still contains the full centralizer. The new lifts normalize it by the displayed commutator condition. For $d(J)=Z$ we used the explicit surjective update in Section 3. In the other case, $R'$ is the preimage in $R$ of the centralizer of $m$ in $S$. To obtain a lift for each new smooth generator, use any old lift $u$ of that element. For comparison of $A$ with itself the correction equation is
$$
 s m s^{-1}=U_{h,u}^{-1}m .
$$
It is soluble at large parameter one because $G'$ projects onto the product of the two subgroups. Solve this fixed equation by the module-isomorphism test in Section 5 of the cyclic calculation and multiply $u$ on the right by the resulting section unit.

At the chosen smooth base take its old relative lift $u_0$ of the smooth shift $h_*$ from the previous base. The remaining equation for $t\in C_l'$ is
$$
 s m s^{-1}=\psi(t)^{-1}U_{h_*,u_0}^{-1} b .
$$
Use the local splitting step of Section 3 of the descent proof on this equation, now involving only large primes. This yields a rational representative $s_0\delta(t)$ in $S^\times$ with $\delta$ a representation of $T_l$. Lift through the chosen section. The new base representative is $P\rho(t)u_0s_0\delta(t)$. On $H_l'$ use the lift $\rho(h)\delta(h)$, a homomorphism because $\rho(H_l)$ centralizes the section. Extend it by its weight projectors to $\rho'$ on $T_l$ and evaluate the constant
$$
 \rho(t)u_0s_0\delta(t)\rho'(t)^{-1}
$$
on $C_l'$ by the forced-character rule. Constancy follows by substituting $th$ and using commutation of $\rho(h)$ with $u_0$ and the section. Absorb the result into $P$. These lifts lie in the required subgroup by comparing the successful representatives at $t$ and $th$. This restores every invariant with $N'$ in place of $N$.

## 6. Termination and determinants

The residual dimension decreases at every step. The transversal index in the vertex lemma is polynomial with an absolute exponent, independent of the number of smooth generators. At each step the rational algebras and modules are sections or subquotients in fixed ambient spaces. The cyclic calls use fields of degree at most $\dim_k M$ and do not call this procedure recursively. Character data are compressed after every update. Smooth coordinates are reduced modulo their fixed orders and generators can be recomputed by Smith form on each return. All these operations are polynomial in the original input size.

At $N=0$ the entire comparison coset consists of solutions and contains every solution. The representation $\rho$ has trivial determinant in each mode because its group order is prime to $q-1$. The same is true of large-prime label multiplication. Take the determinants of $P$ and the explicit smooth base label, with the preliminary coordinate change restored. Multiply this triple by the subgroup generated by the triples of the smooth lifts together with the determinant image of $R^\times$. The latter is computed from simple multiplicities and norms as in Section 4 of the descent proof. This gives exactly the required determinant set.

**Consequence.** Suppose a polynomial-time intrinsic construction recovers a basis of projective label lines in explicit extension fields, and there are only polynomially many candidate Frobenius-compatible matches, enumerated in polynomial time and covering the true transporters. Each orbit is identified with a field by choosing one representative vector and taking successive conjugates. After alignment, the rational linear maps are exactly the independent field multipliers on the orbits. The theorem therefore decides all determinant triples without an oracle. This covers a bounded number of orbits of arbitrary lengths and also many orbits when their alignments have been distinguished. A decision procedure gives the same-field many-one reduction by returning a fixed yes or no pair. For arbitrary permutations of the line set, use the stabilizer-chain Turing reduction of Section 4 of the descent proof.

No assertion is made that an arbitrary tensor supplies such a label algebra or line system.
