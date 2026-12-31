# Computing the span of rank-one points by quadratic equations

In a symmetric binary matrix space with marked chart $A_{00}=1$, the rank-one points in the chart have the form $(1,x)(1,x)^t$. Substitution gives Boolean equations $q(x)=0$ of degree at most two, reducing $x_j^2=x_j$. If every point lies in this chart, computing the space of **all** vanishing functions of degree at most two determines the dimension of the span of the points. Indeed evaluating all entries includes the constant, each linear term and every squarefree quadratic monomial. The annihilator of those evaluation vectors gives the relations. In particular the span dimension is the dimension of this function space minus the dimension of the vanishing subspace.

The next results concern the defining equations themselves. For broader context on high-rank algebraic sets see [Kazhdan and Ziegler](https://arxiv.org/abs/1902.00767). We give direct binary bounds and allow an arbitrary system on the other variables.

## 1. A block that can be removed exactly

For $f$ of degree at most two let
$$
               B_f(v,w)=f(v+w)+f(v)+f(w)+f(0)
$$
be its polar form. It is alternating. Let $X$ be the common zeros of any list of old quadratic equations and let $W$ be the largest translation subspace fixing each old equation as a function. To find $W$, intersect their polar radicals and there impose $q(v)=q(0)$ for each old equation. Those final tests are linear on the intersection. Thus $X$ is a union of $W$-cosets.

**Theorem 1.** Add $r\ge1$ new equations $F=(f_1,\ldots,f_r)=0$. If
$$
           \operatorname{rank}(B_{\lambda F}|_{W\times W})\ge4r+2
                        \quad(0\ne\lambda\in\mathbb F_2^r),          \tag{1}
$$
every coset in $X$ still has solutions. The new space of vanishing functions of degree at most two is exactly the old one plus the linear span of the $r$ equations.

**Proof.** Fix an old coset and write its restricted functions in coordinates on $W$. Put $\beta(g)=\mathbb E_z(-1)^{g(z)}$. Squaring and averaging first over $z$ at each difference $u$ shows that $\beta(g)^2$ is at most the fraction of $u$ in the polar radical. In particular $|\beta(g)|\le2^{-\operatorname{rank}B_g/2}$. A nonconstant affine function has bias zero.

Character orthogonality gives
$$
        2^r\Pr[F=0]\ge 1-(2^r-1)2^{-2r-1}>1-2^{-r-1}.
$$
If $g$ vanishes on these zeros, the left side is also $\sum_\lambda\beta(g+\lambda F)$. Suppose no summand polynomial is identically zero. Choose one of least polar rank. Its bias is at most $1/2$, including the case of constant one. If its rank is at most $2r$, every other rank is at least $2r+2$ by subadditivity and (1). If its rank exceeds $2r$, the same bound on the other ranks follows by evenness. Hence the sum is at most
$$
                 1/2+(2^r-1)2^{-r-1}=1-2^{-r-1},
$$
a contradiction. Thus on the coset $g=\lambda F$. The coefficient vector is determined by the polar forms on $W$, which are independent by (1) and unchanged by translation. The **same** vector works on every old coset. Subtracting that combination gives an old relation. When $X$ is empty the conclusion is immediate. $\square$

## 2. An exact algorithm

Start with the whole system. Linear equations may be solved and substituted, retaining the affine coordinate map, and contradictions handled at once. To remove a proposed block compute $W$ from all other equations and test (1). For blocks of logarithmic size this uses polynomially many rank tests. Singletons require rank at least six. One can also certify (1) by exhibiting, for each block index, a subspace of $W$ on which that member has rank at least $4r+2$ and all the other members have zero polar restriction.

Stop when the residual equations together depend on only logarithmically many independent binary coordinates after quotienting by their common translation space. Enumerate the quotient. On each feasible affine coset require the restricted coefficients of a proposed quadratic relation to vanish, using the squarefree basis. This is a linear system. Its solution gives every residual relation without enumerating the free coordinates.

Restore blocks in reverse order by Theorem 1. To undo an affine substitution take the inverse image of the computed space under restriction of degree-at-most-two functions. These operations also handle the empty locus. One may first split on a logarithmic list of coordinates and intersect the inverse images of the branch results. Any fixed polynomial-time rule for proposing blocks and splits gives a deterministic algorithm on the domain where it reaches the specified base cases. The procedure can flag an unresolved instance elsewhere.

For example take groups of $2(2r+1)$ new variables for each equation in a block of size $r$. On its own group use the sum of $2r+1$ disjoint pair products. Add any quadratic in earlier variables and any terms bilinear between earlier and new variables. Repeat for polynomially many blocks on fresh groups. Removing the blocks in reverse creation order satisfies the rank tests even if the old variables interact densely. There can be exponentially many solutions.

## 3. Weaker conditions for count comparison

For a proposed block define
$$
                  \eta=\sum_{\lambda\ne0}2^{-\operatorname{rank}
                          (B_{\lambda F}|_{W\times W})/2}.
$$
One may omit a term if a translation $v\in W$ makes $(\lambda F)(x+v)+(\lambda F)(x)=1$ identically on the entire ambient space. This is a linear test on the intersection with the full polar radical. Such a translation pairs the two bit values in each old coset. If $\eta<1$, the ratio of new to old populations for nonempty $X$ lies in
$$
                       2^{-r}[1-\eta,1+\eta].
$$
This follows by the same character average. All endpoints are rational. Multiply the bounds during restoration, starting with an exact residual count. No independence among removed blocks is required.

For populations known to have ratio $2^{a}$ or $2^{-a}$, form the interval for their quotient. If
$$
                     \prod_{\text{both lists}}\frac{1+\eta}{1-\eta}<2^{2a},
$$
it cannot contain both possibilities, giving deterministic comparison. For singleton blocks of private rank six the cost per block is at most $9/7$. A private translation that flips a singleton costs one. This test applies to the two spaces from [Wide](Wide.md) as well as the [earlier sections](../UniqueMaximaAndTensorSymmetries/Sections.md) whenever the displayed hypotheses hold.

## 4. A short test for a flat through an anchor

There is a second deterministic test for the singleton question. Let $x_0$ be a supplied solution in an $n$-dimensional Boolean chart. If the solutions contain any affine flat $x_0+L$ of dimension $d>n/2$, the following procedure finds an affine flat of solutions through $x_0$ of dimension at least $2d-n$. No basis of $L$ is needed.

Translate the anchor to zero. Start with $R=\mathbb F_2^n$. As long as some polar form has nonzero restriction to $R$, replace $R$ by the radical of that restriction. If its rank is $2b$, the dimension drops by $2b$ and $\dim(L\cap R)$ drops by at most $b$, since its projection to the nonsingular alternating quotient is totally isotropic. Thus $2\dim(L\cap R)-\dim R$ never decreases. At termination the equations are linear on $R$ since all polar restrictions and constant terms vanish. Solve them there. The solution space contains $L\cap R$ and has dimension at least $2d-n$.

Consequently the singleton versus large-flat promise through the supplied anchor is decidable in polynomial time. The condition that the flat pass through the anchor matters. A separate affine flat in [the score-row test](Singleton.md) may be disjoint from it.

## 5. Consequences for unambiguous verification

For section zero of [Wide](Wide.md), the negative input has span dimension one and the positive input projects onto all array bits. Thus Section 2 decides the answer on its test domain. There is also a one-sided use of the exact procedure. Given a proposed winning word, form the singleton tests of [Singleton](Singleton.md) for strictly higher rows. Require the exact procedure to finish with span dimension one for every one. If this holds on all empty rows above the true optimum, then guessing the winning word and running these deterministic checks is a total unambiguous computation on this family. An incorrect word below the optimum encounters the actual occupied winning row, on which a completed exact calculation cannot give dimension one. An incomplete calculation rejects the guess. There is no requirement on the behavior of a heuristic for finding the removal order below the true optimum.

These are sufficient conditions for each assumed tensor verifier. They do not show that all its empty rows have such reductions.
