# Complete evaluation kernels of pure sheaves in codimension one

*Research argument. Independent verification is pending.*

**Theorem.** Let $X$ be a smooth connected projective variety over an algebraically closed field of characteristic zero, with $\dim X=n\ge2$ and very ample polarization $H$. For pure sheaves $T$ of dimension $n-1$, Gieseker stability and semistability are respectively equivalent to slope stability and semistability of
$$
K_m(T)=\ker\left(H^0(T(mH))\otimes\mathcal O_X\to T(mH)\right)
$$
for all sufficiently large $m$. The threshold is uniform in bounded families.

This supplies the missing support dimension in the internal comparison in [1]. In particular on a smooth connected complex projective $X$ of dimension at least three with $H^1(\mathcal O_X)=0$, **every** Simpson stack of pure semistable sheaves of any fixed Hilbert polynomial occurs as a union of connected components of a Simpson stack of vector bundles on $X$ itself. The same holds for the projective moduli schemes. The resulting polynomial and rank depend on the original polynomial. The correspondence at the final step takes stable objects exactly to slope-stable bundles.

For complex projective K3 surfaces, the passage from Gieseker-stable sheaves of positive-dimensional support to slope-stable kernels after high twists is already supplied by K. Yoshioka, [Stability and the Fourier–Mukai transform II](https://doi.org/10.1112/S0010437X08003758), Proposition 1.5 and Theorem 1.7. See N. Budur and Z. Zhang, [Formality conjecture for K3 surfaces](https://arxiv.org/abs/1803.03974), Theorem 3.4 and the proof of Theorem 1.2, for the specialization to the ideal of the diagonal. With higher cohomology vanishing and surjective evaluation that transform is precisely the complete kernel. The argument here works without a K3 hypothesis.

## 1. A uniform bound independent of rank

Write $\deg E=c_1(E)H^{n-1}$, and let $d=\deg T>0$ be the multiplicity of $T$. Every globally generated torsion-free sheaf $B$ with $0\le\deg B\le d$ satisfies
$$
h^0(B)-\operatorname{rk}B\le C(X,H,d).
$$
This follows from Rekuski [2]. Here is an elementary version. Restrict along a general flag of members of $|H|$ down to a smooth connected curve $C$. The restrictions remain torsion-free and $B$ is locally free along $C$. Telescoping the hyperplane sequences over negative twists gives
$$
h^0(B)\le\sum_{a\ge0}\binom{a+n-2}{n-2} h^0(C,B|_C(-aH)).
$$
On $C$ all ordinary Harder–Narasimhan slopes are nonnegative by generation and their sum with ranks is at most $d$. A semistable factor of slope $t$ has at most $(t+1)$ sections per rank by subtracting points. Thus the term for $a=0$ is at most $\operatorname{rk}B+d$. For $a\ge1$ only slopes $t\ge aH^n$ contribute, with total rank at most $d/(aH^n)$ and at most $d+1$ sections per rank. The sum stops at $a\le d/H^n$, proving the bound.

## 2. The torsion in the quotient

Suppose $T$ semistable. Put $V=H^0(T(mH))$, $v=\dim V=P_T(m)$ and $K=K_m(T)$ in the range of generation and vanishing. Thus $K$ has rank $v$ and degree $-d$. Take a saturated subsheaf $A\subset K$ of rank $0<a<v$ with slope at least $-d/v$. Write
$$
B=(V\otimes\mathcal O_X)/A,\qquad R=B_{\rm tor},\qquad B_0=B/R.
$$
Then $R$ injects into $T(mH)$, since $K/A$ is torsion-free. Write $d'=\deg R$ and $d''=\deg B_0$. Both are nonnegative, the latter by generation. The slope assumption gives
$$
a\ge (d'+d'')v/d,\qquad d'+d''<d.
$$
Since $V$ injects into $H^0(B)$, the bound of Section 1 and the Le Potier–Simpson inequality [3, Theorem 5.1 and (5.1)] give
$$
a=v-\operatorname{rk} B_0
\le h^0(R)+h^0(B_0)-\operatorname{rk} B_0
\le d'v/d+C(X,H,d).
$$
Here apply [3] to $R(-mH)\subset T$, using zero for the trivial subsheaf. Since $v$ tends to infinity, the integer $d''$ must vanish. A generated torsion-free sheaf of degree zero is trivial. Indeed choose generically independent generating sections numbering its rank. Their determinant trivializes the reflexive determinant by degree zero. The sections then trivialize the reflexive hull in codimension one and hence everywhere, and they already lie in the original sheaf.

Consequently the last estimate holds with zero error. Equality follows throughout, in particular $a=d'v/d$ and $R\ne0$. This precludes strict destabilization. Moreover $h^0(R)=d'v/d$ forces equality of reduced polynomials for $R(-mH)$ and $T$ by [3]. Since $d'<d$, this is impossible when $T$ is stable. The two forward implications follow.

## 3. Converse and application

For a destabilizing subsheaf $T'\subset T$ with greater reduced polynomial and multiplicity $e$, take the induced inclusion $K_m(T')\subset K_m(T)$. We have $0<e<d$ because a proper subsheaf of equal multiplicity has smaller polynomial. For large $m$ these kernels have slopes $-e/P_{T'}(m)>-d/P_T(m)$, respectively. Equality of reduced polynomials for a proper term of a Jordan–Hölder filtration gives equality of slopes instead. The choices can be taken in bounded families by spreading filtrations and Noetherian induction as in [4, §3]. Generation, cohomology vanishing and all polynomial comparisons are therefore uniform. This proves the theorem.

In dimension at least three the vanishing $\operatorname{Ext}^i(T(mH),\mathcal O_X)=0$ for $0\le i\le2$ follows from Serre duality and vanishing just as in [1]. The theorem gives exactly the stable-factor condition needed in [1, §3]. The proof there by exactness of evaluation kernels, recovery by dual evaluation, saturation for S-equivalence and iteration until local freeness now applies unchanged. The other dimensions of support were treated in [1].

## References

1. *All Simpson moduli of a projective scheme on one smooth hypersurface, using only vector bundles*, companion note, §§3–5.
2. N. Rekuski, [Stability of kernel sheaves associated to rank one torsion-free sheaves](https://arxiv.org/abs/2303.13459), Proposition 3.5.
3. L. Álvarez-Cónsul and A. King, [A functorial construction of moduli of sheaves](https://arxiv.org/abs/math/0602032), §5.1.
4. *Gieseker stability detected by slope stability of one complete evaluation kernel*, companion note.
