# One fixed diagonal family with two local polynomial sections

**Theorem.** For the ring of integers $R$ of each fixed number field $K$ there are a fixed matrix $A$ and vector $b$ over $R$ such that
$$
 A(y_1^2,\ldots,y_N^2)^{\mathsf T}=b+2t e_1,\qquad t\in\mathbb N
$$
has a computably enumerable complete set of solvable parameters over $R$ under many-one reductions. Each column has at most three nonzero entries. Over $\mathbb Z$ we may take all entries of $A$ in $\{0,1,-1\}$.

Yet there are polynomial sections over both $R[1/2][t]$ and $R[1/3][t]$. Thus every instance has a point in the field, in each local completion and modulo every nonzero ideal. Even with both sections given, deciding integral feasibility would decide the halting problem.

**Status.** Informal synthesis using the [computable square test](SquareTests.md) proved here from [OpenAI, effective Vojta, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf) and [Garcia-Fritz, Theorem 5](https://arxiv.org/pdf/1610.05340). For the integer case any valid integer Büchi length suffices. See [Xiao, Theorem 1.1](https://arxiv.org/pdf/2412.16740) on arbitrary integer diagonal systems. No priority claim is made.

## Proof

Fix a computably enumerable complete set of natural numbers. By [Davis, Putnam, Robinson and Matiyasevich](https://math.mit.edu/~poonen/slides/h10.pdf), membership has a fixed existential polynomial description over the integers, using four squares to encode nonnegativity. By [Koymans and Pagano, Theorem 1.2](https://arxiv.org/pdf/2412.01768) impose integer membership on the quantified variables inside $R$. This gives fixed polynomials $P_i(t,z)$ over $R$. No uniformity in the field is needed.

Introduce $T$ by $T=2t$ and impose
$$
 (2u-1)(3v-1)Q_i(T,z)=0
$$
where $Q_i$ is $P_i(T/2,z)$ cleared of powers of two. Neither 2 nor 3 is a unit in $R$, so the factors cannot vanish there. Over $R[1/2]$ set $u=1/2$ and all of $v,z$ to zero. Over $R[1/3]$ set $v=1/3$ and all of $u,z$ to zero.

Name each gate of an arithmetic circuit for the displayed polynomials. This uses only linear equations and bilinear gates, as in [Manin, §7](https://arxiv.org/pdf/2007.10632). For a multiplication $xy=w$ use the three square graphs for $x,y,x+y$ and polarization $2w=(x+y)^2-x^2-y^2$. For a square graph $b'=a^2$ impose
$$
 b'+2ja+j^2=s_j^2,\qquad 0\le j<M(K,2).
$$
Over $R$ the test is exact. On both sections assign the true gate outputs and $s_j=a+j$. At this stage every variable occurring linearly has a section polynomial in $T=2t$ with coefficients in the corresponding localization. No division by two in a multiplication gate is necessary.

Let $\alpha_1,\ldots,\alpha_d$ be an integral basis. Replace every variable occurring linearly by an independent expression
$$
 \sum_{j=1}^d \alpha_j r_j^2+c^2-d_0^2-1 .
$$
Over $R$ choose the $r_j$ from $\{0,1\}$ to match the variable modulo two. Write the difference as $2h$ and take $c=h+1,d_0=h$. This proves surjectivity. It also lifts the polynomial sections. Over $R[1/2]$ take every $r_j=0$. Over $R[1/3]$, reduction modulo two identifies the coefficient ring modulo two with $R/2R$, and every polynomial in $2t$ reduces to a constant. Thus constant $r_j$ again suffice and $h$ is polynomial in $t$. The doubling of the parameter guarantees this step.

Only the first right-hand side varies. Split each coefficient into repeated signed units in the integer case. Use a distinct copy for each occurrence of a square and identify consecutive copies by equalities of their squares. This preserves both sections by copying the roots. Over $R$ any one copy represents the common square. Each column now occurs in one original row and at most two extra rows. The resulting parameter set is exactly the chosen set by the equivalences above.

At each prime at least one denominator is invertible. Choose the appropriate section there and use the Chinese remainder theorem over the prime-power factors of any nonzero ideal. This proves all local assertions. $\square$

**Height consequence.** No total computable function of the parameter can bound the size of a least integral witness on all positive instances, measuring size by the largest absolute coordinate in the fixed integral basis. A bound would allow a finite search. This holds even though the two polynomial sections give explicit witnesses of polynomially bounded archimedean size in their respective localizations.
