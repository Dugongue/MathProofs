# Undecidable membership in the product of three fixed subgroups

## Statement

Write \(H=\mathrm{UT}_3(\mathbb Z)\) for the integer Heisenberg group. There exist a positive integer \(N\), three fixed finitely generated free abelian subgroups \(A,B,C\leq H^N\), and fixed central elements \(g_*,h,k\in H^N\) with the following properties.

1. For every computably enumerable set \(S\subseteq\mathbb N\) there is \(e\in\mathbb N\) such that
   \[
   n\in S\quad\Longleftrightarrow\quad g_*h^e k^n\in ABC.
   \]
   The map \((e,n)\mapsto g_*h^e k^n\) is computable, including in the ordinary word encoding. The elements \(h,k\) are independent in the center. In particular, membership in \(ABC\) is computably enumerable complete even on one fixed affine central sequence.
2. Each factor is isolated in \(H^N\): for \(m>0\), if \(g^m\) belongs to that factor, then so does \(g\). Their pairwise intersections are trivial. Each pair product has decidable membership.
3. Every \(g_*h^e k^n\) belongs to the profinite closure of \(ABC\) inside \(H^N\).

In a second fixed finitely generated torsion-free group of nilpotency class two, the same exact input spectrum and profinite closure conclusion hold with three fixed pairwise trivially intersecting free abelian retracts. These retracts are undistorted.

## The published problem

König, Lohrey and Zetzsche proved undecidability for four fixed abelian factors in a direct power of \(H\). In Remark 6.7 they asked whether the problem for three subgroups of a polycyclic or nilpotent group is decidable. Roman’kov explicitly retained the question for class-two nilpotent groups in a paper published online in 2024 and in print in 2025. The theorem gives a negative answer to both formulations. Lennox and Wilson proved that every two-subgroup product is profinitely closed in a polycyclic group. The closure phenomenon for three factors concerns a different assertion from undecidability. [König–Lohrey–Zetzsche, Theorem 6.6 and Remark 6.7](https://arxiv.org/html/1507.05145#S6.SS2) · [Roman’kov](https://doi.org/10.1515/jgth-2023-0119) · [Sobolev Institute record and abstract](https://sciact.math.nsc.ru/public/article/5627/en) · [Lennox–Wilson](https://doi.org/10.1007/BF01222760)

The arithmetic-to-group step below homogenizes one fixed system of integral gates, then reads each quadratic row by combining commuting diagonal elements and an integer central linear map. In the four-factor construction of König, Lohrey and Zetzsche, each multiplication gate is first represented by a Heisenberg expression of length four, after which entries across commuting blocks are grouped by position. [König–Lohrey–Zetzsche, Proposition 6.2, Remark 6.3 and Theorem 6.6](https://arxiv.org/html/1507.05145#S6)

Bodart's decidability theorem for rational subset membership in the single group \(H\) also gives decidability there for any fixed finite product of finitely generated subgroups. Each such subgroup is the image of the regular language of words in its generators and their inverses, and the product takes the concatenation of these languages. The counterexample below uses a fixed direct power \(H^N\). [Bodart, Membership problems in nilpotent groups](https://arxiv.org/abs/2401.15504)
n## 1. One fixed quadratic map

Let \(U\subseteq\mathbb N^2\) be a universal computably enumerable relation, with \(e\) indexing a computably enumerable set. By the Davis–Putnam–Robinson–Matiyasevich theorem, choose a fixed integral polynomial \(P(E,X,\mathbf u)\) such that \((e,n)\in U\) iff \(P(e,n,\mathbf u)=0\) has an integral solution in \(\mathbf u\). In the formulation over \(\mathbb N\), replace each quantified variable by a sum of four integral squares using Lagrange's theorem. The visible inputs \(e,n\) are already nonnegative and require no such replacement. [Matiyasevich, Enumerable sets are Diophantine](https://www.mathnet.ru/eng/dan/v191/i2/p279)

Set
\[
F(E,X,\mathbf u,s,w)=P(E,X,\mathbf u)((2+s^2)w-1).
\]
The second factor has no integral zero because \(2+s^2\geq 2\). Thus the zero fibre of \(F\) over \(e,n\) projects to the same condition over \(\mathbb Z\). For every prime \(p\) and every \(e,n\), there is instead a zero over \(\mathbb Z_p\). Take \(\mathbf u=0\), with \(s=0,w=1/2\) for odd \(p\) and \(s=1,w=1/3\) for \(p=2\). The second factor then vanishes. These choices in particular give a zero modulo every positive integer by the Chinese remainder theorem.

Evaluate \(F\) by a fixed arithmetic circuit over \(\mathbb Z\). Use a variable for each output wire, and equations of degree at most two to enforce addition, multiplication and integer constants. Include the equation requiring the output of \(F\) to equal zero. For a new joint variable \(T\), homogenize each gate equation to degree two. In particular, the gates \(z=x+y\), \(z=xy\), \(z=a\) and the final equation \(z=0\) become respectively
\[
Tz-Tx-Ty=0,\qquad Tz-xy=0,\qquad Tz-aT^2=0,\qquad Tz=0.
\]
Multiply every homogenized gate equation by \(2\). Add the rows \(T^2=1\), \(2TE=2e\) and \(2TX=2n\). The left sides form a vector \(Q(v)\) of homogeneous quadratics in all circuit inputs, wires and \(T\), with \(v\in V=\mathbb Z^d\). The right sides form a vector
\[
b(e,n)=b_*+2e\,\epsilon_E+2n\,\epsilon_X\in W=\mathbb Z^r,
\]
where \(b_*,\epsilon_E,\epsilon_X\) are three distinct standard coordinate vectors for the anchor and input rows. Mixed coefficients in \(Q\) are all even, so there is a symmetric integral bilinear map \(\beta:V\times V\to W\) such that \(Q(v)=\beta(v,v)\). Use the diagonal coefficients unchanged and half of each mixed coefficient in each of its two symmetric positions.

Over \(\mathbb Z\), \(T^2=1\) forces \(T=\pm1\). Divide each variable other than \(T\) by \(T\); the homogenized equations recover the original gates and the pinned inputs \(e,n\). Conversely an integral circuit evaluation gives a solution with \(T=1\). Thus
\[
(e,n)\in U\quad\Longleftrightarrow\quad
\exists v\in V\quad \beta(v,v)=b(e,n).
\tag{1}
\]
Over any \(\mathbb Z/m\mathbb Z\), an evaluation at a zero of \(F\) with \(T=1\) supplies \(\beta(v,v)=b(e,n)\) modulo \(m\). This direction uses no division by \(2\). For \(m=1\) the congruence is automatic.

## 2. Three factors in a Heisenberg power

Every symmetric integral bilinear map \(\beta:V\times V\to W\) is a sum
\[
\beta(a,b)=\sum_{i=1}^{J}\lambda_i\,\ell_i(a)\ell_i(b),
\qquad \lambda_i\in W,\quad \ell_i:V\to\mathbb Z.
\tag{2}
\]
Take the coordinate linear forms and their pairwise sums. For every pair of distinct coordinate indices \(i,j\), the identity
\[
(a_i+a_j)(b_i+b_j)-a_ib_i-a_jb_j=a_ib_j+a_jb_i
\]
gives the mixed term with coefficient in \(W\). Keep each coordinate form in the list even if its coefficient is zero.

Use \(N=2J+r\) and define
\[
L(v)=(\ell_1(v),-\ell_1(v),\ldots,\ell_J(v),-\ell_J(v),0,\ldots,0)\in\mathbb Z^N.
\]
The positive copies of the coordinate forms give an integer linear left inverse of \(L\). Define the homomorphism \(\pi:\mathbb Z^N\to W\) by giving the paired coordinates \(i\) the same column \(\lambda_i\), and the last \(r\) coordinates the identity columns of \(W\). Put \(K=\ker\pi\), and write \(\sigma:W\to\mathbb Z^N\) for the section supported on the last \(r\) coordinates. Both \(L(V)\) and \(K\) are direct summands of \(\mathbb Z^N\). For an integer \(a\) put \(q(a)=a(a-1)/2\), and apply \(q\) coordinatewise to vectors. The identity \(q(a)+q(-a)=a^2\) gives
\[
\pi(q(L(v)))=\beta(v,v).
\tag{3}
\]

Write elements of \(H^N\) as \((x,y,z)\) with \(x,y,z\in\mathbb Z^N\). Their multiplication is
\[
(x,y,z)(x',y',z')=(x+x',\,y+y',\,z+z'+x\odot y'),
\]
where \(\odot\) denotes coordinatewise multiplication. Set
\[
\begin{aligned}
A&=\{(L(a),0,d):a\in V,\ d\in K\},\\
B&=\{(0,L(b),0):b\in V\},\\
C&=\{(L(v),L(v),q(L(v))):v\in V\}.
\end{aligned}
\]
The first two parameterizations are injective homomorphisms from \(V\oplus K\) and \(V\). The third is an injective homomorphism from \(V\) because \(q(i+j)=q(i)+q(j)+ij\) for all integers \(i,j\). So all three groups are finitely generated free abelian. The horizontal coordinates show that two factors intersect only at the identity, including the central part of \(A\), since each of \(B,C\) has trivial central part.

For a central target \((0,0,z)\), horizontal cancellation forces \(a=b=-v\). The two cross terms in the product are \(L(a)\odot L(b)\) and \(L(a)\odot L(v)\), which then cancel. Hence
\[
(0,0,z)\in ABC
\quad\Longleftrightarrow\quad z=d+q(L(v))\text{ for some }d\in K,\ v\in V
\quad\Longleftrightarrow\quad
\pi(z)\in\{\beta(v,v):v\in V\}.
\tag{4}
\]
The last equivalence follows from (3) and \(K=\ker\pi\), taking \(d=z-q(L(v))\) in the reverse direction.

Let \(g_*,h,k\) have zero horizontal coordinates and central coordinates \(\sigma(b_*),\,2\sigma(\epsilon_E),\,2\sigma(\epsilon_X)\) respectively. Equations (1) and (4) give the exact universal spectrum. A fixed index \(e\) for a computably enumerable complete set gives hardness on the single progression \((g_*h^e)k^n\). Computable enumerability of membership follows by enumerating triples of integer parameters and checking the coordinate product. The central powers can be written directly as words in the standard generators.

For isolation, the power formula for \(m>0\) is
\[
(x,y,z)^m=(mx,my,mz+\tbinom m2 x\odot y).
\]
If this belongs to \(A\), then \(y=0\), \(mx\in L(V)\), and \(mz\in K\). The direct-summand properties imply \(x\in L(V)\), \(z\in K\). If it belongs to \(B\), the same argument gives \(x=z=0\) and \(y\in L(V)\). If it belongs to \(C\), the horizontal coordinates give \(x=y=L(v)\) with the parameter of the power equal to \(mv\). Since \(q(mj)=m q(j)+\binom m2 j^2\), the central coordinates give \(mz=mq(L(v))\), so \(z=q(L(v))\). This proves isolation for all factors.

For each ordered pair listed as \(AB,AC,BC\), the two horizontal coordinates uniquely determine the corresponding two \(V\)-parameters whenever they exist. This uses the integer left inverse of \(L\) and an exact membership check in its image. Substitute the parameters and check the central coordinate, with an additional test in \(K\) when \(A\) is present. This also decides the reverse orders by inversion. For the three-factor problem on the center, cyclic permutations give the same answers because a cyclic permutation conjugates a product. Reversing the order gives the inverse central spectrum by inverting each factor. Consequently all six orderings have undecidable membership.

## 3. Every target passes every finite quotient test

Fix \(e,n\) and put \(z=\sigma(b(e,n))\). For any \(m>0\), choose \(v\in V\) lifting a modular solution \(\beta(v,v)\equiv b(e,n)\pmod m\) from §1. With \(\delta=(b(e,n)-\beta(v,v))/m\in W\), take
\[
d=z-q(L(v))-m\sigma(\delta).
\]
Equation (3) gives \(d\in K\). By (4), the element with central coordinate \(d+q(L(v))\) is in \(ABC\) and differs from the target by the \(m\)-th power of a central element. For any homomorphism to a finite group, take \(m\) equal to the order of the finite image. The resulting element of \(ABC\) maps to the same point as the target. Thus the entire input plane lies in the profinite closure. This argument only compares integer group elements, including at even moduli.

## 4. Three retracts in a fixed class-two group

On \(V\times V\times W\) use the multiplication
\[
(a,b,z)(a',b',z')=(a+a',\,b+b',\,z+z'+2\beta(a,b')).
\]
Bilinearity proves associativity, with identity \((0,0,0)\) and inverse \((-a,-b,-z+2\beta(a,b))\). Standard basis elements of the three coordinate groups generate. Commutators have central coordinate \(2\beta(a,b')-2\beta(a',b)\), so the group has class at most two. The \(T^2\) row of \(\beta\) is nonzero, so the class is exactly two. The group is torsion-free since a finite-order element projects to zero in \(V\times V\) and then lies in the free abelian central subgroup \(W\).

Use the three homomorphic copies of \(V\)
\[
A'=\{(a,0,0)\},\qquad B'=\{(0,b,0)\},\qquad C'=\{(v,v,\beta(v,v))\}.
\]
Symmetry and bilinearity verify the third homomorphism. Projection to the first coordinate followed by the inclusion of \(A'\) or \(C'\), and projection to the second followed by inclusion of \(B'\), give the three retractions. Their intersections are trivial. For any finite generating sets, a retraction is Lipschitz on word metrics since there are finitely many generator images, and the inclusion is Lipschitz for the same reason. This proves undistortion.

Horizontal cancellation as in (4) now gives \((0,0,z)\in A'B'C'\) iff \(z=\beta(v,v)\) for some \(v\). Use \(b(e,n)\) as the target coordinate. A solution modulo \(m\) gives an actual product differing from that target by the \(m\)-th power of a central element, yielding the same profinite closure conclusion. Both constructions give written proofs.



## 5. Finite factorization fibres from single-fold Diophantine representations

Assume the single-fold Diophantine theorem over \(\mathbb N\) in OpenAI's September 24, 2026 manuscript. It supplies, for the fixed universal relation \(U\subseteq\mathbb N^2\), a fixed integral polynomial \(P_0(E,X,\mathbf y)\) whose complete natural-number witness tuple \(\mathbf y\) is unique at every member of \(U\) and absent at every nonmember. The scope note includes that theorem for any positive number of visible natural variables. Under this input, the fixed examples of §§2–4 can be chosen so that every displayed target has finitely many ordered factorizations. [Single-fold Diophantine representations](https://github.com/openai/math/tree/main/preprints/Single-fold-Diophantine-representations-September-24-2026) · [Official Lean scope](https://raw.githubusercontent.com/openai/math/main/lean/docs/242.md)

Replace each \(y_i\) by a sum of four integral squares, obtaining \(P\). In §1 use
\[
F=(P^2+s^2+w^2)((2+s^2)w-1).
\]
Over \(\mathbb Z\) the second factor is never zero. The first vanishes precisely when \(P=s=w=0\). Over \(\mathbb Z_p\) use the same zero of the second factor as before. All subsequent steps therefore give the same universal input spectrum and profinite closure.

For a member \((e,n)\in U\) with unique natural witness \(\mathbf y\), each integer solution of the circuit is a choice of a four-square representation of every \(y_i\), with \(s=w=0\) and uniquely determined gate values. In the homogeneous system there are exactly two choices \(T=\pm 1\) over each such solution, with all other coordinates given by scaling by \(T\). In (4) each solution determines the ordered factors uniquely because \(a=b=-v\) and \(d=z-q(L(v))\). The same holds in the retract model, where there is no extra central parameter. Thus the exact number of ordered factorizations of the target is
\[
2\prod_i r_4(y_i),\qquad
r_4(j)=\#\{(u_1,u_2,u_3,u_4)\in\mathbb Z^4:u_1^2+u_2^2+u_3^2+u_4^2=j\}.
\]
It is zero at nonmembers. Each \(r_4(j)\) is a positive finite integer, including \(r_4(0)=1\). The proof in §§1–4 uses classical Diophantine representability and is independent of the single-fold theorem.

