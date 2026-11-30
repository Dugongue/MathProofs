# Exact determinant carriers and cyclotomic descent

## 6. Minimum coherent determinant-one self-twist stabilization

Let $V$ be a nonzero finite-dimensional representation over $\mathbb F_q$ of a finite group $G$. Let $X$ be a subgroup of $\operatorname{Hom}(G,\mathbb F_q^\times)$ such that $V$ is isomorphic to every twist $\chi V$ for $\chi\in X$. A coherent family on $V^{\oplus m}$ is a homomorphism $\chi\mapsto S_\chi$ satisfying
$$
 S_\chi\rho(g)S_\chi^{-1}=\chi(g)\rho(g)
$$
for every $\chi,g$. The determinant-one version requires each $S_\chi$ to have determinant one.

**Theorem.** Partition the isomorphism types of indecomposable summands into $X$-orbits. For an orbit $i$ let $b_i$ be its common multiplicity, $W_i$ a representative, $Y_i$ its stabilizer in $X$, and $D_i=\operatorname{End}_G(W_i)/\operatorname{rad}$ its finite residue field. Take the action $\theta_i$ of $Y_i$ on $D_i$ induced by intertwiners and their residue-field cocycle $c_i$. Put $H_i=\ker\theta_i$ and let $R_i$ be the radical of the scalar commutator pairing of $c_i$ on $H_i$. Define $d_i=\sqrt{|H_i|/|R_i|}$. In the crossed-product algebra specified below, all simple central components have one common residue degree $e_i$ over $D_i^{Y_i}$. Then the precise minimum number of copies for a coherent family is
$$
  m_0=\operatorname{lcm}_i\frac{d_i e_i}{\gcd(d_i e_i,b_i)}.
$$
The determinant-one minimum is $m_0$ or $2m_0$. Doubling is required exactly when the sign of the regular permutation representation of $X$ is nontrivial in $\mathbb F_q$ and $\dim(V)m_0/|X|$ is odd. The theorem applies to arbitrary finite-field representations, including modular representations with nonsplit indecomposable residue fields.

Here are the three separate parts of the proof.

### The endomorphism radical does not change coherence

Write $M=V^{\oplus m}$ and $A=\operatorname{End}_G(M)$. The group of pairs $(\chi,S)$ satisfying the intertwining condition is an extension of $X$ by $A^\times$. A coherent family is a section. The subgroup $1+\operatorname{rad}A$ is normal in this extension because conjugation by an intertwiner preserves the endomorphism ring and its radical. It is a finite group of characteristic-prime power order. A section after quotienting by this subgroup lifts: pull back the quotient section to obtain an extension of the characteristic-prime-to group $X$ by that normal prime-power subgroup, and apply Schur–Zassenhaus. Conversely a section descends.

By Krull–Schmidt, the semisimple endomorphism quotient has one matrix algebra $M_{mb_i}(D_i)$ per indecomposable type in orbit $i$. Twists permute these matrix factors transitively inside each orbit. Choose one coset representative for each point of $X/Y_i$ and a reference transporter from the representative type to that point. A coherent action on one orbit is equivalent to a compatible action of the stabilizer on its representative multiplicity space. Every global twist coset is $A^\times U_x$ for any one representative $U_x$. Reduction maps that coset onto $(A/\operatorname{rad}A)^\times\bar U_x$, since units lift through a nilpotent radical. The reduced arrows on different blocks can therefore be chosen independently. In detail, if $a_t$ is the reference arrow of label $t$ from the base block, write $x t=t' y$ with $y\in Y_i$. For a stabilizer action $L_y$ the arrow at $t$ with label $x$ is $a_{t'} L_y a_t^{-1}$. These arrows compose by cancellation and assemble into one section of the reduced extension. Restriction to the base block gives the converse.

On a fixed representative, choose one intertwiner $T_y$ for each $y\in Y_i$. Conjugation induces $\theta_y$ on $D_i$. The residue of $T_yT_zT_{yz}^{-1}$ is $c(y,z)\in D_i^\times$ and satisfies the twisted cocycle law by associativity. Multiplicity-space correction matrices $B_y$ must satisfy
$$
 B_y\theta_y(B_z)c(y,z)=B_{yz}.
$$
Thus the compatible actions are exactly the modules over the crossed product $D_i^{c_i^{-1},\theta_i}[Y_i]$, of $D_i$-dimension $mb_i$. Different reference choices change the cocycle by a coboundary and give the same module dimensions.

### The exact simple-module dimension is the projective factor times the descent factor

Suppress $i$. Put $F=D^Y$ and $\ell=[D:F]=[Y:H]$. Over an algebraic closure of $F$, the $\ell$ embeddings of $D$ give the primitive idempotents of the scalar extension of $D$, permuted transitively by $Y$. The corner at one idempotent is the twisted group algebra of $H$, with the scalar cocycle obtained at that embedding. Choosing coset transports gives matrix units between all corners, so the entire algebra is an $\ell\times\ell$ matrix algebra over this corner.

The twisted group algebra of $H$ is semisimple since the field characteristic does not divide $|H|$. Its center is spanned by the basis elements indexed by the commutator radical $R$. The geometric central characters form a torsor under $R^*$: any two differ by an ordinary character on the radical basis. Twisting the generators of the crossed product by $\mathbb F_q$-valued characters of $Y$ acts transitively on those central characters, since every character of $R$ extends to $Y$ and the exponent divides $q-1$. The corner has dimension $|H|$ and center dimension $|R|$, so all its equal matrix block sizes are $d=\sqrt{|H|/|R|}$. The geometric crossed-product blocks have size $\ell d$.

Frobenius commutes with the transitive character action, which is defined over $F$. Its orbits on the geometric central blocks therefore all have the same length $e$. Over a finite field every finite division algebra is a field, so the crossed product is a product of matrix algebras of size $\ell d$ over the degree-$e$ extension of $F$. Each simple module has $F$-dimension $\ell de$ and hence $D$-dimension $de$. All allowable multiplicity-space dimensions are exactly multiples of $de$. Combining this conclusion for all orbits proves the least common multiple formula.

For $D=\mathbb F_q$, the descent factor can be written using the radical alone. For independent cyclic generators $r_j$ of $R$ with orders $s_j$, write the central basis powers as $u_{r_j}^{s_j}=a_j$. A geometric central character chooses roots $\lambda_j^{s_j}=a_j$. Frobenius translates these choices by $\lambda_j^{q-1}=a_j^{(q-1)/s_j}$. Thus $e$ is the least common multiple of the orders of these explicit elements of $\mathbb F_q^\times$.

### Orientation is determined by the induced ordinary module orbit

Since all characters of $X$ are realizable over $\mathbb F_q$, a coherent action gives ordinary simultaneous weight spaces. Conjugation by $G$ permutes them by the evaluation map $G\to X^*$. The map is onto because any proper image has a nontrivial annihilator in $X$. Hence all weights occur with the same multiplicity $\dim(M)/|X|$. The determinant of $S_\chi$ is the regular permutation sign at $\chi$, raised to that multiplicity. The regular permutation sign is nontrivial precisely when the two-primary part of $X$ is nontrivial cyclic and the field characteristic is odd. This is because an element acts by cycles of its order on the regular set. The exact orientation criterion and the doubling rule follow.

This also characterizes an ordinary orbit family. Put $G_0=\bigcap_{\chi\in X}\ker\chi$. A coherent action exists precisely when $M$ is induced from an $\mathbb F_q[G_0]$-module. The trivial weight space gives the inducing module in one direction, because the other weights are its translates indexed by $G/G_0$. Conversely the coset grading of the induced module supplies the coherent action. The orientation criterion is exactly that the sign raised to the dimension of the inducing module be trivial. Thus the least common multiple measures the exact stabilization needed to enter the induced ordinary orbit family with or without the determinant restriction.

### The three costs occur together

Over $\mathbb F_7$ take the external tensor product of the following absolutely irreducible representations of three direct factors.

- A degree-three clock-and-shift representation of the order-$27$ Heisenberg group. Its $C_3^2$ twists have nondegenerate projective commutator, since the clock and shift operators commute up to a primitive cube root.
- The three-dimensional representation $\mathbb F_{343}$ of $\mathbb F_{343}^\times\rtimes\langle\mathrm{Frob}_7\rangle$ by multiplication and Frobenius. The torus has three distinct geometric weights permuted transitively by Frobenius, so the representation is absolutely irreducible. A primitive cube root $\zeta\in\mathbb F_7$ satisfies the norm-one condition. Choose $b\in\mathbb F_{343}^\times$ with $b^7=\zeta b$ using cyclic Hilbert 90. Multiplication by $b$ implements the cyclic twist, and $b$ has degree three, so the inverse cyclic twisted algebra is a cubic field. This gives descent factor three.
- The standard degree-two $S_3$ representation with its sign twist. On it a three-cycle $r$ satisfies $r^2+r+1=0$. The operator $(r-r^{-1})/2$ is an involution over $\mathbb F_7$ implementing the sign twist.

For the subgroup $X=C_3^2\times C_3\times C_2$ on the tensor product, $\dim V=18$, $|X|=54$, and the projective and descent factors are both three. The coherent minimum is nine copies. Then the weight multiplicity is three, which is odd, so the determinant-one minimum is eighteen copies. This is an explicit case where all three costs matter. None of the three factors can be dropped from the formula. [Earlier geometric block calculation](https://github.com/Dugongue/MathProofs/blob/a5bbaad81c50355d78cf34408ab97bb4e411aaa0/TensorIsomorphismAdvances/GROUPS.md#L56) · [Previous regular sign-twist theorem](https://github.com/Dugongue/MathProofs/blob/a5bbaad81c50355d78cf34408ab97bb4e411aaa0/GrochowPureCrossovers/Tensors.md)

## 7. All Galois-stable integral phase orbits and their descent

Let $h=2^k$, $k\ge3$, and write $\Gamma=(\mathbb Z/h)^\times=\langle -1\rangle\times\langle5\rangle$. In the rank-one metric tensor orientation action of the previous portfolio result, the determinant-one classes of $\alpha xyz$ in its full linear orbit are indexed by $t\in\mathbb Z/h$. If $\sigma_u(\alpha)=\zeta_h^{c(u)}\alpha$, the induced semilinear action is $t\mapsto ut+c(u)$.

**Theorem.** The integral tensors $xyz$ and $\sqrt2 xyz$ over $\mathbb Z[\zeta_h]$ have oriented class actions with identical fixed-point counts for every Galois element, and therefore the same orbit counts for every subgroup. Every cyclic subgroup fixes an oriented representative in each action. The first action has a globally fixed representative and the second has none.

Use $\sqrt2=\zeta_8+\zeta_8^{-1}$. Conjugation fixes it, while $\sigma_5$ negates it. Thus the affine action has $c(-1)=0$ and $c(5)=h/2$, and $c((-1)^\epsilon5^j)=j h/2$. If $j$ is even, this element acts linearly. For odd $j$, the greatest common divisor of $h$ with $(-1)^\epsilon5^j-1$ is $4$ if $\epsilon=0$ and $2$ otherwise. Both divide $h/2$. Hence the affine fixed-point equation is soluble and has exactly as many roots as the linear one. A generator’s fixed points are the fixed points of its cyclic subgroup, and Burnside’s formula then gives the same subgroup orbit counts. Global fixedness in the second action would require both $2t=0$ and $4t=-h/2$, which is impossible. The local cyclic cohomology mechanism is already in the portfolio. The result here is its literal realization by one integral coefficient and the resulting equality of every element mark on the orientation classes. [Cyclic witnesses](https://github.com/Dugongue/MathProofs/blob/a5bbaad81c50355d78cf34408ab97bb4e411aaa0/ComplexityLensFrobeniusTransfers/CyclicWitnesses.md) · [Previous cyclotomic orientation action](https://github.com/Dugongue/MathProofs/blob/a5bbaad81c50355d78cf34408ab97bb4e411aaa0/GrochowPureCrossovers/Tensors.md)


**Complete coefficient classification at every even conductor.** Let $h$ be any even positive conductor, $K=\mathbb Q(\zeta_h)$ and $L=\mathbb Q(\zeta_{2h})$. Every nonzero integral coefficient whose phase orbit is Galois stable, equivalently whose $h$th power is rational, is uniquely of the form
$$
  \alpha=m\sqrt d\,\zeta_{2h}^{\epsilon_d}\zeta_h^t
$$
with $m$ a positive integer, $d$ positive squarefree with $\sqrt d\in L$, and $t$ modulo $h$. Here $\epsilon_d=0$ if $\sqrt d\in K$ and $1$ otherwise.

Indeed $\sigma(\alpha)/\alpha$ is a root of unity for every $\sigma$, and conjugation commutes with $\sigma$. Thus $\alpha\bar\alpha$ is a positive rational integer $N$. Also $\alpha/\bar\alpha\in\mu_h$, so $\alpha^2/N\in\mu_h$, giving $\alpha=\sqrt N\,\zeta_{2h}^j$. Write $N=m^2d$. Then $\sqrt d\in L$, and the nontrivial automorphism of $L/K$ sends $\zeta_{2h}$ to $-\zeta_{2h}$, forcing $j\equiv\epsilon_d\bmod2$. Conversely each displayed element is integral and fixed by that automorphism. For any extension of a Galois automorphism to $L$, the ratio on $\sqrt d$ is a sign and the ratio on $\zeta_{2h}$ lies in $\mu_h$ since its automorphism exponent is odd. Thus the coefficient has the asserted stable phase orbit. Norm and phase give uniqueness. In the normalized trace metric, norm-one integers of $K$ are exactly its roots of unity: the arithmetic-geometric mean and the nonzero integral field norm force every conjugate absolute value to equal one, and Kronecker’s argument then gives a root of unity. For even $h$ the roots in $K$ are exactly $\mu_h$. Indeed adjoining a root of order $b$ gives the field of conductor $\operatorname{lcm}(h,b)$, and a strict multiple of an even $h$ has strictly larger totient. Hence these phase orbits are exactly the linear metric orbits in rank one.

Only $d=1$ permits a rational rephasing, since otherwise the squared absolute value of any rational rephasing would equal the non-square $m^2d$. The portfolio cyclic-kernel theorem implies that among the nonrational rays, exactly one passes all individual Galois tests when $8$ divides $h$, and none does otherwise. Indeed rays inject into the cohomology classes of their ratio cocycles: two ratios differing by a coboundary give a rational ratio of coefficients after rephasing and therefore have the same squarefree part. When $8\mid h$, the ray $d=2$ passes every individual test. A Galois automorphism negating $\sqrt2$ has exponent $3$ or $5$ modulo eight, so $\gcd(h,u-1)$ divides $h/2$. This is the required solubility condition on its fixed-point equation. The cyclic-kernel size rules out all other nonrational rays.
