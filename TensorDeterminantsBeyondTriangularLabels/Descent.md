# Several extension fields and descent of a transporter coset

**Theorem.** Let $k=\mathbb F_q$ be fixed. Let a product of explicitly given finite extensions of $k$ act on the label space of a tensor $A:V\to\operatorname{Hom}(X,Y)$. For an arbitrary target $B$, require the label map to be a given isomorphism followed, in source coordinates, by multiplication by a unit of this product. All simultaneous determinant triples of rational transporters can be computed by a deterministic polynomial-time Turing reduction to ordinary tensor isomorphism over $k$. No common splitting field of polynomial degree is assumed. There is no restriction on the two other mode dimensions or on the spectra of the matrix pencils.

More precisely, after fixing the components at primes below a polynomial cutoff, the remaining determinant problem has a deterministic polynomial-time algorithm without an oracle. We do not assert recovery of an element in the label coset. The proof uses the split bimodule calculation in [the companion argument](Torus.md). We give the descent separately because even a correct split orbit calculation need not on its own give the rational determinants.

Absorb the fixed label isomorphism into $B$ and divide the desired label determinant by its determinant. Use the convention $hA(v)=B(tv)g$. A choice on a previously fixed part of the label group can likewise be absorbed. All algebras and modules in the proof are finite dimensional. For finite algebra structure algorithms in fixed characteristic see [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495). We use polynomial-time linear algebra over explicit finite fields, deterministic factorization in fixed characteristic and [finite-field isomorphisms](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1991b/art.pdf).

## 1. Character arithmetic with no large compositum

Write $d_i$ for the label field degrees. Take a cutoff $b$ greater than $q$, all $d_i$, and the dimensions of the ambient spaces and algebras used in the reduction, for example the tenth power of the sum of all input dimensions plus $q+2$. Only primes greater than $b$ remain. Put $M_r$ equal to the part of the cyclotomic value $\Phi_r(q)$ supported at such primes, for $r$ dividing some $d_i$. Trial division up to $b$ suffices. The $M_r$ are pairwise coprime. Indeed a prime $\ell>b$ dividing a field order $q^d-1$ occurs first at $r=\operatorname{ord}_\ell(q)$, and its valuation cannot increase at a multiple $d$ under consideration since $(q^d-1)/(q^r-1)$ is congruent to $d/r$ modulo $\ell$.

Consequently the remaining group has the form

$$
 T=\prod_r T_r,\qquad T_r=\mu_{M_r}^{a_r},
$$

where $a_r$ counts the applicable label factors. For each $r$ use one model of $\mathbb F_{q^r}$ and explicit embeddings into the corresponding label fields. Make these choices independently. Each subgroup $H$ splits as a product of its $r$-parts, as does a coset $C=\tau H$. We encode the latter by monomial equations per part. A character here means a multiplicative character valued in the algebraic closure of $k$, written as an exponent row on each part. It is never necessary to take discrete logarithms.

Here are details of the operations used below.

1. A character of $H$ extends to $T$. On each part work modulo $M_r$. Use integer [Smith form with multipliers](https://doi.org/10.1137/0208040) to diagonalize the homogeneous constraints, so that the new coordinates range over groups $\mu_l$, $l\mid M_r$. An exponent modulo $l$ lifts to an exponent modulo $M_r$. Take zero lifts on trivial parts. Every nontrivial character on a part has Frobenius orbit length exactly $r$, since every prime of its order has this property. Hence this extension preserves the orbit length. For Frobenius conjugates always extend one representative and use its conjugates. This extends any rational representation of $H$ to $T$ with the **same** weight spaces grouped according to the $H$-characters.
2. A character trivial on $H$ can be evaluated on $C$ without a representative. In diagonal coordinates the equations are $x^a=c$ in $\mu_M$, with $M=M_r$. Check $c^{M/\gcd(M,a)}=1$, including zero rows. A forced power $x^v$ has $\gcd(M,a)\mid v$, so solve $ua\equiv v\bmod M$ and use $c^u$. This also tests equality of restricted characters. For equations involving several parts over an extension of degree $e$, all active $r$ divide $e$. Project constants by the Chinese remainder theorem, rejecting any component outside the indicated orders. Express the resulting values in the chosen models by the embeddings in use. One can choose these embeddings consistently with any already stored weights by tracking the Frobenius conjugate of each factor. Explicitly, one may use a compatible lattice of finite fields for the polynomially bounded degrees needed here, as described below.
3. Store a representation by its list of weights and their projector matrices in the fields of definition of those projectors. A rational representation of dimension $m$ has orbits of length at most $m$. The product of a bounded number of entries with different fields of definition can be formed in degree at most the product of the degrees. Combine equal weights. All output orbits in an actual representation again have length at most its dimension. To take a stable subquotient, restrict and project these matrices by linear algebra. The average over a group of a sum of character terms is its trivial coefficient, by character orthogonality. Thus no group enumeration is implicit. Even if an intermediate expansion cancels many terms of one weight, the coefficient of that weight can be read in the common field of its orbit. Indeed in a product of projector lists, Frobenius permutes the contributing tuples. Sum each orbit under Frobenius to the power of the weight's orbit length first, in the field of that tuple. This gives coefficients in the smaller field before summing across tuples. For a forced expression constant on $C$, apply the same rule after evaluation with the trivial restricted weight.
4. For completeness, compatible fields of bounded degrees can be implemented with one tower for each prime-power degree, using nested extensions of prime degree. For a composite degree tensor the fields of the maximal prime-power divisors over $k$. Coprime finite extensions are linearly disjoint, and the resulting models have compatible inclusions under divisibility. For individual input fields choose one isomorphism to the model. Construct only the degrees needed for the bounded products, their divisors and the degrees of the underlying representations. The polynomial bound concerns individual degrees, even if their overall least common multiple is very large.

## 2. Rational descent of a symbolic coset

We use the following lemma. Let $F/k$ be a finite extension of polynomial degree. Let $D$ be a unital rational algebra of matrices acting faithfully on $W$. Suppose a family of subspaces over $F$, indexed by $t\in C$, has the form

$$
 \mathcal L_t=P\rho(t)D_F,\qquad D_F=F\otimes_k D,
$$

where $P$ is invertible and $\rho$ is a representation of $T$ over $F$ given by weights. Its restriction to $H$ normalizes $D_F$. Assume every $\mathcal L_t$ is defined over $k$, pointwise in the **index** $t$. We assume the weights used over $F$ have polynomial orbit lengths over $k$. In the application to the split solver they already split over $F$. One can replace $P,\rho$ by rational $P_0,\rho_0$ with exactly the same family. If the given maps belong to a rational ambient algebra, the replacements can be taken in it. Use its left regular representation when necessary.

### 2.1 Normalize the lift on the graded module

Write $J$ for the radical of $D$ and $S=D/J$. Base change to $F$ preserves the radical by separability. For $\sigma$ the $q$-Frobenius of $F$, the right cosets of $\rho(h)$ and $\sigma(\rho(h))$ modulo $D_F^\times$ agree for $h\in H$. Indeed take the quotient of the invertible parts of $\mathcal L_t$ and $\mathcal L_{th}$ in this order, inverting the first. This gives precisely $\rho(h)D_F^\times$.

Choose an $H$-invariant algebra section $S_F\to D_F$. Here and below this is elementary effective separability. Lift a section successively modulo powers of $J_F$, starting at the identity modulo $J_F$. A correction into $J_F^i/J_F^{i+1}$ has linear multiplicativity equations since its square is zero there. They have a solution by separability of the semisimple quotient. More explicitly, for a unital linear lift with defect $d(x,y)=s(x)s(y)-s(xy)$ and separability element $\sum u_j\otimes v_j$ with product one, subtract the correction $\sum u_j d(v_j,x)$. The defect identity from associativity verifies multiplicativity. The separability element itself solves linear equations. Average a lift over $H$ in this affine solution space to preserve equivariance.

The action on $S_F$ fixes every geometric simple factor since its order has no prime at most the number of factors. On each matrix factor of size $a$ there is a unique implementing lift of exponent dividing the exponent $m$ of $T$ with determinant one. Indeed an inner matrix for an element has $m$-th power scalar. Over the algebraic closure rescale to $m$-th power one, then rescale in $\mu_m$ to determinant one since $\gcd(a,m)=1$. The lifts commute since their commutator is scalar of order dividing both $a$ and $m$, and uniqueness makes the lift a homomorphism. It descends to the field of the action by uniqueness.

This normalization is effective without listing $H$. The fixed subalgebra of the matrix factor is the product of endomorphism algebras of the simultaneous eigenspaces of these commuting lifts. Split its center and take the primitive projections $e_i$ over the algebraic closure. Relative to one reference projection $e_1$, the action on $e_i\operatorname{Mat}_a e_1$ gives the relative character $\eta_i$. Multiply every $\eta_i$ by $(\prod_i\eta_i^{\operatorname{rank}e_i})^{-1/a}$, interpreting the exponent modulo $m$. To avoid splitting all idempotents in a common field one can fix a single $e_1$ over its field and work with each other projection individually over a pairwise compositum. The normalized characters give the lift by its projectors. Uniqueness groups the answer into Frobenius orbits.

Divide $\rho|_H$ by this implementing lift in the invariant section. The resulting representation centralizes the section, since conjugation on the section agreed with the implementing lift there. On

$$
 \operatorname{gr} W=\bigoplus_i J^iW/J^{i+1}W
$$

its action over each geometric factor of $S$ is the identity on the simple module tensored with a map on its total multiplicity space. Multiply it by central elements of the section to give determinant one on each such multiplicity space. The same coprimality argument works, since all these dimensions are at most $\dim W$. Every factor occurs by faithfulness, since an idempotent acting trivially on all layers acts nilpotently. Denote the normalized representation by $R$.

Now $\sigma(R(h))R(h)^{-1}\in 1+J_F$. Indeed it lies in $D_F^\times$, both graded actions centralize $S_F$, and their quotient acts by scalars on each isotypic block. The scalar has order dividing both the multiplicity dimension and $m$ because the two actions differ by a scalar and have exponent dividing $m$. Thus they agree on the graded module.

### 2.2 Remove the remaining radical discrepancy

Suppose $u_h=\sigma(R(h))R(h)^{-1}$ lies in $1+J_F^i$. Write $c_h=u_h-1$ in $L=J_F^i/J_F^{i+1}$. Conjugation by $R(h)$ gives an action on $L$ commuting with $\sigma$, since the discrepancy is a radical unit. The product identity gives

$$
 c_{hg}=c_h+h c_g,\qquad c_h=x-hx,\qquad
 x=|H|^{-1}\sum_g c_g .
$$

The sum is computed by weight projection. The trace $\sum_{j=0}^{[F:k]-1}\sigma^j(c_h)$ is zero by telescoping the product of discrepancies modulo $J_F^{i+1}$. Hence the trace of $x$ is zero. Solve $\sigma(y)-y=-x$ in $L$ by linear algebra, possible since the image of the scalar Frobenius difference is precisely the trace kernel. Lift $y$ to $J_F^i$ and conjugate $R$ by $1+y$. The discrepancy changes by $(1-h)(\sigma(y)-y)$ in $L$, so it now lies one layer deeper. This does not change any right coset modulo $D_F^\times$. Iteration gives a rational lift of the action on $H$. Extend it by Section 1 to a rational representation $\rho_0$ of $T$.

### 2.3 Recover a constant representative

In this calculation use Frobenius orbits over $F$ for coefficients initially defined over $F$, including $[F:k]$ in temporary composita. Choose extensions equivariantly on these orbits as in Section 1. The final constant subspace is rational over $k$.

The subspace $\mathcal U=\mathcal L_t\rho_0(t)^{-1}$ is independent of $t\in C$ since $\rho_0(h)$ has the same coset as $\rho(h)$ and normalizes $D_F$. It is rational. To compute it, expand

$$
 P\rho(t)d\rho_0(t)^{-1}
$$

for a basis of $D$, grouping terms by their restricted characters on $H$. In each group divide by one extending character, evaluating the now constant coefficient by Section 1. The span of all resulting vectors over the algebraic closure is the scalar extension of $\mathcal U$. One inclusion follows by substitution and the other by character orthogonality over $H$ after fixing any point of $C$. Unknown nonzero character factors do not affect the span. Take the rational part by linear equations.

Here is a general elementary way to choose a rational invertible element. The right idealizer $D_0=\{a\mid \mathcal U a\subseteq\mathcal U\}$ over $k$ is computable by linear equations. Over the algebraic closure $\mathcal U$ is an invertible matrix times a conjugate of $D$, so it is free of rank one over its right idealizer. Modulo the radical $J_0$ of $D_0$, the right module $\mathcal U/\mathcal U J_0$ is the regular module of $D_0/J_0$ already over $k$. Indeed the multiplicities on every simple component can be read off by its central idempotent and dimension, and scalar extension preserves these dimensions. Find a generator by matrix units on each component, choosing a basis of the part cut out by a first diagonal matrix unit and spreading it across the columns by the other matrix units. Lift it to $P_0\in\mathcal U$. It generates by nilpotence of $J_0$ and is therefore invertible, since over the algebraic closure every generator is an invertible matrix times a unit. For each $t$ we have $P_0\rho_0(t)\in\mathcal L_t$ invertible, as required. This completes the descent lemma.

## 3. Solving over many fields with only local splitting

We explain the modifications to the split transport theorem. Use its algebra $D$, bimodule $M$, action $\theta$, and equation $p A p^{-1}=\theta(t)B$, over $k$. The input action of $T$ is now rational and need only be given by its Frobenius orbits of weights. In the tensor case it is precomposition by label multiplication on the list of arrows, so its projectors come directly from the embeddings of the label fields.

Maintain the invariant of Section 3 of [the split proof](Torus.md), now with rational $R,N,P_0,\rho$, coset $C=\tau H$ and
$$
 B_t=\rho(t)^{-1}P_0^{-1}\theta(t)B P_0\rho(t),\qquad
 U(h)m=\theta(h)^{-1}\rho(h)m\rho(h)^{-1}.
$$
Normalize $\rho(H)$ to centralize an invariant section $S$ of $R/J$, where $J$ is the radical of $R$. Use Section 2.1 on this rational action. There is no need here for multiplicity normalization. Extend the implementing homomorphism $s$ to $T$ by Section 1 using the weight spaces for $H$. Its values thus commute with $\rho(H)$, since $\rho(H)$ acts by the commuting inner lifts on $S$. Extend $\rho|_H s^{-1}|_H$ by the same rule to a representation $\rho'$. The expression $\rho(t)s(t)^{-1}\rho'(t)^{-1}$ is constant on $C$, so this change of representative uses only forced evaluations as in the split proof.

Now choose a simple rational quotient $Z=N/N'$ for the combined $R$-bimodule and $H$ actions. Factor out $JN+NJ$ first. On the result $U(H)$ commutes with both actions of $S$. Its generated algebra is the product of the finite fields of the distinct character orbits. Indeed in split coordinates it is the full algebra of functions on the distinct weights by character orthogonality, and it descends by Frobenius. Hence choose an orbit of length $e\le \dim_k M$, then a simple quotient for the two $S$ actions over the field of that orbit. This can be done by decomposing the corresponding semisimple enveloping algebra with the field adjoined. On $Z$ the representation $U|_H$ has just this orbit of weights. Denote its extension to $T$ by $\Psi$, taken by Section 1. It commutes with $S$ on both sides and splits over $F=\mathbb F_{q^e}$.

Choose any linear extension of the quotient projection $N\to Z$ to $M$ for evaluating individual terms of character expansions. Only the sums must lie in $N$. With $A_0$ the $U(H)$-average of $A$, put
$$
 d(r)=[rA_0-A_0r],\qquad a=[A-A_0],\qquad b(t)=[B_t-A_0],
$$
where brackets mean projection from $N$ to $Z$. All these maps are rational, and $b(th)=\Psi(h)^{-1}b(t)$. The case $d(J)=Z$ is unchanged. An equivariant section exists by averaging any linear section and is computed from the weights. The constant update in Section 3.1 of the split proof uses only a bounded product of character sums.

Otherwise $d(J)=0$ by simplicity. Subtract the inner derivation as in the split proof, adding its $H$-fixed implementer to both $a$ and $b(t)$. Set $b_0=\Psi(t)b(t)$, a computable rational constant on $C$. The entire remaining equation on this layer is
$$
 s a s^{-1}=\Psi(t)^{-1} b_0,\qquad s\in S^\times .
$$

**Local splitting step.** Pass to $F$ for this one equation. The active parts of $T$ have $r\mid e$, so only their product is needed, with its projected coset. Apply the split theorem to $S_F,Z_F$ and the action $\Psi^{-1}$. This solves all conjugate weight spaces simultaneously, even if their equations use common vertices. Pull back the resulting parameter constraints to $T$ and intersect with $C$. A parameter with a solution over $F$ has one over $k$. For this assertion at a fixed parameter, the linear solution space is rational and over $F$ is a unit times the centralizer algebra of $a$ in $S_F$. The generator argument of Section 2.3 applies in the regular representation of $S$. The entire family of linear solution spaces is thus in the situation of Section 2. Apply descent to get a rational representative $s_0\delta(t)$, with $\delta$ a representation into $S^\times$.

Finally the update to $R'=\{r\in R:r a=a r\}$ and $N'$ works as in Section 3.3 of the split proof. For clarity, on the new parameter subgroup $H'$ we have
$$
 \delta(h)a\delta(h)^{-1}=\Psi(h)^{-1}a .
$$
This follows by comparing the two solutions at $t$ and $th$, using bimodule linearity of $\Psi$. Thus $\delta(h)$ normalizes the centralizer of $a$. The restriction of $\rho\delta$ to $H'$ is a representation since $\rho(H')$ centralizes $S$. Extend it and absorb the constant exactly as in that update. The new residual subspace is stable since $N'$ was an $R$-bimodule. No new ambient field is retained at the next step.

Each step decreases the dimension of $N$. All stored representations are replaced after each update by their weight projectors. They have at most the dimension of their underlying space many distinct weights. Linear solves, semisimple quotients and averaging are performed on polynomial-dimensional spaces. Temporary scalar extensions have polynomial degree by Section 1. This proves the oracle-free assertion for the remaining large primes.

## 4. Determinants, small primes and unordered matches

Take the resulting $P_0\rho(t)R^\times$ in $D=\operatorname{End}_k(X)\times\operatorname{End}_k(Y)$. The determinants on $X,Y$ of $\rho(t)$ are one by coprimality with $q-1$. The same holds for the residual part of the label action. Thus above the fixed small-prime projection, the triple is determined up to exactly the determinant image of $R^\times$ on $X,Y$. To compute this subgroup, for each simple factor $\operatorname{Mat}_a(L)$ of $R/\operatorname{rad}R$ take the total multiplicities $m_X,m_Y$ of its natural module on the radical gradings of $X,Y$. An element acts there with pair of determinants
$$
 (u^{m_X},u^{m_Y}),\qquad u=N_{L/k}(\det_L p).
$$
Every $u\in k^\times$ occurs by surjectivity of the finite-field norm. Radical units are unipotent, and every quotient unit lifts by nilpotence. The pairs from the factors therefore generate the exact group. Restore the preliminary label changes.

For the remaining small primes use the subgroup chain of Section 4.2 of [the split proof](Torus.md) one field at a time. Its simultaneous coset tests are single ordinary TI queries. To spell out the packing when the number of fields grows, take their product as a pinned algebra, with a pinned coordinate space mapping onto its underlying vector space by a basis. Pin a coordinate space using a first vector and its successive shifts. A variable regular rank-one module over that algebra carries a unit multiplier. Use its action on a pinned copy of the source label space with output the moving label space to impose this multiplier, composing the target map with the specified preliminary change. For a product coset, the multiplier in coordinate $i$ is $a_i z_i^{u_i}$ for a free field unit $z_i$ and the appropriate subgroup index $u_i$. Impose the powers by multiplication gates on copies of the individual fields, ending with multiplication by the known $a_i$ in the target identification. The modules at all gates can be bundled by a pinned coordinate algebra of gate indices, with the product algebra acting in the prescribed coordinate at each slot. A copy of each input and output occurrence is linked by a sum of identity maps to its designated slot, and one bilinear componentwise multiplication enforces all products. Thus the number of sorts and tensors is bounded independently of the number of fields. Use [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135).

Find one feasible projection for a base transporter. On the source automorphisms, for each successive subgroup enumerate its polynomially many children and complete every feasible choice to a projection. Together with the identity fiber these lifts generate the required determinant image by successive quotients. The oracle-free procedure above evaluates the determinant sets at the completed projections, even though the large-prime parts of the labels have not been found. This proves the theorem.

**Consequence for unordered data in one mode.** Suppose one can recover, in polynomial time, a polynomial-size set of distinct geometric lines in the label space, given over explicit extensions of polynomial degree and permuted under every rational transporter. Suppose the algebra of rational endomorphisms preserving every line individually is commutative semisimple. Then the same Turing reduction works for unrestricted matching of those lines. This includes a basis of lines permuted by Frobenius in arbitrarily many orbits of arbitrary lengths.

Here are the details of the extra reduction. Require any ordered partial correspondence in an ordinary TI query by marking the indicated lines in their extensions. For varying degrees, bundle the extension fields as a pinned product algebra, one factor per requested match. Include the tensor product of this algebra with the moving label space by its universal bilinear map on pure tensors. Include the sum of the indicated extension lines by injection and by its product algebra action. This uses a constant number of tensors. When the two sides use different field presentations for the same geometric points, first take compatible embeddings into a common field per pair, of at most the product degree. Successively fixing images yields a base matching, if any. On source automorphisms the pointwise stabilizer chain and completions give generators of the permutation image.

For any such complete matching the space $U$ of rational maps sending the source lines into the matched target lines is given by linear equations. Since the matching was feasible, $U=f_*L$ for some invertible $f_*$ and the pointwise algebra $L$. Recover an invertible element explicitly by taking a nonzero component on each field idempotent from the basis of $U$ and summing those components. All invertible label choices for this match now have exactly the form covered by the theorem. Apply it above the base match, the permutation generators and the identity. Two lifts of a permutation differ by an element above the identity, so the resulting determinant sets recover the entire transporter image.

This is a determinant computation via adaptive ordinary isomorphism queries. It does not recover arbitrary roots in extension fields or prove the many-one reduction for unrestricted TI.
