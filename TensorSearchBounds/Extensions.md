# Recovering a hidden extension field and the remaining determinant

Let $k=\mathbb F_q$ be fixed. Write a tensor as $A:V\to\operatorname{Hom}_k(X,Y)$ and a comparison with $B$ as
$$
 hA(v)g^{-1}=B(fv).
$$
Use determinant order $(f,g,h)$. Let $H\leq\mathrm{GL}_k(V)$ be the image of the actual source automorphisms on the label space. Put $w=\dim_k X+\dim_k Y$. We assume the spaces have positive dimension.

**Theorem 1.** Section 8 shows that the lower inclusion alone suffices if the field may be replaced by a subfield. Suppose $q>2$ and that for some field $E\subseteq\operatorname{End}_k V$ containing the base scalars, of degree $d$ over $k$, we have
$$
 \mathrm{SL}_m(E)\leq H\leq \Gamma\mathrm L_m(E),\qquad
 m=\dim_E V\geq d+5 .
$$
Here the group on the right consists of invertible semilinear maps for field automorphisms fixing $k$. There is a deterministic polynomial-time Turing reduction to ordinary tensor isomorphism over $k$ which recognizes this condition, recovers the field and computes the exact simultaneous determinant set with a witness for every triple. The field, its degree, a basis over it, and generators of $H$ are all unnecessary as input.

**Theorem 2.** Suppose candidate fields of the same degree are available on both label spaces, and the two group inclusions above hold on each side, with $m\geq3$. Both inclusions can be checked by ordinary TI. The same determinant and witness conclusion holds if
$$
 2^{m/3}>w
 \quad\text{or}\quad q^d\leq N^C
$$
where $N$ is the dense input length and $C$ is any fixed constant. More generally the second option can be replaced by the condition that all prime divisors of $q^d-1$ are at most $N^C$.

The proof of Theorem 1 has two parts. A test on small lists of vectors recovers the invisible $E$-hyperplanes inside $k$-hyperplanes. For the determinant step, an action of a determinant-one diagonal group with large prime-power entries forces the action of the full diagonal group with the same entries. This prevents a large unknown multiplicative parameter from blocking witness recovery.

The results are sufficient cases towards [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/abs/2306.03135). They give no guarantee for an arbitrary irreducible group or for an arbitrary rigid pair.

## 1. What ordinary TI can test

Use an ordered system of finite-dimensional spaces, linear and bilinear maps, and vector markings. In particular pin covectors by exposing the dual action through evaluation into a fixed line. Pin an image modulo a subspace when the subspace and its prescribed target are required to match, by exposing the inclusion and the quotient. A full matrix may be prescribed by its columns.

For clarity, polynomially many such data reduce to one ordinary TI pair. Index all spaces and map occurrences. On the coordinate algebra of the index set include coordinatewise multiplication, a basis shift and the first basis vector. This pins the algebra pointwise. Project the direct sum of the spaces by this algebra via their indices. For each arity and each input or output position take a direct sum of copies indexed by occurrences, equipped with the corresponding projections. A linear map adds the copies into the original space sum by their tautological identifications. This forces each occurrence copy to carry the correct transformation. Combine all maps of each arity into a single map on the occurrence sums, with zero mixed terms. Vectors need just the output position. This gives constantly many tensors of order at most three with polynomial dimensions, so [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135) applies. Auxiliary choices are always imposed together with the original tensor.

## 2. Recovering the field from hyperplanes

Try all integer factorizations $\dim_k V=md$ with $m\geq d+5$. For this section assume the two inclusions really hold for the trial. Later we check the output on every trial. If the trial fails any required construction we discard it.

### 2.1 Recognizing independence from an unknown span

Given a list $C$ of at most $d+2$ vectors, put $D=\operatorname{span}_E C$ for the proof. Its codimension over $E$ is at least two. We can test $x\notin D$ without knowing $E$. For each vector $u$ of a fixed $k$-basis of $V$, ask if an element of $H$ fixing $C$ pointwise can send $x$ to $x+a u$ for at least one $a\in k^\times$. Require success for every $u$.

If $x\in D$, every such map preserves $D$, and the test fails for some $u$ outside $D$. If $x\notin D$, at most one $a$ puts the proposed image in $D$. There is another choice since $q>2$. The subgroup of $\mathrm{SL}_m(E)$ fixing $D$ pointwise is transitive on its complement. Extend a basis of $D$ by the designated vector at either end, complete bases and adjust the determinant by rescaling an unused basis vector. This proves the test. We can find a vector outside $D$ among the $k$-basis vectors. Once we have such a $y_0$, we get a spanning list outside $D$ by including $y_0$, each basis vector outside $D$, and $y_0+u$ for each basis vector $u$ inside $D$.

### 2.2 A linear dependency test

Fix a nonzero $k$-covector $\lambda$. There is a unique $E$-linear covector $L$ with $\lambda=\operatorname{Tr}_{E/k}\circ L$. Indeed the trace pairing is nondegenerate since the extension is separable, and one can apply it in each $E$-basis coordinate. The map $L$ is onto. We will recover $\ker L$ using just $\lambda$.

Let $C=(c_1,\ldots,c_r)$ be any $k$-independent list with $r\le d+1$, and let $D_0=\operatorname{span}_k C$. Choose $x$ outside $\operatorname{span}_E C$ and a $k$-spanning list of $y$ outside $\operatorname{span}_E(C,x)$ by Section 2.1. For each such $y$ compute
$$
 F_y=\{s\in D_0:\exists F\in H,\ F|_{D_0}=1,\ F y=y,
 \ \lambda F=\lambda,\ F x=x+s\}.
$$
This is an additive subgroup of $D_0$, possibly viewed over the prime field. The maps in the definition form a subgroup on allowing all $s\in D_0$, and composition adds their shifts. Prescribe prefixes of the $k$-coordinates of $s$ by pinning the image of $x$ modulo the remaining coordinate tail in $D_0$. That tail is fixed pointwise. Along the zero prefix try all $q$ next coordinates and complete each passing choice greedily by further TI tests. The completed shifts generate $F_y$ additively by successively subtracting representatives. Thus its prime-field basis is computable by linear algebra.

We claim
$$
             \bigcap_y F_y=D_0\cap\ker L .                         \tag{1}
$$
If $L(s)=0$, take an $E$-linear functional $\phi$ killing $C,y$ with $\phi(x)=1$, possible by the choice of $x,y$. The map $1+s\phi$ has determinant one because $\phi(s)=0$. It fixes $C,y$, preserves $\lambda$ and sends $x$ to $x+s$.

Conversely, for a witnessing $F$ with field automorphism $\sigma$, the identity $\lambda F=\lambda$ implies $LF=\sigma L$. Indeed $\sigma^{-1}LF$ is $E$-linear and gives the same trace. Therefore $\sigma$ fixes $L(y)$ and $L(s)$, and
$$
              \sigma L(x)=L(x)+L(s).
$$
If $L(s)\ne0$, the characteristic $p$ divides the order of $\sigma$, by iteration. In the cyclic Galois group every such $\sigma$ has the unique subgroup of order $p$ in its generated subgroup. Consequently all the values $L(y)$, even though different $y$ may use different witnesses, lie in the same proper subfield fixed by that subgroup. This contradicts the spanning property and surjectivity of $L$. If $p$ does not divide $d$, even one such $\sigma$ is impossible. This proves (1).

Process a $k$-basis of $V$ in order, keeping those basis vectors already chosen with independent $L$-values. To test the next basis vector append it to that list and compute (1). The list before appending has length at most $d$. A dependence gives the unique expression for the new value in the previous values, and hence a kernel vector with coefficient one at this new position. Otherwise add the vector to the list. By induction the resulting kernel vectors form a basis of $\ker L$. All prime-field intersections in (1) can be converted to $k$-spans since the answer is a $k$-space.

### 2.3 From the kernels to scalar multiplication

Compute these kernels for every member of a $k$-basis of $V^*$ and every pairwise sum of distinct members. Solve the linear equations on $T\in\operatorname{End}_k V$ requiring $T$ to preserve each kernel. The answer is exactly the field $E$ of scalar operators.

Indeed the annihilator of $\ker L$ in $V^*$ is the $E$-line of $\lambda$, where $a\lambda$ denotes $v\mapsto\lambda(av)$. This follows from the trace pairing. Thus $T^*$ sends each dual basis element to a scalar multiple over $E$ of itself. The multipliers coincide on two $E$-independent basis elements by testing their sum. Two dependent elements can be joined through a third independent of each, since $m\ge 2$. Hence the multiplier is common, proving the assertion by $k$-linearity and duality. Every scalar preserves the kernels.

## 3. Certifying both inclusions and aligning the two fields

Verify that a candidate algebra is a field of degree $d$ containing the base scalars, for example by checking commutativity, identity and the radical and simple factors by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495). This algorithm is deterministic in fixed characteristic. Select an $E$-basis of $V$ by extending spans.

Test the lower inclusion by pinning the elementary additions between distinct $E$-coordinates with coefficients in a prime-field basis of $E$. They generate all elementary additions by multiplication and all of $\mathrm{SL}_m(E)$ by elimination. Once these tests pass, for every $a$ in a $k$-basis of $E$ ask if a source automorphism can send $(e_1,a e_1)$ to $(e_1,e_2)$, using the chosen $E$-basis. Require **negative** answers. The lower group is transitive on independent ordered pairs for $m\ge3$ by basis completion and determinant adjustment. Thus every $F\in H$ takes $e_1,a e_1$ to dependent vectors. Precomposition by the lower group gives the same assertion starting at every nonzero $v$, and linearity extends it to all $a$.

Consequently $F a F^{-1}$ preserves every $E$-line, for every scalar operator $a$. Any $k$-linear operator preserving every $E$-line is scalar over $E$ by the independent-pair and sum argument of Section 2.3 applied to arbitrary nonzero vectors. Conjugation by $F$ therefore normalizes the scalar field and $F$ is semilinear. Conversely this upper inclusion plainly implies all the negative answers. These tests certify the field even when the hypotheses of the discovery procedure were unknown.

First test ordinary TI and return the empty set if it fails. In a feasible comparison perform the field recovery at both ends. The same trial works at the target by transporting the hidden field through any actual comparison. Moreover every actual comparison aligns the certified fields. Indeed $H/\mathrm{SL}_m(E)$ is an extension of an abelian group by a cyclic group, whereas $\mathrm{SL}_m(E)$ is perfect for $m\ge3$. Each elementary addition is a commutator using a third coordinate. Hence the second derived subgroup of $H$ equals $\mathrm{SL}_m(E)$. Its $k$-linear centralizer algebra is precisely $E$. Commuting with the elementary additions implies commuting with all off-diagonal matrix units with arbitrary $E$-coefficients and then their products, which generate the full matrix algebra over $E$. The centralizer is intrinsic, giving the desired alignment.

List the $d$ possible field identifications over $k$. For instance choose a field generator by summing elements of degrees equal to the distinct maximal prime powers dividing $d$. Each can be chosen outside the maximal proper subfield of the corresponding prime-power subfield, using kernels of Frobenius powers. A sum of elements of coprime degrees generates their compositum. If a Frobenius power fixes the sum, its differences on the two summands are opposite and in the base field. Iterating by each of the two coprime degrees forces that difference to vanish. Induct, with the degree-one case immediate. Find all roots of the minimal polynomial in the other field by factoring, or decompose the base extension of the polynomial quotient there into fields by the same finite-algebra algorithm, identifying each factor via the target field. Each identification and the two chosen bases give a $k$-linear map $P:V\to V'$.

Within one such branch the label map is $P M$ for an $E$-linear invertible $M$. We can replace $M$ by
$$
                D(t)=\operatorname{diag}(1,\ldots,1,t),
                \qquad t=\det_E M,                               \tag{2}
$$
without changing **any** of the three $k$-determinants. In fact the needed right correction has $E$-determinant one. Every element of the perfect lower group has a lift to an actual source automorphism with all determinants one. Write it as a product of commutators in the lower group and take the commutators of arbitrary lifts. The following section controls the unknown parameter $t$.

## 4. A diagonal group forced by the other two dimensions

**Lemma.** Suppose $H$ contains $\mathrm{SL}_m(E)$ on $V=E^m$, and $2^{m/3}>w$. Let $\ell$ be any prime dividing $|E^\times|$ with $\ell>\max(q,m,w^2)$. Let $C$ be the full $\ell$-primary subgroup of $E^\times$. Every diagonal matrix with entries in $C$ lifts to an actual source automorphism with all three $k$-determinants one.

**Proof.** Consider
$$
 T=\{(t_1,\ldots,t_m)\in C^m \mid \prod_i t_i=1\}.
$$
We first lift this group to simultaneous linear actions on $X,Y$ in such a way that permutations of the coordinates preserve the resulting weight multisets. Individual unrelated lifts would be insufficient.

### 4.1 Lifting the group

Let $W=X\oplus Y$ and let
$$
 R=\{(b,c)\in\operatorname{End}_k X\times\operatorname{End}_k Y:
                 cA(v)=A(v)b\text{ for all }v\}.
$$
This is a unital algebra acting faithfully on $W$. The kernel of projection from the actual automorphisms to $H$ is $R^\times$, and all actual automorphisms normalize $R$ by conjugation on the two matrix modes. Write $J=\operatorname{rad}R$. By the [Wedderburn–Malcev theorem](https://arxiv.org/abs/1609.05812) there is a semisimple complement
$$
 S\simeq R/J=\prod_i M_{a_i}(K_i)
$$
and all such complements are conjugate by $1+J$. This applies since finite fields are perfect. In particular every element of $H$ has a lift normalizing $S$, by correcting its lift in the kernel.

The action on the center of $R/J$ factors through $H$, since kernel units act by inner automorphisms. Its restriction to $T$ is trivial. The number of factors and all extension degrees are at most $w^2$, so neither permutation of the factors nor an automorphism of any $K_i/k$ can have order $\ell$. Hence a lift of an element of $T$ normalizing $S$ acts on each factor by an inner automorphism. This last fact follows by applying the transported first column of matrix units to a nonzero vector in the image of the transported first diagonal unit. The resulting basis implements the automorphism since the center is fixed. Correct by a unit of $S$ so the lift centralizes $S$.

Let $L$ consist of all the lifts above $T$ centralizing $S$, with the label component retained. For each factor take the first diagonal matrix unit $e_i$ and write $r_i=\dim_{K_i}e_iW$, positive by faithfulness and at most $w$. A member of $L$ has a well-defined determinant $\delta_i$ over $K_i$ on $e_iW$. The kernel of $L\to T$ consists of units centralizing $S$ in $R$. Modulo $J$ each is a central unit, so its $\delta_i$ is an $r_i$-th power. Indeed the remaining factor in $1+J$ is unipotent. Conversely all independent $r_i$-th powers occur by the central units of $S$.

The subgroup $L_1\le L$ defined by all $\delta_i=1$ still surjects onto $T$. The obstruction homomorphism from $L$ to $\prod_i K_i^\times/(K_i^\times)^{r_i}$ factors through $T$, hence is trivial since the exponents are prime to $\ell$. Correct all determinants by the central units just described. The kernel of $L_1\to T$ has order prime to $\ell$, because it maps into a product of groups of $r_i$-th roots of unity with remaining kernel in the characteristic-$p$ group $1+J$. Thus a Sylow $\ell$-subgroup of $L_1$ maps isomorphically onto $T$. Fix its inverse section.

All permutations of the $m$ label coordinates are implemented on $T$ by monomial elements of $\mathrm{SL}_m(E)$, correcting the sign with a diagonal entry. Lift any such element to an actual automorphism normalizing $S$. It normalizes $L_1$ too. It permutes the simple factors, and the determinant-one condition is unchanged by the induced field isomorphism and by a change of primitive idempotent inside a factor. The latter follows from conjugation by a unit of that factor, which commutes with the elements of $L$. The lifted permutation takes the chosen Sylow subgroup to another Sylow subgroup of $L_1$. Conjugating back by an element of $L_1$ does not change the permutation action on $T$, since $T$ is abelian. We have proved that the lifted action of $T$ on $W$, separately on $X$ and $Y$, is intertwined with every permutation of its coordinates.

### 4.2 Extending the characters

Extend scalars from $k$ to $E$. The chosen $T$-action splits into simultaneous eigenspaces, because its order is prime to the characteristic and its exponent $s=|C|$ divides $|E^\times|$. Characters of $T$ are exponent vectors in
$$
 (\mathbb Z/s)^m /\langle(1,\ldots,1)\rangle.
$$
For any occurring character on $W$, the orbit under the symmetric group has size at most $w$. Its size is the ordinary number of permutations of the multiset of exponents. Indeed a permutation preserving a vector up to an additive constant must preserve it exactly by summing the coordinates and using $\gcd(m,s)=1$.

Some exponent occurs more than $2m/3$ times. Otherwise a union of equal-value classes has size $b$ between $m/3$ and $2m/3$. Take a single class in this range if possible, or accumulate classes smaller than $m/3$ up to the lower threshold. The number of permutations would be at least $\binom{m}{b}\ge 2^{m/3}$, by replacing $b$ with $\min(b,m-b)$ and using the product formula. This contradicts the dimension bound.

Choose the unique representative of each occurring character with this majority exponent zero. This defines an extension of the character to $C^m$. On $V\otimes_k E$ the weights are $q^j$ times coordinate vectors for $0\le j<d$, with their evident extensions. The bilinear evaluation $V\times X\to Y$ is equivariant for $T$. A nonzero product from an $X$-weight to a $Y$-weight thus adds a single coordinate weight. Adding it to the chosen representative on $X$ changes at most one zero. The result is already the chosen representative on $Y$. Indeed it has more than $2m/3-1$ zeros, while any other shift of the chosen representative on $Y$ would have fewer than $m/3$ zeros. Here $m\ge3$. Hence the evaluation is still equivariant after extension to $C^m$.

The enlarged actions descend to $k$. Frobenius permutes the weight spaces by multiplying exponents by $q$, and this multiplication preserves the normalization since $q$ is invertible modulo $s$. Thus each enlarged action commutes with the semilinear Frobenius on the scalar extension. Its matrix therefore has entries in $k$ in a $k$-basis. On $V$ it is exactly the indicated diagonal action over $E$. All three determinants are one, since they have $\ell$-power order in $k^\times$. This proves the lemma.

## 5. Finding a representative by ordinary TI

Let $B_0$ be a polynomial cutoff at least $\max(q,m,w^2)$, enlarged if necessary to $N^C$ in the smooth-order alternative of Theorem 2. Write
$$
             q^d-1=a b
$$
with all prime factors of $a$ at most $B_0$ and all those of $b$ larger. Trial division up to $B_0$ computes $a,b$ and the factorization of $a$. We never factor $b$. If $b=1$ no dimension condition is needed. Otherwise the lemma applies to every prime of $b$ under the stated hypotheses. For Theorem 1, when $2^{m/3}\le w$ we have $d<m\le3\log_2 w$, so $q^d$ is polynomial in $N$ for fixed $q$, and we can increase $B_0$ to cover it.

Let $t_a,t_b$ be the parts of $t$ of orders dividing $a,b$ respectively. They are powers of $t$ with exponents given by the Chinese remainder theorem. By the lemma above, replacing $D(t)$ by $D(t_a)$ in any feasible comparison preserves all three determinants, by a source correction with label map $D(t_b^{-1})$. Existence suffices here. No implementation of the lifted diagonal action is required.

For each field identification from Section 3 enforce $f=P D(t)$, retaining $t$ as an unknown multiplier on the last $E$-coordinate. Put identity links on the other coordinates, and a copy of the regular $E$-module linked to the last coordinate in the chosen bases, using $P$ at the target. Pin the scalar space $E$ pointwise and include its action on the module. This forces multiplication by some $t\in E^\times$. Any requirement $t^j=u$ with known $u$ and nonnegative integer $j$ of polynomial bit length is a TI test. Repeated squaring and multiplication on new copies of the module force the successive powers as actions by surjectivity of field multiplication. Pin $1$ to $u$ in the last copy. Zero exponent is decided directly.

First test feasibility of the branch. For a nonempty branch determine one feasible value of $t_a$ and generators of the possible ratios. Here are details avoiding any discrete logarithm with a large prime factor. Take a chain
$$
       1=a_0\mid a_1\mid\cdots\mid a_s=a
$$
with prime successive ratios at most $B_0$. At stage $i$ determine the value $z_i=t_a^{a/a_i}$. Given $z_{i-1}$, try every root in $E$ of $T^{a_i/a_{i-1}}-z_{i-1}$, testing the displayed power equation as above. Roots can be found by the finite-algebra decomposition of the squarefree polynomial quotient over $E$ in fixed characteristic, retaining its field factors of degree one over $E$. Each successful prefix can be completed greedily. This gives a concrete feasible smooth value $t_a$ in the cross case.

For the self-comparison with $P=1$, the feasible parameters are a subgroup of $E^\times$. Along the identity prefix complete every successful next value and keep the final smooth values. They generate the smooth projection by successively dividing out representatives at each step of the chain. Each smooth value itself is feasible by the correction just proved. This computation is shared by all cross branches. Within any nonempty branch the feasible parameters are a translate of that same self subgroup, by composing comparisons.

## 6. Recovering the determinants of the two matrix modes

For each retained smooth parameter use the concrete $f=P D(t_a)$, including the self generators and identity with $P=1$. The linear space
$$
 M_f=\{(g,h):h A(v)=B(fv)g\quad(v\in V)\}
$$
is $P_0R$ for an unknown invertible pair $P_0$, by feasibility. With $J=\operatorname{rad}R$, the right module $M_f/M_fJ$ is regular over $R/J$. For each matrix factor $M_{a_i}(K_i)$ take a $K_i$-basis $u_1,\ldots,u_{a_i}$ of the first diagonal unit image. Then $\sum_j u_j e_{1j}$ generates the component by the matrix unit relations. Sum these elements and lift to $P_1\in M_f$. From $M_f=P_1R+M_fJ$ and nilpotence we get $M_f=P_1R$, so $P_1$ is invertible. Use the explicit algebra algorithms from Section 3.

The identity label kernel $R^\times$ contributes the subgroup generated by
$$
       (1,z^{b_i},z^{c_i})\qquad (z\in k^\times)
$$
where $b_i,c_i$ are the multiplicities of the simple column module on $X,Y$. They are computed by summing the dimensions over $K_i$ of first diagonal unit images on the radical layers. Determinants multiply along the filtration, and on a simple column the determinant is the norm of the field determinant by elementary matrices and diagonals. The finite-field norm is onto and quotient units lift through the radical. To realize $z$, choose a field norm preimage on the first diagonal entry and lift the resulting quotient unit. Such preimages can be found deterministically. For each prime $r\mid q-1$ take the full $r$-part of $|K_i^\times|$ by trial division. Starting from a primitive $r$-th root in $k$, extract successive $r$-th roots in $K_i$ up to that part, using the factoring method in Section 5. By cyclicity each required root exists and has the next order. The norm of this last element generates the $r$-part of $k^\times$. Enumerate its constant-size norm image and combine primes.

The triples from the identity kernel and one lift of each smooth self generator generate the entire determinant image on the diagonal self problem. Indeed all other smooth lifts differ from products of these by the kernel, and the nonsmooth parts were removed without changing determinants. Translate the image by the concrete cross witness in each feasible identification and take the union. Keeping products of the witnessing matrices during traversal of the constant-size determinant group gives witnesses for every reported triple. Sections 3 and 5 show that every original triple occurs. All constructed witnesses satisfy the original tensor equation. This proves both theorems.

## 7. Examples and a semilinear ambiguity

For $V=Y=E^m$, $X=E$ take the $k$-bilinear map $A(v)x=xv$. Its label group is exactly $\Gamma\mathrm L_m(E)$. Indeed
$$
 h(xv)=g(x)f(v)
$$
forces $h(v)=c f(v)$ with $c=g(1)\ne0$. Thus $f(xv)=\sigma(x)f(v)$ for $\sigma(x)=g(x)/c$. Applying this twice forces multiplicativity of $\sigma$, and $k$-linearity and $\sigma(1)=1$ force a field automorphism over $k$. Conversely every such semilinear action extends with arbitrary $c$. The determinant triples are
$$
                 (z,\epsilon u,z u^m)
$$
where $z,u$ vary independently in $k^\times$ and $\epsilon$ varies over the $k$-determinants of the field automorphisms of $E$. Indeed $u$ is the norm of $c$ and the determinant of $f$ can be varied freely at fixed $\sigma$ by an $E$-diagonal entry. The hypotheses survive arbitrary independent basis changes. For $q=3$, $d=23$ and $m=32$ the lemma is nonvacuous even at its displayed cutoff. Here $w=759$, and $3^{23}-1=2\cdot47\cdot1001523179$ with the last factor prime, verifiable by trial division up to $31646$.

For an example of the extra pins in (1), take $E=\mathbb F_3[t]/(t^3-t-1)$ and $L$ the first coordinate. Put $C=(e_1)$, $x=t e_1+e_2$ and $y=e_3$. Entrywise cubing fixes $C,y$ and $\lambda=\operatorname{Tr}L$ and sends $x$ to $x+e_1$. Thus a single test could admit a shift whose $L$-value is one. Replacing $y$ by $t e_1+e_3$ forces the field automorphism of any witness to fix $t$, excluding this shift. The spanning list in Section 2 obtains the requisite exclusion without knowing $t$.

## 8. Removing the upper inclusion from Theorem 1

**Theorem 3.** For the recognition and determinant conclusions in Theorem 1 it suffices that $H$ contain $\mathrm{SL}_m(E)$ for some hidden field $E$ with $m\geq d+5$. The field returned can be a subfield of the original one. In particular a group strictly larger than its original semilinear normalizer need not be excluded.

Here is an elementary overgroup argument. In an $E$-basis of $V$ use blocks of size $d$ over $k$. For distinct indices $i,j$ and $B\in\operatorname{End}_k E$, write $e_{ij}(B)$ for the block matrix supported only at $(i,j)$ with that entry. Let
$$
 D=\{B:1+e_{12}(B)\in H\}.
$$
The definition is independent of the chosen ordered pair by conjugation with signed permutation matrices of determinant one and inversion to remove signs. Addition follows from multiplication of shears at the same position. Products follow from the commutator at positions $(i,j)$ and $(j,l)$ for three distinct indices. Thus $D$ is a unital $k$-algebra containing all of $E$ acting by multiplication.

This algebra acts irreducibly on $E$ since it contains the field. Its centralizer $F$ lies in $E$ and is a subfield. Moreover $D=\operatorname{End}_F E$. Indeed its radical kills the faithful simple module by nilpotence, and the semisimple algebra must be a single matrix algebra over a finite field. On its simple column module the commuting endomorphisms are precisely that field and all linear endomorphisms over it belong to the matrix algebra.

Consequently $H$ contains $\mathrm{SL}_{m[E:F]}(F)$. All elementary additions between coordinates in different blocks are present. Those inside a block are commutators through another block.

To see that $H$ normalizes this larger special-linear group, take any $g\in H$ and any elementary addition in the indicated $F$-basis. Its conjugate is $1+M$ where $M^2=0$ and $\operatorname{rank}_k M\leq d$. The $E$-span of the image has dimension at most $d$, so a further conjugation by the original $\mathrm{SL}_m(E)$ places the image inside the first $d$ blocks. This conjugation is $F$-linear. We show that all entries of the resulting $M$ in $k$-linear block notation belong to $D$.

For every $i\le d$ and any column $j$, choose different $l,t>d$ both distinct from $j$. Write $e_{ab}=e_{ab}(1)$ with entry the identity of $E$. Since $e_{jl}M=0$, taking the commutator in the convention $aba^{-1}b^{-1}$ gives
$$
 [1+M,1+e_{jl}]=1+Me_{jl}.
$$
Since $(Me_{jl})e_{ti}=0$, a second commutator gives
$$
 [1+e_{ti},1+Me_{jl}]=1+e_{tl}(M_{ij}).
$$
Thus every block in the first $d$ rows belongs to $D$, and the others vanish. Undoing the additional conjugation, the original conjugated elementary addition is $F$-linear. It still has determinant one over $F$ since its difference from the identity squares to zero. Hence conjugation by $g$ preserves the larger special-linear group, by generation and finiteness. It therefore preserves the centralizer field $F$, which proves the upper semilinear inclusion over $F$.

The dimension over $F$ has only increased and its degree over $k$ has only decreased, so the same dimension hypothesis holds. The trial in Theorem 1 for this subfield succeeds. Conversely any certified trial already supplies the required lower inclusion. No classification of finite simple groups is used in this overgroup argument.

## 9. Counting all comparisons in the two theorems

The same procedure gives exact multiplicities. In the self problem let $r$ be the number of feasible field automorphisms in Section 5. They index cosets of the field-linear subgroup. In the identity field branch the quotient of that subgroup by the special-linear group is its group of feasible field determinants. Its order equals $b$ times the product of the numbers of successful next smooth values along the identity chain of Section 5. Indeed the entire subgroup of order $b$ lifts by Section 4. At each stage the next power-map values index cosets of the next kernel in the smooth projection. All counts here are of distinct allowed values.

Thus multiply that determinant order by $r$, by $|\mathrm{SL}_m(E)|$ and by $q^{\dim_k J}\prod_i |\mathrm{GL}_{a_i}(K_i)|$ from Section 6. The result is the order of the full ordinary source group. A nonempty cross comparison set is a translate, and the joint determinant map on the source is a homomorphism. Divide the order by the number of achieved triples for the common positive multiplicity.
