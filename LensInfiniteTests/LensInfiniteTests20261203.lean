import Mathlib.Data.Nat.Find
import Mathlib.Data.Nat.Basic

/-!
# Torus tests recover odd-order finite homotopy types

Call a space odd-order and \(\pi\)-finite if it has finitely many components and every positive homotopy group is finite of odd order, with those groups vanishing above some degree. Different primes may occur in the same group or in different homotopy groups, and the fundamental group may act nontrivially. For a \(\pi\)-finite space \(S\), denote its homotopy cardinality by
\[
 h(S)=\sum_{s\in\pi_0S}\prod_{i>0}|\pi_i(S,s)|^{(-1)^i}.
\]
For an odd-order space this number lies in \(\mathbb Z_{(2)}\). Write \(L^jS=\operatorname{Map}(\mathbb T^j,S)\) for the \(j\)-fold iterated free-loop space, where \(\mathbb T^j=(S^1)^j\) and \(L^0S=S\).

**Finite precision theorem.** Let \(S\) be odd-order, \(\pi\)-finite and \(d\)-truncated, with \(d\ge1\). For every \(t\ge1\) put \(J=d(t-1)+1\). Then
\[
 h(S)\ \equiv\ \sum_{j=1}^J (-1)^{j-1}\binom Jj\,|\pi_0 L^{j-1}S|\pmod {2^t}.
 \tag{1}
\]
Thus the ordinary torus tests with ranks \(0,\ldots,d(t-1)\) already determine \(h(S)\) to precision \(2^t\). The bound on ranks only uses truncation and precision. Degree zero is immediate, since the number of components is already \(h(S)\). This is an extension of Yanovski's torus extrapolation for primary spaces to arbitrary odd-order spaces, using coordinate reflections and an obstruction calculation with local coefficients. The proof also gives the stated finite precision bound directly. [Lior Yanovski, Homotopy Cardinality via Extrapolation of Morava-Euler Characteristics, Theorem B and Section 2](https://arxiv.org/abs/2303.02603)

**Cancellation and reconstruction.** Let \(A\to B\) be a map of finite CW complexes, and let \(A\to Y\to B\) and \(A\to Z\to B\) be marked families with odd-order \(\pi\)-finite \(d\)-type fibres. If their fibrewise free-loop objects with the constant-loop markings are equivalent under \(A\) over \(B\), the marked families are equivalent. In particular ordinary relative homotopy-class counts on probes of dimension at most \(\max(\dim A,d+1)\) classify the families, by the bounded marked reconstruction theorem. The case of a point base and no marking gives absolute free-loop cancellation for all odd-order \(\pi\)-finite spaces. This allows nonnilpotent actions, for example a \(C_3\) action of order three on a two-dimensional \(\mathbb F_5\)-module in degree two.

## 1. Reflections remove one coordinate at a time

Let \(E_m=(C_2)^m\) reflect the \(m\) torus coordinates independently, and let \(H\le E_m\). Call an index \(i\) removable in height \(d\) if every set \(I\) of at most \(d\) indices containing \(i\) has nontrivial combined sign on \(H\). In this case the projection dropping coordinate \(i\) induces an equivalence
\[
 \operatorname{Map}((\mathbb T^{[m]\setminus\{i\}})_{hH},S)
 \ \simeq\
 \operatorname{Map}((\mathbb T^m)_{hH},S).
 \tag{2}
\]
Here the subscript \(hH\) denotes the homotopy quotient. The projection has an \(H\)-equivariant section given by setting the \(i\)-th coordinate to the basepoint.

To prove (2), first work in a connected component of \(S\). The fundamental group of the right-hand source is \(\mathbb Z^m\rtimes H\). A homomorphism to an odd-order group kills \(H\). Each reflected generator \(x_a\) is conjugate to \(x_a^{-1}\) by some element of \(H\), so it too is killed. All such homomorphisms therefore factor through the torus coordinates fixed pointwise by \(H\), and that set does not include \(i\). The same description applies on the left and \(\operatorname{Map}(-,B\pi_1S)\) is the conjugation groupoid of these homomorphisms.

For a fixed such homomorphism and any finite odd-order abelian local coefficient module \(M\) pulled back from a homotopy group of \(S\), the \(H\)-action on \(M\) is trivial. Cohomology on the homotopy quotient is the \(H\)-invariant torus cohomology by the spectral sequence of the homotopy quotient and averaging. Split the torus into fixed and moved coordinates. On the moved coordinates the module has trivial monodromy. Their cellular cochain groups split into exterior monomials, with zero differential and \(H\)-action by the product of the indicated signs. This decomposition can be seen on the product cellular resolution, using the single vertex and edge on each circle. The fixed coordinates give the ordinary local coefficient complex. A moved monomial with a nontrivial sign contributes no invariant, since multiplication by two is invertible on all these coefficient groups. Thus deleting coordinate \(i\) induces an isomorphism on cohomology through degree \(d\), and an injection in every degree by its section. It follows through the Postnikov tower that the mapping spaces are equivalent. At a layer with group \(M\) in degree \(a\le d\), the obstruction is in degree \(a+1\) and cannot disappear under pullback by injectivity, while the homotopy groups of a nonempty space of lifts are given by cohomology in degrees \(a,a-1,\ldots,0\). This proves (2), componentwise for disconnected \(S\).

Mapping into \(S\) exchanges the homotopy quotient with homotopy fixed points for the induced action on \(L^mS\). The map
\[
 \pi_0((L^mS)^{hH})\longrightarrow(\pi_0 L^mS)^H
\]
is bijective. Each component of the torus mapping space is odd-order by the cellular construction of this mapping space. A fixed connected component has a homotopy quotient over \(BH\), whose fundamental-group extension has a complement unique up to conjugation by the odd-order kernel, by Schur–Zassenhaus. Obstruction theory for sections then has vanishing cohomology above degree zero, since the higher coefficient modules have odd order. This gives one component of homotopy fixed points over each fixed component, and establishes the bijection.

## 2. New tests come in large orbits

Let \(F_m(S)\subseteq L^mS\) be the union of components not factoring, up to homotopy, through a projection dropping any one coordinate, with \(F_0(S)=S\). Each component has a unique minimal coordinate support, by Yanovski's Proposition 2.5. In brief, coordinate projection followed by basepoint insertion defines commuting idempotents on homotopy classes. A class is in the image of an idempotent exactly when it is fixed by it, so simultaneous membership in two images is membership in the image for the intersection of the retained coordinate sets. Iterating finds the unique support. Coordinate reflections preserve \(F_m(S)\).

For any component in \(F_m(S)\), its stabilizer \(H\) has no removable coordinate by (2) and the bijection on components of homotopy fixed points. Equivalently every coordinate occurs in a character of Hamming weight at most \(d\) in the orthogonal space \(H^\perp\) over \(\mathbb F_2\). Choose a basis of the span of all those characters from among the characters of weight at most \(d\). The union of the supports of the basis still covers all \(m\) coordinates. Consequently \(\operatorname{codim}H\ge\lceil m/d\rceil\). Every orbit of \(E_m\) on \(\pi_0F_m(S)\) therefore has size divisible by \(2^{\lceil m/d\rceil}\). This includes \(m=0\), where the asserted divisor is one.

## 3. The divisibility persists with homotopy weights

Write \(\xi_S(j)=h(L^jS)\). Let \(C\) be a connected component of a finite homotopy type and let \(\eta_C(k)\) be the homotopy cardinality of the component of the constant map in \(L^kC\). Then
\[
 \eta_C(k)=\prod_{a=1}^d|\pi_a C|^{-\binom{k-1}{a-1}}.
 \tag{3}
\]
This includes \(k=0\) with polynomial binomial coefficients. To see it, the based loops at the constant map in \(L^kC\) are \(L^k\Omega C\). Free loops on a group-like space split as its product with its based loops, by translation. Iterating gives \(L^k\Omega C\simeq \prod_{r=0}^k(\Omega^{r+1}C)^{\binom kr}\). Taking the inverse homotopy cardinality and applying \(\sum_{r=0}^{a-1}(-1)^r\binom kr=(-1)^{a-1}\binom{k-1}{a-1}\) yields (3).

Let \(\Delta^k f(0)=\sum_{j=0}^k(-1)^{k-j}\binom kj f(j)\). For an odd-order \(C\), writing \(|\pi_a C|=1+2b_a\) and expanding (3) gives
\[
  \Delta^k\eta_C(0)\in 2^{\lceil k/d\rceil}\mathbb Z_{(2)}.
 \tag{4}
\]
For \(k>0\), in the product of binomial expansions all terms of total order \(s<\lceil k/d\rceil\) have degree at most \((d-1)s<k\) as polynomials in \(j\), so their \(k\)-th difference vanishes. The remaining terms are divisible by \(2^{\lceil k/d\rceil}\). Here each exponent in (3) is an integer-valued polynomial, so its binomial coefficients have integer values and all expansions converge in \(\mathbb Z_2\), allowing the indicated termwise finite differences. Since the original values are in \(\mathbb Z_{(2)}\), the resulting divisibility also holds there. For \(k=0\) the claim just says \(\eta_C(0)\in\mathbb Z_{(2)}\).

To pass to \(\xi_S\), partition components according to their minimal supports as in Yanovski's Lemma 2.16. If the minimal-support component is \(C\subseteq F_m(S)\), insertion of the \(k\) omitted coordinates puts it into the component of the constants in \(L^k C\). Under the adjunction the inserted map is constant at the representative of \(C\), which gives its weight as \(\eta_C(k)\). Therefore
\[
 \xi_S(j)=\sum_{m=0}^j\binom jm\sum_{C\in\pi_0F_m(S)}\eta_C(j-m).
\]
Taking the \(J\)-th finite difference at zero and using the binomial identity for two successively selected subsets rewrites this as
\[
 \Delta^J\xi_S(0)=
 \sum_{m=0}^J\binom Jm\sum_{C\in\pi_0F_m(S)}\Delta^{J-m}\eta_C(0).
\]
The inner terms are constant on each reflection orbit. By the orbit bound and (4), the orbit sum is divisible by \(2^{\lceil m/d\rceil+\lceil(J-m)/d\rceil}\), hence by \(2^{\lceil J/d\rceil}\). For the specified \(J\) this gives zero modulo \(2^t\). Finally \(h(LT)=|\pi_0T|\) for every \(\pi\)-finite \(T\), since evaluation on a connected component integrates the constant reciprocal weight of the based loop fibre. Substituting \(\xi_S(j)=|\pi_0L^{j-1}S|\) for \(j\ge1\) and solving the finite difference for \(\xi_S(0)\) proves (1).

There is a one-test version at each precision. For \(u\ge t+\lfloor\log_2 d\rfloor-1\), the sequence \(\xi_S(j)\) is periodic modulo \(2^t\) with period dividing \(2^u\). In particular
\[
 h(S)\equiv |\pi_0L^{2^u-1}S|\pmod{2^t}.
 \tag{5}
\]
Indeed write \(\xi_S(j)=\sum_{k=0}^j\binom jk\,\Delta^k\xi_S(0)\). In the difference at \(j+2^u\) and \(j\), Vandermonde convolution multiplies \(\Delta^k\xi_S(0)\) by terms containing \(\binom{2^u}a\) with \(1\le a\le\min(k,2^u)\). Their valuations are \(u-v_2(a)\) because all coefficients of \((1+z)^{2^u-1}\) are odd. Also \(v_2(a)\le\lfloor\log_2d\rfloor+\lceil k/d\rceil-1\): if \(m=\lceil k/d\rceil\), then \(a\le dm\) and \(m\le2^{m-1}\). Adding the divisibility of the finite difference gives valuation at least \(t\). Equation (5) is the resulting period at \(j=0\). Formula (1) uses much smaller torus ranks at the cost of more tests.

## 4. Combining the tests at every precision

In the marked slice, each finite probe \(X\) gives the relative mapping space \(S=\operatorname{Map}_{A//B}(X,Y)\). Its cellular construction shows it is odd-order, \(\pi\)-finite and \(d\)-truncated. In positive degrees, the long exact sequences express its homotopy-group orders through subquotients and extensions of odd-order groups. Its iterated torus tests are the ordinary relative homotopy-class counts on
\[
 Q_j(X)=(X\times\mathbb T^{j-1})\mathop{\cup}_{A\times\mathbb T^{j-1}} A,
 \qquad 1\le j\le J,
\]
where the second attachment map is projection. Compute this as a homotopy pushout and use the base map induced from \(X\to B\). The mapping space out of \(Q_j(X)\) is \(L^{j-1}S\), by the cotensor adjunction and the homotopy pullback imposing the mark. Likewise the mapping space out of \(X\) into the fibrewise free-loop target with the constant-loop marking is \(LS\). Thus equivalent marked free-loop targets give all the same torus tests. By (1) the weighted counts agree modulo \(2^t\) for every \(t\), hence agree as rational numbers. Weighted marked reconstruction gives equivalence of the original targets. That same reconstruction theorem applied to their free-loop targets says that the bounded ordinary counts in the theorem suffice to identify these loop targets.

There is also an explicit finite number of tests to recover the *exact* weighted count for each individual finite probe using bounds on its target. Let \(e\) be the number of unmarked cells, \(K\) an upper bound on the number of components and on the order of each positive homotopy group of every fibre, and \(P\) an odd common multiple of the orders of those groups. The successive cell-filling fibres are empty or equivalent to an iterated loop space of a target fibre or one of its components. The mapping space then has at most \(K^e\) components and each of its positive group orders divides \(P^e\), by induction using the exact homotopy sequences. It follows that \(D=P^{e\lceil d/2\rceil}\) is a common denominator of \(h(S)\) and that
\[
 0\le D h(S)\le K^e P^{ed}.
\]
Choose \(t\) with \(2^t>K^e P^{ed}\). Formula (1) computes \(D h(S)\) modulo \(2^t\) and this interval identifies the integer uniquely. In particular for fixed targets the number of torus tests grows at most linearly with the number of unmarked cells. The CW descriptions of the product probes can be exponentially large in their torus ranks. Accordingly this gives a finite reconstruction theorem and a bound on the number of observations.

The weighted reconstruction input is the finite marked reconstruction theorem for finite Postnikov families. See also [Reutter and Schommer-Pries, Semisimple Field Theories Detect Stable Diffeomorphism](https://arxiv.org/abs/2206.10031) for rational homotopy-cardinality reconstruction. The odd-order calculation above is a written proof.
-/

/-!
# Uniform approximation thresholds for bilinear rank tests

Fix a finite field \(k=\mathbb F_q\). An input is the explicit coefficient array of a bilinear map \(b:U\times V\to W\). Put \(d=\dim U\), \(N=\dim V\), \(M(u)=b(u,-)\), and \(r(u)=\operatorname{rank}M(u)\). The full count of zero pairs and its normalized value are
\[
 Z=q^N S,\qquad S=\sum_{u\in U}q^{-r(u)}\ge1.
\]
The term \(u=0\) supplies the lower bound. The length \(L\) of the explicit input includes bases, dimensions, and any certificates supplied. Dimensions may be assumed polynomially bounded by \(L\), since zero-dimensional cases are immediate and a nondegenerate explicit array has at least one entry per basis vector.

## A sharp threshold for a fixed linear rank slope

On the promise \(r(u)\ge d-c\log_q L\) for all \(u\ne0\), with any fixed \(c\ge0\), the full count has a fully polynomial randomized approximation scheme. Yet for every fixed \(0<\delta<1\), **the unrestricted approximation problem reduces to the same full count on instances of left dimension \(D\) whose minimum nonzero-contraction rank is at least \(D-D^\delta\)**. In particular, for each fixed \(0<\gamma<1\), the restriction to minimum rank at least \(\gamma D\) is approximation-equivalent to the unrestricted problem. The rank guarantee on the images of the reduction has an explicit certificate. This makes slope one the exact division between a tractable constant-slope promise and promises retaining the entire unrestricted approximation problem.

For the positive result, if \(d>0\), take \(u\) uniformly from the nonzero vectors. The variable \(1+(q^d-1)q^{-r(u)}\) has mean \(S\) and lies between \(1\) and \(1+L^c\). Its relative variance is at most \(1+L^c\), since its second moment is at most its essential maximum times its mean, and \(S\ge1\). Independent samples, rank computation by Gaussian elimination, Chebyshev's inequality, and median amplification give the claimed bound on work. The \(d=0\) case is exact.

For the converse use \(f\ge1\) free coordinates \(z\in k^f\) and let \(D=d+f\). Construct an extension field \(K=\mathbb F_{q^D}\) with a \(k\)-basis and identify \((u,z)\) with \(\xi\in K\). Let \(\pi:K\to k^f\) be projection onto the first \(f\) basis coordinates. Add an independent right block \(y\in K\) and the equations
\[
 \pi(\xi y)=0
\]
to the original equations \(M(u)v=0\). This defines a homogeneous bilinear map. Its contraction at \(\xi\ne0\) has rank exactly \(r(u)+f\) because multiplication by \(\xi\) is invertible and \(\pi\) is surjective. At \(\xi=0\) the contraction is zero. Its minimum nonzero rank is exactly \(f\), attained by \(u=0,z\ne0\). The normalized count of this padded instance, with right dimension \(N+D\), is therefore
\[
 S' = 1+q^{-f}\!\!\sum_{(u,z)\ne(0,0)}q^{-r(u)}
    = S+1-q^{-f}.
\]
Given a relative \(\varepsilon/2\) estimate of \(S'\), subtract \(1-q^{-f}\). The error is at most \((\varepsilon/2)S'\le\varepsilon S\). The rescaling from integer counts to normalized counts and back uses explicit powers of \(q\). This is a one-query approximation-preserving reduction. For the promise \(D-D^\delta\) choose \(D\ge 2+\lceil d^{1/\delta}\rceil\) and \(f=D-d\), or use an integer power at least \(1/\delta\). For the promise \(\gamma D\) choose \(D\ge 2+\lceil d/(1-\gamma)\rceil\). These choices have polynomial size for fixed \(\delta,\gamma\). The field presentation can be constructed in deterministic polynomial time for fixed \(q\) using Shoup's algorithm. Its certification uses deterministic finite-field irreducibility tests, and the displayed block is checked on basis inputs. The reverse reduction forgets the promise. Therefore lower bounds under approximation-preserving reductions for the unrestricted problem transfer even to certified instances in all these promises.

For slope at least one the positive result applies with \(c=0\). The assertion leaves the complexity of the unrestricted count unspecified. A sharper additive threshold would have to lie between logarithmic deficits and every fixed positive power of the left dimension. For every fixed rational \(\eta>0\) the higher slope \(r(u)\ge(1+\eta)d\) also gives a deterministic fully polynomial-time approximation scheme by the flag theorem below with one shell.

## A uniform algorithm from an arbitrary flag of rank tests

Let a flag
\[
 0=F_0\subsetneq F_1\subsetneq\cdots\subsetneq F_t=U
\]
be supplied by bases. Let \(d_j=\dim F_j\). The \(j\)-th test is a lower bound \(b_j\) for \(r(u)\) on the entire shell \(F_j\setminus F_{j-1}\). The number and dimensions of the shells can grow without bound.

**Deterministic case.** Fix \(\eta>0\). Suppose \(b_j\ge(1+\eta)d_j\) on every shell. For \(0<\varepsilon\le1\), choose the least integer \(h\ge0\) for which \(q^{-\eta(h+1)}/(1-q^{-\eta})\le\varepsilon\). Enumerate the largest \(F_j\) of dimension at most \(h\), or just the zero vector if there is no such \(j\). Compute its contribution exactly by ranks. Return that partial count times \(q^N\). The contribution from every omitted shell is at most \(q^{d_j-b_j}\le q^{-\eta d_j}\). As the dimensions strictly increase, the sum of all omitted contributions is at most the infinite geometric tail
\[
 \sum_{m>h} q^{-\eta m}\le\varepsilon .
\]
Since \(S\ge1\), this is also a relative error guarantee. At fixed \(q,\eta\), the enumeration has size \(q^{O_{\eta}(1)}\varepsilon^{-1/\eta}\), independently of the number of shells. For a rational \(\eta=a/b\) one can select a slightly larger integer \(h\) by comparisons of integer powers, for example use \(\lfloor h/b\rfloor\) to bound the exponent geometrically. This gives a deterministic fully polynomial-time approximation scheme on the stated promise. Exact normalization by \(q^N\) or summing kernel sizes directly uses integers with polynomial bit length.

**Randomized case.** If instead every \(b_j\ge d_j-c\log_q L\) for one fixed \(c\ge0\), independently sample a uniformly random nonzero coset coordinate in \(F_j/F_{j-1}\) and a uniform coordinate in \(F_{j-1}\). This gives a uniform vector \(u_j\) in shell \(j\). One whole trial returns
\[
 1+\sum_{j=1}^{t}(q^{d_j}-q^{d_{j-1}})q^{-r(u_j)}.
\]
Its mean is \(S\) and its value lies between \(1\) and \(1+tL^c\). The same second-moment bound gives an FPRAS. Uniform finite sampling can use rejection sampling, capped with an extra failure budget if a worst-case running time bound is desired. Every shell uses only linear algebra. Its sample space need never be enumerated. This replaces the one-mode minimum rank requirement with a sequence of lower bounds relative to the size of each shell. All thresholds are simultaneous and supplied on the same input.

**Verifiable certificates.** For each shell it suffices to exhibit linear maps on the right domain and on the output whose compressed pencil on \(F_j\) is a sum of independent multiplication blocks. Each block maps an element of a specified extension field \(K_\ell/k\) to its product with \(a_\ell(u)\in K_\ell\), possibly followed by a specified surjective projection. Require each \(a_\ell\) to be linear and to vanish on \(F_{j-1}\). More generally, group the blocks so that within each group they use the same \(a_\ell\). If every coefficient map of a single group induces an injection of \(F_j/F_{j-1}\), then this group's blocks contribute their output dimensions to the certified rank for every \(u\) in the shell. One can also give jointly injective coefficient maps and use the smallest total dimension in one nonzero group. All certificate conditions can be checked by comparing coefficients on a basis, testing irreducibility, and by ordinary rank tests. A compression never increases rank. The flag algorithms also apply to mathematical families where other arguments establish the same bounds.

## A strict extension of single-mode and direct-sum tests

Here is one family satisfying the deterministic flag promise with \(\eta=1\) and arbitrarily many shells. Its global minimum rank is two in the chosen left mode, and in each of its three tensor modes the nonzero-contraction ranks have unbounded spread, linear in the input dimensions. The tensor has scalar centroid, so it has no nontrivial direct-sum decomposition into tensors on separate variables.

Take extension fields \(K_i/k\) of degrees \(m_i\), with \(m_1\ge2\) and
\[
 m_i\ge 2(1+m_1+\cdots+m_{i-1}).
\]
Set \(U=k\oplus\bigoplus_iK_i\) with coordinates \((t,x)\), and set \(V=W=k^2\oplus\bigoplus_i K_i^3\). Define
\[
 M(t,x)=
 \begin{pmatrix}tI_2&0\\ F(x)&D(x)\end{pmatrix},
 \qquad D(x)=\bigoplus_i L_{x_i}^{\oplus3},
\]
where \(L_a\) is field multiplication and the first column of \(F(x)\) has \(x_i^q\) in the first copy of \(K_i\) for each \(i\), with every other entry and the second column zero. All entries are \(k\)-linear in \((t,x)\). Take the flag starting with \(k\) and adding the field coordinates in order. On the first shell the rank is two. On the shell ending at \(K_i\), \(D(x)\) contains a block of rank \(3m_i\ge 2\dim F_j\) for that shell. The family meets the required certificate in the displayed coordinates. Already the last block gives left-mode rank at least \(3m_i\) while the scalar axis gives rank two. In the right mode a vector in the second scalar coordinate yields rank one. A vector supported in one field copy yields rank \(m_i\) from that field coordinate alone. In the output dual mode a functional in a top scalar coordinate yields rank one. A nonzero functional supported in a field coordinate yields rank at least \(m_i\), by nondegeneracy of the pairing \((x,y)\mapsto \lambda(xy)\) for any nonzero \(k\)-linear \(\lambda:K_i\to k\). Thus the spread in every mode exceeds any fixed multiple of \(\log L\) as the last field dimension grows. This follows with the minimal allowed growth, for which all dimensions are proportional to the last field degree and \(L\) is polynomial in it.

For indecomposability identify the third mode with \(W^*\). A centroid triple \((A,B,C)\) consists of \(k\)-linear endomorphisms satisfying \(M(Au)=M(u)B=C M(u)\) for all \(u\). Every nontrivial direct-sum splitting gives a nonscalar such triple by projecting simultaneously on the corresponding three components. Apply the identities first at \((1,0)\). The rightmost and middle matrices have rank at most two. As every nonzero field coordinate would force rank at least six, \(A(1,0)=(\alpha,0)\). In the displayed two-block coordinates this forces
\[
 B=\begin{pmatrix}\alpha I_2&0\\ b&B'\end{pmatrix},
 \qquad
 C=\begin{pmatrix}\alpha I_2&c\\ 0&C'\end{pmatrix}.
\]
The top-right block of \(CM(u)\) gives \(cD(x)=0\). With every \(x_i=1\) the matrix \(D(x)\) is the identity, hence \(c=0\). The top-left block gives \(A(t,x)=(\alpha t,A'x)\). The lower-right equations at \(x=(1,\ldots,1)\) give \(B'=C'=D(a)\) for \(a=A'(1,\ldots,1)\); at arbitrary \(x\) they give \((A'x)_i=a_i x_i\). From the lower-left equality \(F(A'x)=C'F(x)\), obtain \(a_i^q=a_i\), so \(a_i\in k\). From \(F(A'x)=\alpha F(x)+D(x)b\), obtain \((a_i-\alpha)x_i^q = x_i b_i\) in the first field copy of the first column. Because \(x\mapsto x^q\) is not scalar multiplication on \(K_i\) for \(m_i>1\), this implies \(a_i=\alpha\). The lower-left equations then reduce to \(D(x)b=0\) for all \(x\), giving \(b=0\). Thus all three endomorphisms are the same scalar. This also exhibits why separating different portions of a single input space can go beyond decomposing the tensor into independent factors.

For an exact test of the critical slope, take \(U=V=W=k[t]/(t^d)\) and field-linear multiplication, with \(F_j=t^{d-j}U\). Every vector in shell \(j\) has contraction rank exactly \(j\). That shell contributes exactly \(1-1/q\) to \(S\), so \(Z=q^d[1+(1-1/q)d]\). The same partition controls every dimension, while a geometric tail argument needs strict excess of rank over shell dimension.

## References and scope

For deterministic extension-field presentations see Victor Shoup, [New algorithms for finding irreducible polynomials over finite fields](https://www.shoup.net/papers/detirred.pdf). The relation between centroid idempotents and direct sums appears in Huang, Lu, Ye and Zhang, [Centers of multilinear forms and applications](https://arxiv.org/abs/2110.07915). The rank-slope reduction and uniform flag arguments above are written proofs.

Any realization in which a lift count is the bilinear count multiplied by a known positive rational factor inherits these approximation bounds after that factor is applied. In particular the unmarked circle-state realization over a prime field does so. Its fixed cohomological factor is applied term by term, and the approximation statements here concern the full count including the zero left class.
-/

/-!
# When an infinite family of residue tests gives one exact obstruction test

Fix a set of \(n\ge1\) integer variables. An equation is a pin \(x_v=c\) or a signed difference \(x_v=\sigma x_u+c\) with \(\sigma=\pm1\). Parallel equations and loops are allowed. There are \(m\) equations, and \(C\ge1\) bounds the absolute values of their labels. A *retained set* is any subset of the equations. Its feasibility means that all its equations hold, with arbitrary values permitted on the others. Its *exact pattern* asks that precisely the indicated equations hold.

**Theorem.** Choose a power of two \(M>8nC+2m\). The following statements hold simultaneously for every retained set.

1. The retained set is feasible over the integers if and only if it is feasible modulo \(M\). Consequently this one modulus gives exactly the integral optimum for every nonnegative deletion weight vector, even with prescribed mandatory equations.
2. Its exact pattern occurs over the integers if and only if there is an assignment modulo \(2M\) satisfying the retained equations modulo \(2M\) and violating every other equation after reduction modulo \(M\).
3. The modulus has \(O(\log(nC+m+1))\) bits and is computed directly from the input bounds. From any feasible retained mask one can compute an integral witness, and from a feasible exact pattern one can construct a bounded integral witness, both in polynomial bit time.

In contrast, for equations in three variables with coefficients in \(\{0,\pm1,\pm2\}\) and primal treewidth two, there are explicit systems with \(O(n)\) rows and nonzero entries whose entire retained-set feasibility family requires a list of residue moduli of total bit length \(\Omega(2^n/n)\). This applies even though every fixed-modulus weighted deletion test on those systems has a polynomial-time dynamic program.

## The finite test

For a retained set select a spanning forest of its signed edges, excluding loops. Integrating the labels along each tree writes every variable uniquely as \(x_v=s_v t+d_v\) with \(s_v=\pm1\), root variable \(t\), and \(|d_v|\le(n-1)C\). These substitutions are bijective between tree solutions and choices of the roots over the integers or over any residue ring. Every additional retained edge imposes \(a t=b\) for \(a\in\{0,\pm2\}\), and every pin imposes \(a t=b\) with \(a=\pm1\). Normalize each nonzero \(a\) to \(1\) or \(2\) by changing both signs when needed. Every resulting right side satisfies \(|b|\le2nC\).

Within a component the exact feasibility tests are that all zero-coefficient right sides vanish, all right sides for a fixed nonzero coefficient agree, and any simultaneous equations \(t=b_1\), \(2t=b_2\) obey \(2b_1=b_2\). If only coefficient \(2\) is present, the right side must be even. In the absence of a nonzero coefficient, choose the root arbitrarily. These conditions are sufficient by solving the scalar equations. The congruence feasibility tests are the very same, with ordinary equalities replaced by equalities modulo \(M\) and with the parity condition unchanged because \(M\) is even. Every comparison of ordinary integers here has difference of magnitude at most \(6nC\), so \(M>8nC\) makes the two sets of tests equivalent. The result holds simultaneously without enumerating the masks. It also preserves weights because the cost is a function of the retained set alone.

For the forward reconstruction from a solution modulo \(2M\), first apply the result modulo \(M\) to obtain integral feasibility. If an integral root is forced by \(t=b\), the residue root agrees with it modulo \(M\). If it is forced by \(2t=b\), then \(b\) is even and \(2t=b\bmod 2M\) determines \(t=b/2\bmod M\). Free roots can match any residue representatives. Therefore the reduction modulo \(M\) of every high-precision solution of the retained equations comes from an integral solution of those equations. The low-precision failures then give actual integral failures.

Conversely suppose an exact pattern exists. With the retained forest parametrization, each excluded equation has a residual that is either a fixed nonzero integer or a nonconstant affine linear polynomial in free roots. Forced roots have magnitude at most \(2nC\). Assign the free roots one by one from \(\{0,\ldots,m\}\). At the last free root occurring with nonzero coefficient in any residual polynomial, avoid the at most one value that makes that polynomial vanish. There are at most \(m\) such forbidden values per step, so this gives an integer solution of the exact pattern. Every coordinate has magnitude at most \(3nC+m\), and every residual has magnitude at most \(6nC+2m+C\le 7nC+2m<M\). Thus the violations remain nonzero modulo \(M\); the equations that hold still hold modulo \(2M\). This also supplies a direct bit-polynomial construction from a feasible exact pattern. Solving and checking linear relations and scanning the \(m+1\) choices require only polynomially many small integer operations.

The larger precision for zeros matters. For example, the equations \(x=-x\) and \(x=0\) have identical sets of integral solutions. At every modulus \(M=2^a\) with \(a\ge1\), \(x=M/2\) satisfies the first and violates the second. Requiring the first at precision \(2M\) excludes this pattern after reduction modulo \(M\).

## Beyond signed differences

For any integer matrix \(A\) and right side \(b\), let \(H\) bound the absolute values of all minors of \([A\mid b]\), taking \(H\ge1\). A sufficient common modulus for all retained sets is any \(M>H\) divisible by all nonzero minors of \(A\). Indeed, if the subsystem \(A_Sx=b_S\) has distinct coefficient and augmented rational ranks, a nonzero augmented minor of order one higher than the coefficient rank vanishes upon solvability modulo \(M\), by the linear dependence of its last column modulo \(M\). Its strict bound rules this out. Otherwise, Smith normal form reduces the system to nonzero diagonal divisibility conditions and zero rows. Equal rational ranks already force the zero right-side rows to vanish. Every diagonal factor divides each nonzero maximal-rank coefficient minor because their product is the greatest common divisor of all those minors. Thus divisibility modulo \(M\) means ordinary divisibility and gives an integral solution. The reverse implication is reduction of a witness. This also proves that the intersection of the retained-set families of all residue tests equals the integral retained-set family for any finite affine system. The necessary size of a common test changes sharply with the allowed row type.

For the lower bound use variables \(t,x_0,\ldots,x_n\), pins \(x_0=0,x_n=1\), and for each \(i=1,\ldots,n\) the two available rows
\[
 x_i-2x_{i-1}=0,\qquad x_i-2x_{i-1}-t=0.
\]
For each bit string \((e_1,\ldots,e_n)\) retain both pins and exactly one equation per pair, choosing the second for bit one. The retained system is equivalent over every ring to \(Nt=1\), where \(N=\sum_i 2^{n-i}e_i\). Therefore for every prime \(p<2^n\) there is an integrally infeasible set that passes every residue test whose modulus is coprime to \(p\). A list of moduli whose intersection gives exactly the integral family must include every such prime among its divisors.

Here is an elementary bit lower bound. Put \(B=2^n-1\), and let \(P_B\) be the product of primes at most \(B\). A middle binomial coefficient \(\binom B{\lfloor B/2\rfloor}\) is at least \(2^B/(B+1)\). In its factorial valuation at a prime \(p\), each nonzero contribution is at most one for a power \(p^j\le B\). Thus the coefficient divides \(\operatorname{lcm}(1,\ldots,B)\), and this least common multiple divides \(P_B^{\lfloor\log_2 B\rfloor}\) for \(B\ge2\). It follows that \(\log_2 P_B=\Omega(2^n/n)\), a lower bound also on the sum of the modulus bit lengths. The primal graph has a path decomposition with bags \(\{t,x_{i-1},x_i\}\) of size three. Residue feasibility and weighted deletion for any fixed modulus can be computed by dynamic programming over these bags, storing a cost for each bag assignment and checking every equation in a bag containing all its variables. No large field or coefficients encode the lower bound. It is the choice of retained set that creates the large integers. The statement concerns lists of moduli chosen to work for every mask of one fixed system. Individual masks can still be tested directly by Smith normal form.

## Tractable tests and a hard limit on a path

Even with signed differences restricted to positive unit sign, there is no uniform polynomial-time weighted deletion algorithm for arbitrary binary labels unless \(\mathrm P=\mathrm{NP}\). Given a subset sum instance of positive integers \(a_1,\ldots,a_n\) and target \(T\), pin \(x_0=0\) and \(x_n=T\). Between \(x_{i-1}\) and \(x_i\) offer both equations \(x_i-x_{i-1}=0\) and \(x_i-x_{i-1}=a_i\). Give the edges unit weights. At least one edge per pair must be deleted. The optimum is \(n\) exactly when the subset sum instance is feasible. Otherwise deleting both equations in one pair and one in every other pair always suffices, since the jump across the missing pair can be set freely. Thus the optimum is then \(n+1\). Membership in NP follows by certifying the retained set and using the forest feasibility test. For every fixed modulus, the finite-domain optimum is polynomial-time on this path by a dynamic program over the root residue, with the pins imposed. A binary-encoded depth of \(O(\log(nC))\) suffices to recover the exact integral optimum by the theorem, but the size of the residue domain grows exponentially with this depth. This draws the distinction between faithful uniform reduction to a family of tests and a uniform polynomial bound on running them.

Taking the scalar optimum separately at every prime power can also lose information when a common modulus has not been justified. For the two unit-cost equations \(2x=1\) and \(3y=1\), every prime power gives optimum at most one, while the integral optimum is two. Equivalently realize the first equation by the signed row \(x=-x+1\), but the second requires a coefficient outside the signed-difference promise. The integral answer is recovered by intersecting the *sets of feasible masks*. The signed-difference theorem gives one fixed prime whose varying depths suffice for every mask, and an explicit bound on the depth.

## Application to top-simplex deletion in the stable range

The affine spectrum description in Lens identifies top-simplex deletion with minimum weighted support of an obstruction vector. Whenever a presented scalar integral spectrum has signed differences and pins as its coordinate equations, the theorem preserves all feasible masks and exact support patterns in that presentation. It also gives explicit families of examples where only the coefficient group changes. Fix \(k\ge2\) and use dimension \(k+1\), the wedge of \(k\)-sphere variables with one marked generator sphere, and a \((k+1)\)-cell per equation. Attach its boundary along the indicated integer linear combination of the sphere generators. With target \(S^k\), the obstruction to filling is the corresponding integer residual because \(\pi_k(S^k)=\mathbb Z\). With the Moore target \(S^k\cup_N e^{k+1}\), the residual lies in \(\mathbb Z/N\), by connectivity and Hurewicz. For each coefficient group the same source construction therefore gives the appropriate test. Allowing \(N\) to vary gives an infinite family of different targets.

Binary labels can be represented without listing \(|c|\) degree-one maps. Use additional sphere variables fixed via hard equations \(z_i=2z_{i-1}+e_i t\), starting from \(z_0=0\), where \(t=1\) is the marked generator, and then use \(z_{\mathrm{last}}\) in the relevant row. These equations uniquely produce the label both integrally and modulo \(N\). Hence they do not add any choice to the soft-row feasibility tests. Use sphere templates for each of the finitely many bounded-coefficient attaching maps, and a mapping cylinder followed by a cone for each attachment. The explicit bounded-dimensional simplicial construction is polynomial size. Give every top simplex of a soft-row gadget its row weight and every top simplex of a hard-row gadget a weight greater than the sum of all soft-row weights. With a violated soft row, removing one open top simplex of its cone allows extension because a punctured ball retracts onto its boundary. Conversely an intact gadget forces its row and a damaged gadget accounts for at least one deletion of its assigned weight. Thus the exact minimum deletion cost is preserved. The direct exact-pattern theorem refers to equation rows or to the corresponding CW top cells. A triangulated ball can distribute a nonzero row obstruction among its individual simplices.

For the surrounding modular theory of affine arrangements see Hidehiko Kamiya, Akimichi Takemura and Hiroaki Terao, [Periodicity of non-central integral arrangements modulo positive integers](https://arxiv.org/abs/0803.2755). For polynomial integer matrix reduction see Ravindran Kannan and Achim Bachem, [Polynomial algorithms for computing the Smith and Hermite normal forms of an integer matrix](https://doi.org/10.1137/0208040). For the topological construction with explicit simplicial cell attachments see [Čadek and collaborators](https://arxiv.org/abs/1302.2370).
-/

/-!
# Infinite period tests for functional digraphs

A functional digraph is the graph of a total function \(f:V\to V\) on a nonempty set. No finiteness assumption is made. Loops are allowed. Write \(U_f\) for the set of positive integers that are multiples of at least one finite orbit length. The following conclusions use explicit finite digraph inputs and the usual homomorphism problem.

**Classification.** There is a uniform polynomial-time procedure that assigns a nonnegative integer \(d(C)\le |V(C)|\) to each weakly connected input component \(C\). The input has a homomorphism to the target exactly when \(d(C)=0\) or \(d(C)\in U_f\) for every component \(C\). For a connected input with \(d(C)>0\) this asks exactly the same question as the consistently directed cycle of length \(d(C)\). In particular the entire language is polynomial-time conjunctive truth-table equivalent to unary membership in \(U_f\). On connected inputs the two problems are polynomial-time many-one equivalent when \(U_f\) is nonempty.

**Realization.** A subset of positive integers arises as \(U_f\) for a functional digraph with a polynomial-time presentation precisely when it is computably enumerable and upward closed under divisibility. A presentation here gives a polynomial-time vertex test and successor on binary strings. Every nonempty such subset can be realized by a polynomial-time permutation all of whose orbits are finite. Both the permutation and its inverse are polynomial-time computable. The empty subset is realized by the successor on the integers.

**Exact resolution.** Two functional targets agree on all finite input digraphs if and only if their positive period sets are equal. If these sets differ, the least number of vertices on which the answers differ is the least positive integer on which membership differs. Every finite layer of input sizes has a finite-template description, and the infinite union of the layers can be computably enumerable complete. For an increasing enumeration of a nonempty spectrum, a computable bound on when all answers on inputs of size at most \(n\) have stabilized exists exactly when the full language is decidable.

## Proof of the classification

In each weakly connected \(C\), take a spanning tree of the underlying undirected graph and select one arc wherever the tree has an edge. Use a root to assign integer levels \(a(v)\) along the tree, increasing by one in each selected forward direction. For each input arc \(u\to v\), form \(a(u)+1-a(v)\). Let \(d(C)\) be the nonnegative gcd of those integers, with gcd zero for a list of zeros or an empty list. Every discrepancy is bounded in absolute value by \(|V(C)|\), since the tree path joining its endpoints has length at most \(|V(C)|-1\). For each \(\ell\ge 1\), a map to the directed \(\ell\)-cycle amounts to solving \(x(v)=x(u)+1\) modulo \(\ell\). The tree already specifies every \(x(v)\) from the root, so this is possible exactly when \(\ell\mid d(C)\). A balanced component, meaning \(d(C)=0\), has an integer level at each vertex and all arcs increase it by one. Shift the minimum level to zero and send level \(t\) to \(f^t(y)\) for any vertex \(y\) of the target.

For the converse, two vertices of the same weak component of a functional digraph have forward orbits that meet. Indeed meeting is an equivalence relation: for transitivity two meeting times on the intermediate orbit can be moved forward to their maximum, and every arc has meeting endpoints. If a weak component has a finite orbit, every vertex in it eventually reaches that orbit. For any map into this component, applying \(f^N\) for sufficiently large \(N\) moves the entire finite image into the orbit and gives another homomorphism. If there is no finite orbit, fix a vertex \(y\) of that target component. Define the integer level of \(z\) by \(j-i\) for any pair satisfying \(f^i(z)=f^j(y)\). The absence of repeats on the orbit of \(y\) proves independence of the pair by advancing each equality to the same exponent of \(f\) on \(z\). An application of \(f\) raises level by one. Composing a homomorphism with the level function forces every arc of \(C\) to increase level by one and therefore forces \(d(C)=0\). This proves the criterion for all \(C\).

Compute the gcd list and query only its positive entries, written in unary, then take the conjunction. In reverse send unary \(d\) to the directed \(d\)-cycle. A connected balanced input can be mapped in the many-one reduction to any fixed yes-length when \(U_f\ne\varnothing\). For empty \(U_f\) the criterion by itself gives a polynomial-time decision algorithm. The finite cycle condition in this proof is the classical algebraic-length criterion. See [Hell and Nešetřil on balanced digraphs](https://dml.cz/handle/10338.dmlcz/107338).

## A presentation in which the hard work is finding an orbit

Given a computably enumerable upward-closed nonempty \(U\), fix \(s_0\in U\). Take a distinguished directed \(s_0\)-cycle. For each pair \((s,t)\) on which the recognizer for unary \(s\) accepts within \(t\) steps, add a cycle with labels \((1^s,1^t,i)\) for \(0\le i<s\). Membership in this labelled vertex domain is polynomial in label length by bounded simulation. Successor and predecessor increment and decrement \(i\) modulo \(s\), leaving the other coordinates untouched. All orbit lengths lie in \(U\), and every \(s\in U\) occurs. Thus the upward closure of the exhibited lengths is exactly \(U\), even though determining whether a length occurs may be undecidable. Conversely, for any effective vertex domain and computable successor, dovetail the searches \(f^s(y)=y\) over all \(s>0\) and all vertices \(y\). Their successful \(s\)'s are exactly \(U_f\).

For example, take a computably enumerable complete set \(K\), and let \(U\) consist of all multiples of the \(i\)-th prime with \(i\in K\). The directed cycle of the \(i\)-th prime length belongs to the language exactly when \(i\in K\), giving computable many-one completeness. Nevertheless the finite stage test which keeps the distinguished orbit and only cycles certified with \(s,t\le b\) is uniformly polynomial in graph size plus \(b\) in unary. Computing the truncated cycle lengths requires only bounded simulation and the resulting tests are divisibility. The stage answers increase to the full answers. In particular every finite size layer stabilizes, without an effective stabilization bound in this example.

In fact every computably enumerable Turing degree occurs. For a nonempty computably enumerable set K, a membership query about a positive length needs only the finitely many prime factors of that length, whose prime indices can be computed, and one query to K for each index. The reverse reduction tests the cycle of the prime corresponding to the queried index. Thus taking full finite input digraphs preserves exactly the Turing degree of K. The computable degree is also obtained by any fixed finite orbit.

More precisely, let \((U_b)\) be any computable increasing exhaustion by spectra of finite lists of orbit lengths with \(U_b\ne\varnothing\). If a computable stabilization bound on size-\(n\) inputs exists, testing the \(n\)-cycle at that stage decides \(n\in U_f\). If membership is decidable, decide it on \(1,\ldots,n\) and wait until the finite stages contain each yes-length in that interval. All no-lengths stay no, and the gcd bound proves stability for every digraph in the layer simultaneously. The same gcd bound proves the exact first distinguishing size, and the corresponding directed cycle realizes it.

Equivalently, for each fixed \(n\) the full target is interchangeable on the size-\(n\) layer with the union of one fixed orbit and the directed cycles for the accepted lengths \(\le n\), a finite target on at most \(s_0+n(n+1)/2\) vertices. The empty-spectrum case uses a directed path on \(n\) vertices, since the levels of a balanced connected component range over at most \(|V(C)|\) integers. The least accepted lengths under divisibility form a unique antichain and determine the full language. Its elements can be characterized by the finite divisor tests at each individual length.

The distinction between efficient stage tests and an effective stabilization bound supplies two different ways to assemble the family. A decidable spectrum gives an effective bound, and a polynomial-time tally spectrum gives a uniformly polynomial algorithm via the gcd queries even if a particular enumeration delays its certificates.
-/

namespace LensInfiniteTests

theorem divisibility_tests_from_minimals (U : ℕ → Prop)
    (upward : ∀ a b, U a → a ∣ b → U b) {n : ℕ} (hn : 0 < n) :
    U n ↔ ∃ m, 0 < m ∧ U m ∧ m ∣ n ∧
      ∀ k, 0 < k → U k → k ∣ m → m ≤ k := by
  classical
  refine ⟨?_, ?_⟩
  · intro hu
    have hex : ∃ m, 0 < m ∧ U m ∧ m ∣ n := ⟨n, hn, hu, Nat.dvd_refl n⟩
    obtain ⟨hm, hum, hmd⟩ := Nat.find_spec hex
    refine ⟨Nat.find hex, hm, hum, hmd, ?_⟩
    intro k hk huk hkd
    exact Nat.find_min' hex ⟨hk, huk, Nat.dvd_trans hkd hmd⟩
  · rintro ⟨m, _, hum, hmd, _⟩
    exact upward m n hum hmd

end LensInfiniteTests
