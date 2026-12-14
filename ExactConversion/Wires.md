# Recovering a stabilizer state from its label code

## 1. The copy cost

[ZiBo Diao, *The Tensor Spectrum of Stabilizer States and the Failure of Cancellation*, §6 and Theorem E.5](https://hexagonmath.org/pdf/2612.01744v1) asks whether a quadratic preparation overhead can be improved. We give a linear bound by a different construction. We also determine the exact universal cost on graph states and an approximation threshold. Universal means that a single converter must work without knowing which graph was used.

Tensors are over $\mathbf C$, products group like parties, and $U\succeq V$ means $V$ is the image under a product of local linear maps. Overall nonzero scalars can be absorbed. No bound on postselection probability is imposed.

**Theorem 1.** For a pure stabilizer state $T$ on $s\ge1$ parties with arbitrary finite abelian local groups, let $C_T$ be the uniform superposition of its Pauli labels with the phases removed, retaining both labels at each site. Then
$$
 C_T^{\otimes\lfloor s/2\rfloor}\succeq T.
$$
More precisely the bound is $\min(\lfloor s/2\rfloor,\lceil m/2\rceil)$ where $m$ is the number of nontrivial successive factors of the translation support in any chosen site order. For odd order support a single copy suffices irrespective of $s$. A zeroth power means local scalars.

**Theorem 2.** For all simple graphs on $s$ labelled vertices with one qubit per vertex, a **single** product of local maps converts the label code to the graph state using $\lfloor s/2\rfloor$ copies. Fewer copies do not suffice even if the converter is one arbitrary global linear map and the nonzero output scalar may vary with the graph.

**Theorem 3.** For $k$ copies the best worst-case squared fidelity of a universal global linear converter with nonzero output on every graph is exactly
$$
 2^{-s}\sum_{j=0}^{\min(s,2k+1)}\binom{s}{j}.
$$
Even allowing several successful branches of a quantum operation cannot improve this value. Thus for fixed $0<\eta<1/4$ the optimal fidelity tends exponentially to zero below $(1/4-\eta)s$ copies and exponentially to one above $(1/4+\eta)s$ copies. The exact cost in Theorem 2 has leading coefficient $1/2$. The upper construction in Theorem 3 may act globally.

For a known graph the cost can be strictly smaller. Section 6 gives $O_p(s/\log(2s))$ for one prime-dimensional qudit per party. **There is no linear lower bound asserted here for converters allowed to depend on the state.** The two costs distinguish a uniform translation of an entire family from a separate existence result on each fibre.

## 2. Label normal form

Write $G=\prod_{i=1}^s G_i$ additively. A Pauli label $(a,\chi)\in G\times\widehat G$ acts by $|x\rangle\mapsto\chi(x)|x+a\rangle$, up to a global scalar. We use the standard pure stabilizer convention of a one-dimensional common fixed space of a group of such operators with phases. Here is the reduction behind Diao's Lemma 2.2 and equation (3.1), included to specify the input fully.

The stabilizers commute since the commutator is scalar and fixes the state. The label projection is injective on the fixing group. Its order is $|G|$ because averaging the group gives the rank-one projector and all nonidentity labels have trace zero. Let $L$ be its label subgroup and $D\le G$ its translation projection. Diagonal labels annihilate $D$ by commutation and have number $|G|/|D|$, so are precisely $D^\perp$. Here characters on subgroups extend by adjoining one generator at a time and taking a root of the required value at its first multiple in the old subgroup. The support therefore lies in a single coset of $D$, and translations fill the coset. Translate it to $D$ by a product of local basis shifts, which leaves the labels unchanged. After rescaling,
$$
 T=\sum_{a\in D}q(a)|a\rangle,\qquad q(0)=1,\qquad
 q(a+b)=q(a)q(b)B(a,b).
$$
Indeed a label above $a$ gives the amplitude ratio at $b+a$ relative to $b$, with its scalar determined at $b=0$. Hence $B(a,b)=\chi(b)$ for any such label. This is a symmetric bicharacter by the ratio formula and multiplication of labels. Consequently
$$
 L=\{(a,\chi):a\in D,\ \chi|_D=B(a,\cdot)\}.
$$
By orthogonality of characters a local Fourier change on the second registers identifies $C_T$ up to scalar with
$$
 H_B=\sum_{a,b\in D} B(a,b)|a,b\rangle.
$$
Specifically the transform on $b$ with coefficients $\overline{\chi(b)}$ gives exactly the label condition. The Fourier transformation is independent of $D$ and $B$.

When $D$ has odd exponent, choose $u$ with $2u\equiv1$ modulo that exponent. In $H_B$ impose $b=ua$ locally, retaining $a$. The phase $B(a,a)^u$ has polarization $B$, so its ratio with $q(a)$ is a character of $D$ and can be corrected locally by extension to $G$.

## 3. A flag of transversals and an integral change of registers

For a site order $1,\ldots,s$ put $D_i=\{a\in D:a_j=0\text{ for }j<i\}$, including $D_{s+1}=0$. There is a transversal $A_i\subset D_i$ of $D_i/D_{i+1}$ cut out inside $D$ by **separate coordinate tests**. To construct it, for each $j>i$ choose representatives of $G_j/\pi_j(D_j)$ containing zero, where $\pi_j$ is coordinate projection. Require $a_j$ to be one of these representatives and impose the preceding zeros. Given any element of $D_i$, subtract successively an element of $D_j$ to bring coordinate $j$ to its representative. This preserves all earlier coordinates. Two resulting elements with identical $i$th coordinate have zero difference since at their first later difference the entries would represent the same coset. Thus the tests work even when no group complement exists.

Every $x\in D$ now has a unique sum
$$
 x=a_1+\cdots+a_m
$$
where we have deleted trivial stages and relabelled the remaining transversals. For each $a_i$, its pivot site alone determines it, so $q(a_i)$ and $B(a_i,a_i)$ are locally available as table values. The last transversal is a subgroup supported on its pivot and possibly **later** sites. In the odd case below we need a last summand supported on a single site. This holds for the last stage when keeping all $s$ stages, including the trivial ones.

For clarity first use all $s$ stages, keeping zero terms. Put $k=\lfloor s/2\rfloor$ and take the integral hyperbolic lattice with basis $e_j,f_j$, $1\le j\le k$, with $(e_j,f_j)=1$ and all other pairings of distinct basis vectors zero, all squares zero. There exist $s$ vectors $v_i$ with
$$
 (v_i,v_j)=1\quad(i\ne j)
$$
such that the first $2k$ are a unimodular basis. In fact start with $w=0$ of square $1-c$ with $c=1$. At pair $j$ append $w+e_j,w+c f_j$, put $w\gets w+e_j+c f_j$ and $c\gets-c$. Each new vector pairs to one with the preceding ones since $w$ does, and within the new pair the pairing is $1-c+c$. The update preserves the invariant on $w$. For an odd last slot append the final $w$. The triangular pivots $1,c$ prove unimodularity.

Use the $2k$ input registers of $H_B^{\otimes k}$ as coordinates of
$$
 (u_1,z_1,\ldots,u_k,z_k)=\sum_i v_i a_i\in D^{2k}.
$$
For even $s$ this is an invertible integer change of variables on every local group. For odd $s$ introduce the last summand $a_s\in D_s$ by a free local sum at site $s$ (zero at all others), subtract its known contribution there, then invert the first $2k$ columns locally. This gives a bijection of the summation indices before testing the other transversals. If $v_i$ has coordinate pairs $(r_{ji},t_{ji})$, put $d_i=\sum_j r_{ji}t_{ji}$. Symmetry gives exactly
$$
 \prod_j B(u_j,z_j)
 =\prod_i B(a_i,a_i)^{d_i}\prod_{i<l}B(a_i,a_l).
$$
Test the transversals, multiply at each pivot by $q(a_i)B(a_i,a_i)^{-d_i}$, and output the local sum of the $a_i$ coordinates. The product formula becomes $q(x)$, with one contribution per $x$. Every operation is a local linear map on basis vectors. This proves the party bound, including $s=1$.

For the other bound keep only the $m$ nontrivial stages, append a forced zero summand if necessary to make their number even and use the even construction. This costs $\lceil m/2\rceil$ copies. One cannot routinely round down here. Diagonal support on two sites can have $m=1$ and yield a nonproduct state.

**A block conversion with no extra seed.** For every $s\ge2$ and $k\ge\lfloor s/2\rfloor$ we have
$$
 \boxed{\quad C_T^{\otimes k}\succeq T^{\otimes(2k-s+2)}.\quad} \tag{1}
$$
In particular $n+\lfloor(s-1)/2\rfloor$ input copies suffice for $2n$ outputs for every $n\ge1$. For even $s$ the very first guaranteed block already yields two outputs.

For $s=2$ use the invertible substitution $(a+v,b+v,a+b+v)$ on $D^3$ in the phase
$$
 q(a+v)q(b+v)/q(a+b+v)=q(v)/B(a,b).
$$
Negating $b$ identifies $T\otimes H_B$ with $T^{\otimes2}\otimes\overline T$ by invertible local maps. Matrix rank is multiplicative, hence $H_B$ has the rank of $T^{\otimes2}$, proving (1).

For $s\ge3$ split the groups into their odd and 2-primary factors. Their subgroups split too by the Chinese remainder theorem, and $B$ is trivial across the two parts, so the phases factor. On the odd part one $H_B$ gives $T\otimes\overline T$ by the change $a=x+y,b=(x-y)/2$. The resulting phase has the indicated polarization, so the quotient character is corrected locally. Two copies of $\overline T$ convert to two copies of $T$ there. Indeed $-1$ is a sum of two squares modulo every odd exponent, by intersecting two translates of the square set modulo each odd prime, lifting at a nonzero coordinate and applying the Chinese remainder theorem. The two-by-two matrix with columns $(u,v),(-v,u)$ from such a representation negates the polarization, again up to a correctable character. Thus $k$ inputs supply at least $2k-1$ ordinary outputs, as needed.

For the 2-primary part put $d=2k,\ p=2k-s+2$. Use $d$ summation variables
$$
 t=(y_1,\ldots,y_{p-1},a_1,\ldots,a_{s-1}),
$$
with the $y_j$ unrestricted in $D$ and the $a_i$ from the transversals of **all** stages. Sum over the last $a_s$ locally at site $s$. We need a change of the $d$ input registers such that distinct columns pair to one under the hyperbolic pairing, and the first $p-1$ columns have half-square one, all modulo the exponent of the 2-primary part.

To construct it, take the quadratic polynomial
$$
 Q(t)=\sum_{i=1}^d h_i t_i^2+\sum_{i<j}t_i t_j
$$
in scalar variables with the first $p-1$ coefficients $h_i=1$. There are at least two free coefficients. Over $\mathbf F_2$ the polar matrix $M$ is the identity plus the all-ones matrix and equals its own inverse. Thus $\sum_t(-1)^{Q(t)}$ has magnitude $2^{d/2}$ by squaring, translating one variable and summing the resulting characters. It can be made positive. Toggling the last two coefficients by a bit vector $u$ multiplies the sum by $(-1)^{Q(M^{-1}u)}$ by translation. The two corresponding columns of $M^{-1}$ pair to one, so one of them or their sum has value one under $Q$. A positive sum gives a nonzero isotropic vector. Choose a vector pairing to one with it and make the latter isotropic by adding the first if necessary. Their plane contributes a factor two to the sum, leaving the complement positive. Induction gives an invertible matrix $V$ such that $Q_H(Vt)=Q(t)$ modulo two, for $Q_H(z)=\sum_j z_{2j-1}z_{2j}$. Equality here holds coefficientwise by evaluating on units and their pairwise sums.

Lift coefficientwise from modulus $2^l$ to $2^{l+1}$ by replacing $V$ by $V(I+2^l A)$. Divided by $2^l$, the correction modulo two is $t^t M A t$. It can match any quadratic error since $M$ is invertible and the coefficients can be put in a triangular matrix. Lift to the group exponent. The resulting $V$ acts invertibly on the registers. Append a column $v_s$ pairing to one with every column of $V$, possible since both the pairing and $V$ are invertible.

Use $Vt+v_s a_s$ as input register values. This is implemented locally by summing over $a_s$ at its sole site, subtracting its contribution and applying $V^{-1}$, just as before. Output
$$
 y_1,\ldots,y_{p-1},\quad \sum_j y_j+\sum_i a_i .
$$
This is a bijection to $D^p$ by the transversal decomposition. The distinct-variable phases agree since every pairing is one. Each $a_i$ needs only the earlier pivot correction. Each $y_j$ needs the factor $q(y_j)^2/B(y_j,y_j)$, a character since the numerator and denominator have the same polarization. Thus all corrections are local, proving (1).

## 4. Exact and approximate conversion of an unknown graph

We prove Theorems 2–3 over all fields $F$ of order $Q=2^a$, using the nontrivial additive character $\psi(t)=(-1)^{\operatorname{Tr}_{F/\mathbf F_2}(t)}$. Let $g$ vary freely over the $N=\binom s2$ edge weights, and normalize the graph state
$$
 T_g=Q^{-s/2}\sum_{x\in F^s}\psi\Big(\sum_{i<j}g_{ij}x_ix_j\Big)|x\rangle .
$$
These are stabilizer states by the label formula (the translations with those characters have the required eigenvectors and averaging gives rank one). The universal local converter of §3 works unchanged for all $g$: $D=F^s$, each summand is supported on its pivot only, and both its phase and its self-pairing are one. In particular the maps need no knowledge of the edge weights.

Index the Fourier characters of the edge space by alternating matrices $A$ over $F$, using the upper triangular entries once. In characteristic two these matrices are symmetric with zero diagonal. The normalized input with $k$ copies, in the $H_B$ coordinates, has each basis amplitude proportional to a single character with frequency
$$
 A=V J V^t,
$$
where the columns of $V$ are the $k$ pairs of input registers, and $J$ is the direct sum of $k$ exchange matrices. Exactly the alternating matrices of rank at most $2k$ occur. To see surjectivity split off a pair of vectors pairing to one whenever the form is nonzero, then pass to their orthogonal complement and continue. Distinct frequencies occupy disjoint coordinate sets. On output coordinate $x$ the desired frequency is
$$
 K_x=xx^t+\operatorname{diag}(x_i^2).
$$

**Counting lemma.** For every alternating $A$,
$$
 \#\{x : \operatorname{rank}(A+K_x)\le2k\}
 \le L=\sum_{j=0}^{\min(s,2k+1)}\binom{s}{j}(Q-1)^j .
$$
Indeed such $x$ have $\operatorname{rank}(A+\operatorname{diag}(x_i^2))\le2k+1$ and squaring permutes $F$. For any fixed symmetric off-diagonal entries on $s$ sites the maximum count of diagonal choices of rank at most $r$ is at most the same binomial sum through $r$. At zero first diagonal entry delete that row and column. At each of $Q-1$ nonzero entries use a Schur complement, spending one rank and merely translating the remaining diagonal choices. This proves the binomial recurrence with the empty case and zero count at negative rank. At $A=0$ equality in the lemma holds. On support of size $j$ the nonzero block of $K_x$ is diagonally congruent to the all-ones matrix plus the identity, of rank $2\lfloor j/2\rfloor$.

For any fixed linear map let $y_g$ be its unnormalized output and write the Fourier coefficients of its $x$th coordinate as $c_{x,A}$. These vanish outside rank $\le2k$. By Parseval and Cauchy–Schwarz,
$$
 \mathbf E_g|\langle T_g,y_g\rangle|^2
 =Q^{-s}\sum_A\left|\sum_x c_{x,A+K_x}\right|^2
 \le (L/Q^s)\,\mathbf E_g\|y_g\|^2 .
$$
This bounds the worst conditional squared fidelity by $L/Q^s$, by taking the norm-weighted mean. Summing the inequality over Kraus operators gives the same conclusion for arbitrary successful branches, with the pure-target fidelity defined by the expectation of its projector. Exact universal conversion with nonzero success at every graph therefore needs $2k+1\ge s$.

For attainment keep precisely the output coordinates of weight at most $2k+1$. Each corresponding character occurs at an input coordinate. Read that coordinate and rescale to the desired amplitude, allowing the same input to feed several outputs. The resulting truncated vector has constant squared norm $L/Q^s$ and conditional squared fidelity $L/Q^s$. A common nonzero rescaling makes the operator a contraction if needed. This proves the exact optimum and, by elementary binomial tails, the threshold at $k/s=(1-1/Q)/2$. In particular for any fixed ratio below $1/2$ a sufficiently large fixed $Q$ already forces exponentially small universal fidelity. The result refers to the worst graph with one fixed converter.

## 5. Learning the entire graph without false positives

At the exact threshold $k=\lfloor s/2\rfloor$ the optimal probability of unambiguous **graph identification** from the code copies, in either the uniform-average or the worst-case sense, is
$$
 \prod_{i=1}^k(1-Q^{-2i}).
$$
It is zero below that threshold. This additional result concerns a global measurement with a possible inconclusive outcome. Conversion to a nonorthogonal state is a different task.

In orthonormal frequency coordinates the input ensemble has amplitudes $\sqrt{\lambda_A}\,\psi(\sum_{i<j}A_{ij}g_{ij})$, where $\lambda_A$ is the probability of $VJV^t=A$ for uniform $V$. The Gram matrix has eigenvalues $Q^N\lambda_A$ and flat Fourier eigenvectors. A measurement with unambiguous probabilities $p_g$ forces the Gram matrix minus $\operatorname{diag}(p_g)$ to be positive semidefinite: the successful components for distinct inputs are orthogonal, leaving a Gram matrix of failures. Testing a least eigenvector gives $\mathbf E p_g\le Q^N\min_A\lambda_A$. With full support this is achieved by filtering coordinate $A$ by $\sqrt{\min\lambda/\lambda_A}$ and Fourier decoding.

To count the minimum, take $A$ of rank $2a$, put $b=k-a$ and $r=s-2a\ge2b$. View $V^t$ as a map from the space of $A$ into a symplectic $2k$-space. On a fixed symplectic complement to the radical, the choices are symplectic embeddings, numbering $|\mathrm{Sp}_{2k}(F)|/|\mathrm{Sp}_{2b}(F)|$ by completing symplectic bases. For the radical choose any Lagrangian in the remaining $2b$-space and map onto it. For each Lagrangian there are at least $|\mathrm{GL}_b(F)|Q^{b(r-b)}$ choices by mapping the first $b$ basis vectors to a basis and the rest arbitrarily. Distinct Lagrangians give disjoint choices. Their number is
$$
 |\mathrm{Sp}_{2b}(F)|/(|\mathrm{GL}_b(F)|Q^{b(b+1)/2}),
$$
by transitivity from symplectic bases and the stabilizer, consisting of a basis change, its inverse transpose and a symmetric shear. Since $b(r-b)\ge b(b+1)/2$, each $A$ has at least $|\mathrm{Sp}_{2k}(F)|$ preimages, with equality at $a=k$. Counting successive symplectic pairs gives
$$
 |\mathrm{Sp}_{2k}(F)|=\prod_{i=1}^k (Q^{2i}-1)Q^{2i-1}.
$$
Dividing by $Q^{2ks}$ and multiplying by $Q^N$ gives the claimed probability in both parities. It exceeds $2/3$ by bounding the loss by $\sum_{i=1}^k 4^{-i}$.

Thus the same threshold suffices for a global exact converter with a uniform positive success bound, via identification and preparation. For $s\ge3$ no deterministic exact quantum channel can convert universally at any finite copy number. The graph states of the empty graph and a unit-weight triangle are orthogonal by translating all three triangle coordinates by $t$ with $\psi(t^2)=-1$. The input codes have positive overlap since they contain the zero label. A deterministic channel cannot take nonorthogonal pure inputs to orthogonal outputs, by pulling back a distinguishing measurement.

## 6. A smaller cost when the graph is supplied

For fixed $Q$ of characteristic two, partition the vertices into $b=O_Q(s/\log(2s))$ monochromatic cliques, allowing weight zero. Here is an elementary bound. With $m$ vertices remaining choose one vertex and keep a largest class of its incident weights, of size at least $(m-1)/Q$. Repeat inside that class. At least $\lfloor\log_Q m\rfloor$ choices are possible, and at least a $1/Q$ fraction of the chosen vertices have the same forward colour, assigning an arbitrary colour to the last if needed. Remove those vertices. Until $m<\sqrt s$ each removal takes $\Omega_Q(\log s)$ vertices for large $s$. Use singletons thereafter.

A single $H_B$ supplies the phase across any two disjoint sets $U,W$ of an output word $x$: set the two registers equal to $x$ on $U,W$ respectively and zero elsewhere. These pointwise substitutions mean selecting the indicated input coordinates for each output coordinate by a local matrix. For all cross-clique phases together use the $b$ vectors of §3 in $2\lfloor b/2\rfloor$ dimensions. At a site in clique $i$ read the register values $v_i x_j$ for local output $x_j$. Distinct cliques have coefficient one, and within a clique the coefficient is zero by alternation. Hence all cross-clique phases cost $\lfloor b/2\rfloor$ copies.

For each clique of nonzero weight $c$ use one more copy. Choose a pivot there. Use a free first-register value $y$ at the pivot and zero elsewhere, and second-register values equal to $x_j$ on the other clique sites and zero elsewhere. This yields $\psi(cy\sum_{j\ne\mathrm{pivot}}x_j)$ with the sum over that clique. Choose a phase $f$ on $F$ with polarization $\psi(cuv)$. For example, in a binary basis use diagonal factors $i^{d_l x_l}$ with $d_l=\operatorname{Tr}(c e_l^2)$ and pair factors $(-1)^{\operatorname{Tr}(c e_l e_m)x_lx_m}$ for $l<m$, writing $x_l$ for the binary coordinates here. Fourier weights on $y$ depending on the pivot output synthesize $f(\sum x_j)$ since the characters range over the full dual. Divide locally by the separate $f(x_j)$. The resulting phase is precisely the product over all internal edges. Multiply all these constructions entrywise at the same output labels, which is a single product of local linear maps on the grouped copies. This proves the stated bound.

For odd characteristic a single copy always suffices for the same graph family by the half-scaling in §2. In particular the result applies to known graphs on one prime-dimensional site per party. For qubits it also covers every pure stabilizer state up to local Clifford maps by the [graph-state normal form](https://arxiv.org/abs/quant-ph/0411115). These maps permute local Pauli labels up to phases, so give local permutations on the phase-erased code. This last reduction is unnecessary for the graph-state theorems themselves.

## 7. Exact block optimality under local coordinate selection

For the weighted graphs of §4, the block conversion (1) has a further uniformity property. In the $H_B$ coordinates, a **selector** at site $i$ reads a single input coordinate, times a fixed scalar, for each output coordinate of that site. The chosen index may be an arbitrary function of the local output. This includes noninvertible maps and arbitrary repetitions. The Fourier change from label coordinates is understood before using this definition.

For $s\ge2$ and $p\ge1$ the exact universal cost in this class is
$$
 \left\lceil(p+s-2)/2\right\rceil .
$$
Indeed if $s\ge3$, in the proof of (1) every $y$ value is specified by the output, and each pivot variable is simply its site's last output minus the sum of that site's $y$ values. Thus the sum over $a_s$ has exactly one contributing choice locally. The correction factors are one since all graph phases square to one and the self-pairing is trivial. The columns are independent of $g$. Extra outputs can be evaluated at zero. When $s=2$ each copy already carries two cross-pairings, so simply interchange the two registers on one side to get two outputs.

For the lower bound write $f_i:F^p\to F^{2k}$ for the selector. At $g=0$ the product of all local scalar multipliers must be a nonzero constant, independent of the output. Now activate just edge $ij$, varying its field weight. Comparing amplitudes to the all-zero output removes the graph-dependent scalar. Nondegeneracy of the trace pairing gives
$$
 f_i(x)^t J f_j(y)=x^t y+f_i(0)^t J f_j(0).
$$
Subtract the values with either argument zero. The matrices $V_i$ with columns $f_i(e_l)-f_i(0)$ have $V_i^t J V_j=I_p$ at distinct sites. The Gram matrix of their concatenation is
$$
 \operatorname{diag}(A_1,\ldots,A_s)+\mathbf1\mathbf1^t\otimes I_p,
 \qquad A_i=I_p+V_i^t J V_i .
$$
Put $r_i=\operatorname{rank} A_i$, $a=\dim\bigcap_i\operatorname{im}A_i$. Each $A_i$ is symmetric with diagonal all ones, so $x^t A_i x=(\sum_l x_l)^2$. Hence its image contains the all-ones vector and $a\ge1$. Kernel vectors of the Gram matrix satisfy $A_i x_i=Y=\sum_j x_j$. The choices of $Y$ have dimension at most $a$. At $Y=0$ the kernel dimension is $\sum_i(p-r_i)-(p-a)$ because the sum of the kernels of the $A_i$ is the orthogonal complement of the intersection of the images. Thus the Gram rank is at least $\sum_i r_i+p-2a\ge p+s-2$, and at most $2k$.

**A restriction without the selector hypothesis.** For $s\ge3$ there is no fixed product of arbitrary linear maps taking $k\ge1$ copies to $2k$ outputs for every weighted graph. Any single unit-weight edge forces the maps at its endpoints to have full rank by the bipartite ranks, so all maps are invertible. Choose any centre site and two leaves and take the graph consisting of the two unit-weight spokes. On these sites the input is, up to scaling,
$$
 \sum_{z\in F^{2k}} |z\rangle\otimes|\chi_{Jz}\rangle\otimes|\chi_{Jz}\rangle ,
$$
where the last two registers are in a Fourier basis. The output has the same description with $I$ in place of $J$. Isolated sites factor out. In the leaf-pair space obtained by contracting the centre, the only product lines are the individual displayed product lines, by diagonal matrix rank. Thus invertible leaf maps carry them by permutation and rescaling, forcing the centre map to be monomial in computational coordinates. Every site can be the centre. This reduces to selectors, already excluded. For $s=3$ this proves that $2k-1$ outputs are optimal even for arbitrary local linear maps. For larger $s$ it leaves a gap between (1) and the general upper bound $2k-1$.
