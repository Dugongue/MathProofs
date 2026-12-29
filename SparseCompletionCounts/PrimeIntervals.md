# Recovering polynomial identities of point counts in one interval of primes

Fix finitely many separated schemes $Y_i$ of finite type over $\mathbb Z$. Put
$$
 v(q)=(q,\#Y_1(\mathbb F_q),\ldots,\#Y_m(\mathbb F_q)).
$$
Fix a degree bound $D$. Polynomials below have complex coefficients and total degree at most $D$. Let $\mathcal I_D$ be the vector space of such polynomials $P$ for which $P(v(p))=0$ at all sufficiently large primes.

**Theorem 1 (unconditional).** There are $\delta,c>0$ such that for all sufficiently large $X$ and $X^{1-\delta}\le H\le X$, the following is true. Delete any fewer than $cH/\log X$ primes from $(X,X+H]$. Vanishing on the remaining prime samples is equivalent to membership in $\mathcal I_D$. Every member of $\mathcal I_D$ vanishes also at $v(p^a)$ for **every** $a\ge1$ outside a fixed finite set of primes.

**Theorem 2 (conditional on the trace estimate below).** The same assertions hold for
$$
 \sqrt X(\log X)^C\le H\le X
$$
with a constant $C$ depending on the finite input. Moreover the samples have uniform upper and lower squared norm bounds after a change of basis specified in Section 3. These bounds persist after the deletions. If the trace estimate has logarithmic loss two throughout, one can take $H\ge C_0\sqrt X(\log X)^2$ for a sufficiently large constant $C_0$.

In particular the relations are determined simultaneously, even when a proposed polynomial is chosen after seeing the interval. Theorems about one fixed linear combination at a time do not by themselves give this uniformity. The normalization matters even for the two functions $1,p$, as the combination $p-X$ illustrates.

## 1. From counts to traces

We use arithmetic Frobenius and write $\chi$ for the 2-adic cyclotomic character, taking value $p$ at an unramified prime $p\ne2$. Each coordinate, and therefore each monomial in the coordinates, is a finite integral linear combination of traces of continuous finite-dimensional $\mathbb Q_2$ representations of the absolute Galois group of $\mathbb Q$, unramified outside a fixed finite set. The representations can be taken pure of nonnegative integral weights $w$, with integral Frobenius traces and all eigenvalues of complex absolute value $p^{w/2}$. At $q=p^a$ use the very same combinations on the $a$th powers of Frobenius.

Here are details of these standard inputs. Pass to reduced generic fibers and use the smooth projective generators in [Bittner's presentation](https://arxiv.org/abs/math/0111062). The finite scissor decompositions and isomorphisms used in an equality spread out after excluding finitely many primes. Nilpotents do not affect field points, and pieces with empty generic fiber disappear after this exclusion. For smooth projective models use smooth proper base change, the trace formula and [Deligne's purity theorem](https://jmilne.org/math/Documents/DeligneWeilI.pdf). Take the **duals** of ordinary cohomology representations so arithmetic Frobenius has the geometric Frobenius eigenvalues. The individual cohomological characteristic polynomials have integer coefficients. Products use tensor products, and the coordinate $q$ uses $\chi$. Semisimplification preserves all the character values used here.

One consequence is that prime relations persist on all powers. Indeed a basis for eventual relations can be taken rational. The rows of evaluations on monomials are integral, and their rational spans on tails stabilize in finite dimension. Each rational relation, after clearing denominators, gives a virtual continuous character vanishing on a dense set of conjugacy classes by Chebotarev. It vanishes identically and therefore on every Frobenius power at the good primes. A finite basis works for all the complex combinations.

## 2. Exact sampling without analytic conjectures

Choose a basis of the stabilized row span made of evaluations at sufficiently large good primes. Some square minor is a nonzero integer. Choose $b$ large enough that this determinant remains nonzero modulo $2^b$. The representations from Section 1 have invariant lattices, since compactness bounds the orbit of a lattice and one can take its span. Reduce these lattices modulo $2^b$. The composite finite image cuts out a single finite Galois extension. Each selected prime specifies a conjugacy class in its group, and every replacement by a good prime in the same class preserves the evaluation row modulo $2^b$.

For every selected class the number of primes in that class in $(X,X+H]$ is asymptotic to its positive density times $H/\log X$, uniformly for $X^{1-\delta}\le H\le X$ and sufficiently small fixed $\delta>0$. Use the modulus-one case of [Thorner, Theorem 1.1](https://arxiv.org/abs/1405.5486), taking $\delta<1/2$ also, so higher prime powers are negligible. Reducing $c$ if necessary, the deletions leave a replacement for every row, with distinct primes. The minor is still nonzero. The rows lie in the stabilized span and therefore span it. This proves Theorem 1. The exponent furnished by this argument can depend very poorly on the input.

## 3. The analytic input and a basis adapted to the interval

The additional hypothesis needed below concerns only a finite list of actual representations. For each semisimplified tensor product $R$ of weight $w$ used below, including the trivial representation, assume
$$
 \sum_{p\le x}^{*}\operatorname{tr} R(\mathrm{Frob}_p)\log p
 =
 m_R\frac{x^{\lfloor w/2\rfloor+1}}{\lfloor w/2\rfloor+1}
 +O_R\!\left(x^{(w+1)/2}(\log x)^{b_R}\right).
 \tag{1}
$$
The star omits the fixed bad set, and $m_R$ denotes the multiplicity of $\chi^{\lfloor w/2\rfloor}$. At odd weight this main term is within the error.

This is the specialization at $\theta=w/2$ of the trace assertion in the anonymous project *gln*, [square-root cancellation statements](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/SquareRootCancellation/Statement.lean), with the comparison argument in [SquareRootCancellation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Comparison/SquareRootCancellation.lean). In that argument the displayed intermediate bound uses a squared logarithm. To apply the stated trace condition, set the integer sequence to zero on omitted primes. Purity gives its required size bound, and semisimplification gives the required cyclotomic multiplicity. We treat (1) as an input. We do not use a general class-function cancellation assertion or certify the upstream arguments.

Include the trivial representation in the list of pure systems in Section 1. In parity $\epsilon\in\{0,1\}$ replace a weight $2a+\epsilon$ system $R$ by
$$
 U=R\otimes\chi^{-a}.
$$
Choose a rational basis for the span of these normalized semisimple representation classes within each parity, drawn from the normalized list itself. Work in the rationalized Grothendieck group of representations. Write $U_i$, $R_i$, $a_i$, $\epsilon_i$ for the selected data and
$$
 u_i(p)=p^{-a_i}\operatorname{tr} R_i(\mathrm{Frob}_p).
$$
Only pairs $R_i\otimes R_j$ before normalization, and the trivial system, need (1).

Let $A$ be the largest $a$ occurring before the basis selection. For each admissible $X,H$ put $t_p=(p-X)/H$ and use the functions
$$
 f_{i,k}(p)=X^{-\epsilon_i/2}u_i(p)t_p^k,\quad 0\le k\le A.
$$
Each polynomial evaluation in the problem is a linear combination of these functions. Indeed it is a sum of polynomials in $p$ of degree at most $A$ times the $u_i(p)$, and one changes variables from $p$ to $X+Ht$. The family can span a larger space than the original evaluations.

**Precise bound.** For constants $0<c_1<c_2$ depending only on the fixed data, for every complex coefficient array $z$ and the remaining set $\mathcal P$ of primes,
$$
 c_1\sum_{i,k}|z_{i,k}|^2
 \le \frac1H\sum_{p\in\mathcal P}\log p
       \left|\sum_{i,k} z_{i,k} f_{i,k}(p)\right|^2
 \le c_2\sum_{i,k}|z_{i,k}|^2.
 \tag{2}
$$

## 4. Proof of the bound

First $U_i^\vee\simeq U_i\otimes\chi^{-\epsilon_i}$. Indeed the Frobenius eigenvalues are pure of weight $\epsilon_i$ and the traces are rational. Inverting eigenvalues therefore gives the same trace as dividing by $p^{\epsilon_i}$, by complex conjugation. Chebotarev and the character criterion for semisimple representations give the assertion.

For $\epsilon_i=\epsilon_j=\epsilon$ the multiplicity in (1) for $R_i\otimes R_j$ equals
$$
 M_{ij}=\dim_{\mathbb Q_2}\operatorname{Hom}_{G_{\mathbb Q}}(U_i,U_j).
$$
Here tensor products of semisimple representations in characteristic zero are semisimple. Indeed the Zariski closure on their direct sum acts faithfully and completely reducibly. Its connected unipotent radical has a fixed vector on each irreducible summand and by normality acts trivially there, so the identity component is reductive. Complete reducibility and averaging over the finite component group give the claim. Twisting the tensor product by $\chi^{-a_i-a_j-\epsilon}$ and applying the duality just proved now gives the formula. Each parity block of $M$ is positive definite. Decompose in the simple basis, where the Hom pairing has diagonal entries the positive dimensions of endomorphism division algebras. The rational multiplicity vectors chosen in Section 3 are independent also over the reals.

Set $B=\max b_R$, increasing it to zero if needed. For $Z_i(t)=\sum_k z_{i,k}t^k$, the middle expression of (2) before deletion is
$$
 \sum_{\epsilon=0,1}\int_0^1
 (1+tH/X)^\epsilon
 \sum_{\epsilon_i=\epsilon_j=\epsilon}
 M_{ij} Z_i(t)\overline{Z_j(t)}\,dt
 +O\!\left(\frac{\sqrt X(\log X)^B}{H}\sum_{i,k}|z_{i,k}|^2\right).
 \tag{3}
$$
To verify this entrywise, put $\theta=a_i+a_j+(\epsilon_i+\epsilon_j)/2$. Multiply the prime measure in (1) by
$$
 X^{-(\epsilon_i+\epsilon_j)/2} y^{-a_i-a_j}
 \left((y-X)/H\right)^{k+l}
$$
on the interval. Its multiplier has supremum and total variation $O(X^{-\theta})$, uniformly also when $H/X$ tends to zero. Integration by parts gives the stated error after division by $H$. For matching parities the main density is $M_{ij}y^\theta$, giving the integral. Otherwise the main term is absorbed by the error since $\lfloor\theta\rfloor+1=\theta+1/2$. The traces are real, so the products in this calculation give the complex Gram matrix.

The integrals are bounded above and below by fixed positive multiples of the coefficient norm squared. Use positive definiteness, $1\le1+tH/X\le2$, and equivalence of the coefficient and integral norms on polynomials of bounded degree. Take $C>B$, or a sufficiently large constant at exponent $B$. Finally every $f_{i,k}$ is uniformly bounded by purity, so the deletion costs at most a fixed multiple of $c\sum|z_{i,k}|^2$. This proves (2) for small enough $c$. If a polynomial vanishes on the retained samples, its coefficients in this expansion all vanish. Undo the invertible polynomial change of variable. The original expansion is then zero at every good prime. This proves Theorem 2.

## 5. Transfer to sparse matrix completions

Fix $d\ge2$. The [prescribed first difference construction](SparseJets.md) gives two binary partial matrices per $Y_i$ with at most four prescribed entries per row and column. For finite fields and for local rings of nilpotence length at most $d$ their rank-two completion counts agree within each pair whenever the counts are finite. At length $d+1$ over any finite chain ring with residue field of size $q$, subtracting the two counts gives
$$
 \Delta_i(q)=q^{u_i'}(q-1)^{v_i'}\#Y_i(\mathbb F_q)
$$
with fixed nonnegative exponents. These are positive normalizing factors for every $q\ge2$. One can work either with the normalized differences or with the raw differences and the coordinate $q$, increasing the degree bound when substituting the latter. For example an identity between any two fixed products of differences on enough primes in a single admissible interval holds over every residue extension at all good primes. This tests identities at the first potentially distinguishing level. It does not infer equality of higher lifts.

Conversely these pairs support every finite list of the sampling problems considered here, even when the earlier common counts reveal no distinction. Because the constants in both theorems are attached to a fixed finite list and degree, this argument gives no universal bound on the first usable interval across arbitrary schemes.

This is an informal proof. The exact sampling theorem uses classical inputs. Only the square-root window and quantitative conditioning assertion are conditional on (1).
