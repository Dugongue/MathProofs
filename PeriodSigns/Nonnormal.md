# Nonnormal fields and signs for elementary abelian Sylow subgroups

Keep the standing assumptions and notation of [Choosing half of every conjugate pair](HalfOrbits.md), including the ordinary BSD formula, finiteness, projected order theorem and functional equations with standard local factors for linear twists over intermediate fields. We impose two extra hypotheses. Every real place splits completely in $T/k$ and $A$ has **good reduction** at finite places ramifying there. These conditions persist over intermediate fields. Use global induction of epsilon factors, equivalently the induced functional equations with the usual local factors.

**Theorem.** Let $G$ have elementary abelian Sylow 2-subgroups. For representations $V$ over **any number field** whose character satisfies
$$
\theta(x)+\theta(x^{-1})\in\mathbb Q\qquad (x\in G)
$$
the normalized leading-term class $Z(V)$ is trivial. In particular this covers all imaginary quadratic coefficient fields. The proof also works for abelian Sylow 2-subgroups if, for every subgroup $C\rtimes P$ with $C$ cyclic of odd order and $P$ a 2-group, the kernel of the action of $P$ on every quotient of $C$ splits off as a direct summand of $P$.

The determinant calculation below concerns a cyclic normal group with a faithful complement action. Its key step is that the same permutation sign controls a discriminant and the parity of ranks over smaller, generally nonnormal fields. We first prove it for squarefree odd order and then remove that restriction. All representations may be split over a common coefficient extension because extension is injective on classes.

## Faithful action, squarefree odd order

Let $G=C_n\rtimes P$ where $n$ is odd and squarefree and $P$ is a 2-subgroup of $U=(\mathbb Z/n)^\times$. If $-1\in P$, the irreducibles induced from faithful weights of $C_n$ are real-valued, so their full rational orbit is all that is needed by the rational orbit lemma. Suppose $-1\notin P$. We want the class of a choice of one from each pair of opposite faithful induced characters to be trivial. Any two choices have equal class by the duality lemma.

If $P$ fixes some prime factor $p$ pointwise, split off $C_p$ as a direct factor. Choose a half on this factor and the full faithful permutation constituent on the remaining factors. The latter is the Möbius sum of the permutation spaces on the cyclic quotients of the remaining odd part with their $P$-actions. Indeed in Fourier coordinates these spaces contain the corresponding weights once, the complement permuting weights with no scalar. The faithful weights have trivial stabilizer in $P$. Thus the product is the required half and reduces by the projection formula to cyclic comparisons. This includes trivial $P$. We now suppose no prime factor is fixed. In particular $n$ is composite, since a nontrivial 2-subgroup at one odd prime contains inversion.

Put $K=\mathbb Q(\zeta_n)$, $F=K^P$, $X=U/P$ and $2l=|X|$. The representations $\rho_x$ induced from faithful cyclic weights are indexed by $x\in X$. They form one rational orbit and are realized simultaneously by $K$ as an $F$-space with $C_n$ acting by multiplication and $P$ by field automorphisms. Write $H\subset X$ for a half, so $H$ and $-H$ partition $X$. Write $C_x$ for the leading terms. The determinant of every $\rho_x$ is the same quadratic or trivial character $\delta$ of $P$, the regular permutation sign inflated to $G$. Indeed the sum of the exponents in a $P$-orbit vanishes modulo each prime of $n$, because the projected subgroup is nontrivial and multiplication by a nonidentity element preserves the sum. On $P$ use the permuted weight basis.

## The primitive BSD product

For $b\mid n$ put $T_b=T^{C_{n/b}\rtimes P}$ and write $[Y]=\prod_{b\mid n}Y(T_b)^{\mu(n/b)}$. The permutation representation of degree $b$ is the sum of the exact-order spaces $W_h$ for $h\mid b$, with one weight for each cyclic character of that order, and $P$ permuting the Fourier basis. Thus $W_n=\bigoplus_{x\in X}\rho_x$ and
$$
\prod_{x\in X} C_x=[\Omega][\operatorname{Reg}][S],
$$
where $S$ comprises the finite BSD factors. Below $\sim$ is equality modulo rational squares.

We give the determinant details to permit arbitrary halves, extending the special quadratic computation in [A mixed odd conductor](LocalRoot.md). Since every $b$ is odd the Sha square classes cancel by the polarization self-pairing criterion used in the companion notes. Torsion orders enter squared. At unramified primes each Frobenius cycle of odd length contributes the original component count up to squares. Each even cycle contributes the square class of the geometric group order by the alternating pairing with $F_v^j-F_v^{-j}$ for a cycle of length $2j$. In the primitive permutation difference the net even count is the multiplicity of eigenvalue $-1$, and the net odd count is the multiplicity of $1$ minus that of $-1$. Both are even by the conjugate pairing of $W_n$. Ramified primes have good reduction. Hence $[S]\sim1$.

Let $M=A(T)\otimes\mathbb Q$ and let $M_h$ be its exact-order part for $C_n$. Put $m_h=\dim M_h^P$ and $r_b=\sum_{h\mid b}m_h$. By semilinear descent $M_n^P$ has dimension $d$ over $F$, with $m_n=2ld$. Each $\rho_x$ has order $d$ at the center by the projected order theorem. Indeed evaluation at the identity coset identifies maps out of the permutation module with $M^P$, and the primitive invariant group algebra acts on this part by $F$. The summed height restricts to the trace of a Hermitian form on $M_n^P$ over $F\otimes\mathbb R$, by adjointness of inverse cyclic actions. Let $D_x=D_{-x}>0$ be its block determinants in one $F$-basis. These represent the projected regulators modulo diagonal factors. More explicitly the permutation contraction is $n$ times the height on $M^P$ by the coset basis. The idempotents for the embeddings of $F$ project the two arguments onto opposite blocks. Using the projected basis and its opposite gives the block pairing times $n$. All basis changes are defined simultaneously, and we discard the common rational factor.

The exact-order spaces are orthogonal, and the height on $T_b$ scales from the top by $b/(n|P|)$. In rational bases the lattice changes are squared indices. Taking the determinant of the trace form and cancelling the lower spaces gives
$$
[\operatorname{Reg}]\sim B\,|\operatorname{disc}F|^d\prod_{x\in X}D_x,\qquad
B=\prod_{b\mid n}(b/(n|P|))^{\mu(n/b)r_b}
\sim\prod_{p\mid n}p^{m_{n/p}} .
$$
For the last equality the total exponent of ranks is $m_n$, even, and the sum over $b$ divisible by $p$ is $m_n+m_{n/p}$.


## Comparing signs

Let $a$ be the absolute conductor norm common to the $\rho_x$, and $P_A$ the ordinary plus comparison over the rationals for $A/k$ after restriction of scalars. By splitting at infinity, conductor-discriminant and good reduction at ramification,
$$
[\Omega]\sim P_A^{2l|P|}a^{-gl}.
$$
Here $g=\dim A$. At each $x$ the critical comparison is represented by $P_A^{|P|}R_x^{-g}$, where $R_x$ multiplies the de Rham-to-Betti determinants of the dual Artin twist over the embeddings of $k$. This follows by tensoring on plus cycles and using transported bases at complex pairs. Choose simultaneous bases over $F$ for the model of $\rho_x$. The determinant line is the same rational character $\delta$ and so $R_x$ may be taken independent of $x$, up to a simultaneous coefficient unit.

Set $\tau_x=\sqrt a\,\epsilon_f(\rho_x)$ with finite character root numbers in Hecke convention. Then $\alpha_x=(\tau_x R_x)^g$ is a diagonal coefficient unit as $x$ varies. Here is the transformation law. At a good rational Frobenius $p$ applied as coefficient automorphism, the determinant resolvent picks up $\delta(p\mathcal O_k)$ by cycling the embeddings. In the unnormalized Gauss factor one gets its inverse. Indeed write $\rho_x$ by induction from its linear weight over $T^{C_n}$. Global root numbers are preserved by induction since the permutation root number is one. All infinite factors are trivial for the Artin characters. The conductor formula inserts the square root of the absolute relative discriminant norm in the Gauss factor. Its Frobenius multiplier is the sign of the permutation on lifts, by the ratio of the field embedding determinants, with the base determinant raised to the extension degree. Complete real splitting makes this ratio real up to a rational sign. The linear Gauss sum contributes the inverse of the transformed weight on the ideal generated by $p$ by changing the unit variable. Together these are exactly the inverse determinant on $p$ of the induced representation, by the cycle formula. Chebotarev gives the claim. The same conventions are detailed in the mixed-conductor note. Also $\tau_x\tau_{-x}=a$ by global duality of Artin root numbers.

The local twist formula gives
$$
\epsilon(A,\rho_x)=\epsilon(A)^{|P|}\delta(\mathfrak N_A)\epsilon_f(\rho_x)^{2g}
$$
for conductor $\mathfrak N_A$ of $A$. At good reduction use the unramified unitary determinant one of the variety, at bad reduction the unramified Artin twist rule including monodromy. At infinity the Artin action is trivial. As $|P|$ is even, writing $\delta(\mathfrak N_A)=(-1)^e$ gives
$$
y_x=\frac{C_x R_x^g}{P_A^{|P|} D_x\alpha_x},\qquad
y_x/y_{-x}=(-1)^{d+e},\qquad
\prod_x y_x\sim B|\operatorname{disc}F|^d .
$$
The last relation uses $\prod_x\tau_x=a^l$, so the remaining conductor factor is a rational square.

We claim
$$
B\sim |\operatorname{disc}F|^e .
\tag{2}
$$
For each $h>1$ dividing $n$ the root number of $W_h$ as an Artin representation is one by its permutation difference, with trivial infinity type. Its even dimension and the same twist rule give $(-1)^{m_h}=\det W_h(\mathfrak N_A)$. On the rotations its determinant is trivial by opposite pairing. On $P$ the determinant is the sign on $(\mathbb Z/h)^\times$ by multiplication.

If $n$ has at least three prime factors, all $h=n/p$ have noncyclic Sylow 2 in their unit group, so regular signs are trivial. If $P$ is noncyclic then $e=0$. If $P$ is cyclic the Sylow 2 of $X$ still needs at least two generators, so $F$ has square discriminant by the embedding permutation sign. This proves (2) in these cases.

Let $n=pq$. Then $P$ must be cyclic, since a noncyclic subgroup of the product of two cyclic 2-groups contains all the elements of order two, including inversion. Write $2^b,2^c$ for the orders of the two Sylow factors of $U$, and $i,j\in\{0,1\}$ for whether $P$ projects onto the full corresponding Sylow factor. The regular signs at $p,q$ restricted to $P$ are $\delta^i,\delta^j$, hence $B\sim(p^j q^i)^e$. If $i=j=0$, $X$ has noncyclic Sylow 2 and square discriminant. Otherwise $X$ has cyclic nontrivial Sylow 2, since quotienting by a generator nonzero modulo two removes one generator and inversion survives. Its regular sign pulls back to the unique nontrivial quadratic character on $U$ trivial on $P$, namely the product of the Legendre symbol at $p$ to power $j$ and that at $q$ to power $i$. This follows by evaluating on a generator of $P$. The embedding determinant of $F$ transforms by this sign and its square is the signed discriminant. The quadratic Gauss sum formula therefore gives absolute discriminant square class $p^j q^i$. This proves (2).

Take the determinant $\Delta_F$ of the embedding matrix of an integral basis of $F$. Since $F$ is totally imaginary, its square is $(-1)^l|\operatorname{disc}F|$. For $Y_H=\prod_{x\in H} y_x$ we have proved
$$
Y_H^2\sim (-1)^{l(d+e)}|\operatorname{disc}F|^{d+e},\qquad
Y_H/\Delta_F^{d+e}\in\mathbb Q^\times .
$$
Translation by $u\in X$ reverses exactly $|uH\setminus H|$ opposite pairs. This gives the same sign on $Y_H$ by the formula for $y_x/y_{-x}$ as on $\Delta_F^{d+e}$ by the permutation of embeddings. Thus $Y_{uH}=u(Y_H)$. Restoring the diagonal factors proves descent for every half. This uses the full discriminant character even when the coefficient field has no imaginary quadratic subfield.


## Removing the squarefree and stabilizer restrictions

For arbitrary odd $n$ with faithful action of $P$ take $b=\operatorname{rad}(n)$. The action on $C_b$ stays faithful because the kernel on units has odd order. Inversion occurs on $C_b$ only when it occurs on $C_n$, since an element inducing inversion must have order two and lifts uniquely among involutions at each odd prime power. Thus in the nonreal case induce a half from $C_b\rtimes P$. By transitivity each induced cyclic weight becomes the sum of the extensions to $C_n$ followed by induction to the group. Every extension is faithful, since its restriction to each subgroup of prime order is nontrivial. No two extensions of one weight become conjugate under $P$ since that weight has trivial stabilizer. This gives one representative per opposite pair upstairs. The real case uses the rational orbit lemma.

Now use the minimal-counterexample reduction of [the half-orbit theorem](HalfOrbits.md). Condition (1) there survives restriction, the class is killed by two, and only groups $C\rtimes P$ with odd cyclic $C$ and abelian 2-group $P$ need consideration. For a complex irreducible, quotient $C$ by the kernel of one of its weights. This kernel is characteristic in $C$ and is the same throughout the orbit. With faithful weights the stabilizer is exactly $P_0=\ker(P\to\operatorname{Aut} C)$. Split $P=P_0\times P_1$ by the hypothesis, automatic for elementary abelian $P$. The group is now
$$
P_0\times(C\rtimes P_1).
$$
Each irreducible under consideration is a linear character $\nu$ on $P_0$ times an induced faithful weight on the second factor. Indeed the weight spaces on the second factor have trivial stabilizer in the complement, and translates of any one line span the irreducible. An orbit is the full product of the two rational orbits by independence of odd and 2-power cyclotomic exponents. Trivial $C$ is already abelian.

If $\nu$ is nonreal, take a half on its orbit and the full orbit on the second factor. The latter is the virtual permutation $W_{|C|}$ on the second factor. The projection formula reduces the product to abelian comparisons over intermediate fields. If $\nu$ is real, it is itself a virtual permutation character, trivial or the difference of a quadratic permutation and a trivial character. Take a half on the second orbit if nonreal and use the faithful-action proof over the intermediate fields from this permutation expression. If both are real no half is needed. Duality permits every other selection. This proves the theorem.

For example, take $C_{65}$ with a complement of order four acting trivially modulo five and by an element of order four modulo thirteen. The faithful half comes from the prime-five calculation. A case requiring both prime projections in (2) uses the action by $-1$ modulo five and by an element of order four modulo thirteen. The complement is cyclic, so the faithful-action computation applies even though the full group's other weights need not meet the splitting condition. Here the second projection is full on the Sylow 2-part, while the first is not. The discriminant square class is five and the sign correction uses the parity from the order-thirteen space.

The argument does not eliminate nonsplit stabilizer kernels or general nonabelian stabilizer representations. For example a cyclic group of order eight acting through its quotient of order four has a kernel of order two which is not a direct summand. The proof for a faithful complement cannot be applied to a nontrivial kernel character by simply quotienting that kernel away.
