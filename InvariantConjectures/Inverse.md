# Rank and quotient invariants for discrete ptychography

These results address the noiseless discrete questions in §8 of Allain et al.'s 2025 [Phasebook](https://link.springer.com/article/10.1007/s43670-025-00117-0). For Question 8.3, the original single-loss Subspace Completion system has a unique solution generically under its existing assumptions. An even symmetric two-pixel example shows why the generic qualification is needed. For Question 8.2, a quotient of the original system gives a polynomial-time decoder for specified multiple-loss patterns. For Question 8.5, a different quotient invariant gives an all-signal Wigner deconvolution algorithm at arbitrary translations in a known-band model. For Question 8.4, the same two-pixel probe has a sharp universal band threshold. The proofs are mathematical write-ups.

## 1. The spectral quotient of a rectangle

Let $n\ge 3$, let $G=\mathbb Z/n\mathbb Z$, put $\zeta=\exp(2\pi i/n)$, and write $e_k(j)=\zeta^{kj}$. The Fourier coefficients of a vector are its coefficients in the basis $e_k$. Write $S_a v(j)=v(j+a)$, and put $d_l(j)=x_j\overline{x_{j+l}}$. All subscripts on vectors are cyclic.

Suppose the complete anchor $d_a$ is known, and $u$ consists of the measured Fourier modes of $d_l$ with missing modes set to zero. Write $\Omega\subset G$ for the missing modes, $V_\Omega=\operatorname{span}_{\mathbb C}\{e_k:k\in\Omega\}$, and $E=\Omega-\Omega$. Let $P$ be the orthogonal projection removing the Fourier modes in $E$. The rank-one identity of [Forstner, Krahmer, Melnyk, and Sissouno, equation (19)](https://arxiv.org/abs/2004.04458) reads, in this convention,


$$
d_l\,\overline{S_a d_l}=d_a\,\overline{S_l d_a}.
$$


Both sides have entries $x_j\overline{x_{j+l}}\,\overline{x_{j+a}}x_{j+l+a}$. Substituting $d_l=u+v$, with $v\in V_\Omega$, makes the unknown quadratic term $v\,\overline{S_a v}$ live entirely in $V_E$. The identity therefore gives the real-linear equation


$$
\begin{aligned}
L_u(v)&=b,\\
L_u(v)&=P\bigl(u\,\overline{S_a v}+v\,\overline{S_a u}\bigr),\\
b&=P\bigl(d_a\,\overline{S_l d_a}-u\,\overline{S_a u}\bigr).
\end{aligned}
\tag{1}
$$


The products of any two vectors in $V_\Omega$, with the second conjugated and shifted, have support in $E$. Consequently replacing $u$ by any representative of $u+V_\Omega$ leaves $L_u$ unchanged. The corresponding Fourier quotient is a way to remove all products of unknowns while retaining observable cross terms. Its rank, and its singular values with the usual Euclidean inner product, are determined by the measured data. Whenever $L_u$ is injective on the allowed missing-coefficient space, solving (1) recovers $d_l$ and certifies uniqueness among all signals with those measurements. Dense elimination is polynomial in $n$ and $|\Omega|$.

This rank also yields a conditional perturbation bound for the completion step. Use the Euclidean norm on the time-coordinate vectors and its realification. If the fixed mask is retained, $L_u$ has smallest singular value $\sigma>0$, and $\epsilon=2\|\widetilde u-u\|_\infty<\sigma$, then $\|\widetilde L-L_u\|\le\epsilon$ and $\sigma_{\min}(\widetilde L)\ge \sigma-\epsilon$. The first claim follows from pointwise multiplication and the norm-one shift and projection. For the least-squares solution $\widetilde v=\widetilde L^\dagger\widetilde b$, using $\widetilde L^\dagger\widetilde L=I$ gives


$$
\|\widetilde v-v\|_2
\le \frac{\|\widetilde b-b\|_2+\epsilon\|v\|_2}{\sigma-\epsilon}.
$$


This is a data-conditioned estimate for completion once the inputs to (1) have been obtained. The window inversion can have its own conditioning.

## 2. Generic uniqueness for the original one-loss system

**Theorem.** Let $2\le\delta<n/2$. Assume a complete diagonal $d_a$ among $0\le a<\delta$ and at most one missing Fourier mode from each of the other diagonals $d_l$ with $0\le l<\delta$. For each such fixed erasure pattern, a nonempty real Zariski-open set of signals has a unique solution to the affine missing-coefficient equations from the nonconstant output modes of (19) in the original paper, with the known reality of $d_0$ imposed. Each such signal is then determined up to global phase. The negative diagonals follow by conjugation and shift.

**Proof.** An unambiguous solution for an already complete diagonal requires no equations. For a genuinely unknown Fourier mode $h$, $E=\{0\}$, and (1) uses all nonconstant modes of the original rectangle. Its matrix over $\mathbb R$ has polynomial entries in the real and imaginary coordinates of $x$. It suffices to exhibit a full-rank signal for each required diagonal, since a finite intersection of nonempty real Zariski-open sets in $\mathbb R^{2n}$ is nonempty. The witnesses may have zeros. We also intersect with the nonempty open condition that all coordinates of $x$ are nonzero.

For $l>0$ and $a\ne0$, support a witness on $\{0,l\}$ with both values 1. The condition $0<l<n/2$ ensures $d_l=\mathbf1_{\{0\}}$. In computing $L_u$, we can use this representative by §1. For $v=c e_h$, the two cross terms are point masses at $0$ and $-a$ whose coefficients are unit scalars times $\overline c$ and $c$, respectively. These sites are distinct and there is a third site. Hence the cross terms sum to a constant vector only for $c=0$.

For $l>0$ and $a=0$, the cross term is $2\operatorname{Re}(c\,\overline{d_l/e_h})$. Support the witness on $\{0,l,2l\}$, which consists of distinct sites, and choose $x_0=x_l=1$ and $\overline{x_{2l}}=i e_h(l)$. Then $d_l/e_h$ has values $1,i,0$ at $0,l$, and any site outside $\{0,l,2l\}$, respectively. A constant real cross term must vanish by evaluating at the zero site, and then both real components of $c$ vanish by evaluating at the other two.

If $l=0$ is incomplete and $h\ne-h$ in $G$, recover its coefficient by reality from the observed coefficient at $-h$. Otherwise $h=-h$, so its unknown coefficient is real. Here $a\ne0$, and the witness $x=\mathbf1_{\{0\}}$ makes $d_0=\mathbf1_{\{0\}}$. The same two distinct point masses as in the first case give injectivity even for complex $c$, hence for the permissible real $c$. This proves the asserted generic ranks.

On that open set, $d_0$ gives all magnitudes, and each entry of $d_1$ gives the relative phase along a step of the cyclic path. A single phase choice therefore determines the signal. This proves generic noiseless uniqueness for the completion step in [Algorithm 2](https://arxiv.org/abs/2004.04458), followed by exact phase synchronization. The example in §5 shows that its two erasure assumptions alone cannot imply uniqueness for every signal. $\square$

## 3. Multiple losses on a connecting diagonal

**Theorem.** Keep a complete anchor $d_a$ and observe $d_1$ outside $\Omega\subset G$. Assume there exists $k\in G$ for which the three sets


$$
\Omega-\Omega,\qquad \Omega-k,\qquad k-\Omega
\tag{2}
$$


are pairwise disjoint. Then (1) recovers $d_1$ for a nonempty real Zariski-open set of signals. The following measurement assumptions give generic signal recovery up to global phase in polynomial arithmetic time.

- If $n$ is odd, these two diagonals suffice.
- If $n$ is even and $a$ is even, these two diagonals suffice.
- If $n$ is even and $a$ is odd, these two diagonals and one observed nonzero-frequency Fourier coefficient of $d_0$ suffice.

Condition (2) holds for every pattern of $r\ge1$ missing modes if $n>r^3+2r^2$. It holds for any cyclic interval of $r$ consecutive missing modes if $n\ge4r-1$. A fully observed $d_1$ needs no completion.

**Proof.** Test $L_u$ at a pure frequency $u=C e_k$ with $|C|=1$. For $v=\sum_{\omega\in\Omega} c_\omega e_\omega$, the cross terms have their Fourier supports on $k-\Omega$ and $\Omega-k$. At frequency $\omega-k$ the sole contribution is the nonzero scalar $\overline C\zeta^{-ka}$ times $c_\omega$. By (2) this term survives projection, so the map is injective. The test is a genuine signal: choose $C$ with $C^n\prod_{j\in G}e_k(j)=1$, set $x_0=1$, and successively set $x_{j+1}=\overline{C e_k(j)}x_j$. The cyclic recurrence closes and $d_1=C e_k$. When $\Omega\ne\varnothing$, (2) implies $k\notin\Omega$, so observing this diagonal keeps the test vector. The polynomial-minor argument of §2 applies.

To recover the signal, assume its coordinates are nonzero and write $p_j=|x_j|$. The phase ratios follow along the cyclic path. The equations $p_jp_{j+1}=|d_1(j)|$ determine the amplitudes by alternating division, with a unique positive initial value when $n$ is odd. When $n$ is even, they determine them up to multiplying even sites by $s>0$ and odd sites by $s^{-1}$. If $a$ is even, the amplitude of $d_a(0)$ scales by $s^2$ and fixes $s$ uniquely.

For an odd anchor in even dimension, choose a positive reference solution of the amplitude equations by setting its initial value to 1. For a retained frequency $h\ne0$, let $A,B$ be the even and odd sums of the squared reference amplitudes weighted by $\zeta^{-hj}$, with Fourier normalization $1/n$. The observed coefficient is $A s^2+B s^{-2}$. If $h=n/2$ then $A>0>B$, so the equation is strictly increasing in $s^2>0$ and is solved by a quadratic. Otherwise $A,B$ are real-linearly independent generically. Indeed their real determinant for the true amplitudes is a real polynomial in $x,\overline x$. With a witness supported only at 0 and 1 it is a nonzero real multiple of $\operatorname{Im}(\zeta^{-h})$. Passing from true to reference amplitudes rescales $A,B$ by positive factors, so this rank is unchanged. The observed complex coefficient therefore fixes the two real terms $s^2,s^{-2}$ by linear algebra.

For (2) it is enough to avoid $k\in \Omega+\Omega-\Omega$ and $2k\in\Omega+\Omega$. These exclude at most $r^3$ and $2r^2$ points, respectively. For a cyclic interval translate it to $[0,r-1]$ and choose $k=2r-1$. The three sets then lie in the adjacent disjoint intervals $[-r+1,r-1]$, $[-2r+1,-r]$, and $[r,2r-1]$, which remain disjoint modulo $n$ at the stated bound. $\square$

The theorem gives a multiple-erasure answer to Question 8.2 on explicit patterns. A model allowing unlimited erasure without additional measurements can have distinct signals with the same complete anchor. For example, with $d_0$ the anchor and no other information, every unit-modulus signal gives the same $d_0$. Even with some $d_1$ modes retained, erasing two frequencies can hide two distinct unit-modulus chirps from the proof above if only these two diagonals are measured. These examples distinguish a certified or generic decoder from a universal guarantee on arbitrary erasures.

## 4. Arbitrary scans for a known frequency interval

**Theorem.** Let $n\ge3$ and $1\le b\le n$ with $2b-1\le n$. Let a signal on $G$ be supported in a known cyclic interval of $b$ frequencies. Use a known two-pixel window with equal, unit weights at offsets 0 and 1. For every choice of $2b-1$ distinct scan translations $J\subset G$, and any three distinct detector frequencies at each translation, the squared ptychographic Fourier magnitudes determine the signal up to global phase. An exact algorithm recovers the $b$ Fourier coefficients using $O(b^3)$ arithmetic and one positive square root when the chosen roots of unity are available. Direct evaluation at all $n$ sites costs an additional $O(nb)$ arithmetic.

**Proof.** Put the known frequency interval at $0,\ldots,b-1$ by demodulation. If its first frequency is $c$, the recovered adjacent product for the original signal differs from the demodulated one by the known unit factor $\zeta^{-c}$. Thus it suffices below to work with the demodulated signal. The written algorithm may return its $b$ coefficients or evaluate the signal afterward.

The intensity at scan $j$ and detector bin $k$ is


$$
\left|x_j+\zeta^{-k}x_{j+1}\right|^2
=|x_j|^2+|x_{j+1}|^2+2\operatorname{Re}\bigl(\zeta^k x_j\overline{x_{j+1}}\bigr).
$$


Three distinct points $\zeta^k$ on the unit circle are noncollinear. Hence the three values determine the real constant term and the real and imaginary parts of $D_j=x_j\overline{x_{j+1}}$. This is the first, local Wigner inversion.

Represent the demodulated signal by $x_j=X(\zeta^j)$, where $\deg X<b$. For any Laurent polynomial define $F^\dagger(z)=\overline{F(1/\overline z)}$ as a Laurent polynomial. The adjacent products are values of


$$
D(z)=X(z)X^\dagger(\zeta z),\qquad
\operatorname{supp}(D)\subset[-b+1,b-1].
$$


Multiplying by $z^{b-1}$ turns this into interpolation of a polynomial of degree at most $2b-2$ at the distinct points $\zeta^j$, $j\in J$. The ordinary Vandermonde matrix is invertible for every such $J$. If $D=0$, then $X=0$ since the Laurent polynomial ring is an integral domain.

For $D\ne0$, the Laurent quotient


$$
\frac{D(z)}{D^\dagger(\zeta z)}=\frac{X(z)}{X(\zeta^2 z)}
\tag{3}
$$


cancels the common shifted conjugate factor. This formula is an identity in $\mathbb C(z)$ and requires no division at a sample point. Solve the homogeneous linear system in the coefficients of $W$, $\deg W<b$, given by


$$
D(z)W(\zeta^2 z)=D^\dagger(\zeta z)W(z).
\tag{4}
$$


It has the solution $X$. Every solution satisfies the rational identity $W/X=(W/X)\circ(\zeta^2\cdot)$. Choose any nonzero $z_0$ whose orbit avoids zeros of $X$. That orbit has $n/\gcd(2,n)>b-1$ members. For $t=W(z_0)/X(z_0)$, the polynomial $W-tX$ vanishes on the orbit and has degree less than $b$, so it is zero. Thus the solution space is precisely the line spanned by $X$. For a nonzero solution $W=tX$, the quotient of any nonzero corresponding coefficients of $W(z)W^\dagger(\zeta z)$ and $D$ is $|t|^2$. The positive square root normalizes $W$ up to global phase. Interpolation and coefficient elimination in (4) have dimension $O(b)$, which gives the arithmetic bound. $\square$

This supplies irregular-scan Wigner deconvolution and an exact inverse for a fixed narrow window and known Fourier band. The guarantee is uniform over scan patterns and signals in that band, including signals with zero entries. No scans beyond the specified arbitrary subset are used. The earlier [aliased Wigner deconvolution theorem of Perlmutter, Merhi, Viswanathan, and Iwen](https://doi.org/10.1093/imaiai/iaaa023) provides the regular-grid reference cited by the survey. The equally spaced continuous-time, two-line results in [Alaifari–Wellershoff](https://doi.org/10.1016/j.acha.2020.08.003) and the finite discrete support-graph conditions in [Bartusel](https://doi.org/10.1007/s00041-023-10026-2) are related settings.

## 5. Sharp full-scan band threshold for the symmetric probe

**Theorem.** For $n\ge3$ and a known cyclic frequency interval of $b$ bins, use the two-pixel equal-weight window of §4 at all cyclic translations. The intensity data are injective modulo global phase on the entire band if and only if


$$
b\le n/2 \quad(n\ \text{even}),\qquad
b\le (n+3)/2 \quad(n\ \text{odd}).
\tag{5}
$$


Three distinct detector frequencies per scan suffice whenever the full intensities suffice.

**Proof.** The local inversion of §4 shows that the measurements are equivalent to $D_j=x_j\overline{x_{j+1}}$ and $Q_j=|x_j|^2+|x_{j+1}|^2$ for every $j$. For even $n$, the stated range of $b$ is covered by §4; if $b\ge n/2+1$, after demodulation take a signal alternating distinct positive real values $u,v$ and swap the values to obtain another signal. Both Fourier supports are contained in $\{0,n/2\}$ and both signals have identical $D_j=uv$ and $Q_j=u^2+v^2$ but are inequivalent. For the even two-pixel window this is also an explicit failure of all-signal uniqueness under the single-erasure assumptions of §2: $d_1$ is fully observed and on $d_0$ only Nyquist is erased. Indeed the linear map $d_0\mapsto Q$ multiplies its mode $h$ by $1+\zeta^h$, and $D=d_1$ is directly observed.

For odd $n$, the map $d_0\mapsto Q$ is invertible. Two signals $X,Y$ in the known band with the same data therefore have equal magnitudes at every node. At a node where either one vanishes, both do. At an edge with two nonzero nodes their relative phases coincide by $D$ equality. It follows that the polynomial


$$
H(z)=X(z)Y(\zeta z)-Y(z)X(\zeta z)
$$


vanishes at all $n$ nodes, including nodes adjacent to zeros. Its constant term and its coefficient of degree $2b-2$ cancel. If $b\ge2$, the degree of $H/z$, when nonzero, is at most $2b-4$, which is less than $n$ for the claimed range. Hence $H=0$. For $b=1$ it is already zero. The ratio $Y/X$ is rationally invariant under multiplication by $\zeta$, and the orbit argument of §4 proves proportionality. The known magnitudes fix the proportionality factor to have modulus 1 when $X\ne0$. The zero case follows from the magnitudes.

For the converse on odd $n$, let $b\ge(n+5)/2$, and put $m=n-b+1$. Because $2m+2\le n$, choose two disjoint blocks of $m$ consecutive cyclic time nodes with at least one unused node in each of the two gaps. There exist polynomials $U,V$ of degree $b-1$ supported, on the cyclic nodes, exactly on those respective blocks. For each block use the product of $z-\zeta^j$ over its complement. The signals represented by $U+V$ and $U-V$ are inequivalent and have identical $Q,D$, since no adjacent edge joins their two separate components and the sign on a component cancels in each adjacent product. Remodulation shifts the Fourier band and preserves equality of all measured intensities. $\square$

These thresholds answer the band-limit question for this specific symmetric window. Larger symmetric supports can have additional ambiguity zeros and require their own analysis.
