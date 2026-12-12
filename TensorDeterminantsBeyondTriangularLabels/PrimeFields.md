# Uniform decision and the exact scalar problem for witnesses

**Informal theorem.** Let $k=\mathbb F_q$ be supplied in a polynomial basis, $q=p^d$ odd, $q\ge7$. Let $n$ be even with $p\nmid n$. Recognition by the test in [Section 1 of the rigid cube proof](Rigid.md) and prescribed-determinant isomorphism decision on every accepted source are deterministic polynomial time in $n+\log q$. The answer includes a compact description of all attainable triples. Both statements are unconditional.

On isomorphic inputs the algorithm returns one ordinary isomorphism unconditionally. Obtaining a witness for a prescribed triple reduces to two scalar $n$-th roots. Conversely an algorithm for special-linear witnesses on this class solves scalar $n$-th root extraction given any one accepted cube of the same size over the field. Under the extended Riemann hypothesis for Dedekind zeta functions, witness recovery is deterministic polynomial time for every bounded extension degree $d$, in particular for variable prime fields. We give another sufficient hypothesis for unbounded $d$ below.

## 1. Finding the projective alignment

Use bilinear coordinates $hT(x,y)=T_*(fx,gy)$, so the determinant of the third trilinear map is $(\det h)^{-1}$. In the notation of the test, the symmetrizing line and the cubic syzygy kernel determine $P,D,D'$ by ordinary linear algebra. The same applies to the target, denoted by stars. A transporter carries the lines of symmetrizers into each other since $gLf^{-1}$ symmetrizes the target. It therefore identifies the pencils up to changes of basis and a common nonzero factor.

In coordinates $(1,t)$ on the projective line of $D$, take the determinant of the pencil $X/D\to Z/D'$. An identically singular pencil excludes a successful trial because an invertible $P(e,-)$ maps $D$ onto $D'$. Otherwise keep the monic gcd of the determinant with $t^q-t$, computed by modular powering. Its roots are the distinct rational finite singular directions. Inspect infinity separately.

Here and below a squarefree split polynomial $F$ permits simultaneous linear algebra on its roots without factoring. In $k[t]/F$ an element represented by $z$ vanishes on the roots of $\gcd(z,F)$ and is a unit on the complementary factor. Split into the two nonempty parts whenever a zero test or pivot requires this, and invert units by Euclid. The branches partition the roots, so there are at most $\deg F$ terminal branches. Applying this to the pencil partitions the directions by corank. Counting by degrees finds the three required singletons and reading a linear factor gives each of their coordinates.

There is a unique projective transformation carrying the three ordered directions to the three target directions. Indeed the first two give a basis after rescaling so that the third is spanned by their sum. Fix one linear lift $C:D\to D_*$. The restriction of any transporter $f$ to $D$ is a scalar times $C$. By rescaling $f,h$ together one may impose $f|_D=C$.

## 2. Finding a successful trial without selecting a field root

The trial uses $e,r,U,W,\alpha,a,b,w$ of the linked test. Replacing $e$ by $ce$ scales the product and trace by $c^{-1}$. It preserves $U,W$, scales $\alpha$ by $c^{-2}$ and $b$ by $c^{-1}$, and sends $w$ to $cw$. Thus $b_w$ is unchanged. It suffices to test projective directions.

Try infinity directly. On the finite chart write $e=e_0+t e_1$ for a basis of $D$. Execute one trial over $k(t)$, recording numerators and denominators of the nonzero quantities used in zero tests and divisions. Include all required invertibility and rank tests, including the equality of the dimension of $a(r,U)$ to $n-2$. Identically zero quantities impose no exception on the chosen chart where the preceding denominators are nonzero. Let $E$ be the product of the recorded nonzero polynomials, with empty product one.

The degrees and number of these polynomials are polynomial in $n$. Here are details to ensure this remains true with repeated matrix operations.

* With $\Delta=\det P(e,-)$, the product and trace have common denominator $\Delta$ and numerator degrees at most $n$. Extend the formulas for $\alpha$ and $a$ to arguments in $X$ for this calculation. Their coefficients have denominator $\Delta^2$ and degrees at most $2n$.
* Choose $r=(\Delta\tau(e_0))e_1-(\Delta\tau(e_1))e_0$. This never vanishes at a regular trial since $\tau(e)=1$. The vectors $x-\tau(x)e$ from a fixed basis span $U$. Apply $a(r,-)$ to those vectors and take independent columns. The entries have common denominator $\Delta^3$ and degrees at most $4n+1$.
* Invert the basis matrix $[e,r,W]$ and the restricted form by adjugates after clearing common denominators. All further tensors through $b_w$ arise from a constant number of matrix inversions and multilinear contractions with polynomially bounded degrees. For powers of $b_w$ through exponent $n$, use powers of its single common denominator, so degrees grow at most linearly in that exponent. A determinant multiplies the bound by at most the matrix size. Pivot choices may use minors of the original matrix at each stage, since a Schur complement entry is a bordered minor divided by the pivot minor. These minors can be evaluated by polynomial arithmetic, with no expansion over permutations required.

Off the zeros of $E$, the rational trial follows exactly the generic branch. If this branch succeeds and $q>\deg E$, take any nonroot among $\deg E+1$ distinct elements, readily listed in the polynomial basis. If $q\le\deg E$, one may test the entire field within the polynomial bound. If the generic branch fails, all possible successes are among the roots of $\gcd(E,t^q-t)$. Run the complete trial on that split algebra as in Section 1, starting again from the original input. This last step covers successes confined to a closed condition, even an isolated direction. Keep any nonempty passing branch. Reject the source from the class if none exists.

## 3. Descent by uniqueness

A passing branch supplies a basis over a nonzero product of copies of $k$, possibly just $k$ itself. Use the **forced** choices $e_*=Ce$ and $r_*=Cr$. Check the target trial, including membership of $r_*$ in $U_*$. Form the map $f$ taking the ordered source basis to the ordered target basis. Set
$$
 g=L_* f L^{-1},\qquad h=P_*(e_*,-)\, f\, P(e,-)^{-1}.
$$
Test $f|_D=C$ and the full tensor equation.

If a rational transporter exists, normalize its first map on $D$ and then its second map to satisfy $gL=L_*f$, compensating both scalings on the output. This gives an isomorphism of the normalized products at **every** component of the branch. Trace, projection along $r$, contraction and cyclic basis formation commute with this isomorphism. Hence the same normalized maps must be reconstructed on every component. In particular they are unique. Failure on any component excludes isomorphism. Also reject if any matrix entry is nonconstant in the product ring, tested by its reduced polynomial representative. Conversely constant matrices passing the tests are a rational transporter, which we now denote by $(f_0,g_0,h_0)$. No root of the branch polynomial has to be individually chosen.

All transporters are precisely
$$
 (s f_0,t g_0,st h_0),\qquad s,t\in k^\times.
$$
For prescribed bilinear determinants $(d_1,d_2,d_3)$ let $(a,b,c)$ denote their componentwise ratios to the determinants of this representative. Put $N=q-1$ and $m=\gcd(n,N)$. The exact decision test is
$$
 c=ab,\qquad a^{N/m}=b^{N/m}=1.
$$
This follows from cyclicity of $k^\times$. The formula also describes the full determinant set.

## 4. The scalar problem in both directions

Extracting $n$-th roots of $a,b$ gives the desired witness. Conversely fix a supplied accepted tensor $T$ and any nonzero $n$-th power $a$. Put $F=\operatorname{diag}(a^{-1},1,\dots,1)$ on $X$ and $H$ the analogous matrix on $Z$. Define the target by $T_*(x,y)=H T(F^{-1}x,y)$. One transporter is $(F,I,H)$. By uniqueness up to the indicated scalings, the first map of any determinant-one witness has form $sF$ with $s^n=a$. Such a witness exists by taking the second scalar to be one. Reading the scalar from that first map solves the extraction problem. This converse is relative to having an accepted cube, with no requirement that the existence proof in the linked note supply a uniform construction.

**Conditional deterministic witnesses.** Assume the Riemann hypothesis for the Dedekind zeta function of every number field, the statement called `ExtendedRiemannHypothesis` in [Alpöge's announcement](https://alpo.ge/) as described in the [Waterloo guide](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/). This is an explicit hypothesis here. It implies the Dirichlet version by cyclotomic factorization, since the individual factors have no poles in the open critical strip. For prime fields, [Bach's bound](https://doi.org/10.1090/S0025-5718-1990-1023756-8) supplies a positive integer of size $O((\log p)^2)$ outside any proper subgroup of $\mathbb F_p^\times$. For bounded extension degree one can use [Buchmann and Shoup's generating set theorem](https://shoup.net/papers/nonresidues.pdf), in time $(d\log p)^{O(d)}$ under ERH. For their finite-order Hecke characters one can use abelian class field theory and factorization of the corresponding Dedekind zeta function, again without cancellation by poles in the open strip.

Factor $m$ by trial division through $n$. For each prime $\ell\mid m$, take $M=\ell^{v_\ell(N)}$ and find an $\ell$-th nonresidue by testing $z^{N/\ell}\ne1$ in the indicated list of nonzero candidates. Then $z^{N/M}$ generates the order-$M$ subgroup. Project the input power to that subgroup by a CRT exponent congruent to one modulo $M$ and zero modulo $N/M$. Its logarithm to the given generator is obtained a digit at a time. After removing the known low $j$ digits raise the residual to $M/\ell^{j+1}$ and try the $\ell$ multiples of the logarithm step in the order-$\ell$ subgroup. Solve the resulting linear congruence for the logarithm of an $n$-th root modulo $M$. On the remaining coprime factor of $N$, invert $n$ modulo that factor if it exceeds one. Multiply the component roots. No factorization of the coprime part is needed.

The prime-field argument also works for arbitrary $d$ when every $\ell\mid m$ divides $p-1$ and is coprime to $d$, since $(q-1)/(p-1)\equiv d\bmod\ell$. The primary subgroups needed then lie in the prime field.

**Alternative for all extension degrees.** Assuming the deterministic prime-field polynomial factoring bound claimed in the [October 4 preprint](https://github.com/openai/math/tree/main/preprints/Deterministic-Polynomial-Factorization-over-Prime-Fields-October-4-2026), the witness conclusion holds for all $d$. We use this as a separate sufficient hypothesis. For context see [Tang's general factorization manuscript](https://hexagonmath.org/2611.00135v3). Only the following special reduction is needed. Take $G=\gcd(X^n-a,X^q-X)$ and work in the nonzero split algebra $k[X]/G$. Each coordinate of a root in a fixed prime-field basis is a trace $\operatorname{Tr}_{k/\mathbb F_p}(\beta X)$ using the dual basis element $\beta$. Evaluate it by Frobenius powering. The characteristic polynomial over $k$ of multiplication by this element has all its roots in $\mathbb F_p$, so its coefficients lie there too. Factor over the prime field, choose one value and restrict $G$ by the gcd imposing that coordinate. Iterate on the remaining coordinates. The final factor is linear and gives a root. The argument for $b$ is identical. All of these conditional inputs concern witnesses alone.
