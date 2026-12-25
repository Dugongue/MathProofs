# Thin rectangular matrix multiplication over every field: rank $N^2\,\mathrm{polylog}\,N$ below inner exponent 1/2

**Status:** informal written derivation, for review, not independently audited. It is conditional on Theorem 3.1 of an AI-generated manuscript ([ai-complexity-notes, Paper 3](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/03-nof-polynomially-many-players), Hexagon 2612.07901).
| Result | Statement |
| --- | --- |
| Audit of (H) | Every step of Paper 3's Section 3 construction is a tensor restriction over a polylog-dimensional commutative algebra, or a Laurent coefficient extraction of polylog degree in one of $O_\theta(1)$ fresh variables. Each step was checked against the source. The start rank is $\le N^2\,\mathrm{polylog}\,N$. So the structural hypothesis of [JetComplexity_ThinRectangularRank_20261225](../JetComplexity_ThinRectangularRank_20261225/README.md) holds, and that package needs no correction. |
| Theorem B | For fixed $\theta<1/2$, $m\le N^\theta$ and **every** field $F$, of any characteristic: $N^2\le R_F(\langle N,m,N\rangle)\le N^2(\log N)^{C_\theta}$, where $C_\theta$ does not depend on $F$. This extends the characteristic-0 result. |
| Lemma 3.1 | Prime-power root-of-unity filter in any commutative ring: if $\Phi_{\ell^{j+1}}(\omega)=0$ then $\sum_{t<\ell^{j+1}}\omega^{dt}=0$ for $\ell^{j+1}\nmid d$. Paper 3's vector test needs only this and $1/\ell$, so characteristic 2 uses $\ell=3$. |
| Corollary B.1 | Over $\mathbb{F}_2$, $N\times N^\theta$ by $N^\theta\times N$ has bilinear complexity $N^2\,\mathrm{polylog}\,N$. |
| Corollary B.2 | $\omega_F(1,\theta,1)=2$ for $\theta<1/2$, so $\alpha_F\ge1/2$, over every field. |

**Method:** rerun Paper 3's sector separation with base-$\ell$ digit parameters, where $\ell\ne\mathrm{char}\,F$. Then interpolate over a field extension of degree $O(\log\log N)$ and descend through the cyclotomic algebra, at a polylog cost.

**Open:** whether $C_\theta$ stays bounded as $\theta\to0$; whether the rank is $(1+c)N^2$ or $N^2(1+o(1))$; explicit polylog exponents.

**Credits:** the source construction is by JetBrains Research, Algorithms and Complexity Theory Lab (AI-generated, AI-checked), adapting Uznański. The descent and interpolation lemmas are classical (Bini, Strassen).

**Attribution:** in characteristic 0, Corollary B.2 is Uznański's theorem ([arXiv 2610.10494](https://arxiv.org/abs/2610.10494), Corollary 1.2, stated over $\mathbb{C}$ and characteristic-0 fields). The parts beyond that paper are positive characteristic and the polylog rank.

Files: [Proof.md](Proof.md)

Authored by AI; not verified by humans.
