# Mapping degrees along unipotent orbits in the cohomology of a fixed hyperbolic three-manifold

Let $Y$ be the oriented circle bundle of Euler number one over the two-torus. The **pair** of a map to $Y$ consists of the pullbacks of the two base coordinate one-classes. We ask which degrees occur when the pair varies in a prescribed orbit. Even with the source and target fixed, this can distinguish every computably enumerable set.

The ingredients are the binomial shift construction of [Goel, Theorem 4.9](https://hexagonmath.org/pdf/2612.00876v2#page=20), the low-rank orbit questions of [Ganz, sections 3.1–3.2](https://hexagonmath.org/pdf/2612.00539v1) and the degree prescription of [Peng, Lemma 2.1 and Proposition 3.2](https://hexagonmath.org/pdf/2612.03117v1#page=5). Here and below $\mathbb N$ includes zero.

## Topological input and conventions

In the form needed here, Peng gives the following. Take a finite free abelian group $L$, a trivector $\Phi\in\bigwedge^3 L$ and finitely many signed pairs $(u_j,v_j,\epsilon_j)$ of lattice vectors with signs in $\{1,-1\}$. There exists a closed connected oriented hyperbolic three-manifold $M$ with first homology $L$ and triple cup form $2\Phi$. For $a,b\in H^1(M;\mathbb Z)=L^*$ set

$$
w_u=(a(u),b(u))^\top,\qquad [u,v]=\det(w_u,w_v).
$$

A pair lifts to a map to $Y$ exactly if $\Phi(a,b,-)=0$, and all lifts have degree

$$
\delta(a,b)=\sum_j\epsilon_j [u_j,v_j]^2.
$$

Whenever we use two reference elements $r,s$ we keep $w_r=(1,0)^\top,w_s=(0,1)^\top$. Thus every pair is split surjective on first homology. In fact every lift induces a surjection on fundamental groups. Choose two elements projecting onto this basis in the base torus. The commutator of their images generates the central fiber subgroup by the Euler-one presentation, so their images generate the entire group.

An automorphism acts on both entries of the pair by the same integral linear map on $L^*$. When $\Phi=0$ all such automorphisms extend to orientation-preserving graded cohomology ring automorphisms. Products of one-classes vanish by duality, and one uses the contragredient action in degree two and the identity in degrees zero and three. We make no assertion that these automorphisms are induced by homeomorphisms.

## Theorem 1. All integer-valued polynomial observations

Fix $k,D\ge1$. One fixed $M$ with zero triple cup form and one fixed list of $k$ commuting unipotent cohomology ring automorphisms suffice for every rational polynomial $P$ of total degree at most $D$ taking integral values on $\mathbb Z^k$. Only the starting pair varies. At exponent vector $n\in\mathbb Z^k$ every pair lifts and the degree is exactly $P(n)$. The action is free on each such orbit.

**Proof.** Take two copies of the lattice of integer-valued polynomials of degree at most $2D$. The products of binomial polynomials $\prod_i\binom{x_i}{\alpha_i}$ with $|\alpha|\le2D$ are a basis. Indeed successive forward differences at zero are the integral expansion coefficients by Newton interpolation. Translation by one in each variable is therefore integral and unipotent by degree filtration. Use these translations simultaneously on the two copies. Add $k$ copies of the degree-one lattice for freeness. Use the direct sum as a summand of $L^*$ with two extra fixed reference coordinates. The evaluation-at-zero functionals on the first two copies give elements $u,v$ of $L$.

Start $a$ on the two larger polynomial copies at $P$ and $G=-\binom{P}{2}$, and on the degree-one copies at $x_1,\ldots,x_k$ respectively, so that the translated constant terms recover $n$. Use zero for $b$ on all polynomial copies. Prescribe the signed pairs giving

$$
[u,s]^2+[v+r,s]^2-[v,s]^2-[r,s]^2.
$$

The result is $P(n)^2+2G(n)=P(n)$. The degree datum, polynomial lattices and shifts are all independent of the coefficients of $P$. ∎

In particular for **nine** fixed commuting automorphisms the existence of degree one at a nonnegative exponent vector is computably enumerable complete under variation of the pair. Use a universal nine-unknown polynomial over the nonnegative integers (Jones's universal Diophantine equation as in Goel, Remark 4.10), specializing its parameters to obtain $F$. Apply Theorem 1 to $1+F^2$ with a fixed sufficiently large degree bound. All prescribed degrees are positive. Enumeration gives the reverse upper bound. This application concerns the positive semigroup. The next construction works on the full group.

## Theorem 2. Universal degree sets with mutually annihilating rank-one displacements

There exist one fixed hyperbolic $M$, one integral affine family of starting pairs indexed by $e\in\mathbb N$ and fixed commuting automorphisms $I+N_i$ of $H^1(M;\mathbb Z)$, where each $N_i$ has rank one and $N_iN_j=0$ for all $i,j$, such that the degrees of lifts along the full group orbit at input $e$ are exactly $W_e$, the $e$th computably enumerable subset of $\mathbb Z$ in a standard effective enumeration. This includes the empty set. Here only the first cohomology **lattice** action is required, and only liftable pairs count.

**Proof.** By the Davis–Putnam–Robinson–Matiyasevich theorem choose a single integral polynomial whose equation with input $e$ and output $t$ has an integral witness exactly for $t\in W_e$. For signed outputs use a difference of nonnegative integers and impose nonnegativity by four squares. Add

$$
t=2x+1+y^2.
$$

Every integer admits this by taking $y$ zero or one. Use a finite system of affine equations and ordered products by introducing gate variables.

For each variable other than the input introduce two independent coordinates $p_i,q_i$ in a basis of $L$. Start both columns at zero. Each $p_i$ has its own generator adding the reference column $w_r$ to it, and each $q_i$ has its own generator adding $w_s$ to it. On the dual lattice these are elementary shears with rank-one displacements multiplying pairwise to zero. Thus the orbit has independent coordinates $w_{p_i}=(x_i,0)^\top$ and $w_{q_i}=(0,y_i)^\top$, with arbitrary integral entries. For the input use two fixed columns $(e,0)^\top,(0,e)^\top$. All other coordinates outside the references start at zero and are fixed.

Every residual is now an individual minor. Equality of copies uses $[p_i+q_i,r+s]=x_i-y_i$. An affine expression $c_0+\sum c_i x_i$ uses $[c_0r+\sum c_i p_i,s]$. An ordered product minus its output uses

$$
[p_i+s,q_j+p_f]=x_i y_j-x_f.
$$

For each residual $[u_j,v_j]$ use a distinct extra fixed zero column $z_j$ and take $\Phi=\sum_j u_j\wedge v_j\wedge z_j$. Contraction with the moving pair leaves exactly the residuals as coefficients of the independent $z_j$. Hence lifting is precisely satisfaction. With subscripts corresponding to the two parity variables, prescribe

$$
[p_x+r,s]^2-[p_x,s]^2+[p_y,s]^2.
$$

The degree on solutions is $t$. Every witness is reached by the independent shears. ∎

## Theorem 3. One missing degree despite lifting everywhere and agreement at every modulus

There is a single hyperbolic $M$ with zero triple cup form, fixed commuting cohomology ring automorphisms with the displacement properties of Theorem 2 on first cohomology, and a two-parameter integral affine family of starting pairs. All pairs on every orbit lift. Their full group orbit degree sets are exactly

$$
D_{e,n}=\{2,3,4,\ldots\}\ \cup\ \{1:n\in W_e\}
\qquad(e,n\in\mathbb N).
$$

For every $e,n$ the equation for degree one has a simultaneous solution in the profinite completion of the exponent lattice and a real solution. This holds even where degree one never occurs integrally.

**Proof.** Let $F(e,n,x)=0$ be a fixed universal polynomial witness equation for $n\in W_e$ over the integers. Replace it by

$$
F(e,n,x)(z^2-13)(z^2-17)(z^2-221)=0.
$$

None of the new factors vanishes at integers. Over every odd prime other than 13 and 17 at least one of 13, 17 and their product is a quadratic residue by multiplicativity. At 13 use 17, congruent to four, and at 17 use 13, congruent to $8^2$. Simple roots lift. At two use 17, since every unit congruent to one modulo eight is a square in the two-adic integers. This also follows by adjusting an odd root modulo $2^j$ by $2^{j-1}$ as needed at each next bit for $j\ge3$. Thus the modified equation has solutions in all $\mathbb Z_p$ and over the reals.

Use an arithmetic circuit for the modified polynomial and the two-copy shears of Theorem 2. To give every input a common residual of cost one, introduce a switch $h$ and request $h=1$. Use $h$ instead of the constant one in the circuit, and new wires for the two input values obtained by multiplying the fixed input columns' values by $h$. All gates can now be written as homogeneous linear tests or product tests with a named output, along with the zero test on the final wire. When all moving columns are zero, only the switch request fails, with residual minus one. The fixed input columns have matching copies. At zero residual the original modified equation holds.

Write $R_j$ for these minors including the copy tests. Introduce four fresh independent first-axis shear coordinates $u_i$. Take $\Phi=0$ and prescribe the degree

$$
[r,s]^2+\sum_j R_j^2+\sum_{i=1}^4[u_i,s]^2.
$$

At integral exponents this is one exactly for a genuine witness with zero slack. Setting all circuit coordinates to zero and varying the four slack coordinates gives every degree at least two by four squares. All local solutions of the modified equation extend with switch one by evaluating gates and taking zero slack. The local exponent vectors together give the claimed profinite solution. The local statements refer to the polynomial on the exponent lattice. ∎

## Theorem 4. A complete hierarchy of comparisons on a single manifold

In the fixed family of Theorem 3, inclusion and equality between the sets

$$
S_e=\{n\in\mathbb N:1\in D_{e,n}\}
$$

are both complete for $\Pi^0_2$. Cofiniteness of $S_e$ is complete for $\Sigma^0_3$. Every profinite analogue of these sets is the whole of $\mathbb N$.

**Proof.** By construction these are exactly the standard enumerable sets restricted to nonnegative integers. Inclusion asks that every witnessed hit have a witnessed hit on the other side. Equality uses both directions. Conversely for $\forall n\,\exists y\,R(e,n,y)$ with decidable predicate, enumerate the $n$ with such a witness and compare against all naturals by equality or containment of all naturals.

Cofiniteness asks for a cutoff beyond which every input has a witness. For hardness take any predicate $\exists i\,\forall j\,\exists y\,R(e,i,j,y)$. At stage $s$ record for each $i\le s$ the largest initial segment of length at most $s$ whose witnesses have been found within bound $s$. Keep distinct markers numbered zero through $s$, assigning each new marker a fresh number larger than the stage and all previously assigned numbers. Whenever the segment length for $i$ increases, move all current markers of index at least $i$ to fresh numbers, enumerating their old values. Also enumerate all numbers at most $s$ not currently marked. Fresh choices were never enumerated. If some row has unbounded progress, every marker at or above its index moves infinitely often and only finitely many permanent omissions are possible. Otherwise each marker moves finitely often since it depends on only finitely many rows, leaving infinitely many permanent omissions. This is a uniform enumeration, so Theorem 3 gives the reduction. The profinite assertion follows there as well. ∎
