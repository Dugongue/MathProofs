# Three local exponents in integral tensor isomorphism

## 1. Results

Write **Cube** for isomorphism of ordered integral $2\times2\times2$ tensors by three unimodular matrices, and **PIP** for the decision problem of whether a given ideal is principal in a given real quadratic order, including nonmaximal orders. We examine the step from separate principality decisions to a simultaneous comparison in [Grochow, Qiao, Stange and Sun, Theorem 1.7](https://arxiv.org/pdf/2611.00735#page=9). The [preceding paper on cubes](../TensorProofComplexityRestrictionAndIsomorphism/Cubes.md) gives the preliminary reductions and the conductor criterion. Here we treat three different local conductors.

* For factored discriminants, the remaining problem reduces to simultaneous preimage **decision** in two cyclic subgroups of quadratic order class groups with one common local parameter. We give the precise subgroups and also a converse reduction for the local test. In explicit generators this is a simultaneous discrete logarithm test.
* Ordinary quadratic PIP decision alone suffices in randomized expected polynomial time if the **gcd** of the three local residue group orders at each triple of distinct conductor primes is smooth with polynomially bounded prime factors. Neither the individual orders nor the conductors need be smooth. The bound allows arbitrarily high prime powers. No factorization of individual residue group orders is required.
* Even in the fixed field $\mathbb Q(\sqrt5)$, primitive cubes with identical determinant forms and local orbits encode a sum of three logarithms in different groups. Two-term tests, even grouped into arbitrary conjunctions, require linearly many queries in the common prime order in a restricted model made precise below. Under GRH the common prime can be exponential in the input length. This is a limitation on a class of reductions, not a complexity lower bound on general arithmetic algorithms.

The smoothness assertion applies also when only the common prime factors not already handled by merged tests are small, under the refinement in §5. The general quadratic PIP decision reduction remains open here.

## 2. Localization of the generator condition

Here and below the product of two lattices denotes the additive span of all products. Recall briefly why generators are coupled. For a real quadratic determinant field $K$, a cube can be read, after rational changes of coordinates, as multiplication
$$
 L_1\times L_2\longrightarrow L_3
$$
on full lattices in $K$. Indeed make one slice invertible, normalize it to identity and identify the other slice with multiplication by its eigenvalue via a cyclic vector. After fixing one of two field identifications, any rational comparison is multiplication by $\alpha,\beta,\alpha\beta$ on the three slots. This follows by evaluating the comparison on the two axes through the identity and dividing by the images of 1. The remaining common map preserves multiplication and is the chosen field identification.

Take the image lattices under that identification as $L_i$ and the desired ones as $L'_i$. Their multiplier orders must agree slotwise, say $O_i$. Every full quadratic lattice is invertible over its multiplier order. Indeed after scaling to $I=\mathbb Z+\mathbb Z\theta$ with primitive quadratic relation $a\theta^2+b\theta+c=0$, the multiplier order is $\mathbb Z+\mathbb Za\theta=aI\bar I$, as follows by multiplying out and using $\gcd(a,b,c)=1$. Thus set
$$
 J_1=L'_1 L_1^{-1},\qquad J_2=L'_2 L_2^{-1},\qquad J_3=L_3(L'_3)^{-1}.
$$
We seek generators $\nu_i$ of $J_i$ over $O_i$ with product one. The other rational algebras and deficient cases take deterministic polynomial time as in §1 of the preceding paper. The input here includes a factorization of the nonzero cube discriminant, so the maximal order $R$ and conductors $f_i$ of $O_i=\mathbb Z+f_iR$ are known. Indeed each primitive slot norm form has discriminant $\operatorname{disc}(O_i)$ by the same basis formula for $I$, and the full slot determinant differs by a scalar. On the output slot one uses the trace dual, which has the same multiplier order.

Check separately by PIP that the three $J_i$ are principal, and check $J_1J_2J_3R=R$ by lattice arithmetic. Choose generators for the proof only. Write $R^\times=\{\pm\epsilon^m:m\in\mathbb Z\}$, with $\epsilon>1$ fundamental at one embedding. Then the product is $\pm\epsilon^m$ for some $m$. If $k_i=[R^\times:O_i^\times]$, a joint comparison exists exactly when $\gcd(k_1,k_2,k_3)$ divides $m$.

For $s=p^e$ a prime power set $A_s=\mathbb Z+sR$ and $k(s)=[R^\times:A_s^\times]$. Since $O_i$ is the intersection of the $A_s$ for $s\parallel f_i$ (full prime powers), $k_i$ is the lcm of their $k(s)$. Thus **every triple** of choices $s_i\parallel f_i$ must pass the same comparison after replacing $O_i,J_i$ by $A_{s_i},J_i A_{s_i}$. This suffices by distributivity of gcd over lcm. An empty list of triples gives automatic success.

If two primes coincide, one order contains the other. Merge the corresponding ideals by extending both to the larger order and multiplying. This preserves the generator criterion because one of the two unit groups contains the other. The resulting problem for two ideals $X,Y$ over $A,B$ asks for a common multiplier taking $A$ to $X$ and $B$ to $Y^{-1}$. Test whether $X\cap Y^{-1}$ extends back to the two specified ideals and is principal over $A\cap B$. Necessity follows by taking intersections, and any generator supplies sufficiency.

## 3. The exact local problem

Suppose now that $s_1,s_2,s_3$ have distinct underlying primes. Rename the extended ideals $J_i$ and the orders $A_i$. Use $s=s_3=p^e$ as anchor. Define
$$
 G_s=(R/sR)^\times/(\mathbb Z/s)^\times,\qquad
 B_i=A_i\cap A_3\quad(i=1,2).
$$
For $t\in G_s$, let $D(t)$ be the preimage in $R$ of the scalar multiples of a representative modulo $sR$. This is a fractional $A_3$-ideal with extension $R$. Locally at $p$ it equals the representative times $A_3$, using a unit lift in the localization. Elsewhere it is maximal. Hence multiplication gives $D(t)D(u)=D(tu)$. These ideals are exactly the invertible $A_3$-ideals with extension $R$, by local principality. There is a homomorphism
$$
 \psi_i:G_s\longrightarrow\operatorname{Pic}(B_i),\qquad
 t\longmapsto [A_i\cap D(t)] .
$$
Here $\operatorname{Pic}$ denotes invertible fractional ideals modulo principal fractional ideals. The intersection has the local data of $A_i$ away from $p$ and of $D(t)$ at $p$. Its class is trivial precisely when $t$ is the residue of an $A_i$-unit. Indeed a generator must extend to a generator of $A_i$, and the converse follows by intersection.

Choose any invertible $A_3$-ideal $X$ extending to $J_1R$. To do so take $x\in J_1R$ generating locally at $p$ and impose
$$
 X=\mathbb Z x+s J_1R .
$$
To find $x$, take a basis $v,w$ and try $v,w,v+w$. In the reduction of a free rank-one module over $R/pR$, the nongenerators lie in at most two proper lines by the split, inert and ramified descriptions. The three distinct lines tested suffice, including at 2. Generation is checked by whether $xR$ has index prime to $p$ in $J_1R$. Set
$$
 Y=J_3^{-1}X^{-1},\qquad H_1=J_1\cap X,\qquad H_2=J_2\cap Y .
$$
Here $YR=J_2R$ by the product condition. The intersections are invertible $B_i$-ideals by inspection at each prime, since the extended ideals agree and the conductors are coprime.

**Proposition.** The local comparison is equivalent to
$$
 \exists t\in G_s\qquad
 \psi_1(t)=[H_1]^{-1},\qquad
 \psi_2(t)=[H_2].                                      \tag{1}
$$
Both equations are individually soluble.

**Proof.** A generator $\nu_1$ of $J_1$ determines $\nu_1 A_3=X D(t)$ for a unique $t$. Thus $J_1\cap XD(t)$ is principal, giving the first equation by the local product description. The analogous correction for $Y$ is $t^{-1}$ exactly when the product of the two generators generates $J_3^{-1}$ over $A_3$. This gives the second equation. Conversely generators of the two corrected intersection ideals extend to the required two generators on their respective orders. Their inverse product supplies the third. Individual solubility uses just individual principality. $\square$

This is also an exact reduction in the other direction for the compatible local data above. Given invertible $B_i$-ideals $H_i$ whose extensions $J_i=H_i A_i$ are principal, put $X=H_1 A_3$, $Y=H_2 A_3$, $J_3=(XY)^{-1}$ and assume $J_3$ principal. Local inspection recovers the displayed intersections. Compare multiplication on
$$
 (A_1,A_2,b^{-1}A_3),\qquad (J_1,J_2,b^{-1}J_3^{-1})
$$
with $b$ a positive integer clearing both product inclusions. Such a $b$ is obtained by clearing the denominators of the finitely many basis products in the output bases. The reference triple is invariant under conjugation, so both field identifications give exactly the same answer. This constructs a Cube instance for (1).

## 4. A smooth common divisor suffices

For $s=p^e$ put
$$
 N(s)=p^{e-1}(p-\chi_K(p)),
$$
where $\chi_K(p)=1,-1,0$ in the split, inert and ramified cases. Then $|G_s|=N(s)$ and $k(s)$ is the order of the image of $\epsilon$. At level one the three rings are respectively a product of two prime fields, a quadratic field and a dual number algebra. The quotient by scalars is cyclic of the indicated size. Each successive kernel is additive of order $p$, by taking elements $1+p^j x$ modulo $p^{j+1}$ and removing scalar directions. In particular every Sylow subgroup away from $p$ is cyclic.

For the unrestricted test (1) choose the anchor with $p\ge5$, always possible among three different primes. Then $G_s$ itself is cyclic. In the unramified case its $p$-part is generated by $1+p\omega$ for an integral basis $1,\omega$ of $R$. Indeed raising $1+p^j\omega'$ to the $p$-th power gives $1+p^{j+1}\omega'$ modulo $p^{j+2}$ for $j\ge1$. In the ramified case write $K=\mathbb Q(\sqrt D)$ with $D$ squarefree. Use $1+\sqrt D$, a nonscalar unit modulo $p$. In its $p$-th power the coefficient of $\sqrt D$ is $p$ modulo $p^2$ by binomial expansion, since $p\ge5$, and the scalar coefficient is one modulo $p$. Thus its order is $p^e$ by the same lifting. This gives the cyclic description without requiring a primitive element to be supplied to (1). Given additionally the factorization of $N(s)$ one can construct a generator by finding the separate prime-power generators by random sampling and multiplying them. The smooth reduction below needs only selected parts.

Let $M=\gcd(N(s_1),N(s_2),N(s_3))$. The obstruction can only have prime divisors in $M$, by §2. More precisely choose any generator product $\pm\epsilon^m$. In (1) the possible correcting residues from the first and second slots separately are two cosets of the images of $A_1^\times,A_2^\times$. The discrepancy of their representatives is the class of $\epsilon^m$ up to inversion, by the proof of the proposition. Their intersection on the $\ell$-primary part is therefore equivalent to
$$
 \ell^{\min_i v_\ell(k(s_i))}\mid m.                   \tag{2}
$$
Indeed inside the cyclic subgroup generated by $\epsilon$ modulo scalars the two adjusting subgroups are generated by its $k(s_1)$-st and $k(s_2)$-nd powers. This also proves that one can **change the anchor separately at each prime**.

Suppose every prime divisor of $M$ is polynomially bounded in input length. Find them by trial division on $M$ alone. For each $\ell\mid M$ choose an anchor with $p\ne\ell$. Write $N(s)=\ell^a n$ with $\ell\nmid n$. The Sylow subgroup of $G_s$ has a generator $g$ found by drawing a uniform unit modulo $sR$, raising to $n$ and testing that the $\ell^{a-1}$-st power is nonscalar. Units have density at least $1/4$ and a random Sylow element generates with probability $1-1/\ell$. All tests are modular arithmetic.

Let $d$ be the CRT exponent which is 1 modulo $\ell^a$ and 0 modulo $n$. Equation (1) on this component becomes
$$
 \psi_1(g)^x=[H_1]^{-d},\qquad
 \psi_2(g)^x=[H_2]^d.                                \tag{3}
$$
Each right side belongs to the cyclic subgroup indicated, even when the whole class group is large. Compute each base order $\ell^b$ by successive powering and PIP tests. Recover its required exponent modulo $\ell^b$ by successive digits. If the known residue is $x_0$ modulo $\ell^j$, try all $\ell$ extensions $x_0+c\ell^j$ and raise the residual to $\ell^{b-j-1}$. Exactly one gives a principal ideal. At the end compare the two residues modulo the smaller order. Trivial orders impose no restriction. This proves (2) using only ordinary PIP decisions.

All powers above admit polynomial-bit representatives. After a multiplication of invertible ideals replace the product $I$ by $z I$ for a short nonzero element of $I^{-1}$ in the two real embeddings. Plane lattice reduction suffices, even with the metric given by the rational trace form $\operatorname{Tr}(x^2)$. The covolume of $I^{-1}$ is $\sqrt{\operatorname{disc}(B_i)}/N(I)$ by invertibility. Thus $z I$ is integral with index $O(\sqrt{\operatorname{disc}(B_i)})$, using the product bound on the two coordinates of $z$. Hermite bases and binary powering now suffice. This rescaling is performed **after** constructing $H_1,H_2$, only to compute in class groups.

The dependence on the largest relevant prime is linear up to polynomial factors in the binary input length, and all oracle questions are in the original field. Since the number of local triples is polynomial, the asserted Las Vegas polynomial-time reduction follows.

## 5. A weaker promise with no index computation

Return to the original three orders and let
$$
 g_0=\gcd(k_1,k_2,k_3),\qquad
 h_0=\operatorname{lcm}_{\{i,j,l\}=\{1,2,3\}}
 \gcd([R^\times:(O_i+O_j)^\times],k_l).
$$
First test all three pair mergers as in §2, now using $O_i+O_j$ for the merged pair, extending their ideals to that order and multiplying. The two-ideal intersection test works even if neither order contains the other. These tests together impose $h_0\mid m$, since the multiplier group available on the merged slot is $(O_i+O_j)^\times$. In particular $h_0\mid g_0$.

**Refinement.** Given factored discriminants and a bound $B$, there is an algorithm of expected cost polynomial in the input length and $B$ with a quadratic PIP oracle, correct whenever every prime divisor of $g_0/h_0$ is at most $B$. One need not be given either index.

Run the pair tests and §4 on all primes up to $B$ dividing each local $M$. At such primes the local checks impose the full prime power in $g_0$ by distributivity. At all larger primes the pair tests already impose it under the promise. The test never rejects a yes instance, even off the promise.

This includes examples where the residual order $g_0/h_0$ exceeds every fixed polynomial in the bit length. For example fix $K=\mathbb Q(\sqrt5)$ and take distinct inert primes $p,q,r$ congruent to $-1$ modulo $2^a$ and $2$ modulo 5, for $a\ge3$. They may be chosen in three distinct odd-residue lifts of the first progression modulo $2^{a+2}$ compatible with the second. By [Linnik's theorem on the least prime in an arithmetic progression](https://arxiv.org/abs/0906.2749) each has $O(a)$ bits. The fundamental unit $\epsilon=(1+\sqrt5)/2$ has norm $-1$, a nonsquare in each residue prime field. Thus it is a nonsquare in the quadratic residue extension, and scalars are squares there. Its class in the cyclic quotient of order $p+1$ has full 2-part, and likewise at $q,r$. The three prime conductors therefore give $h_0=1$ and $2^a\mid g_0$. To ensure that the residual order has no other factors one can instead impose the following additional progression conditions when choosing the primes successively.

Choose $p$ as above. Choose $q$ with the same two initial conditions, a different lift modulo $2^{a+2}$, and $q\equiv1$ modulo the odd part of $p+1$. That odd part is coprime to 5. Linnik's theorem still gives $O(a)$ bits. Choose $r$ in a third lift with the initial conditions only. Then $\gcd(p+1,q+1,r+1)$ is a power of two, giving the desired promise even in §4. Multiplication on $(A_p,A_q,r^{-1}A_r)$ supplies an input with these orders and $O(a)$ bits in natural bases. Neither a short period for the individual orders nor enumeration of the residual order is needed.

## 6. Three independent local exponents

The following family makes the distinction between two and three local exponents precise. Keep $K=\mathbb Q(\sqrt5)$ and $\epsilon=(1+\sqrt5)/2$. This unit is fundamental since every real quadratic unit greater than one is at least this large by integral trace and norm. Let $p_1,p_2,p_3$ be distinct odd primes, and let $\ell$ be an odd prime dividing each $k(p_i)$ **exactly once**. In $G_{p_i}$ let $g_i$ be the residue of $\epsilon$, and put
$$
 d=\frac{\operatorname{lcm}_i k(p_i)}{\ell}.
$$
Then $\ell\nmid d$ and $g_i^{2d}$ has order $\ell$ for each $i$.

Suppose the three inputs are group elements $u_i=g_i^{2d t_i}$, with $t_i\in\mathbb F_\ell$ hidden. Only the local representatives are needed to produce the following two cubes. Write $X_i=D(u_i)$ at its own prime, with $A_i=A_{p_i}$. Compare multiplication on
$$
 (A_1,A_2,p_3^{-1} A_3),\qquad
 (X_1,X_2,p_3^{-1} X_3^{-1}).
$$
Use bases with the same orientation in the fixed field. The lattices $X_i$ and $X_i^{-1}$ lie in $R$ with index $p_i$ and contain $p_iR$. All are obtained by linear congruences from the representatives, with bases of logarithmic bit length in the primes. The first two lattices in either triple have product $R$ by localization, so the maps are integral. The product span has prime index $p_3$ in the output, ruling out any common tensor content greater than one.

**Theorem.** The cubes are isomorphic exactly when
$$
 t_1+t_2+t_3=0\quad\text{in }\mathbb F_\ell.
$$
They have identical three binary determinant forms in appropriately chosen bases and are isomorphic over every completion, with determinant-one changes locally.

**Proof.** We have $X_i=\epsilon^{2dt_i}A_i$ using any integer representatives of the exponents. Thus the three signed generator ratios in §2 have product $\epsilon^{2d(t_1+t_2+t_3)}$. Its exponent is divisible by the three-way gcd exactly under the displayed condition. Both field identifications give the same answer.

For literal equality of forms choose the bases on the $X_i$ by transporting the fixed bases with the indicated powers of the unit, and use the inverse power for the output. In rational coordinates this only multiplies the products by one common element of norm one. It preserves the determinant forms on both input slots by taking determinants on the output. On the dual output slot it amounts to multiplying one input by that same element, again of determinant one. These transported bases can be enormous and are used only for the statement about forms. For arbitrary positively oriented Hermite bases the forms are individually properly equivalent, since the basis changes have determinant one.

At any finite prime at most one slot has a nonmaximal order. Match it by the indicated power of the unit and absorb its inverse in another signed slot, whose order is maximal there. At infinity the underlying field algebra is unchanged. All multiplier norms are one, and the corresponding lattices have equal covolumes, so the local changes have determinant one. $\square$

The group inputs can be converted to the short-basis cubes without any logarithm. In particular the problem persists in a fixed field in which the fundamental unit is available.

## 7. A limitation of separate residue tests

Consider procedures on these inputs allowed to form arbitrary products, inverses and known integer powers separately in each cyclic group, with arbitrary fixed local constants. Allow equality tests there and also the following joint oracle. A tuple of local elements is tested for being the residue of **one** global unit, modulo scalars, at any selection of the three primes. Additional fixed local constraints at other primes may be included. This oracle is precisely the principality test on a lattice obtained by specifying one unit-generated residue line at each selected prime, with maximal extension $R$. Indeed any generator must be an $R$-unit. The model also allows any conjunction of affine equalities each involving at most two unknown exponents as one query. The elements are opaque except for these tests. No additive arithmetic on their field representations or access to lattice bases is granted.

Every joint unit query in this model reduces to such a conjunction. At prime $p_i$ the tested element has the form $c_i g_i^{2d a_i t_i}$. If $c_i$ lies outside the subgroup generated by $g_i$, the query always fails. Otherwise write $c_i=g_i^{b_i}$ for analysis only. A common exponent must satisfy
$$
 m\equiv b_i+2d a_i t_i\pmod {k(p_i)} .
$$
Compatibility is pairwise by the generalized Chinese remainder theorem. At primes other than $\ell$ dividing the moduli, all variable parts vanish. At $\ell$ the equations are affine over $\mathbb F_\ell$. Fixed additional congruences still give only unary constraints upon comparison with these three.

**Query bound.** A deterministic procedure correct on all inputs needs at least $\ell$ queries in the worst case. A randomized procedure with error at most $1/3$ and a worst-case query cap needs at least $\ell/3$ queries.

**Proof.** Follow the branch answering true to identically true conjunctions and false to all others. For each nonconstant query, its true set lies in a proper affine hyperplane involving at most two variables. This hyperplane cuts the solution plane $t_1+t_2+t_3=0$ in exactly $\ell$ points, since the normals are independent. It also cuts each parallel plane in exactly $\ell$ points. Constant false queries have empty true set. Fewer than $\ell$ such queries leave both a yes and a no input on the same branch. For randomized procedures compare the uniform laws on the parallel planes with sums 0 and 1. With fixed coins either law departs from the designated branch with probability at most the query cap divided by $\ell$, by the union bound. The two acceptance probabilities differ by at most that fraction since on the designated branch the output is fixed. Averaging over coins gives the assertion. $\square$

This rules out a reduction using only those tests. An unrestricted PIP reduction could exploit field arithmetic, other orders, or differently constructed ideals.

## 8. Availability and size of the three primes

For every prime $\ell>5$ there are triples satisfying §6. Under GRH one can take each prime polynomially bounded in $\ell$. We give the argument since a large common order alone does not show that the query bound is large compared with the bit length.

Put $F=K(\zeta_\ell)$ and
$$
 L=F(\zeta_{\ell^2},\epsilon^{1/\ell}).
$$
The first extension of $F$ is cyclic of degree $\ell$, by coprimality of the cyclotomic conductor and 5. The second also has degree $\ell$. Indeed $\epsilon$ cannot be an $\ell$-th power in $F$, since taking the norm down to $K$ would make $\epsilon^{[F:K]}$ an $\ell$-th power of a unit of $K$, impossible as $[F:K]=\ell-1$. With roots of unity present, the splitting group of $x^\ell-\epsilon$ embeds in the $\ell$-th roots of unity and is nontrivial. Also $L/\mathbb Q$ is Galois because the other conjugate of $\epsilon$ is $-\epsilon^{-1}$ and $\ell$ is odd.

Choose $\sigma$ in $\operatorname{Gal}(L/F)$ acting nontrivially on both cyclic extensions. The union of two proper subgroups cannot fill a group. The conjugacy classes over $\mathbb Q$ of $\sigma,\sigma^2,\sigma^3$ are distinct by restriction to the abelian cyclotomic extension of conductor $\ell^2$. By Chebotarev choose one unramified prime from each class. Each splits in $K$, satisfies $p\equiv1\bmod\ell$ and $p\not\equiv1\bmod\ell^2$, and $\epsilon$ at a prime above $p$ is not an $\ell$-th power in $\mathbb F_p^\times$. For the latter choose a prime with the specified Frobenius itself. Its nontrivial action on the Kummer root persists modulo that prime because the roots are distinct there.

In the split residue quotient the class of $\epsilon$ is represented by the ratio of its conjugate values, hence by $-\epsilon^2$ or its inverse in the residue field. This is not an $\ell$-th power either. Its order therefore has $\ell$-valuation exactly one. This proves the unconditional existence.

Finally $[L : \mathbb Q]\le2\ell^3$ and $\log|\operatorname{disc}(L)|$ is polynomial in $\ell$. Indeed the products of powers of $\sqrt5,\zeta_{\ell^2},\epsilon^{1/\ell}$ with exponents respectively below $2,\ell^2,\ell$ span $L$ and are algebraic integers of bounded absolute value at every embedding. Choose a basis among them and use the determinant bound on its embedding matrix. The field discriminant divides the lattice discriminant. The [GRH least-prime bound for a prescribed Chebotarev class](https://msp.org/ant/2019/13-9/ant-v13-n9-p09-p.pdf#page=3) now gives $p_i\le\ell^{O(1)}$. Consequently the local elements and short-basis cubes have $O(\log\ell)$ bits, whereas the restricted query bound is $\Omega(\ell)$. This last size conclusion alone uses GRH.
