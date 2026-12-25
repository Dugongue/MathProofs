# Generic linear determinantal hypersurfaces have exactly two determinantal representations

Status: written proof, audited once; not peer-reviewed.

## Summary

Let $A_0,\dots,A_r$ be $n\times n$ matrices over a field $k$ and $X=\{\det(x_0A_0+\dots+x_rA_r)=0\}\subset\mathbb P^r$. Any $n\times n$ matrix $M$ of linear forms with $\det M$ a nonzero multiple of the same polynomial is called a determinantal representation of $X$; representations are considered up to $M\mapsto PMQ$ with $P,Q\in GL_n(k)$. Both $M_A=\sum x_mA_m$ and its transpose are representations.

We prove that for $r\ge4$, every $n\ge2$, every field $k$ (of any characteristic, finite fields included) and every tuple $A$ in an explicit nonempty Zariski-open set, these are the only two, and they are not equivalent. The proof identifies representations with rank-one maximal Cohen–Macaulay sheaves, hence with Weil divisor classes, computes the class group $\mathbb Z^2$ through a small resolution and Grothendieck's Lefschetz theorem (in the form valid in every characteristic), and then solves the conditions imposed by the Hilbert polynomial. A descent argument passes from $\bar k$ to $k$.

For the slices of an $n\times n\times n$ tensor ($r=n-1$) this means: for $n\ge5$ and admissible tensors over any field, the projective equivalence class of the determinantal hypersurface $\{\det\sum_mx_mT_{\cdot\cdot m}=0\}$ determines the $GL_n(k)^3$-orbit of $T$ up to the single ambiguity of swapping the first two tensor indices. This is relevant to comparing $GL$- and $SL$-isomorphism of tensors (cf. Open Question 1.9 of arXiv:2306.03135), since the hypersurface records $\det g_1\det g_2$ as a scalar.

It also answers, for general tuples, the question of Reichstein and Vistoli whether the determinantal map has degree $2$ for $r\ge4$.

## Results

| # | Result | Statement (one line) | Where |
|---|---|---|---|
| 1 | Theorem 1 (i) | admissibility (four explicit geometric conditions) is a nonempty open condition, defined over the prime field | [Proof](Proof.md), §2 |
| 2 | Theorem 1 (ii)–(iv) | for admissible $A$, $X$ is normal with singular locus the corank-$\ge2$ locus, $\{(x,y):M_A(x)y=0\}$ is a small resolution, and $\mathrm{Cl}(X_{\bar k})\cong\mathbb Z^2$ | [Proof](Proof.md), §3 |
| 3 | Theorem 1 (v) | $r\ge4$: the representations of $X$ over $k$ are exactly $M_A$ and $M_A^{\mathsf T}$, and these are inequivalent | [Proof](Proof.md), §4 |
| 4 | Corollary 5.1 | $n\ge5$ tensors: $D_{T'}=c\,D_T\circ C^{\mathsf T}$ iff $T'$ lies in the $GL_n(k)^3$-orbit of $T$ or of $T^\tau$ | [Proof](Proof.md), §5.1 |
| 5 | Corollary 5.2 | the general fibre of the Reichstein–Vistoli map has exactly two points for $r\ge4$; so its degree is $2$ in characteristic $0$ or $>n$ | [Proof](Proof.md), §5.2 |
| 6 | Remark 5.3 | Frobenius's theorem on determinant-preserving linear maps, over every field, as a special case | [Proof](Proof.md), §5.2 |
| 7 | Proposition 1 (quartics) | for a smooth determinantal quartic surface over any $k$ the number of representations is even, and equals $2$ when the Picard group over $k$ has rank $2$ | [Small cases](SmallCases.md) |

## What is new and what is known

* Representations versus sheaves with linear resolution (Propositions 1.1–1.2) are classical over algebraically closed fields: A. Beauville, *Determinantal hypersurfaces*, Michigan Math. J. 48 (2000), arXiv:math/9910030; see also D. Eisenbud, F.-O. Schreyer, *Resultants and Chow forms via exterior syzygies*, J. Amer. Math. Soc. 16 (2003). The descent statement (Proposition 1.4) is elementary.
* For the universal determinant ($r+1=n^2$) uniqueness up to transposition is Frobenius's theorem; D. Faenzi and S. Marchesi (*On stability of logarithmic tangent sheaves. Symmetric and generic determinants*, arXiv:2101.06946) reprove that case through the class group of a small resolution. Theorem 1 extends this to general linear sections of every dimension $r\ge4$, and over every field; the new inputs are the genericity conditions and the use of Grothendieck–Lefschetz on the small resolution, made characteristic-free by Koszul vanishing.
* Z. Reichstein and A. Vistoli (*On the dimension of the locus of determinantal hypersurfaces*, Canad. Math. Bull. 60 (2017), arXiv:1602.08623, Remark (4)) state that whether the determinantal map has degree $2$ for all $n\ge2$, $r\ge4$ was, to their knowledge, open. Corollary 5.2 answers this for general tuples. We are not aware of an earlier proof of Theorem 1(v); the novelty claim is to the best of our knowledge.
* Determinantal representations of singular hypersurfaces in general are classified in terms of their kernel sheaves by D. Kerner and V. Vinnikov (*Determinantal representations of singular hypersurfaces in $\mathbb P^n$*, Adv. Math. 231 (2012); arXiv:0906.3012); that work concerns the structure of representations of a given hypersurface rather than the generic count proved here.
* For $r=3$, $n=4$, Bhargava–Ho–Kumar (*Orbit parametrizations for K3 surfaces*, Forum Math. Sigma 4 (2016)) and Lopez's Noether–Lefschetz theorem give two representations for very general complex quartics. The parity statement and the rank-two criterion over arbitrary fields (Proposition 1 in [SmallCases.md](SmallCases.md)) are elementary.
* For plane cubics ($r=2$, $n=3$) the representations correspond to nontrivial degree-zero line bundles (Beauville, Prop. 3.1); over $\mathbb F_q$ this gives $\#X(\mathbb F_q)-1$ classes. This is classical and is not reproved here.

## Open questions

1. Is $T^\tau\notin GL_n(\bar k)^3\cdot T$ for general $T$ when $n\ge5$? Equivalently (by Corollary 5.1) is the fibre of "tensor orbit $\mapsto$ hypersurface class" exactly two points? This would follow from triviality of the generic stabiliser of $[T]$ in $PGL_n^3\rtimes\langle\tau\rangle$, which we do not prove.
2. Is the linear automorphism group of $X_T$ trivial for general $T$, $n\ge5$?
3. Does the conclusion of Theorem 1 hold for every $A$ whose hypersurface has only the generic determinantal singularities, without condition (C3)?
4. For quartic surfaces over $\mathbb F_q$: how often does the Picard group over $\mathbb F_q$ have rank $2$, and how often are there more than two representations?
5. Is the Reichstein–Vistoli map separable for $r\ge4$ in characteristic $p\le n$?

## References

* A. Beauville, *Determinantal hypersurfaces*, Michigan Math. J. 48 (2000), 39–64; arXiv:math/9910030.
* M. Bhargava, W. Ho, A. Kumar, *Orbit parametrizations for K3 surfaces*, Forum Math. Sigma 4 (2016); arXiv:1312.0898.
* Z. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang, *On the complexity of isomorphism problems for tensors, groups, and polynomials III: actions by classical groups*, arXiv:2306.03135.
* D. Eisenbud, F.-O. Schreyer, *Resultants and Chow forms via exterior syzygies*, J. Amer. Math. Soc. 16 (2003); arXiv:math/0111040.
* D. Faenzi, S. Marchesi, *On stability of logarithmic tangent sheaves. Symmetric and generic determinants*, arXiv:2101.06946.
* W. Fulton, *Intersection Theory*, Springer, 1984 (Cor. 15.2.1).
* A. Grothendieck, *Cohomologie locale des faisceaux cohérents et théorèmes de Lefschetz locaux et globaux* (SGA 2), Exposé XII.
* A. Grothendieck, *Éléments de géométrie algébrique* IV$_3$, Publ. Math. IHÉS 28 (1966), 13.1.5.
* R. Hartshorne, *Algebraic Geometry*, Springer, 1977 (II.8.18).
* R. Hartshorne, *Ample Subvarieties of Algebraic Varieties*, Lecture Notes in Math. 156, Springer, 1970, Chapter IV.
* A. F. Lopez, *Noether–Lefschetz theory and the Picard group of projective surfaces*, Mem. Amer. Math. Soc. 438 (1991).
* Z. Reichstein, A. Vistoli, *On the dimension of the locus of determinantal hypersurfaces*, Canad. Math. Bull. 60 (2017), 613–630; arXiv:1602.08623.

## Proof files

* [Generic linear determinantal hypersurfaces in P^r, r ≥ 4, have exactly two representations](Proof.md)
* [Determinantal quartic surfaces: parity and the Picard-rank-two case](SmallCases.md)
