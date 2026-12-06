# Undecidable point spectrum with exact polynomial-time finite-block laws

## Theorem

Let \(D\) be any nonempty computably enumerable set of positive odd integers closed under divisors and least common multiples. There is a strictly ergodic binary subshift \((X_D,T,\mu_D)\) with these properties.

1. A single set of four substitutions works for every \(D\). Every word of length \(m\) occurring in \(X_D\) occurs in every word of length \(K m\), with the same absolute \(K\) for all \(D\). In particular the language has linear word complexity and the entropy is zero.
2. Given a standard Turing machine enumerating \(D\) in binary and a finite binary word \(w\), one algorithm returns the **exact rational value** \(\mu_D([w])\) in time polynomial in the combined bit lengths of the machine description and \(w\). Language membership is the positivity test for this value.
3. The entire \(L^2(\mu_D)\) point spectrum is the group of roots of unity whose orders have odd part in \(D\). Every such root has a continuous eigenfunction. The same orders are exactly the orders of the finite cyclic factors.

For a c.e.-complete set \(A\subseteq\mathbb N\), let \(p_e\) be the \(e\)-th odd prime and take \(D\) to be the set of squarefree products of primes \(p_e\) with \(e\in A\), including the empty product. Then one fixed shift has a c.e.-complete cyclic-factor problem, even restricted to odd prime orders. On this same shift, deciding whether the \(p\)-th power of the shift is nonergodic is c.e.-complete for odd prime inputs \(p\).

## Four substitutions

Use a row-count convention. Row \(i\) gives the numbers of zeros and ones in the image of letter \(i\). The four matrices, before multiplying each by \(16\), are
\[
 A_d=\begin{pmatrix}6+d&2-d\\2+d&6-d\end{pmatrix}\quad(d=-1,+1),
 \qquad
 R_b=\begin{pmatrix}b+2\\b-2\end{pmatrix}(1,1)\quad(b=3,4).
\]
Call their scaled versions \(M=16A_d\) or \(16R_b\). Each entry lies between \(16\) and \(112\) and each row sum lies between \(32\) and \(192\). The two rows of each matrix are distinct.

For a scaled row \((a,b')\) choose the word
\[
 0^{16}1\,\left(\prod_{j=1}^{b'-2}0^{e_j}1\right)\,1,
 \qquad e_j\in\{0,\ldots,15\},\quad \sum_j e_j=a-16.
\]
For definiteness, put as many zeros as possible in each successive slot. This is possible because \(a\ge16\), \(b'\ge16\), and \(a\le7b'\), so \(a-16\le15(b'-2)\). Each image contains both letters. All images begin with \(0\) and end with \(1\). Each image contains adjacent \(00\) and \(11\). The marker \(0^{16}1\) occurs precisely at image starts in any concatenation of images. Given the directive level, the two images are distinguishable by counts.

For an infinite directive sequence \(\sigma_1,\sigma_2,\ldots\) from these substitutions, put
\[
 U_0(i)=i,\qquad U_n(i)=\sigma_1\cdots\sigma_n(i),\qquad
 h_n=(|U_n(0)|,|U_n(1)|)^\top.
\]
Then \(h_n=M_nh_{n-1}\). For every \(n\), \(h_{\max}(n)\le 7h_{\min}(n)\). For \(n\ge1\) this follows by comparing rows coordinate by coordinate, and \(h_0=(1,1)^\top\). Also \(h_{\min}(n+1)\ge32h_{\min}(n)\) and \(h_{\max}(n+1)\le192h_{\max}(n)\). The words \(U_n(i)\) have common prefix \(U_{n-1}(0)\) and common suffix \(U_{n-1}(1)\).

## Observable partitions and recurrence

The bi-infinite word \(x\) is the limit of \(U_n(1)\,|\,U_n(0)\), with the bar at the origin. The halves nest because the substitutions begin with \(0\) and end with \(1\). Let \(X\) be the closure of its shift orbit. The same construction for the tail of the directive sequence gives \(x^{(n)}\), and substituting its letters by \(U_n(i)\) gives the indicated tiling of \(x\). This follows by applying the finite composition to each finite word around the centered bar in the tail construction.

Every point \(y\in X\) has a unique nested tiling relevant to this directive. For the first level, occurrences of the marker determine the starts of images. The gaps between markers are bounded by \(192\) on all translates of \(x\), and therefore on their limits. Every marker-to-marker block equals one of the two first-level images, because that claim holds for \(x\) and is checked on a finite window. Decoding the blocks gives a point in the shift orbit closure of \(x^{(1)}\). In detail, normalize the index of the decoded block containing the origin to zero. A convergent sequence of translates of \(x\) agrees with \(y\) on every fixed finite window eventually. It therefore agrees on any fixed number of decoded blocks around the origin eventually, and the decoded words of the translates are translates of \(x^{(1)}\). The same argument applies at each successive tail. The level-\(n\) tile type and the offset of the origin inside it are determined by a finite window, by iteration of these bounded local decodings. The fibers of this finite-valued map are clopen. Denote the partition into these fibers by \(\mathcal P_n\), and let \(B_{n,i}\) consist of points whose origin starts a tile of type \(i\). Then \(\mathcal P_n\) consists of the levels \(T^jB_{n,i}\) for \(0\le j<h_n(i)\), where \(T\) is the left shift. The partitions refine one another.

A level-\(n\) tile and offset determine the centered window of radius \(r\) whenever \(h_{\min}(n-1)\ge r\). If the window extends outside the tile, its left and right tails are determined by the common suffix and prefix of the adjacent tiles. Hence the partitions generate the topology and the Borel sigma algebra.

Given \(m\ge1\), use the least \(n\ge1\) with \(h_{\min}(n-1)\ge m\). A length-\(m\) word in \(X\) either lies in one level-\(n\) tile or crosses just one level-\(n\) boundary. In the latter case the relevant suffix and prefix are the same at every such boundary. Each level-\((n+1)\) tile contains both types of level-\(n\) tile and at least one interior level-\(n\) boundary. Each therefore contains every length-\(m\) word in \(X\). Every interval of length \(2h_{\max}(n+1)\) contains a complete level-\((n+1)\) tile. If \(n\ge2\), minimality of \(n\) implies \(h_{\min}(n-2)<m\), so \(h_{\max}(n+1)<7\cdot192^3 m\). When \(n=1\), \(m=1\) and \(h_{\max}(2)\le192^2\). Thus \(K=14\cdot192^3\) suffices for every \(D\). This proves minimality, and the number of length-\(m\) words is at most \(Km\) by reading one length-\(Km\) interval.

## Prescribing the greatest common divisors

Write a height vector as \(h=(u+2v,u-2v)^\top\). A digit matrix \(16A_d\) sends \((u,v)\) to \(64(2u+dv,v)\). A reset \(16R_b\) sends \(h\) to \(16(h(0)+h(1))(b+2,b-2)^\top\).

Every odd \(m\ge3\) has an expansion obtained from the seed \(3\) by successively replacing \(u\) by \(2u+d\) for \(d\in\{-1,1\}\). Indeed, after \(k\) replacements the attainable numbers are exactly the odd integers in \((2^{k+1},2^{k+2})\). To see this, the digit sum is \(\sum_{j=0}^{k-1}d_j2^j\), which takes every odd integer from \(-(2^k-1)\) to \(2^k-1\) for \(k\ge1\), by ordinary binary expansion via \(d_j=2a_j-1\). At \(k=0\) the sole attainable integer is \(3\). This also computes the digits in polynomial time in the bit length of \(m\). For an increment of \(1\), use the seed \(4\) with no digits.

Take a deterministic Turing enumerator with an append-only output stream that emits at most one bit or delimiter per transition. At step \(s\ge1\), let \(L_s\) be the lcm of the finished outputs by that step, with \(L_0=1\). Put \(a_s=L_s/L_{s-1}\). The row-count directive for stage \(s\) starts with \(16R_3\) followed by the signed digits for \(a_s\) if \(a_s>1\). If \(a_s=1\), the stage consists only of \(16R_4\). An enumerator that halts is treated as idle thereafter. There is one reset per stage and at most \(s\) digits in stage \(s\), because the total number of written bits by that stage is at most \(s\). The multiplier between adjacent resets is computed using \(a_s\) in the former case and \(4\) in the latter case.

Immediately after a reset write \(h=c(b+2,b-2)^\top\). The first such \(c\) is \(32\). After \(k\) digit steps the height vector is \(c64^k(m+2,m-2)^\top\), where \(m\) is the odd increment or the dummy value \(4\). At the next reset the scalar becomes \(32c64^k m\). The gcd of \(b+2\) and \(b-2\) is a power of two. Also \(\det(16A_d)=8192\), so a digit step preserves the valuation of the height gcd at every odd prime, by invertibility modulo each odd prime power. The odd part of the height gcd just after the stage-\((s+1)\) reset is therefore \(L_s\). Every step inserts a factor of at least \(16\) into the height gcd. It follows that for an integer \(q\ge1\), \(q\) divides both heights at some level exactly when the odd part of \(q\) belongs to \(D\). Closure under lcm and divisors gives one direction, and every element of \(D\) is eventually enumerated for the other.

## Exact cylinder frequencies and the time bound

Fix \(w\) of length \(m\ge1\) and take \(n\) as in the recurrence proof. Whether \(w\) starts at an offset of a level-\(n\) tile depends only on the type and offset. Count its starting offsets in each \(U_n(i)\), using the common prefix \(U_{n-1}(0)\) to test the offsets close to the right boundary.

Let \(t>n\) be the first reset level after \(n\). Write \(P=M_tM_{t-1}\cdots M_{n+1}\). This is a positive rank-one matrix. It sends \(h_n\) to \(h_t\) and sends the vector of start counts at level \(n\) to the vector of start counts at level \(t\). The equality for counts follows by splitting each level-\(t\) tile into its level-\(n\) tiles and counting each starting offset once, including starts whose words cross either kind of boundary. Thus the ratio of the count to the height is the same rational number \(\rho\) in each of the two level-\(t\) tiles.

An invariant probability measure exists on this compact system, for instance by a limit of empirical orbit measures. For any such measure, all levels of each clopen tower have the same measure. The measure of \([w]\) is therefore \(\rho \sum_i h_t(i)\mu(B_{t,i})=\rho\). Since cylinders generate the Borel sigma algebra, the invariant probability measure is unique. Here all finite words occurring in \(X\) have positive measure, from minimality and invariance. The empty word has measure \(1\).

For the joint polynomial-time bound, the input is the explicit transition-table encoding of the enumerator and the explicit binary word \(w\). Validity of the enumeration is a promise. A universal simulation of the first \(s\) transitions costs polynomial time in \(s\) and the description length, and the finished output bits in that interval have total length at most \(s\). Consequently all lcms, intermediate quotients and signed digits needed to produce the directive through a given stage \(s\) have polynomial bit complexity in \(s\) and the description length. If level \(n\) belongs to stage \(s\), then \(s\le n\) and the next reset occurs by level \(n+s+1\le2n+1\). The growth \(h_{\min}(j)\ge32^j\) gives \(n=O(1+\log m)\), so \(t=O(1+\log m)\).

Only the tiles through level \(n\) need to be written out. The recurrence bound gives \(h_{\max}(n)=O(m)\), and \(h_{\max}(j+1)\ge16h_{\max}(j)\) bounds the total length of these expansions by \(O(m)\). Linear-time string matching against each \(U_n(i)\) followed by the common prefix gives both initial counts in \(O(m)\) symbol operations on a word RAM. Propagating the two count and height vectors to level \(t\) uses \(O(1+\log m)\) multiplications by fixed matrices, with integers of \(O(1+\log m)\) bits because \(h_t(i)\le192^t\) and counts do not exceed heights. Rational reduction uses one gcd. Thus the RAM implementation uses \(O(m)\) symbol operations and an additional \(\operatorname{poly}(|E|+1+\log m)\) overhead for enumerator description \(E\). A standard Turing machine implementation remains polynomial in \(|E|+m\). The reduced numerator and denominator each have \(O(1+\log m)\) bits.

## Exact point spectrum

If \(q\mid h_n(0), h_n(1)\), the offset modulo \(q\) in the observable level-\(n\) tiling is a continuous map to \(\mathbb Z/q\mathbb Z\) intertwining \(T\) with addition of \(1\). It is surjective because each orbit under addition of \(1\) is all of \(\mathbb Z/q\mathbb Z\). Composing with the characters gives continuous eigenfunctions for all \(q\)-th roots.

Conversely, suppose \(f\circ T=\lambda f\) for a nonzero \(f\in L^2(\mu)\). The shift is measure preserving and invertible, so \(|\lambda|=1\). Unique ergodicity implies ergodicity, hence \(|f|\) is constant almost everywhere and can be normalized to \(1\). Let \(f_n\) be the conditional expectation on \(\mathcal P_n\). Then \(\|f-f_n\|_2\to0\), since the partitions refine one another and eventually determine every finite coordinate window.

Fix \(i\in\{0,1\}\). Every level-\((n+1)\) tower has two consecutive \(i\)-tiles, since all the substitutions contain \(00\) and \(11\). In each such tower choose the levels of the first tile in its first \(ii\) pair, and let \(E_{n,i}\) be the union of those levels in the two towers. If the origin of \(y\) is at offset \(j\) in any of the two chosen first tiles, then \(T^{h_n(i)}y\) is at offset \(j\) in the following tile of type \(i\). Accordingly \(f_n\circ T^{h_n(i)}=f_n\) on \(E_{n,i}\). Since \(h_{n+1}(k)\le192\cdot7h_n(i)\) for both \(k\), invariance gives
\[
 \mu(E_{n,i})=h_n(i)\sum_k\mu(B_{n+1,k})\ge\frac{1}{192\cdot7}.
\]
The eigenfunction identity and \(|f|=1\) give
\[
 |\lambda^{h_n(i)}-1|\sqrt{\mu(E_{n,i})}\le 2\|f-f_n\|_2.
\]
Thus \(\lambda^{h_n(i)}\to1\) for both \(i\).

Write \(\lambda=e^{2\pi i\alpha}\), and let \(e_n=\alpha h_n-z_n\) with \(z_n\) componentwise nearest integers. Then \(e_n\to0\) and \(e_{n+1}-M_{n+1}e_n=M_{n+1}z_n-z_{n+1}\) is an integer vector. The matrices are bounded, so that vector is eventually zero. Choose a reset at level \(t\) after this threshold. Both \(h_t\) and \(e_t\) lie in the one-dimensional image of \(M_t\), hence \(e_t=c h_t\) for some \(c\). The exact recurrence thereafter gives \(e_j=c h_j\) for every \(j\ge t\). Since \(e_j\to0\) and the heights grow without bound, \(c=0\). Consequently \(\alpha h_t\) is integral. This proves that \(\lambda\) is a root of unity whose order divides both heights at level \(t\). Any cyclic factor has an eigenfunction of order equal to its order by composition with a primitive character. Thus the three sets of orders agree.

Finally, \(T^p\) is nonergodic exactly when \(T\) has a nontrivial eigenvalue of order dividing \(p\). Indeed, the space of \(T^p\)-invariant functions is \(T\)-invariant, and the restriction of the Koopman operator to it is annihilated by \(z^p-1\). It decomposes into the eigenspaces for the \(p\)-th roots by the finite Fourier projections. Since \(T\) is ergodic, its \(1\)-eigenspace consists of constants. For an odd prime \(p\) this yields the stated reduction. In the halting-set example the affirmative problem is c.e. by the height-divisibility test and c.e.-hard by the computable sequence of odd primes. The computable reduction is many-one, with no bound on its running time asserted.

## Prior work and evidence

The height-to-spectrum implication for positive bounded towers with infinitely many rank-one incidence matrices is already in Cortez, Durand, Host and Maass, Proposition 15. The proof above specializes their tower argument with the two adjacent-tile witnesses. Durand's corrigendum characterizes linear recurrence using proper primitive S-adic presentations. Berthé, Cecchi Bernales and Yassawi analyze spectra for finitary recognizable S-adic systems and characterize the constant-length case. Berthé, Cecchi Bernales and Espinoza characterize continuous eigenvalues for primitive recognizable directives and describe constant-length finite-rank spectra in Proposition 9.10. Durand and Goyheneche obtain rational spectral decidability results for stationary uniformly recurrent morphic inputs. The contribution here is the inverse construction with four fixed variable-length substitutions and the separation between exact polynomial-time local laws and arbitrary c.e. odd point spectrum. The literature check is preliminary. [Cortez–Durand–Host–Maass](https://arxiv.org/abs/0801.4616) · [Durand](https://arxiv.org/abs/0808.0868) · [Berthé–Cecchi Bernales–Yassawi](https://arxiv.org/abs/2202.07270) · [Berthé–Cecchi Bernales–Espinoza](https://arxiv.org/abs/2602.04833) · [Durand–Goyheneche](https://arxiv.org/abs/1811.03942)
