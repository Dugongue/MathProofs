# Integral induction with restricted roots of unity

Let $m\ge 1$, $E=\mathbb Q(\zeta_m)$ and $\mu_m=\langle\zeta_m\rangle$. For a finite group $Y$, let $D_E(Y)$ be the lattice of complex virtual characters taking values in $E$. This definition allows Schur indices greater than one. Put
$$
L_m(Y)=\sum_{H\le Y,\ \alpha:H\to\mu_m}
  \mathbb Z\,\operatorname{Ind}_H^Y\alpha.
$$
Every element of $L_m(Y)$ is represented virtually over $E$. Thus equality with $D_E(Y)$ also settles realizability over $E$. The restriction on the inducing lines matters, including when $m$ is odd.

We give an integral decomposition of the quotient for split groups with an abelian normal factor, a local test for Gaussian coefficients, and an infinite family of perfect groups carrying faithful nonreal examples. The arithmetic implication concerns multiplicative laws compatible with induction. The proofs are ordinary character arguments.

## 1. Two stabilizers

Suppose $G=A\rtimes X$ with $A$ abelian. Assume either
$$
\gcd(|A|,|X|)=1\qquad\text{or}\qquad \exp(A)\mid m.
$$
On the complex linear characters of $A$, take one $\lambda$ per joint orbit under $X$ and the Galois group over $E$. Write $\Omega$ for the Galois orbit of $\lambda$ alone and
$$
K=X_\lambda,\qquad S=X_\Omega.
$$
Then $K\triangleleft S$, since the Galois and $X$ actions commute. For a virtual character $V$ write $V_\lambda$ for the $K$-character on its $\lambda$-weight space, interpreted additively.

**Theorem 1.** The map $V\mapsto (V_\lambda)_\lambda$ identifies the following pair of lattices:
$$
\big(D_E(G), L_m(G)\big)
\ \simeq\
\bigoplus_\lambda
\left(D_E(K)^S,\ \operatorname{Res}^{S}_{K} L_m(S)\right).
$$
In particular membership in the induction lattice can be tested separately in each summand. The order of a class is the least common multiple of its component orders.

### The ambient lattice

We use semisimplicity over $\mathbb C$. The $X$-translates of $\lambda$ contribute the induced module from $A\rtimes K$ of $\lambda\otimes V_\lambda$, with $\lambda$ extended trivially on $K$. This follows by taking the direct sum of the distinct translates of the weight space. The same argument works for virtual characters. Galois conjugation transports the weights and their characters simultaneously, by the character idempotent formula. Hence the map is injective on $D_E(G)$.

If $\exp(A)\mid m$, all weights are $E$-valued and $S=K$. Otherwise, in the coprime case, automorphisms over $E$ on the roots of orders $|A|$ and $|X|$ can be prescribed independently. Indeed prescribe the two power exponents and exponent one modulo $m$. Their congruences agree on each common divisor, so the Chinese remainder theorem applies. In particular an automorphism fixing the $A$-roots can act by any permitted exponent on the $X$-roots. It follows that $V_\lambda$ is $E$-valued. An element of $S$ moves $\lambda$ to a Galois conjugate while the corresponding Galois action leaves $V_\lambda$ unchanged. Thus $V_\lambda$ is $S$-invariant.

Conversely, for $W\in D_E(K)^S$ choose one $\nu$ in each $S$-orbit in $\Omega$ and sum
$$
\operatorname{Ind}_{A\rtimes K}^{G}(\nu\otimes W)
$$
over those choices. The stabilizer in $X$ of every $\nu\in\Omega$ is $K$, and an element sending one member of $\Omega$ to another belongs to $S$. Thus this sum is independent of the choices, is Galois invariant, and has weight character $W$ in the selected component and zero in all others.

### The image of induction

First let $|A|$ and $|X|$ be coprime. Every subgroup of $G$ is conjugate to $B\rtimes Q$ with $B\le A$ and $Q\le X$. To see this, project the subgroup to $Q$ and let $B$ be its intersection with $A$. The resulting graph in $(A/B)\rtimes Q$ is a cocycle $z$. With additive notation, $u=|Q|^{-1}\sum_{q\in Q}z(q)$ satisfies $z(q)=u-qu$. Conjugation removes this graph.

Write a line on $B\rtimes Q$ as $\beta\otimes\psi$, where $\beta$ is $Q$-invariant and both characters have values in $\mu_m$. In its induction the $\lambda$-space consists of one line over each $xQ\in X/Q$ with
$$
\lambda(x b x^{-1})=\beta(b)\qquad (b\in B).
$$
Indeed the part over $xQ$ as an $A$-module is induced from the transported line on $xBx^{-1}$, so each extending weight occurs once. Equivalently apply the $\lambda$-projector to the coset vector represented by $x$. The surviving vectors transform under $K$ just as those of $\operatorname{Ind}_Q^X\psi$ on the selected cosets, since the projector commutes with $K$. The selection is $S$-stable because $\beta$ is $E$-valued. Each $S$-orbit of selected cosets gives the restriction to $K$ of a line induced to $S$ from $S\cap xQx^{-1}$. This proves the required inclusion.

For $\exp(A)\mid m$ we can allow arbitrary subgroups $H\le G$. Here $S=K$. First restrict an induced line to $A\rtimes K$. Decomposing the coset basis by orbits gives a sum of induced $\mu_m$-lines from subgroups $J\le A\rtimes K$. Twist each by the inverse of the extension of $\lambda$ trivial on $K$. This preserves the allowed line values and turns the desired weight into $A$-invariants. For a line $\alpha$ on $J$ these invariants vanish unless $\alpha$ is trivial on $J\cap A$. In the latter case they form the induction to $K$ of the descended line on the image of $J$ in $K$, by summing the transported coset vectors on each $A$-orbit. This proves the inclusion also in this case.

### Isolating a single component integrally

Let $N=\ker\lambda$, $D=\lambda^{-1}(\mu_m)$ and $d=|A/N|$. The orbit $\Omega$ consists exactly of the characters $\nu$ of $A$ with
$$
\ker\nu=N,\qquad \nu|_D=\lambda|_D.
$$
Indeed faithful characters on the cyclic quotient differ by exponents prime to $d$. The second test forces the exponent to be one modulo $\gcd(d,m)$, precisely the condition for an exponent extending to an automorphism fixing $E$. Both $N,D$ are $S$-stable and $\lambda|_D$ is $S$-invariant.

For each prime $\ell\mid d$ let $N_\ell/N$ be the subgroup of order $\ell$ in $A/N$. For $J$ a subset of these primes let $N_J$ be generated by $N$ and the corresponding $N_\ell$. All are $S$-stable. The indicator of $\Omega$ is the alternating sum, with signs $(-1)^{|J|}$, of the tests
$$
\nu|_D=\lambda|_D,\qquad \nu|_{N_J}=1.
$$
Inconsistent terms contribute zero. Each consistent term prescribes a single $S$-invariant $\mu_m$-line $\beta_J$ on $D N_J$.

Given $Q\le S$ and $\psi:Q\to\mu_m$, take the same alternating sum of
$$
\operatorname{Ind}_{(D N_J)\rtimes Q}^{A\rtimes S}(\beta_J\otimes\psi).
$$
At every weight $\nu$, either all cosets in $S/Q$ satisfy a given test or none do. This uses $S$-invariance of the prescribed line. The preceding coset description now shows that outside $\Omega$ each weight character vanishes, and at $\lambda$ the weight character is $\operatorname{Res}_K^S\operatorname{Ind}_Q^S\psi$. The description applies directly here even without coprimality because these particular subgroups are split. Finally induce to $G$. Distinct cosets of $S$ in $X$ give disjoint translates of $\Omega$, so there is no multiplicity factor at $\lambda$. This proves the opposite inclusion and the theorem.

## 2. A local criterion over the Gaussian field

Set $m=4$. We use Solomon's induction theorem in the form that the trivial character is an integral combination of permutation characters induced from quasi-elementary subgroups $C\rtimes P$, with $C$ cyclic of order prime to $p$ and $P$ a $p$-group. The prime varies. Equivalently one may combine the prime-local versions by Bézout.

**Theorem 2.** Suppose all Sylow subgroups of $Y$ are abelian. Assume also that for each prime $p$, every $p$-subgroup $P$ normalizing a cyclic subgroup $C$ of order prime to $p$ satisfies at least one of the following conditions:
* $C_P(C)$ is a direct summand of $P$.
* $p=2$ and $\exp(P)\mid 4$.

Under these hypotheses $D_{\mathbb Q(i)}(Y)=L_4(Y)$. The same holds for every subgroup of $Y$.

**Proof.** For any abelian $P$, Theorem 1 with $A=P$, $X=1$ gives $D_E(P)=L_m(P)$ at every $m$. In $C\rtimes P$ every Galois orbit on the characters of $C$ over $\mathbb Q(i)$ is $P$-stable. For $p=2$ the order of $C$ is odd. For odd $p$ the $p$-group acts trivially on the order-at-most-four subgroup of $C$ killed by four. In both cases the criterion on exponents in the proof of Theorem 1 applies, also on every cyclic quotient. Thus $S=P$. For a character of order $d$, $K$ is the centralizer in $P$ of the subgroup of $C$ of order $d$, because the same exponent describes the action on the quotient and on that subgroup.

If $K$ is a direct summand, projection onto it extends every character in $D_E(K)$ to one in $D_E(P)$. In the second case all linear characters of $K$ extend to $P$ over $\mathbb C$ and automatically take values in $\mu_4$ there. For extension, adjoin a generator at a time and take a root of the value on its first power lying in the preceding subgroup. Hence the restriction in Theorem 1 is surjective in each component.

Multiply Solomon's relation by the given $E$-valued character on $Y$ and use the projection formula and transitivity of induction. Each term belongs to $L_4(Y)$. The hypotheses are inherited by subgroups. $\square$

In particular the criterion holds when all odd Sylow subgroups are elementary abelian and the Sylow 2-subgroups are abelian of exponent dividing four. There is no rank bound.

## 3. Perfect groups with nonreal twists

For $q=2^f\ge4$, let $X=\operatorname{SL}_2(\mathbb F_q)$ act on the $q+1$ points of its projective line $I$. Put
$$
A=\{a\in(\mathbb Z/4)^I : \sum_{j\in I}a_j=0\},
\qquad G=A\rtimes X.
$$

**Corollary.** Every Gaussian-valued virtual character of $G$ is an integral combination of induced fourth-root lines. The group is perfect and has a faithful nonreal complex irreducible representation of dimension $q+1$ defined over $\mathbb Q(i)$.

To verify the local criterion on $X$, its Sylow 2-subgroups are elementary abelian by the upper triangular unipotent subgroup and $|X|=q(q^2-1)$. An odd $p$-subgroup different from the identity centralizes a central element of order $p$ in itself. Such an element has two distinct eigenlines over the algebraic closure, so its centralizer is abelian. Every nonidentity element of even order is an involution, since a matrix with distinct eigenvalues has odd order and the repeated eigenvalue must be one. If an odd $p$-subgroup normalizes a nontrivial cyclic group of odd order, it preserves the pair of eigenlines of a generator and therefore fixes both. It centralizes the generator. The same conclusion for a cyclic group of order two is immediate. Thus Theorem 2 applies to all subgroups of $X$. Now $\exp(A)=4$, so Theorem 1 has $S=K$ in each component of $G$ and gives the assertion.

The upper and lower elementary matrices generate $X$ by elimination. Each is a commutator using a diagonal matrix with diagonal entries $t,t^{-1}$ and $t^2\ne 1$, since conjugation multiplies the off-diagonal parameter by $t^{\pm2}$. The action on $I$ is faithful and doubly transitive, as fractional linear maps can be scaled to determinant one in this field and the scalar center is trivial. The coinvariants of $A$ under $X$ vanish. Indeed the differences $e_j-e_k$ for distinct indices generate, all have the same class, and the sum of two consecutive differences on three distinct indices is a third. Thus $G$ is perfect.

Use diagonal entries $i^{a_j}$ for $a\in A$ and the permutation matrices for $X$. The $A$-weights are distinct and permuted transitively, proving irreducibility. Faithfulness follows from the faithful permutation action and the coordinate weights. None of the inverse weights is an original weight, as can be tested on differences with a third index. Thus the representation is inequivalent to its complex conjugate.

## 4. Consequence for multiplicative comparisons

For each $H\le G$ suppose a comparison $\Delta_H$ on finite-dimensional $E[H]$-modules takes values in a common abelian group, multiplies on direct sums and satisfies $\Delta_G(\operatorname{Ind}_H^G W)=\Delta_H(W)$. If every $\mu_m$-line has trivial comparison on its subgroup, then $\Delta_G(V)^b=1$ whenever $b[V]\in L_m(G)$. Indeed characters detect equality in the representation group over $E$ by semisimplicity and scalar extension, and virtual subtraction becomes inversion.

For Gaussian coefficients the preceding corollary gives $b=1$ for every module in the family, including the nonreal examples. This applies in particular to normalized leading coefficients modulo diagonal $\mathbb Q(i)^\times$ whenever the direct-sum, induction and line comparisons hold. Vanishing of a central value alone gives no license to divide it. An application at a zero requires the stated laws for nonzero leading terms and the corresponding regulators. The theorem supplies the integral induction step, leaving those arithmetic inputs as hypotheses.

## Context

The orbit and stabilizer approach to descending sums is also used in the anonymous [Mackey obstruction argument for sums](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/MackeyObstruction/DescentOfSums.lean). That argument suggested the separation of weight orbits here. We use no automorphic theorem from that work. For the rational permutation problem see A. Bartel and T. Dokchitser, [Rational representations and permutation representations of finite groups](https://arxiv.org/abs/1405.6616), especially Proposition 3.1 on Solomon induction and Section 4 on cyclic normal Hall subgroups. Here the line values are restricted to $\mu_m$, the abelian factor may be noncyclic, and the exponent case also covers shared primes.
