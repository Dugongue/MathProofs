# Choosing half of every conjugate pair of Artin twists

Let $A/k$ be principally polarized over a number field, $T/k$ finite Galois of group $G$, and suppose $A$ has semistable reduction at every ramified finite prime. For any number field $E$ and $E[G]$-module $V$ put
$$
M(V)=\operatorname{Res}_{k/\mathbb Q}(H^1(A)\otimes V^\vee).
$$
Use the hypotheses below throughout. We impose the following condition on the character $\theta$ of $V$.
$$
\theta(x)+\theta(x^{-1})\in\mathbb Q\quad(x\in G).
\tag{1}
$$
Equivalently the sum of the multiplicities of a complex irreducible and its conjugate is constant across its rational Galois orbit. This follows by uniqueness of the complex character expansion. The condition allows independent choices of a member of each conjugate pair. It holds automatically over imaginary quadratic fields.

**Theorem.** Under (1) the normalized leading-term class $Z(V)$ defined below has square one for every finite group. It is one for every abelian group, for every odd-order group and for every group with Sylow 2-subgroups of order at most two. More generally it is one whenever every 2-quasi-elementary subgroup is abelian or has Sylow 2-subgroup of order two. The conclusion in these cases is
$$
\frac{L(M(V),1)}{c^+(M(V)(1))}\in E
$$
diagonally in all embeddings, with the leading-term refinement even at positive order. In particular for a cyclic extension of order five, choose $\psi$ faithful and take $\psi\oplus\psi^2$. Its trace $\zeta_5+\zeta_5^2$ generates the quartic cyclotomic field. The result gives the simultaneous value law for this product, including the relative sign across embeddings. It does not single out $\psi$ from this pair.


## Common conventions and two descent lemmas

We work conditionally on OpenAI, [BSD over number fields](https://github.com/openai/math/tree/main/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026), Theorem 1.1, including finiteness, and [Artin twists](https://github.com/openai/math/tree/main/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026), Theorem 1.1. In particular the projected order is the dimension of the corresponding multiplicity space in the rational point representation. This uses the synthetic cohomology comparison in §§8–9 of the latter paper. Assume also the usual functional equations with local epsilon factors for linear twists and the untwisted varieties over all intermediate fields used. The extra functional equations are hypotheses.

Put $U=A(T)\otimes_{\mathbb Z} E$, with the field-summed Poincaré height $h_T$ via the polarization. At every coefficient embedding use the first nonzero Taylor coefficient $C(V)$ at one of the **finite** function of $M(V)$, the period $P(V)=c^+(M(V)(1))$ in [Deligne's conventions](https://publications.ias.edu/node/379), and the determinant $R(V)$ of the pairing
$$
\operatorname{Hom}_G(V,U)\times\operatorname{Hom}_G(V^\vee,U)
\longrightarrow E\otimes\mathbb R,\quad
(f,f')\longmapsto\sum_j h_T(f(v_j),f'(v_j^*))
$$
for dual bases. Averaging proves perfection after scalar extension. The empty determinant is one. Use the multiplicative class
$$
Z(V)=[C(V)/(P(V)R(V))]\in (E\otimes\mathbb C)^\times/E^\times.
$$
The order is the same at every embedding since $U$ comes from a rational representation. Thus $Z=1$ implies the critical-value assertion, including simultaneous zero, whereas working with leading terms also permits virtual subtraction. Classes multiply on sums. Extension of coefficients is injective on classes by passing to a normal closure and fixing the subgroup over $E$. Induction preserves the class by Artin formalism with inertia invariants, transitivity on comparison spaces and Frobenius reciprocity on points. A coset basis repeats the contraction once per coset. Inflation preserves it since trace identifies invariant rational points and heights change by the extension degree. Both factors are rational.

**Duality lemma.** $Z(V)=Z(V^\vee)$. Here are details of the comparison. Work first in a splitting field. For a linear character $\psi$ on any subgroup, use its cyclic extension over the corresponding intermediate field, denoted temporarily by $F/k'$. Use arithmetic Frobenius for Hecke values, conductor $\mathfrak f$, $a=N\mathfrak f$ and conductor $\mathfrak N'$ of the variety away from $\mathfrak f$. Write $s$ for the sum of split toric ranks at $\mathfrak f$, $r$ for the base rank, $d$ for the projected order and $g=\dim A$. Let $\tau_\psi$ be $\sqrt a$ times the product of finite local character root numbers with the standard global additive character. Set
$$
B_\psi=\prod_{\sigma:k'\hookrightarrow\mathbb C}
\sum_{\eta\in\operatorname{Gal}(F/k')}\psi(\eta)^{-1}\tilde\sigma(\eta y)
$$
for a normal basis generator $y$ and chosen lifts of the embeddings. Then $\tau_\psi B_\psi$ is algebraic and transforms by conjugating the character. Indeed realize an automorphism of a finite Galois field of definition by Frobenius at a sufficiently good prime $p$. Iterating along cycles of embeddings multiplies the transformed resolvent by $\psi'(p\mathcal O_{k'})$ for the transformed character $\psi'$. In the unnormalized local Gauss sums the additive character is raised to $p$, giving the multiplier $\prod_{v\mid\mathfrak f}\psi'_v(p)$ by changing unit variables. These factors cancel by the principal idèle relation. The resolvents are nonzero by normal basis.

The period is $P_0 B_\psi^{-g}$ with $P_0$ independent of inversion. Indeed on the Betti side the character function on the lifts $\tilde\sigma h$ is $\psi(h)$, while the de Rham resolvent evaluates to the same function times the local resolvent. Thus one inverse resolvent enters per Lie coordinate after identifying $H^1(1)$ with homology. Real signs coincide for the two characters and the same conjugate stacks are used at complex places. Regulator pairings transpose. The functional equation gives
$$
C(\psi)/C(\psi^{-1})=(-1)^{d+r+s}\psi(\mathfrak N')(\tau_\psi/\sqrt a)^{2g}.
$$
At ramified places the semistable unramified Weil part has unitary determinant one. The ramified twist removes the inertia invariants and the old sign is minus Frobenius determinant phase on the toric space, namely $(-1)^{s_v}$. Elsewhere apply the unramified twist rule. Twisting at infinity preserves the weight-one parameter. These use Deligne, *Les constantes des équations fonctionnelles des fonctions L*, §§3.4, 5.5, 8.12. After dividing periods, the Gauss and resolvent factors together are
$$
\left(\frac{\tau_\psi B_\psi}{\tau_{\psi^{-1}} B_{\psi^{-1}}}
\frac{\tau_\psi\tau_{\psi^{-1}}}{a}\right)^g .
$$
The last fraction is the product of the finite local character values at $-1$. Thus every factor is simultaneous in all embeddings. Brauer induction and compatibility with duality give the lemma for all representations.

**Rational orbit lemma.** A sum of all distinct Galois conjugates of one complex irreducible has class one in a splitting field, even if it has no rational model. To see the multiplicity issue, take a simple rational module $W$ in this orbit, with commuting division algebra $D$ of degree $b$ over its center. Over a splitting field it contains $b$ copies of each constituent. Descend the power of $A_T$ on a stable lattice in $W$ by its integral action and take Weil restriction to the rationals, obtaining $B$. This descent is effective by using the tensor product of conjugates of an ample bundle. First cohomology gives the dual twist. Its plus homology, Lie space, points and rational dual of the dual-variety points are left $D$-modules up to isogeny. The period and height maps between the respective pairs are $D$-linear. Here the action on the dual variety is the transposed action. The height on invariant points is the contraction for $W$ in exchanged arguments by product duality, up to rational scaling from extension of the ground field. These identifications respect the projectors, using the transpose on the opposite argument.


In $D$-bases expand both sides of each map using the same basis of $D$. Over a splitting field take one primitive diagonal idempotent in each matrix block. The selected determinant is the product of the reduced norms over the embeddings of the center, the same real number at every embedding since rows are interchangeable. The full determinant is its $b$-th power. For heights, restricting the map to the selected part pairs that part with the transposed projector on the dual. Hence the two selected determinants are representatives of $P$ and $R$ of the stated orbit sum up to diagonal units.

Make a maximal order $\mathcal O$ in $D$ act integrally by replacing $B$ by the image of the map with coordinates $No_j$ for an integral basis $o_j$ of the order and a common denominator $N$. This is an isogeny onto its image, on which right multiplication on the basis gives integral action matrices. Every finite module for $\mathcal O$ or its opposite has size a perfect $b$-th power. Locally the maximal order is a matrix ring of size $u$ over a division order of degree $v$, $uv=b$, whose residue division field has degree $v$ over the central residue field. The assertion follows from simple module sizes by composition series (Reiner, *Maximal Orders*, §§12–18). By intersecting lattices, relative covolumes of stable lattices are therefore rational $b$-th powers. This applies to plus homology, Néron Lie lattice, free points and the integral dual of free dual points against the reference order lattices. All finite components, real components, torsion on both varieties and Sha are stable as well. In the ordinary BSD formula over the rationals the volume is the absolute plus determinant in integral bases times the real component count by uniformization, using a Néron top differential. The regulator is the analogous absolute height determinant. Thus the absolute leading term for the orbit divided by the absolute selected determinants is a positive rational number by taking the positive $b$-th root. The orbit function has real coefficients and is identical at each embedding, so its nonzero Taylor coefficient is real and the sign is common. This proves the lemma.


## The sign over a prime cyclotomic field

Work over a splitting field. By the two lemmas, $Z(V)^2=Z(V\oplus V^\vee)=1$ under (1). Moreover, real orbits have constant multiplicities and contribute trivially. Within a nonreal orbit, the class depends only on the common sum of multiplicities per pair, since either member can be replaced by its dual. It suffices to take one of each pair. We call such a choice $H$.

First let $T/k$ have odd prime degree $p$. Take $K=\mathbb Q(\zeta_p)$ and faithful $\chi$, so $H$ is a set of $l=(p-1)/2$ exponents modulo $p$, one of $j,-j$ at a time. Put $r=\operatorname{rank} A(k)$ and keep $s,d,a$ as in the duality lemma for the faithful characters, with $d$ common by rationality of points. Put $m=r+s+d$. We give the sign calculation explicitly.

Use a single $K$-basis of the rational trace-zero point space, of $K$-dimension $d$. The summed height is the rational trace of a Hermitian form over $K\otimes\mathbb R$ since the adjoint of a generator is its inverse. Its block determinants in the given basis are positive numbers $D_j=D_{-j}$. They represent the projected regulators with compatible bases. Indeed project each basis vector by the character idempotent and pair with the opposite projection. In the split trace form the trace sums the coordinates, so the pairing is exactly the corresponding block. These bases are permuted by automorphisms acting on coefficients. With $D=\prod_{j\in H}D_j$, the ordinary regulator quotient satisfies
$$
\operatorname{Reg}_T/\operatorname{Reg}_k\sim p^r|\operatorname{disc}K|^d D^2,\qquad
|\operatorname{disc}K|=p^{p-2},
$$
where $\sim$ means up to rational squares. Indeed the invariant part has height scaled by $p$, and the determinant of the trace form with conjugation on an integral basis is the absolute discriminant. On both sides a change from rational to integral point bases enters squared by the principal polarization.

Write $S$ for the Sha order times finite component counts divided by squared torsion order in BSD. Then $S_T/S_k\sim p^s$. For Sha the odd-primary orders are squares and the 2-primary square class is unchanged under odd-degree extension by [Poonen–Stoll, Theorem 8](https://arxiv.org/abs/math/9911267) and [Česnavičius, Lemma 3.4](https://arxiv.org/pdf/1402.2939). For unramified places use *Artin twists*, Lemma 10.5, or repetition at split places. At total ramification the local ratio is $p^{s_v}$ times the order of the $p$-torsion of a perfectly antisymmetrically paired finite group by [Betts–Dokchitser, Theorem 3.2.3(c) and Corollary 3.2.4](https://arxiv.org/abs/1405.3151). The latter is square since on the odd primary part the pairing is alternating and elementary divisors occur in pairs.

The ordinary volume satisfies $\Omega_T/\Omega_k^p=a^{-gl}$ by conductor-discriminant, base change of minimal differentials at semistable or unramified places and splitting at infinity. In the period formula of the duality lemma take $P_0=\Omega_k$ up to a common rational factor. To see this, take rational plus cycles at real places and at complex pairs stack the full period matrix and its conjugate using transported cycles. The field basis determinant to power $-g$ in restriction of scalars supplies the discriminant factor and cancels the conjugation signs of the complex stacks. The remaining lattice indices, real component counts and differential ideal norms are rational.

Write $C_j=C(\chi^j)$ and use corresponding subscripts on the Gauss sums and resolvents. The normalized coordinate is represented by $z_j=C_j B_j^g/(\Omega_k D_j)$. Choose $h$ with $2h\equiv1\bmod p$. Set
$$
\alpha_j=\chi^{hj}(\mathfrak N')(\tau_j B_j)^g,\qquad
y_j=z_j/\alpha_j.
$$
The $\alpha_j$ are conjugates in $K^\times$. The functional equation in the duality lemma gives $y_j/y_{-j}=(-1)^m$ since $\tau_j\tau_{-j}=a$ for these odd-order characters. Furthermore
$$
\prod_{j\ne0}y_j
=\frac{\operatorname{BSD}(A/T)}{\operatorname{BSD}(A/k)}
\frac{1}{\Omega_k^{2l}D^2 a^{gl}}
\sim p^m .
$$
Here $\operatorname{BSD}$ denotes the ordinary first nonzero coefficient. The Gauss powers and the volume contribute $a^{-2gl}$, a rational square.

Consequently $Y_H=\prod_{j\in H}y_j$ satisfies $Y_H^2\sim (-1)^{lm}p^m$. Let $\Delta$ be a Vandermonde determinant on the primitive $p$-th roots. Its square is the signed discriminant $(-1)^l p^{p-2}$, so $Y_H/\Delta^m\in\mathbb Q^\times$. This identifies the two candidates at one embedding. The simultaneous choice follows from the permutation sign. Multiplication by a unit $u$ on the exponents permutes the opposite pairs and reverses $|uH\setminus H|$ of their orientations. The permutation of pairs has even sign on the full set, so
$$
Y_{uH}=(-1)^{m|uH\setminus H|}Y_H
=\sigma_u(Y_H),\qquad \sigma_u(\zeta_p)=\zeta_p^u .
$$
After restoring the $\alpha_j$ this proves the diagonal assertion. For $p\equiv1\bmod4$ the discriminant is positive. Merely choosing the positive square root at every embedding would lose the sign when $m$ is odd.


## The order-four base case

Let $T/k$ be cyclic quartic with intermediate quadratic field $L$ and faithful $\chi$. Use $E=\mathbb Q(i)$ and $J$ a generator with $\chi(J)=i$. In the anti-invariant part for $J^2$ of the free point lattice use a Gaussian basis. Let $D$ be the positive determinant of $h_T(x,y)-i h_T(Jx,y)$ in that basis. The two eigenspace bases $x\mp iJx$ give contraction twice this matrix. Realification gives determinant $D^2$, so $\operatorname{Reg}_T/\operatorname{Reg}_L\sim 2^{r_L}D^2$ for $r_L=\operatorname{rank} A(L)$, by height scaling on the other part and a squared index.

Write $e,f$ for ramification and residue degrees in $T/k$ and $t_v$ for toric rank. Put $u=\sum_{e=4}s_v+\sum_{e=f=2}t_v$. Then $S_T/S_L\sim2^u$. Both Sha orders are squares by the same self-pairing criterion over even degrees. For components, proper decomposition gives square ratios by repetition. At full decomposition and $e=1$ both residue degrees are even. With Frobenius $F$ on the geometric group, composing its perfect symmetric pairing with $F^j-F^{-j}$ gives an alternating pairing with radical $\ker(F^{2j}-1)$. The two fixed-group sizes therefore have the same square class. At $e=4$ use the totally ramified formula cited above at degrees four and two. The extra torsion orders have the same square class since multiplying the antisymmetric pairing by either even integer gives an alternating pairing modulo the corresponding torsion with trivial radical. At $e=f=2$ the monodromy lattice doubles in the semistable component formula, changing geometric order by $2^{t_v}$. On both quotients the original Frobenius preserves the discriminant pairing and the residue action is its square. Thus the even-degree argument gives the claimed ratio.

With $P_0$ as in the duality lemma, $\Omega_T/\Omega_L\sim \pm a^{-g}P_0^2$. Indeed the field discriminant quotient is $|\Delta_k|^2 a^2$, minimal differential factors enter squared, and at a real place becoming complex the ratio is the square of complex volume divided by real volume squared. The latter equals the absolute minus determinant squared up to rational squares by stacking plus and minus cycles. Real split and complex places give the other squared determinants directly. Passing from absolute to ordinary squares costs only a sign. Combining the functional equation and product as above gives
$$
\left(C(\chi)/(D P(\chi))\right)^2
\in 2^{r_L+u}\chi(\mathfrak N') E^{\times2},
$$
since signs are squares and the Gauss contribution is $(\tau_\chi B_\chi/a)^{2g}$. Comparing quadratic and untwisted root numbers gives $(-1)^{r_L+u}=\chi^2(\mathfrak N')$. Indeed $\chi^2$ ramifies at $e=4$, takes unramified Frobenius value $-1$ at $e=f=2$ with conductor exponent $t_v$ for $A$, and has trivial infinity type and global root number one by the zeta quotient. Therefore the class displayed is square by $(1+i)^2=2i$. The opposite normalized coordinate is the complex conjugate, since comparison uses plus cycles and $D$ is real. This proves the order-four case.

## From prime orders to groups

For a cyclic group of order $n>2$ choose a subgroup of odd prime order dividing $n$, or of order four if $n$ is a power of two. Induce a choice of one character from every faithful opposite pair on the subgroup. The result takes one member of every opposite pair upstairs whose restriction is faithful. In particular it takes one from every faithful pair upstairs. The other terms group by exact order, each present order contributing one from every opposite pair of that order. This follows because faithfulness of the restriction depends only on exact order. Remove those smaller orders by induction through cyclic quotients. Any other choice has the same class by duality. This proves the cyclic assertion and therefore the abelian one by taking the common cyclic quotient on each rational orbit.

For general $G$, condition (1) survives restriction. A minimal counterexample among subgroups must be 2-quasi-elementary. Indeed if it is not quasi-elementary, Solomon induction writes the trivial character as an integral combination of permutation characters on cosets of proper subgroups. In the noncyclic $p$-quasi-elementary case for odd $p$, the same holds for $p$ times the trivial character by [Dokchitser](https://arxiv.org/abs/1006.5752). Tensor by $V$ and apply the projection formula. An odd power of the class is trivial and its square is trivial, which suffices.

For a 2-quasi-elementary group with Sylow subgroup of order two write the group as $C_+\times(C_-\rtimes C_2)$, where the odd cyclic factors are fixed and inverted, respectively. This follows prime by prime on the odd cyclic normal subgroup. Every irreducible of the second factor is real-valued, either a sign or a pair induced from inverse characters. Each rational orbit sum on the second factor is a virtual permutation character. For a sign use the difference between the regular quotient of order two and the trivial character. For a pair use the permutation on cosets of a reflection in the corresponding dihedral quotient. Its restriction to the rotations is regular and the reflection interchanges opposite weights. Möbius inversion over rotation orders isolates exactly the desired orbit.

The orders of the two factors are coprime, so rational orbits are products by cyclotomic independence. In a nonreal orbit one may select a half on the first factor and the full orbit on the second. The permutation expression and induction reduce this to the cyclic assertion over intermediate fields. Real orbits were already settled. This completes the theorem.

The calculation compares products with rational symmetrization. For instance in order five it does not fix the relative magnitudes of two different inverse pairs. For general groups it leaves a possible element of order two on nonabelian 2-quasi-elementary subgroups with larger Sylow subgroups.
