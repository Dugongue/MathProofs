# One-dimensional quotients with an arbitrary perfect cyclic chart

Assume the rank-locus hypotheses of the main note with \(r_1=r_2=r_3=1\), but require only that all three marked pairings be perfect. The cyclic form \(B\) can have singular symmetric part. There is a deterministic polynomial-time algorithm over \(\mathbb F_3\), without a TI oracle, for the full set of raw determinant triples. In particular it decides \(\mathrm{TI}_{SL}\) on this class.

## From the shears to a radical covector

Fix a proposed quotient map and choose arbitrary lifts of one basis vector in each quotient, using its prescribed image for the corresponding target quotient vector. In these frames a transporter is given by maps \(A_i:W_i\to W_i'\) and lift changes \(v_i\in W_i'\). The three pairing equations are the same as in the main note. They express \(A_2,A_3\) in terms of \(A=A_1\) and require \(A^{\mathsf T}B'A=B\).

Put \(Z=W_1\oplus W_2\oplus W_3\). On the affine slice of quotient coordinates all equal to \(1\), the tensor polynomial is
\[
f(w)=t+\ell(w)+\tfrac12 w^{\mathsf T}Sw .
\]
Here \(S\) is the symmetric matrix with zero diagonal blocks and off-diagonal blocks \(M,N,P\) and their transposes. The triple-\(W\) term vanishes. The affine slice keeps every coefficient of the original tensor because each quotient has dimension \(1\). If \(D=\operatorname{diag}(A_1,A_2,A_3)\), the remaining conditions are exactly \(f'(Dw+v)=f(w)\). The pairing equations give \(D^{\mathsf T}S'D=S\).

Let \(R=\ker S\). Its graph over \(K=\ker(B+B^{\mathsf T})\) is given by
\[
w_2=-N^{-\mathsf T}P^{\mathsf T}w_1,\qquad w_3=-N^{-1}M^{\mathsf T}w_1.
\]
The equality for \(S\) sends \(R\) to \(R'\), and on the first coordinates its action is \(A|_K\). A translation changes the linear term of \(f'\) by a covector in \(\operatorname{im}S'\), hence leaves its restriction to \(R'\) invariant. Conversely \(\operatorname{im}S'\) is the whole annihilator of \(R'\). Thus a translation can match the linear terms exactly if the two radical covectors match under \(A|_K\).

If the matched restrictions are nonzero, a further translation in \(R'\) varies the constant by that nonzero covector, while preserving the linear terms. Every constant can then be matched. If both restrictions vanish, translate each polynomial so its linear term is zero. The resulting constant is independent of the translation that accomplishes this, since two choices differ by a radical vector annihilated by the original linear term. The constants must coincide, and after they do the only remaining equation is the marked congruence. A translation does not affect any raw determinant.

## Congruence with a pin on \(K\)

The remaining case has one covector pin on \(A|_K\), with potentially unbounded \(\dim K\). On \(W_1\oplus K\oplus k\) include the separate forms \(B\) on \(W_1\) and \(1\) on the scalar line, zero on the other blocks. Add the bilinear form supported in rows \(K\), columns \(W_1\), given by
\[
F(k,w)=k^{\mathsf T}B w,
\]
using the given inclusion of \(K\) in \(W_1\). Its left radical is \(W_1\oplus k\). The left radicals of the three separate forms are the three sums of two blocks. Their pairwise intersections therefore force an isometry of the form \((A,G,s)\). The first two forms impose \(A^{\mathsf T}B'A=B\) and \(s^2=1\). Preservation of \(F\) forces \(G=A|_K\), by nondegeneracy of \(B'\) and the marked congruence. Finally, add the symmetric form whose only nonzero blocks pair the scalar line with the radical covector \(\ell|_R\) on \(K\). It forces the target covector after \(G\) to equal \(s\) times the source covector. Replace \(A,G\) by \(sA,sG\) to obtain the exact pin. Conversely any solution to the pinned marked congruence extends with \(s=1\).

The ordered tuple algorithm gives a reference solution. After splitting into symmetric and alternating parts, the common radicals are zero, since \(F\) is left nondegenerate on \(K\) and its transpose is available in the span. The three block spaces are invariant for the represented adjoint algebra by the same radical intersections. The determinant character \(s^{\dim W_1}\det A\) is therefore computed by the radical and semisimple calculation in the main note. In the unpinned case the ordinary congruence calculation already gives the character. There are only \(2^3\) possible triples of quotient maps, so combining their exact answers is polynomial. [Ivanyos–Qiao, Theorem 7 and Corollary 9](https://arxiv.org/html/1708.03495v3)

The singleness of the radical covector is a consequence of the one-dimensional quotients. It follows from treating the remaining shears as affine translations of one quadratic polynomial. In larger quotient dimension the same shifts have to preserve a system of quadratic and linear equations.
