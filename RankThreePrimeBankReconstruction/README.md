# Rank Three Prime Bank Reconstruction

## Result and status

Let (V=mathbf F_2^r) with (rge 3), and let (R) be a finite (V)-set. For a subspace (Hle V), write

\[
m_H(R)=|R^H|.
\]

Assume that all marks (m_H(R)) for (dim Hle 2) are known. A synchronized triple of nonzero labels (b_1,b_2,b_3in V) is the count of the same points of (R) fixed by all three labels. When the labels are independent, this count is (m_{\langle b_1,b_2,b_3\rangle}(R)).

Define

\[
\operatorname{cap}_2(r)=\max\{,|A|:A\subset V\setminus\{0\},
\ a+b+c+d\ne0\text{ for all distinct }a,b,c,d\in A\,\}.
\]

The exact minimum size of a bank (B\subset V\setminus\{0\}) from which every rank-three mark can be reconstructed is

\[
\boxed{\ |B|_{\min}=2^r-1-\operatorname{cap}_2(r)\ }.
\]

Independently, if one may choose which synchronized triples to measure, the exact minimum number of triple measurements is

\[
\boxed{\ {r\brack 3}_2
 =\frac{(2^r-1)(2^r-2)(2^r-4)}{168}\ },
\]

the number of three-dimensional subspaces of (V). One measurement per three-space is sufficient, and no smaller family can recover all rank-three marks.

The abstract theorem and its proof are unconditional and informal. The Lens realization by good rational primes is conditional on the stated effective Chebotarev input together with OpenAI's Dedekind-ERH Theorem 1.1. The Ganz line-scheme realization is conditional on the cited full-line-scheme theorem. Period and tensor-cost statements are conditional only on the exact OpenAI theorems cited below. No Lean verification is claimed.

## The exact reconstruction theorem

Let (mathcal G_3(V)) denote the rank-three subspaces. For a bank (B), call a rank-three space (H) covered when (B\cap H) spans (H).

**Theorem.** The following are equivalent.

1. Every rank-three mark (m_H(R)) is determined by the marks of rank at most two and the synchronized triples drawn from (B).
2. Every (H\inmathcal G_3(V)) is covered.
3. The complement (A=(V\setminus\{0\})\setminus B) contains no four distinct elements with sum zero.

Consequently the smallest possible bank has size (2^r-1-\operatorname{cap}_2(r)).

### Proof of the equivalence

If (H) is covered, choose independent (b_1,b_2,b_3\in B\cap H). The same point of (R) is fixed by all three labels exactly when it is fixed by their span, so the synchronized count is (m_H(R)). Thus condition 2 implies condition 1.

Conversely, suppose (H) is not covered. Then (B\cap H) is contained in a proper subspace (U<H) of dimension at most two. The set (H\setminus U) has four elements. Every one of them lies in (A), and these four elements form an affine plane (a+U) not containing zero. In characteristic two their sum is zero.

This obstruction really prevents reconstruction. The mark map over (mathbf Q) is invertible: the orbit basis is ([V/K]), and

\[
m_H(V/K)=
\begin{cases}
|V/K|,&H\le K,\\
0,&H\not\le K.
\end{cases}
\]

Ordering subspaces by inclusion makes this matrix triangular with nonzero diagonal. Therefore there is a rational virtual (V)-set whose mark difference is (1) at (H) and (0) at every other subgroup. Clear denominators and split the positive and negative orbit coefficients. This gives two honest finite (V)-sets with identical marks at all subgroups of rank at most two and at every covered rank-three subgroup, but different marks at (H). Hence condition 1 forces condition 2.

It remains to identify the complement condition. A four-point affine plane (a+U) with (dim U=2) and (0\notin a+U) has four distinct nonzero points summing to zero. Conversely, if distinct nonzero (a,b,c,d) satisfy (a+b+c+d=0), then

\[
\{a,b,c,d\}=a+\langle b+a,c+a\rangle.
\]

The two direction vectors are independent because the four points are distinct, and the affine plane avoids zero because all four listed points are nonzero. Thus condition 2 is equivalent to condition 3. Taking the largest admissible complement (A) gives the displayed minimum bank size. \(square)

## Exact number of synchronized triples

An independent triple spans one and only one member of (mathcal G_3(V)). Therefore any family of triple measurements that recovers every rank-three mark must contain at least (|mathcal G_3(V)|={r\brack3}_2) triples. Choosing one basis triple in each three-space attains this bound. This count is different from the prime-bank problem: a bank may contain labels that are useful in many measurements, while a single measured triple reveals only one rank-three mark.

The same argument works for integral fiber weights. If each point (xin R) carries an orbit-constant positive integer weight (w(x)), replace (x) by (w(x)) copies. The weighted mark

\[
m_H^w(R)=\sum_{x\in R^H}w(x)
\]

is an ordinary mark of the resulting finite (V)-set. Thus arbitrary finite (V)-equivariant fibers do not change either threshold. This is the fiber-faithful form needed for the Manin data.

## Lens: synchronized Frobenius observations

Let (K/\mathbf Q) be multiquadratic with Galois group (V), and let (R) be a finite set of geometric roots of a separable polynomial split by (K). At a good rational prime (p), write (g_p\in V) for Frobenius. A root reduces to a rational root precisely when it is fixed by (g_p). For distinct good primes (p_1,p_2,p_3), counting the same geometric roots at all three places gives

\[
|R^{\langle g_{p_1},g_{p_2},g_{p_3}\rangle}|.
\]

The theorem therefore says exactly which prime labels must occur in a bank, and exactly how many synchronized triple observations are information-theoretically necessary after all rank-one and rank-two observations have been supplied. A bank failing the affine-plane condition cannot be repaired by more accurate counts at its existing pairs: its missing rank-three mark can vary while every such datum remains fixed.

Under OpenAI's extended Riemann hypothesis for Dedekind zeta functions, Theorem 1.1, effective Chebotarev supplies good primes for the required Frobenius labels after the usual finite bad-prime exclusions. This use is only a prime-supply condition; the finite (V)-set reconstruction itself is unconditional.

## Ganz: realizing the bank geometrically by lines

Every finite (V)-set is a disjoint union of transitive sets (V/H). Let (K^H) be the corresponding fixed field and form the finite étale (mathbf Q)-scheme

\[
W=\coprod_H (\operatorname{Spec}K^H)^{n_H},
\]

whose geometric points are (R). The full-line-scheme theorem of Ganz states that a projective scheme over an infinite field can be realized as the complete scheme of lines on a smooth hypersurface, with universal line (W\times\mathbf P^1). Hence the labels in (R) may be read as actual marked line parameters on one smooth hypersurface.

For completeness, the geometric mechanism is as follows. Embed (W\times\mathbf P^1) by a Veronese-Segre linear system. A line in this embedded product has degree one in the (mathbf P^1)-factor, so it is one of the displayed fibers. On the Grassmannian, the coefficients obtained by restricting the defining equations to the universal line generate the line-scheme ideal. Multiplying the equations by sufficiently high forms makes a general single equation generate this ideal by the coefficient test and Nakayama's lemma. Independent new ambient coordinates supply arbitrary normal first jets along the prescribed family, while the usual incidence count removes singular members. The resulting smooth hypersurface has exactly the desired line scheme. Thus the prime-bank obstruction is a geometric obstruction for marked lines, not merely a relabeling of abstract roots.

## Manin: finite retraction fibers do not erase the obstruction

In the Manin sphere-extension construction, a degree vector carries a finite set of retraction choices. The finite fiber can be retained instead of collapsing it to its cardinality. If a (V)-equivariant fiber is attached to each marked line or root, the total set of pairs

\[
\widetilde R=\{(x,\rho):x\in R,\ \rho\text{ is a retraction in the fiber over }x\}
\]

is again a finite (V)-set, and the preceding theorem applies to (widetilde R). If the fiber is trivial of size (q), then (m_H(\widetilde R)=q,m_H(R)), so the exact bank threshold is unchanged even though the synchronized alphabet has (q) times as many states. If fiber sizes vary, they are handled by the weighted-mark argument above. In particular, retaining the finite Manin fiber can amplify a certificate but cannot make a missed rank-three subgroup identifiable.

## Period and arithmetic tensor guards

Attach to each marked line-fiber a compatibly presented period system (U_x), with Betti-to-de Rham comparison matrix (c_x). OpenAI's *Monodromy and algebraic relations among periods*, Theorem 7.3, says that every rational polynomial relation at (c_x^{-1}) holds on the full orbit of the rational identity component (G_x), and

\[
\operatorname{trdeg}_{\mathbf Q}\mathbf Q(c_x)\ge \dim G_x.
\]

Thus a positive-dimensional period orbit cannot be replaced by an algebraic scalar without losing a genuine third leg of the certificate. The exact mark theorem identifies which discrete third-leg labels must also survive.

For a selected rank-three observation whose common fiber has (d_H) possible values, put its three legs at the vertices of a unit equilateral triangle. The shared-index tensor has geometric weight

\[
w=\frac32\log_2 d_H.
\]

OpenAI's *Arithmetic tensor geometry*, Theorem 1.1 and Corollary 1.2, imply that any dyadic approximation with vanishing relative norm error and (o(n)) fractional denominator bits has asymptotic cost at least (\frac32 n\log_2 d_H-o(n)). Pairwise cut ranks do not certify this shared third index. The adelic comparison theorem, Theorem A.1 of *Adelic comparison for tensors and Hodge filtrations*, supplies the independent arithmetic check

\[
P_v(T)\le H(T)+\lambda\log F_v(T),
\qquad
\sum_v n_v\mathbf E P_v(T)-H(T)\ge0.
\]

Consequently a proposed compression of the Manin--Ganz--Lens certificate must satisfy both exact rank-three coverage and the period/tensor local-global inequalities. The affine-plane criterion is the sharp combinatorial part of that requirement.

## Citations

1. David Ganz, *Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface*, Theorem “Full line scheme”, December 2026: [arXiv:2612.00619](https://arxiv.org/abs/2612.00619).
2. OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*, Theorem 1.1, December 12, 2026: [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf).
3. OpenAI, *Monodromy and algebraic relations among periods*, Theorem 7.3, December 12, 2026: [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/paper.pdf).
4. OpenAI, *Arithmetic tensor geometry*, Theorem 1.1 and Corollary 1.2, December 12, 2026: [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf).
5. OpenAI, *Adelic comparison for tensors and Hodge filtrations*, Theorem A.1, December 12, 2026: [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf).
