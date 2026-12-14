# Gieseker stability detected by slope stability of one complete evaluation kernel

*Research argument extending [1]. Independent verification is pending.*

Let $X$ be a smooth connected projective variety in characteristic zero over an algebraically closed field, $\dim X=n\ge2$, with ample polarization $H$. For a torsion-free sheaf $F$ of positive rank write
$$
K_m(F)=\ker\left(H^0(F(mH))\otimes\mathcal O_X\to F(mH)\right).
$$

**Theorem.** For all sufficiently large $m$ the following equivalences hold.
$$
\begin{aligned}
F\text{ Gieseker-semistable}&\iff K_m(F)\text{ slope-semistable},\\
F\text{ Gieseker-stable}&\iff K_m(F)\text{ slope-stable}.
\end{aligned}
$$
The threshold can be taken uniform over a bounded family. For Gieseker-semistable sheaves of given polynomial it can be chosen to send every Gieseker Jordan–Hölder filtration to a filtration by slope-stable factors of equal slope and equal reduced Hilbert polynomial.

Here all comparisons use $H$. One can replace $H$ by a very ample multiple and treat finitely many residue twists. Twisting by a power of $H$ and scaling the polarization preserve the comparisons in question.

For complex projective K3 surfaces, the passage from Gieseker-stable sheaves of positive-dimensional support to slope-stable kernels after high twists is already supplied by K. Yoshioka, [Stability and the Fourier–Mukai transform II](https://doi.org/10.1112/S0010437X08003758), Proposition 1.5 and Theorem 1.7. See N. Budur and Z. Zhang, [Formality conjecture for K3 surfaces](https://arxiv.org/abs/1803.03974), Theorem 3.4 and the proof of Theorem 1.2, for the specialization to the ideal of the diagonal. With higher cohomology vanishing and surjective evaluation that transform is precisely the complete kernel. The argument here works without a K3 hypothesis.

## 1. The equality case in the restriction argument

Use [1, §§1–4] with $F$ Gieseker-semistable, so in particular slope-semistable. We spell out the changes. Keep the notation $r=\operatorname{rk} F$, $G=F(mH)$, $x=\mu(G)$ with slope normalized by $H^n$, $V=H^0(G)$, $v=\dim V$, $K=K_m(F)$. We take $m$ sufficiently large for global generation, higher cohomology vanishing and the estimates in [1]. Suppose $K$ fails slope stability. Choose the same saturated maximal-slope destabilizer $A$ of strictly smaller positive rank, and put $B=(V\otimes\mathcal O_X)/A$.

The argument through $w=\Delta=0$ in [1, §4] uses only slope semistability of $G$. Indeed it needs the upper bound $x$ on slopes of subsheaves of $B$, which follows by mapping to $G$ since the kernel $K/A$ has nonpositive maximal slope. The restriction, counting and rounding estimates are unchanged. Thus one gets a saturated subsheaf $B'\subset B$ of rank $j>0$ with
$$
\mu(B')=x,\qquad c_1(B/B')H^{n-1}=0,\qquad jx<rx .
$$
Its projection into $G$ is injective, since any positive-rank kernel would have nonpositive slope and force the image to have slope greater than $x$. In particular $D=B'(-mH)$ is a subsheaf of $F$ of rank $j<r$.

The quotient $B/B'$ is generated, torsion-free and of degree zero. It is trivial. In positive rank choose generically independent generating sections numbering its rank. Their determinant has no zeros by degree zero. They trivialize its reflexive hull in codimension one, hence everywhere by reflexivity. Since the sections already land in the quotient itself, they trivialize it as well.

Apply the Le Potier–Simpson estimate in [2, Theorem 5.1 and (5.1)] to $D\subset F$. It gives
$$
h^0(B')\le jv/r,
$$
with equality only for identical reduced Hilbert polynomials of $D$ and $F$. This estimate holds simultaneously for all such subsheaves, including ones that depend on $m$. We conclude
$$
j(v-r)/r\ \le\ \operatorname{rk}A
\ \le\ h^0(B)-\operatorname{rk}B
\ \le\ h^0(B')-j
\ \le\ j(v-r)/r .
$$
The first inequality is the destabilizing inequality with normalized degree $jx$ of $B$. All inequalities are equalities. In particular $A$ cannot strictly destabilize, proving slope semistability of $K$. When $F$ is Gieseker-stable the equality for $D$ is impossible. This proves the forward implications.

## 2. The reverse inequalities

For any proper positive-rank subsheaf $D$ of smaller rank with strictly larger reduced Hilbert polynomial, consider $K_m(D)\subset K_m(F)$. For large $m$ this is a subsheaf of strictly smaller positive rank, since the dimensions of sections grow with leading coefficients proportional to ranks. Write $P_E$ for the Hilbert polynomial and $p_E=P_E/\operatorname{rk} E$ for a positive-rank sheaf. In the range of generation and vanishing,
$$
\mu(K_m(E))=-\frac{m+\mu(E)}{p_E(m)-1}.
$$
If $\mu(D)=\mu(F)$, then $p_D(m)>p_F(m)$ gives strict destabilization. If $\mu(D)>\mu(F)$, put $a=H^n/n!$ and $d=-K_X H^{n-1}/(2(n-1)!)$. Riemann–Roch gives
$$
\frac{p_E(m)-1}{m+\mu(E)}
=a m^{n-1}+\big((n-1)a\mu(E)+d\big)m^{n-2}
 + O(m^{n-3}).
$$
Again $K_m(D)$ strictly destabilizes, since $n\ge2$. The alternative $\mu(D)<\mu(F)$ is excluded by the polynomial comparison. A full-rank proper subsheaf cannot have greater or equal polynomial because its quotient is nonzero torsion. This proves the converse for semistability. For a strictly Gieseker-semistable $F$, take a proper term of a Jordan–Hölder filtration. Equality of the reduced polynomials gives equality of the kernel slopes and rules out slope stability.

## 3. Uniformity and filtrations

For clarity, the destabilizing subsheaves for the converse can be chosen in a bounded family. Over the geometric generic point of each integral parameter component take a Gieseker Harder–Narasimhan filtration and refine its factors by Jordan–Hölder filtrations. The finite data descend to a finite extension of the function field. Spread to a generically finite cover of a dense open, shrinking for flatness, constancy of the finitely many Hilbert polynomials and openness of geometric Gieseker stability of the factors. The resulting families cover a dense open. On each fibre the grouping with equal reduced polynomial gives the semistable factors and their decreasing order gives the Harder–Narasimhan filtration. Continue by Noetherian induction on the complement. Stratify for flatness initially if needed. Thus the first term needed for the converse has bounded regularity and only finitely many polynomials occur. The estimates of Sections 1 and 2 are uniform.

Finally, for semistable $F$ of fixed polynomial, all factors of all Jordan–Hölder filtrations have the same reduced polynomial with bounded ranks. The terms and factors are semistable of finitely many Hilbert polynomials, so they form bounded families by boundedness of Gieseker-semistable sheaves. Take $m$ uniformly large. Exactness on sections follows by vanishing of higher cohomology, hence taking kernels of the surjective evaluations is exact on these filtrations. The transformed stable factors are slope-stable by Section 1. Their reduced polynomials are identical by
$$
P_{K_m(E)}(z)=P_E(m)P_{\mathcal O_X}(z)-P_E(z+m).
$$
This proves the assertion on filtrations. In particular one obtains Gieseker Jordan–Hölder filtrations upstairs as well.

## References

1. *Asymptotic slope stability of complete evaluation kernels in arbitrary rank*, companion research note, §§1–4.
2. L. Álvarez-Cónsul and A. King, [A functorial construction of moduli of sheaves](https://arxiv.org/abs/math/0602032), §5.1.
3. D. Huybrechts and M. Lehn, *The geometry of moduli spaces of sheaves*, second edition, Cambridge University Press, 2010, Chapters 1–4.
