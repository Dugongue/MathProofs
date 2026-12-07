# How hard is "infinitely many points"? The level of Inf(R) ring by ring

Status: written proof, not independently audited.

## 0. Definitions

$R$ is a computable ring (an integral domain unless stated otherwise). An instance is a polynomial $P\in R_0[x_1,\dots,x_n]$, where $R_0$ is a fixed computable set of coefficients ($\mathbb Z$ or the ring itself). The problems are $\mathrm{H10}(R)=\{P:V_P(R)\ne\emptyset\}$, $\mathrm{Inf}_R=\{P:V_P(R)\ \text{infinite}\}$ and $\mathrm{Fin}_R=$ its complement. Here $V_P(R)$ is the set of zeros of $P$ in $R^n$. A system of equations is one instance when $R$ has a conjunction gadget (sum of squares over formally real rings; in general, a norm form $h(f,g)=a_0f^n+a_1f^{n-1}g+\dots+g^n$ with $h(T)=a_0+\dots+T^n$ without roots in $\mathrm{Frac}(R)$, as in Miller–Shlapentokh Prop. 3.1). Such a gadget exists whenever $\mathrm{Frac}(R)$ is not algebraically closed. Upper bound: $\mathrm{Inf}_R\in\Pi_2$ always, as $\forall N\,\exists$ $N$ distinct zeros.

FF and SF denote the finite-fold and single-fold hypotheses over $\mathbb N$ (see package SolutionCountLevelsUnderSingleFoldRepresentations). SF is claimed proved in an OpenAI preprint (24 Sep 2026; simplified proof by Cantone–Omodeo, arXiv 2611.38234). It is used here only as a named hypothesis.

## 1. Lower bound for every ring with undecidable H10

**Proposition 1.1.** Let $R$ be an infinite computable domain with $\mathrm{Frac}(R)$ not algebraically closed. Then $\mathrm{H10}(R)\le_m\mathrm{Inf}_R$, $\overline{\mathrm{H10}(R)}\le_m\mathrm{Fin}_R$, and $\overline{\mathrm{H10}(R)}\le_m\mathrm{Ex}_{k,R}=\{P:|V_P(R)|=k\}$ for each $k\ge1$.
*Proof.* Fix distinct nonzero $c_1,\dots,c_k\in R$ and let $\wedge$ be the conjunction gadget. Consider
$$P_Q=\prod_{i=1}^k\big[(y-c_i)\wedge z\wedge x_1\wedge\dots\wedge x_n\big]\cdot\big[Q(x)\wedge y\big].$$
Since $R$ is a domain, a product vanishes iff a factor vanishes. The zeros are the $k$ points $(0,c_i,0)$ together with $V_Q(R)\times\{0\}\times R$, and the two parts are disjoint because $y=c_i\ne0$ on the first. As $R$ is infinite, $|V_{P_Q}|=k$ if $Q$ has no zero and $\infty$ otherwise. $\square$

So wherever H10 is undecidable, $\mathrm{Inf}_R$ is undecidable and not co-c.e., and $\mathrm{Fin}_R$ and $\mathrm{Ex}_{k,R}$ are not c.e.

## 2. Collapse over large fields

A field $K$ is *large* (Pop; also called ample) if every smooth curve over $K$ with a $K$-point has infinitely many $K$-points. Examples: PAC fields (hence pseudo-finite fields and all infinite algebraic extensions of $\mathbb F_p$), henselian valued fields, real closed fields, and fields of totally real or totally $p$-adic numbers. Non-examples: number fields and global function fields.

**Theorem 2.1.** Let $K$ be a computable large perfect field and $V=V(g_1,\dots,g_r)\subseteq\mathbb A^n$. Then $V(K)$ is infinite iff there are a point $p\in K^n$, polynomials $f_1,\dots,f_{n-1}\in K[x]$ and $h,a_{ji}\in K[x]$ such that:
(i) $p\in V(K)$ and $f_1(p)=\dots=f_{n-1}(p)=0$;
(ii) the Jacobian $(\partial f_i/\partial x_l)(p)$ has rank $n-1$;
(iii) $h(p)\ne0$ and $h\,g_j=\sum_ia_{ji}f_i$ in $K[x]$ for every $j$.
Consequently $\mathrm{Inf}_K$ is c.e. (uniformly $\Sigma_1$), and $\mathrm{H10}(K)\le_m\mathrm{Inf}_K$. If $\mathrm{H10}(K)$ is $\Sigma_1$-complete, then $\mathrm{Inf}_K$ is $\Sigma_1$-complete and $\mathrm{Fin}_K$ is $\Pi_1$-complete.

*Proof.* ($\Leftarrow$) Let $W=V(f_1,\dots,f_{n-1})$. By (ii), $W$ is smooth of dimension $1$ at $p$. So exactly one irreducible component $C$ of $W$ passes through $p$. It is a curve, smooth at the $K$-rational point $p$, hence geometrically integral. By (iii), $h\,g_j$ vanishes on $C$ while $h\not\equiv0$ on $C$ (as $h(p)\ne0$), so $g_j$ vanishes on the irreducible $C$ and $C\subseteq V$. The smooth locus of $C$ is a smooth curve with the $K$-point $p$, so it has infinitely many $K$-points by largeness. Hence $V(K)$ is infinite.

($\Rightarrow$) Let $Y$ be a positive-dimensional irreducible component of the Zariski closure of $V(K)$. Then $Y(K)$ is Zariski dense in $Y$. A $K$-irreducible variety with dense $K$-points is geometrically irreducible, and since $K$ is perfect the reduced $Y$ is geometrically reduced. So the smooth locus of $Y$ is a dense open subset and contains some $p\in Y(K)$. Let $e=\dim Y\ge1$. By the Jacobian criterion there are $u_1,\dots,u_{n-e}\in I(Y)$ with independent differentials at $p$, and $Y$ coincides near $p$ with the component of $V(u)$ through $p$. Since $K$ is infinite, choose $K$-linear forms $\ell_1,\dots,\ell_{e-1}$ vanishing at $p$ whose differentials complete these to rank $n-1$. Put $(f)=(u,\ell)$. This gives (i) and (ii). The component $C$ of $V(f)$ through $p$ is a curve inside $Y\subseteq V$. The local ring $\mathcal O_{\mathbb A^n,p}/(f)$ is regular of dimension $1$, hence a domain, and its zero locus is the germ of $C$. Each $g_j$ vanishes on $C$, so $g_j\in(f)\mathcal O_{\mathbb A^n,p}$. Clearing denominators gives $h$ with $h(p)\ne0$ and $hg_j\in(f)$, which is (iii).

Effectivity: for fixed degree bounds, (i)–(iii) is an existential sentence over $K$ in the unknown coefficients and the coordinates of $p$. The identity in (iii) is coefficientwise, a nonzero Jacobian minor and $h(p)\ne0$ are inequations ($\exists t\,(\cdot)t=1$), and "rank $n-1$" means some $(n-1)$-minor is nonzero (a finite disjunction). $K$ is computable, so the union over all degree bounds of these existential conditions is c.e. Hardness: $P\mapsto P(x)\wedge0\cdot z$, i.e. $V_P\times\mathbb A^1$, maps $\mathrm{H10}(K)$ to $\mathrm{Inf}_K$ because $K$ is infinite. $\square$

**Corollary 2.2.** For the computable PAC field with $1$-complete H10, and for every computable large perfect field with $\Sigma_1$-complete H10, the infinitude problem is $\Sigma_1$-complete. That is, "infinitely many solutions" is no harder than "some solution". For the pseudo-finite fields $F_X$ of GaloisSourcesOfUndecidability (whose H10 is $\equiv_TX$), $\mathrm{Inf}_{F_X}$ is c.e. and $\ge_m\mathrm{H10}(F_X)$. Over $\mathbb Z$, by contrast, $\mathrm{Inf}$ is $\Pi_2$-complete under FF. Over $D[T]$ it is $\Pi_2$-complete unconditionally (Section 3).

So $\mathrm{Inf}$ separates two sources of undecidability that H10 alone does not: rings with an arithmetic (model-of-$\mathbb Z$) source reach $\Pi_2$, while large fields, whose undecidability is of Galois type, stay at $\Sigma_1$. Example: $\mathrm{Inf}$ is decidable over a computable algebraically closed field $K$ ($V(K)$ is infinite iff $\dim V\ge1$), but $\Pi_2$-complete over $K[T]$ (Section 3).

Theorem 2.1 is a computability reading of the definition of largeness plus standard algebraic geometry. We did not find the collapse statement in the literature (search 2026-12-07: Pop's survey of large fields, Fehm, Kwon arXiv 2411.03212). The hypothesis "perfect" is used only for generic smoothness of $Y$.

## 3. Rings with a finite-fold model of the natural numbers

**Definition.** $R$ has a *finite-fold (single-fold) Diophantine model of $\mathbb N$* if there are a set $N^*\subseteq R^d$, a bijection $\iota:\mathbb N\to N^*$, and Diophantine definitions of $N^*$ and of the graphs of $\iota(a)+\iota(b)=\iota(c)$ and $\iota(a)\iota(b)=\iota(c)$ (as relations on $R^{d}$), each finite-fold (single-fold).

**Theorem 3.1.** If $R$ (with a conjunction gadget) has a finite-fold Diophantine model of $\mathbb N$, then under FF $\mathrm{Inf}_R$ is $\Pi_2$-complete and $\mathrm{Fin}_R$ is $\Sigma_2$-complete. If the model is single-fold, then under SF $\{P:|V_P(R)|\in M\}\equiv_m\{e:|W_e|\in M\}$ for every computable $M$, with exact levels as in SolutionCountLevelsUnderSingleFoldRepresentations, Theorem 1.1.
*Proof.* Translate an $\mathbb N$-polynomial $F$ with $\#_{\mathbb N}F=|W_e|$ (single-fold) or $\#_{\mathbb N}F$ infinite iff $W_e$ infinite (finite-fold). Each $\mathbb N$-variable becomes a $d$-tuple constrained to $N^*$, and each arithmetic operation in $F$ becomes a graph relation with fresh variables. An $R$-solution of the translation determines an $\mathbb N$-solution of $F$ through $\iota^{-1}$. Above each $\mathbb N$-solution there are at least one and finitely many (exactly one) $R$-solutions, because all definitions are finite-fold (single-fold) and the intermediate values are determined by the $\mathbb N$-solution. Upper bounds are those of Section 0. $\square$

**Instances.**
* $R=\mathbb Z$: $\mathbb N$ via four squares is a finite-fold model, so $\mathrm{Inf}_{\mathbb Z}$ is $\Pi_2$-complete under FF. Whether a single-fold model exists is open.
* $R=D[T]$, $D$ a computable domain of characteristic $0$. By Miller–Shlapentokh Theorem 4.9, $\mathbb N\subseteq D[T]$ is single-fold Diophantine, with $+$ and $\times$ the ring operations, so this is a single-fold model. More is true: Theorem 4.9 gives a single-fold definition of *every* c.e. set of integers over $D[T]$ (for relations, compose with the Cantor pairing polynomial, injective on $\mathbb N^2$). So Theorem 3.1 is not even needed, and FF/SF are not used. By Lemma 2.2(b) of SolutionCountLevelsUnderSingleFoldRepresentations, $\mathrm{Inf}_{D[T]}$ is $\Pi_2$-complete and every counting problem is classified, UNCONDITIONALLY. For $D=\mathcal O_k$, $k$ totally real, $\Pi_2$-completeness of Inf is Miller–Shlapentokh Corollary 5.12 (KNOWN). The single-fold model of Miller–Shlapentokh Theorem 3.8 likewise covers rings of $S$-integers of characteristic-$0$ function fields.
* $R=\mathcal O_K$ (number field). $\mathbb Z$ is Diophantine in $\mathcal O_K$: classically for many $K$ (Denef, Denef–Lipshitz, Pheidas, Shlapentokh, Videla), and for all $K$ by Koymans–Pagano and Alpöge–Bhargava–Ho–Shnidman (standing assumption, named). The definitions go through norm and Pell-type equations whose solution sets are orbits of unit groups. Whether they can be made finite-fold was not determined here. Status: $\mathrm{Inf}_{\mathcal O_K}\in\Pi_2$ and $\Sigma_1$-hard (Prop. 1.1); $\Pi_2$-complete under FF if $\mathbb Z$ has a finite-fold Diophantine definition in $\mathcal O_K$. OPEN.
* $R=\mathbb Q$, assuming Bhargava–Burungale (arXiv 2611.16130: $\mathbb Z$ Diophantine in $\mathbb Q$). Same status as $\mathcal O_K$: $\Pi_2$, $\Sigma_1$-hard, and $\Pi_2$-complete under FF if $\mathbb Z$ has a finite-fold Diophantine definition in $\mathbb Q$. We did not check whether that definition is finite-fold. Note that $\mathbb Q$ is not large (Faltings), so Theorem 2.1 does not apply. The projection version ("the first coordinates of the rational zeros form an infinite set") is $\Pi_2$-complete, assuming Bhargava–Burungale (package ArithmeticalLevelsAboveHilbertTenth, Cor. 1.4).
* $R=\mathbb F_q[t]$. H10 is undecidable (Pheidas, odd characteristic; Videla, characteristic $2$), and all c.e. subsets are Diophantine (Demeyer). The available models of $\mathbb N$ (exponents of $t$, $p$-th power relations) were not checked for finite-fold-ness. Status: $\Pi_2$, $\Sigma_1$-hard; $\Pi_2$-complete under FF if a finite-fold model exists. OPEN.

**Remark 3.2 (no finite-fold model in large fields).** Theorem 2.1 implies that a computable large perfect field with $\Sigma_1$-complete H10 has no finite-fold Diophantine model of $\mathbb N$ if FF holds. Otherwise $\mathrm{Inf}_K$ would be both $\Sigma_1$ and $\Pi_2$-complete. Unconditionally, the same argument shows the following. If $K$ has a finite-fold Diophantine model of $\mathbb N$, then FF fails for at least the primitive recursive set used in ArithmeticalLevelsAboveHilbertTenth 1.2(a). (Its finite-fold representation, translated through the model, would make $\mathrm{Inf}_K$ $\Pi_2$-hard.) Such fields have no finite-fold model of $\mathbb N$ at all if SF holds. This is consistent with the fact that the undecidability of these fields does not come from interpreting $\mathbb Z$.

## 4. Summary table

| Ring | Level of Inf | Status |
|---|---|---|
| $\mathbb N$, $\mathbb Z$ | $\Pi_2$-complete | CONDITIONAL on FF (claimed proved) |
| $D[T]$, $D$ computable char-0 domain ($\mathbb Z[T]$, $\mathbb Q[T]$, $\overline{\mathbb Q}[T]$) | $\Pi_2$-complete; all counts classified | UNCONDITIONAL (Miller–Shlapentokh Thm 4.9; Cor. 5.12 for $\mathcal O_k[T]$ KNOWN) |
| $\mathcal O_K$, $\mathbb Q$ (BB), $\mathbb F_q[t]$ | in $\Pi_2$, $\Sigma_1$-hard; $\Pi_2$-complete if a finite-fold model of $\mathbb N$ exists (and FF) | PROVED bounds; exact level OPEN |
| large perfect computable fields with $\Sigma_1$-complete H10 (computable PAC field, pseudo-finite fields of the stock) | $\Sigma_1$-complete | PROVED (collapse) |
| algebraically closed, real closed, $p$-adically closed computable fields | decidable (H10 decidable; uniform finiteness) | KNOWN |

## References

F. Pop, Little survey on large fields — old & new (2014). A. Fehm; A. Kwon, arXiv 2411.03212. R. Miller, A. Shlapentokh, arXiv 1706.03302 (APAL 2021). J. Denef (1978, polynomial rings; 1975/1980 rings of integers), L. Lipshitz, T. Pheidas, A. Shlapentokh, C. Videla, J. Demeyer. P. Koymans, C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman (Hilbert's tenth problem for rings of integers). M. Bhargava, A. Burungale, arXiv 2611.16130. G. Faltings. M. Davis 1972. Packages ArithmeticalLevelsAboveHilbertTenth, GaloisSourcesOfUndecidability, SolutionCountLevelsUnderSingleFoldRepresentations.
