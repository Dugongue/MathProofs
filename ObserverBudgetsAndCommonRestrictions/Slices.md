# One family with intermediate sections and a complete union of tagged sections

Fix two heads on each side and require coverage of the candidate's own length. For $j\ge1$ give an acceptor with $q$ states the observer budget $\lceil q/j\rceil$. Let $E_j$ be the positive instances of the run question, coded as nonnegative integers by a fixed effective coding of pairs $(M,n)$ with decidable range. Put

$
E=\{(j,x):j\ge1,\ x\in E_j\}.
$

The [variable-budget theorem](Scales.md) gives $\mathbf 0<_T E_1<_T E_2<_T\cdots<_T\mathbf 0'$, writing sets for degrees. The threshold constant at $j$ is $j$. In particular the join of any nonempty finite set of sections has the degree of its largest index.

**Proposition.** For every infinite computably enumerable $L\subseteq\mathbb N_{>0}$, the restriction of $E$ to tags in $L$ is c.e.-complete under many-one reductions. So is the existential projection onto $x$ for those tags.

*Proof.* The joint relation is c.e. by uniform finite testing and shortlex search. At observer budget one, finitely many profiles occur on nonempty words. Fix a constant $r$ at least the length of a shortest representative of each realized profile. This is a single finite constant, with no assertion of uniformity in the budget. Fix $n\ge\max(5,r+2)$. Given a program $e$, apply [Uezato, Lemma 3](https://hexagonmath.org/2612.07767v1) to the enumeration that emits $n$ only if $e$ halts. The resulting machine $M_e$ accepts nothing in the negative case. In the positive case it accepts a single word of longest run $n$ containing all nonempty words through length $r$. Find any $j\in L$ at least the size of $M_e$ by enumeration. The observer budget there is one. Hence $(j,\operatorname{code}(M_e,n))$ tests halting, and dropping $j$ works too since rejection in the negative case holds at every tag. $\square$

This result concerns access to the tagged family. Strict growth alone would not imply completeness. Here the reduction chooses the tag **after** the size of the compiled instance is known. In fact the same proof works for any uniformly computable family of positive budgets that can be brought below a fixed bound at each acceptor size by choosing an available tag. For the projection over all positive tags, the orbit of budgets at each size includes one, and all larger budgets refine that profile. The singleton language in the proof avoids any change in the selected word under refinement.

## A smooth quartic over the integer plane

There is one smooth surjective morphism to $\mathbb A^2_{\mathbb Z}$ defined by one equation of total degree four whose image on integer points is $E$, interpreted as a subset of $\mathbb Z^2$. Thus every positive vertical section of its integral image is intermediate, whereas forgetting the first coordinate gives a complete image. Even restricting the first coordinate to any infinite c.e. set of positive integers before forgetting it gives a complete image.

Here is a proof using the homogenization of *Smooth quartics, approximation and symmetric matrix slices*, Theorem 1. Only the classical Davis–Putnam–Robinson–Matiyasevich theorem is needed for the representation step. Write $x=(j,x_2)$ for the base point. Replace a Diophantine definition of $E$ by quadratic equations $f_i(y,w)=0$ using intermediate variables and four squares for nonnegativity. Here $y$ is a copy of the two parameters. For $u=1+2t$ take the list

$
H=\big( u^2 f_i(y/u,w/u),\ b-u^2,\ uy_1-x_1 b,\ uy_2-x_2 b\big)
$

with the first expressions interpreted by polynomial expansion. The equation is

$
 t+3t^2+4t^3+2t^4+\sum_{h\in H}h^2+v^2=0.
$

The first four terms equal $(u^4-1)/8$, nonnegative at integer $t$. Hence $u=\pm1$, $b=1$, $y/u=x$ and the original equations hold at $(x,w/u)$. Conversely take $u=b=1$ and $v=0$ for a solution of the original equations. In characteristic two the derivative in $t$ is one. In other characteristics change variable to $u$ and multiply by eight. A weighted homogeneous polynomial of weight four in the fiber variables equals one, with weights one on $u,y,w$ and two on $b,v$. Euler's identity gives a nonzero relative derivative at every geometric point. The hypersurface is therefore smooth over the base. Every geometric fiber has a point by solving for $v$ over its algebraically closed field. This proves surjectivity. The assertion is about existence of integral lifts, without a finiteness assumption on witness sets.

## Further realizations and their exact scope

Use a computable bijection $\langle\cdot,\cdot\rangle:\mathbb N^2\to\mathbb N$ with computable inverse, and put

$
S=\{0\}\cup\{1+\langle j,x\rangle:(j,x)\in E\}.
$

The following consequences use the indicated representation theorems as hypotheses. The degree argument is independent of their proofs.

* **Mapping degrees.** Apply *A fixed nine-dimensional target for arbitrary computably enumerable degree sets*, main theorem, to $S$. For a single pair of smooth closed connected oriented nine-manifolds with aspherical target the question whether degree $1+\langle j,x\rangle$ occurs has degree exactly $E_j$ at each positive $j$. Existence of a degree of this form for some positive $j$, given $x$, is c.e.-complete. Zero accounts for constant maps. This uses arithmetic subsets of the degrees of one pair, with no manifold input.
* **Bilinear differences.** Apply *Manin’s bilinear problem with only differences and a local promise*, main theorem, once to $S$ for any fixed nonzero integral bilinear map $B$. On parameter $1+\langle j,x\rangle$ the resulting system of equations $B(a,b)-B(a',b')=c$ has an integral solution exactly for $x\in E_j$. The occurrence and primal pathwidth bounds are uniform in both parameters, and every system is solvable over both $\mathbb Z[1/2]$ and $\mathbb Z[1/3]$. The exact degrees concern the parameterized questions. For a question on arbitrary untagged systems an image-membership argument would also be needed.

In each case the same bit of information is preserved in both directions on the named parameters. Neither witness multiplicities nor the cost of translating witnesses is used. The [graph and tensor models](Models.md) additionally preserve individual factor occurrences.
