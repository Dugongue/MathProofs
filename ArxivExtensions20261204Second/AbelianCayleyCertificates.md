# Square-root certificates for finite abelian group isomorphism

In the Cayley table model, one cell query returns the full label of a product of two labelled elements. A certificate is a set of cell values that forces the requested conclusion among all inputs satisfying the promise. Labels are arbitrary and the identity label is not supplied.

**Theorem.** For every order \(n\), the isomorphism type of any labelled finite abelian group of order \(n\) has a certificate of \(O(\sqrt n)\) cells, even among arbitrary valid group tables of that order. Thus, for isomorphism of two promised finite abelian groups of order \(n\), both yes- and no-certificates have size \(O(\sqrt n)\). Both worst-case bounds are sharp along powers of two. The corresponding bit CNF and DNF can both be generated with at most \(n^{O(\sqrt n)}\) size and \(O(\sqrt n\log n)\) width on the valid-table promise, even when the decision problem requires that the two groups be abelian.

More precisely, for a prime \(p\), \(1\le r\le d/2\), and a promised choice between
\[
 E=C_p^d,\qquad J=C_{p^2}^{\,r}\times C_p^{\,d-2r},
\]
the certificate complexity of every labelled input \(E\), for this two-type promise, is \(\Theta(p^{(d-r)/2})\), with absolute constants. An input \(J\) has a certificate with \(O(\log p)\) cells.

Grochow, Kardeş and Levet prove lower bounds on depth-two circuit size, including on abelian groups in the valid-table model. The result here gives an upper bound for both depth-two forms with arbitrary relabellings, and identifies the optimal cell certificate scale. The square-root certificate statement is about nondeterministic witnesses with fixed answers, as distinct from an algorithm for finding the witnesses through deterministic queries. [Grochow–Kardeş–Levet, arXiv:2608.26257v2](https://arxiv.org/abs/2608.26257v2) · [Bshouty, 2026, abelian group query models](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.MFCS.2026.89)

## Recognizing a single abelian type

Write the proposed type additively as \(A=\prod_{i=1}^s C_{m_i}\), where \(m_i\ge2\) and \(\prod_i m_i=n\). The trivial group is immediate. Given an unknown valid group table \(G\) of order \(n\), guess labels \(e,g_1,\ldots,g_s\). Verify \(ee=e\), so \(e\) is the group identity. Check that \(g_i^{m_i}=e\) for each \(i\), and that the \(g_i\) commute pairwise. These require \(O(\log n+(\log n)^2)\) cell values by repeated squaring and \(s\le\log_2 n\). This establishes a homomorphism \(\phi:A\to G\) taking the cyclic generators to the \(g_i\), even if \(G\) is not assumed abelian.

We give two explicitly indexable sets \(U,W\subset A\) of size at most \(2\sqrt n\) with \(U-W=A\). Let \(i\) be the first index for which \(m_1\cdots m_i>\sqrt n\). Write \(a=\prod_{j<i}m_j\), \(m=m_i\), \(b=\prod_{j>i}m_j\), and \(L=\lceil\sqrt n/a\rceil\). Then \(1\le L\le m\). In the earlier coordinates \(U\) takes every value and \(W\) takes zeros. In coordinate \(i\), \(U\) uses \(0,1,\ldots,L-1\), and \(W\) uses \(0,-L,-2L,\ldots,-(\lceil m/L\rceil-1)L\) modulo \(m\). In the later coordinates \(U\) is zero and \(W\) takes every value. Each residue \(j\) in coordinate \(i\) has a representative \(j=qL+u\) with \(0\le u<L\) and \(0\le q<\lceil m/L\rceil\), so the difference represents all of \(A\). The sizes satisfy
\[
 |U|=aL\le\sqrt n+a\le2\sqrt n,\qquad
 |W|=b\lceil m/L\rceil\le\sqrt n+b\le2\sqrt n ,
\]
using \(am>\sqrt n\) and \(aL\ge\sqrt n\).

Evaluate all images of \(U,W\) using \(O(|U|+|W|+\log n)\) products. Indeed, the images of a progression of \(q\) elements with a known step are computed with \(q-1\) queries from the identity. The steps are cyclic generators, except the inverse \(L\)-th step computed by binary powering using the verified order relation. To build one box, form each progression, and then take every product between the previously formed coordinate box and the next progression. Omit singleton coordinates. The successive box sizes at least double, so their sum is at most twice the final size. The sums of the progression lengths are bounded by the same estimate. Each queried power, commutator or product contributes its input cell and answer to the certificate.

Check that a cross equality \(\phi(u)=\phi(w)\) can occur only when \(u=w\) in \(A\). This needs no further queries. If \(a_0\in\ker\phi\), choose \(u-w=a_0\), and the cross equality gives \(a_0=0\). Thus the homomorphism is an isomorphism by order. On a table of the proposed type, choose any isomorphism to supply the guessed labels; every check then passes. Since \((\log n)^2=O(\sqrt n)\), the total query bound is as claimed.

For two abelian inputs certify their individual types. A nonabelian valid table has a two-cell certificate that two products in opposite orders differ. For the bit formulas, enumerate lists of cyclic orders with at most \(\log_2 n\) entries and product \(n\), generator labels, and successful verifier transcripts. The verifier is deterministic once these initial guesses are made. Enumerate transcripts by following its queries and trying all \(n\) possible answers at each unqueried cell, while reusing the answer to any repeated cell. There are \(n^{O(\sqrt n)}\) possible transcripts and initial guesses, and the verifier's local work is polynomial in \(n\). Each successful accepting transcript is a term of \(O(\sqrt n\log n)\) bit literals; their disjunction decides acceptance on the promise. Enumerating the rejecting certifications and negating their terms instead gives the CNF. To reject invalid Cayley tables as well, conjoin the known polynomial-size table-validity CNF to the latter construction. [Grochow–Kardeş–Levet, §3](https://arxiv.org/abs/2608.26257v2)

## Lower bound with arbitrary labels

Identify the labels of a fixed table of \(E=C_p^d\) with \(\mathbb F_p^d\). Given \(q\) disclosed cells, let \(S\) consist of every operand and answer in those cells, so that \(|S|\le 3q\). A uniformly random \(r\)-dimensional subspace \(K\) contains any given nonzero vector with probability \((p^r-1)/(p^d-1)\). Thus if
\[
 (3q)^2\frac{p^r-1}{p^d-1}<1 ,
\]
there is a \(K\) missing every nonzero difference of two members of \(S\). This follows by the union bound. The quotient \(E\to E/K\) is then injective on \(S\). The group \(E/K\) is isomorphic to the \(p\)-torsion subgroup of \(J\), which has order \(p^{d-r}\). Relabel \(J\) by mapping the labels in \(S\) to their images under the quotient followed by this embedding, then extend to an arbitrary bijection of all labels. On the disclosed cells the two tables agree, because both quotient and embedding preserve addition. Such a transcript cannot certify the type of \(E\). The displayed inequality holds whenever \(q<c\,p^{(d-r)/2}\) for a sufficiently small absolute \(c>0\).

For the two-input yes lower bound, keep one elementary abelian table fixed and use the replacement argument on the other. For the no lower bound, take a pair \((E,J)\) and use the replacement argument on the first table, keeping the actual second table fixed. The result of the replacement is then an isomorphic pair even if the two labellings differ. Taking \(p=2,r=1\) gives the stated worst-case lower bounds along powers of two. The argument also bounds bit certificate width from below, since a bit literal touches at most one cell, and agreement on the full touched cells preserves all those literals.

## Optimal matching certificates for the two-type promise

Put \(h=d-r\) and \(t=p^h\). The \(p\)-torsion of \(J\) has exactly \(t\) elements. We will certify that \(G\) contains more than \(t\) distinct elements of order dividing \(p\) by querying lists of length \(O(\sqrt t)\), without individually naming all those elements.

Guess an elementary basis of \(d\) labels in the table of \(E\). As above, verify the identity, pairwise commutation, and \(p\)-th powers. This gives a homomorphism \(\psi:\mathbb F_p^d\to G\). Choose subsets \(U,W\) of its domain such that their pair sums are all distinct, \(|U||W|>t\), and each of \(U-U,W-W\) has size \(O(\sqrt t)\) and a coordinate-box description. Then check
\[
 \psi(u')=\psi(w')\quad (u'\in U-U,\ w'\in W-W)
 \quad\Longrightarrow\quad u'=w'=0.
\]
On the table of \(E\) this holds for actual basis labels, because uniqueness of pair sums implies \((U-U)\cap(W-W)=\{0\}\). On any table passing the check, equality \(\psi(u+w)=\psi(\widetilde u+\widetilde w)\) forces equality of the two domain differences \(u-\widetilde u\) and \(\widetilde w-w\) with zero. Therefore all \(|U||W|\) sums have distinct images. All these images are killed by \(p\), since \(\psi\) is a homomorphism from an elementary abelian group. This excludes \(J\).

Here are the required boxes. There is a spare coordinate beyond the first \(h\), because \(r\ge1\).

- If \(h=2s\), let \(U\) range freely over the first \(s\) coordinates and over \(\{0,1\}\) in a spare coordinate. Let \(W\) range freely over the next \(s\) coordinates. All other entries are zero. There are \(2t\) distinct pair sums and the two difference sets have sizes at most \(3\sqrt t\) and \(\sqrt t\).
- If \(h=2s+1\), split \(2s\) coordinates into two disjoint sets of size \(s\), free in \(U\) and \(W\) respectively. In the shared coordinate of index \(h\), let \(U\) range over \(0,\ldots,L-1\), with \(L=\lfloor\sqrt p\rfloor\); let \(W\) range over the first \(M=\lfloor p/L\rfloor\) multiples of \(L\). Let \(U\) use \(\{0,1\}\) in a spare coordinate. In the shared coordinate pair sums uniquely represent \(0,\ldots,LM-1\), with no wraparound. We have \(2LM>p\): for \(p=2,3\) it follows from \(L=1\), and for \(p\ge5\) it follows from \(LM>p-L\) and \(L\le\sqrt p<p/2\). Thus the total number of distinct pair sums is \(2p^{2s}LM>t\). The shared-coordinate difference sets are progressions modulo \(p\) of lengths at most \(2L-1\) and \(2M-1\). The total difference-set sizes are at most \(3p^s(2L-1)\) and \(p^s(2M-1)\), bounded by an absolute multiple of \(\sqrt t\) since \(\lfloor\sqrt p\rfloor\ge\sqrt p/2\).

Evaluate the two difference-box image lists by the progression-and-box method above, with one extra powering computation for the negative starting exponent of each progression. Even if a difference progression wraps modulo \(p\), its planned length and redundant entries are bounded by the same estimates. Check coincidences by comparing the lists with their known domain coordinates. The \(O(d^2+d\log p)\) preliminary group work is \(O(\sqrt t)\) with absolute constants: \(h\ge d/2\), and the functions \(d^2\,2^{-d/4}\) and \(\log p/\sqrt p\) are bounded. For the mixed term, \(d\log p/p^{h/2}\) is bounded, for example by handling \(h=1\) separately and otherwise splitting \(p^{h/2}\) into \(p^{1/2}p^{(h-1)/2}\). This completes the upper bound on certificates for all \(p,d,r\). Finally, a label \(g\) in a \(C_{p^2}\) factor with \(g^p\ne e\) supplies a rejecting certificate for \(E\) after \(O(\log p)\) squaring and multiply steps, with \(ee=e\) again verifying the proposed identity. 
