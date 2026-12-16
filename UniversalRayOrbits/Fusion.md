# Independent approximation on closed sets and on the full orbit

Fix a number field $K\subset\mathbf C$ and write $G=\operatorname{Gal}(K^{\rm ab}/K)$ with Haar probability measure. At finite modulus $m$ include all real places, write $L_m$ for the ray field and $G_m$ for the ray group, and let $F_m(g)=g(\alpha_m)$ for the identity-class division value of Howe, Huffman, Kohlmeyer and Kruer, [*Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1). For a real embedding let $c\in G$ be complex conjugation and call data symmetric when $u(cg)=\overline{u(g)}$. At a nonreal embedding impose no such constraint.

We approximate two targets at once. On a closed set of automorphisms we prescribe the original conjugates with absolute error tending to zero. On the whole Galois group we prescribe the shape of the orbit after dividing by a single positive scalar.

## Theorems

Use the Fourier convention $\widehat f(\chi)=\int_G f(g)\chi(g)^{-1}\,dg$ and write $b_\chi=b_\chi(1)$ as in the cited paper, equation (27). Let $\mathcal C$ consist of the functions in the norm under consideration satisfying
$$
\widehat f(1)=0,\qquad
z_\chi=\widehat f(\chi)/b_\chi,\qquad
z_{\chi^{-1}}=\overline{z_\chi},\qquad
z_\chi\ge0\ \text{if }\chi^2=1.
$$
Take either the uniform norm on continuous functions or $L^p(G)$ for any $1\le p<\infty$.

**Theorem A.** For every $K$ there exists a closed infinite subgroup $H\subset G$ of Haar measure zero, with $G/H$ a countable product of cyclic groups of the same odd prime order. Let $S$ be any finite union of cosets of $H$. Given any symmetric continuous $u:S\to\mathbf C$, there exist a cofinal divisibility chain $m_j$ and real $R_j\to+\infty$ with
$$
\sup_{g\in S}|F_{m_j}(g)-u(g)|\longrightarrow0,\qquad
F_{m_j}/R_j\longrightarrow f
$$
in the chosen norm exactly when $f$ lies in the norm closure of the continuous members of $\mathcal C$ vanishing on $S$. In the uniform case this says precisely $f\in\mathcal C$ and $f|_S=0$. For real embeddings $c\in H$, and in every finite $L^p$ norm the criterion then simplifies to $f\in\mathcal C$ alone.

One may prescribe the first approximation on each of **countably many** distinct cosets with arbitrary continuous symmetric data on each, uniformly on every finite subcollection. Apply the criterion to every finite subcollection. In the uniform norm the condition is vanishing on their union in addition to $f\in\mathcal C$. Taking $f=0$ always works.

**Theorem B.** For a real embedding the result holds for any closed $c$-stable $S$ for which $U=G\setminus S$ meets every coset of $G^2$ and is contained in no coset of a proper open subgroup. In finite $L^p$ norms the exact criterion is $f\in\mathcal C$ and $f=0$ almost everywhere on $S$. In particular one can prescribe the unscaled values uniformly on clopen sets of measure arbitrarily close to one.

For the last assertion take the quotient in Theorem A and project further to $\mathbf F_\ell^a$. Take $U$ to be the preimage of zero and the $a$ standard basis vectors. Squaring maps onto this odd-order quotient, and the differences of points of $U$ generate $G$. Its measure is $(a+1)/\ell^a$. Take $f=0$.

## 1. A finite deformation principle

We give the analytic reduction explicitly. The inputs are (27), (37), (41), and Proposition 5.1 of the cited paper. At level $m$ the coefficients of $F_m$ on $G_m$ are
$$
C_\chi=b_\chi\prod_{\mathfrak p\mid m,\ \mathfrak p\nmid\mathfrak f_\chi}
\frac{1-\chi(\mathfrak p)^{-1}/N\mathfrak p}{1-1/N\mathfrak p}.
$$
The finite conductor is $\mathfrak f_\chi$. The $b_\chi$ are absolutely summable over all finite characters and nonzero by normality and Fourier diagonalization. The Euler factors obey conjugate symmetry and are positive at quadratic characters. Hence the ratio conditions defining $\mathcal C$ at a fixed level can equivalently use $C_\chi$. Necessity of the Fourier and vanishing conditions follows by continuity of Fourier coefficients, constancy of the mean $b_1$, and uniform convergence to zero on $S$ after division.

A finite-level function below means a function pulled back from a ray group. Suppose $w\in\mathcal C$ at a finite level $m$ vanishes on $S$, with every nontrivial coefficient nonzero. Let $v$ be a mean-zero function there obeying the ratio symmetry, allowing either sign at quadratic characters. For all sufficiently large $R$, the function
$$
b_1+Rw+v
\tag{1}
$$
can be approximated arbitrarily closely in uniform norm by $F_{mb}$, with $b$ squarefree and supported on arbitrarily large fresh primes.

Indeed choose logarithms of $(\widehat w(\chi)+R^{-1}\widehat v(\chi))/C_\chi$ at nontrivial characters. These are uniformly bounded for large $R$, real at quadratic characters and conjugate on inverse pairs. At the trivial character assign zero. By Fourier inversion the logarithms are $\sum_h s_h(1-\chi(h)^{-1})$ for a bounded real array of sum zero on $G_m$. Set $t_h=s_h+\log(R)/|G_m|$. The entries become nonnegative and the exponents increase by $\log R$ at all nontrivial characters.

For each $h$ choose fresh primes of norm above $Y$ in that ray class with sum of reciprocal norms within $1/Y$ of $t_h$, possible by Chebotarev and divergence of the reciprocal sum in each class. Let $b$ be their product. The logarithms of the new factors at old characters have first terms $(1-\chi(h)^{-1})/N\mathfrak p$, with total error tending to zero by the bound on the reciprocal sum. At fixed $R,m$ all products are uniformly bounded since each factor has modulus at most $(N\mathfrak p+1)/(N\mathfrak p-1)$. The new characters have conductors involving primes of norm above $Y$, so absolute summability makes their entire contribution tend to zero uniformly. This proves (1).

Consequently it suffices to approximate $f$ in norm by such $w$, and $u-b_1$ on $S$ by restrictions of such $v$ at the same level. At each step one can require a multiple of any prescribed modulus. Take $R$ sufficiently large to suppress $(v+b_1)/R$ and then approximate (1) in absolute error. Requiring divisibility by the previous output modulus and $(j!)$ at step $j$ gives cofinality. For countably many cosets use the first $j$ at step $j$.

## 2. The real case

When $K\subset\mathbf R$, the equality $F_m(cg)=\overline{F_m(g)}$ gives $\overline{C_{\chi^{-1}}}=\chi(c)C_\chi$. Hence the ratio symmetry means exactly symmetry of the function. In particular $b_1$ is real. We first prove Theorem B.

Let $P$ average over the compact subgroup $G^2$. It retains exactly the self-inverse Fourier coefficients. There is a $c$-stable clopen set $V\subset U$ meeting every coset of $G^2$ and contained in no coset of a proper open subgroup. Indeed the quotient map is open, so finitely many clopen subsets of $U$ suffice to cover the quotient by their images. Include a full coset of some open subgroup $N$ lying in $U$. Also include clopen neighborhoods within $U$ of a finite collection of points whose images modulo $N$ affinely generate $G/N$, possible by the hypothesis on $U$. Thus the differences of points of the resulting set generate $G$. Add the $c$-translates. Then $P1_V$ is bounded below by some $\delta>0$, by local constancy and positivity.

Average $f$ over kernels of successively finer cofinal ray quotients to obtain $f_j$. These converge in the required norm by uniform continuity for continuous functions and by density and contractivity for finite $p$. They belong to $\mathcal C$. Take the quotients fine enough to see $V$ and $c$. Write $S_j$ for the inverse image of the projection of $S$ there. These sets decrease to $S$, and $\|e_j\|\to0$ for $e_j=1_{S_j}f_j$, by the vanishing condition and convergence. The functions
$$
w_j=f_j-e_j+1_V\,\frac{P e_j}{P1_V}
$$
are symmetric, vanish on $S$, retain exactly $P f_j$ under $P$, and approach $f$ since the correction has norm at most $\delta^{-1}\|e_j\|$.

We may perturb $w_j$ arbitrarily little in the space of symmetric mean-zero functions supported off $S_j$ to have all nontrivial coefficients nonzero with the required quadratic signs. First make each nontrivial quadratic ratio strictly positive by prescribing tiny increments on the quotient by squares and lifting the corresponding symmetric mean-zero function $a$ by $1_V a/(P1_V)$. This preserves the mean. For every nontrivial character the Fourier functional is nonzero on the space of allowed perturbations, since it is nonconstant on the image of $V$. Indeed the symmetric functions of mean zero supported on this image span over $\mathbf C$ all mean-zero functions there, by decomposition under the conjugate-linear involution $z(g)\mapsto\overline{z(cg)}$. Thus we can avoid the finitely many proper real subspaces where coefficients vanish while keeping strict positivity.

Finally approximate $u-b_1$ on $S$ by symmetric functions on the finite images, using uniform continuity and symmetrization. Extend by zero and correct the real mean on $V$ by a constant multiple of $1_V$. This gives $v$ as required. Theorem B follows. For the real case of Theorem A, the subgroup constructed below contains $c$. The complement of finitely many of its cosets meets every square coset since $G^2$ maps onto the infinite odd quotient. It lies in no proper open coset since it has full measure. Thus Theorem B applies.

## 3. A subgroup supporting interpolation at nonreal embeddings

Fix an odd prime $\ell\ge7$ prime to the class number of $K$. Take an infinite sequence of distinct rational primes $p$ splitting completely in a fixed finite Galois extension $M/\mathbf Q$ containing $K,\mu_\ell$ and $\ell$th roots of generators of the units of $K$. Avoid $\ell$. At one place $\mathfrak p$ over each $p$, the residue group has a character of order $\ell$ trivial on the global units, by splitting. It extends to an order-$\ell$ character $\delta_p$ of the ordinary ray group at $\mathfrak p$, since the ordinary class group has order prime to $\ell$. It is nontrivial on inertia there and unramified elsewhere. These characters are independent by their separate inertia groups. Put $H=\bigcap_p\ker\delta_p$. Compactness and independence identify the quotient with $\prod_p\mathbf Z/\ell\mathbf Z$. Thus $H$ is null and contains $c$ in the real case. It is infinite since $G$ has an infinite pro-two quotient from the cyclotomic tower and $G/H$ has odd exponent.

Suppose now $K\not\subset\mathbf R$. Write $S=\bigcup_{i=1}^k g_iH$. At any prescribed starting level $m_0$ we can enlarge to $m$ so that the restrictions to the image of $S$ of the following functions span **all complex functions as a real vector space**:
$$
C_\chi z\chi+C_{\chi^{-1}}\bar z\chi^{-1},\qquad
z\in\mathbf C,\qquad \chi^2\ne1 .
\tag{2}
$$
This remains true after deleting any one inverse pair.

Indeed, by passing to an infinite subsequence, the list $(\delta_p(g_i))_i$ is constant. Choose two primes $q<p$ from it outside $m_0$, with $p>|G_{m_0}|$. Enlarge the modulus by the two chosen places. The image of $S$ is contained in $\ker\delta$ for $\delta=\delta_p\delta_q^{-1}$. Also $p\nmid|G_m|$ since the added kernel has order dividing $(p-1)(q-1)$.

Write $\iota$ for complex conjugation and choose a place of $M$ above $\mathfrak p$. Its $\iota^{-1}$-translate restricts to a different prime of $K$, since otherwise triviality of the decomposition group in $M/\mathbf Q$ would force $\iota$ to fix $K$ pointwise. Thus the conjugate ray field $\iota(L_m)$ is unramified after base change to $M$ at the chosen place, whereas inertia acts on $L_m$ through its full local inertia since $M$ is split there. Choose an inertia lift acting by $d$ on $L_m$ with $\delta(d)\ne1$. It fixes $\iota(L_m)$ and all roots of unity of order $|G_m|$.

For each character $\chi$ the number $D_\chi=\overline{C_{\chi^{-1}}}/C_\chi$ is nonzero and transforms under this inertia lift by $\chi(d)^{-1}$, by the formula $C_\chi=|G_m|^{-1}\sum_g g(\alpha_m)\chi(g)^{-1}$. In particular the $\ell$ numbers $D_{\chi\delta^a}$ are distinct. If a real functional $\operatorname{Re}\sum_g a_g y_g$ on the image of $S$ kills (2), testing all $z$ gives
$$
\sum_g a_g\chi(g)+D_\chi\sum_g\bar a_g\chi(g)=0
$$
at every retained character. In each $\delta$-orbit at most one character is self-inverse and at most two more are deleted. The two sums are constant on this orbit. Distinctness of the ratios forces both sums to vanish, hence all $a_g=0$ by Fourier inversion. This proves the assertion.

## 4. Small corrections without a uniform inverse bound

For sufficiency it is enough by approximation to treat a continuous $f\in\mathcal C$ vanishing on $S$. Fix an accuracy. Average $f$ over a sufficiently small open subgroup $H_0$ of $H$, obtaining $f_0$ as close to $f$ as desired in the given norm. Here we work in uniform norm, using uniform continuity. Such averages retain exactly the Fourier coefficients trivial on $H_0$, hence preserve $\mathcal C$. The average $f_0$ still vanishes on $S$.

Choose the starting level fine enough that its kernel intersects $H$ inside $H_0$, and use §3 once. The space of $H_0$-invariant functions on $S$ is finite dimensional and, on choosing the starting level fine enough to distinguish its finitely many $H_0$-cosets, all these functions factor through the chosen image. The surjectivity in (2) supplies a fixed real-linear lifting into finite functions with only non-self-inverse frequencies, satisfying ratio symmetry. Average the lifts over $H_0$ so that they too are invariant. Their restrictions are unchanged. This fixed lifting has finite operator norm from the supremum norm on the finite list to the global supremum norm.

Now approximate $f_0$ by its averages over arbitrarily fine ray kernels. Their restrictions to $S$ approach zero uniformly. Subtract their lifts to make them identically zero there at arbitrarily small cost. This gives a finite function in $\mathcal C$ vanishing on $S$, close to $f$, since the lifts preserve ratio symmetry and do not change any self-inverse coefficient.

Apply §3 again above that finite level, first ensuring that the projection on $S$ distinguishes a fine enough partition to approximate $u-b_1$ by finite data. Lift these data by (2) to obtain $v$. We also require a small perturbation of the finite approximation to $f$. Make each nontrivial quadratic ratio strictly positive by adding arbitrarily small positive increments where necessary and cancelling the resulting change on $S$ by (2). For each non-self-inverse pair choose any coefficient change in (2) and cancel its restriction by using all the other pairs, possible by the deletion assertion. Thus no such pair is forced to vanish on this affine space of choices. Avoid the finitely many proper affine subspaces where some pair vanishes, with arbitrarily small perturbation. This gives $w$. Principle (1) proves sufficiency.

Finally suppose the asserted limits exist in a finite $L^p$ norm at a nonreal embedding. Fix a small subgroup $H_0$ as above to approximate $f$ in that norm by its $H_0$-average. Average $(F_{m_j}-b_1)/R_j$ over $H_0$ as well. These continuous finite functions belong to $\mathcal C$ and converge to that average in norm. On $S$ their restrictions tend uniformly to zero by the unscaled convergence there. Subtract the fixed lifts for this $H_0$ as before. These corrections vanish in supremum norm in the limit and leave functions in $\mathcal C$ vanishing on $S$. Letting the initial averaging error tend to zero proves the claimed closure condition. $\square$

## 5. Simultaneous algebraic conditions

In either theorem one can additionally require that for every fixed finite abelian $E/K$ and every positive integer $a$, eventually the $a$th power of the trace of $\alpha_{m_j}$ to $E$ and its normal-basis dual are both completely normal over $K$. This means that each orbit under any subgroup of $\operatorname{Gal}(E/K)$ is a basis over the corresponding fixed field. One may use either ordinary or normalized trace.

Indeed, include the first $j$ fields in an enumeration at the base level of stage $j$ and impose the powers up to $j$. In (1) the parameters $t_h$ can be taken strictly positive by increasing $R$. Small open variations preserve all approximation inequalities. The finite vector of the deformation has Fourier coefficients
$$
C_\chi\exp\left(\sum_h t_h(1-\chi(h)^{-1})\right).
$$
Its values on every real open box are Zariski dense in the complex affine hyperplane of mean $b_1$. A polynomial vanishing there vanishes for all complex parameters by the identity theorem applied successively. Complex Fourier inversion and the exponential then give arbitrary nonzero entries at all nontrivial frequencies.

For an abelian quotient $A$, complete normality of the coordinate vector $X$ is ensured by the nonvanishing of the determinants $(X_{uv^{-1}})_{u,v\in B}$ for all subgroups $B$ of $A$. These determinants are nonzero polynomials as witnessed by the identity coordinate vector. Normal-basis duality is a rational involution on the normal locus, since in unnormalized Fourier coordinates $r_\chi=\sum_g X_g\chi(g)^{-1}$ it replaces $r_\chi$ by $1/r_{\chi^{-1}}$, by the trace pairing and character orthogonality. Coordinatewise powering is surjective over the complex numbers. Hence the simultaneous tests give a nonempty Zariski open set, using irreducibility and the finite number of tests. It is invariant under nonzero scaling and every normal vector has nonzero mean, so it meets the hyperplane of prescribed nonzero mean in a dense open set. Normalized trace is coset averaging, surjective on these hyperplanes by repeating coordinates. Thus the inverse images of all tests meet the real deformation box by its Zariski density. The tests persist under sufficiently close uniform approximation at actual higher levels, since averaging is contractive. Passing to ordinary traces changes only nonzero scalar factors. $\square$

## 6. A chain with uniform control on increasing sets of full limiting measure

For a real embedding there exists one cofinal chain of moduli such that **every** measurable complex-valued function satisfying conjugation symmetry almost everywhere is the almost-everywhere limit of a subsequence of the original orbit functions. The eventual complete normality assertions of §5 can be retained.

Indeed, take the finite quotients $\mathbf F_\ell^j$ from the beginning of this article using the first $j$ coordinates. Remove the preimages of zero and the standard basis vectors, leaving clopen sets $S_j$. They increase, since every removed point projects to a removed point, and their union has full measure. Take a sequence $a_j$ of symmetric locally constant functions which repeats each member of a countable family dense in measure infinitely often. One such family is obtained by symmetrizing functions with rational real and imaginary parts on the cofinal ray quotients. Density follows by truncation, approximation in $L^1$ by finite averages, and symmetrization.

At stage $j$ approximate $a_j$ uniformly on $S_j$ within $1/j$, taking $f=0$ in Theorem B. The proof allows an arbitrary starting modulus and finitely many trace tests, so require divisibility by $(j!)$ and the previous level and impose §5 with its increasing finite lists. The errors relative to $a_j$ tend to zero at every point of the full-measure union. For any given measurable target choose successively later $a_j$ differing from it by more than $2^{-i}$ on a set of measure less than $2^{-i}$ at selection $i$. Summability shows that almost every point lies in only finitely many of those exceptional sets. This proves the result. The subsequence and exceptional null set may depend on the target. $\square$
