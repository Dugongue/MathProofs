# Asymmetric bent-function codes, their extensions, and an equivalence conjecture

These are handwritten proofs. The finite-field and group arguments below have not been checked in Lean.

## 1. Framework

Let $m\ge 1$, $K=\mathbb F_{2^m}$, $N=2^m$, and $\operatorname{Tr}:K\to\mathbb F_2$ be the absolute trace. The pairing $\langle x,z\rangle=\operatorname{Tr}(xz)$ is nondegenerate. Write $V=K\times K$ and $X=K\times\{0\}$. For an $\mathbb F_2$-subspace $U\le K$ of dimension $\ell\ge 1$, put $W=U^*$ and let $P_U:K\to W$ be given by $P_U(z)(c)=\operatorname{Tr}(cz)$. This is surjective with kernel $U^\perp$. For a permutation $\pi:K\to K$ and any $h:K\to W$, define
$$
 F_{\pi,h}(x,y)=P_U(x\pi(y))+h(y),\qquad
 C_U(\pi,h)=\operatorname{RM}(1,2m)+\{\langle c,F_{\pi,h}\rangle:c\in U\}.
$$
Here $\langle c,w\rangle=w(c)$ for $w\in W$, and $\operatorname{RM}(1,2m)$ consists of the binary affine functions on $V$. At full output we identify $W$ with $K$ through $P_K$ and write $h:K\to K$. The projected code uses offset $P_Uh$.

Each nonzero component of $F_{\pi,h}$ is bent. Indeed, at input frequency $(a,b)\in K^2$, summing its Walsh character over $x$ vanishes unless $c\pi(y)=a$, and for $c\ne 0$ this singles out exactly one $y$ and yields Walsh magnitude $N$. Evaluation at $x=0$ recovers $h$, and comparison of the $x$-linear coefficients for one $c\ne 0$ recovers $\pi$. There are therefore exactly $N!2^{\ell N}$ maps in the displayed family for a fixed $U$.

The weights of the codewords with nonzero component label are $N^2/2\pm N/2$. Affine words have weights $0,N^2/2,N^2$. Thus the first-order Reed–Muller subcode is intrinsic to $C_U$. If a coordinate permutation preserves the affine-word space, its pullbacks of the linear coordinate forms are affine, so the permutation is an invertible affine map on $V$. For two bent maps $F,F'$ with output dimension $\ell$, every code equivalence is consequently described by an affine permutation $T$ of $V$ and
$$
 F'(Tz)=B F(z)+J(z)
$$
with $B\in\operatorname{GL}(W)$ and $J$ affine. The component maps identify $W^*$ with the quotient of the code by its affine words, since no nonzero component is affine. This proves existence and uniqueness of $B,J$ for each permissible $T$. The converse follows by pullback. In particular each equivalence class of maps has size at most
$$
 M=|\operatorname{AGL}(2m,2)|\,|\operatorname{GL}(\ell,2)|\,2^{\ell(2m+1)}.
$$
The weight and dimension calculations give the parameters in Ding–Munemasa–Tonchev, Theorem 5. [Bent Vectorial Functions, Codes and Designs](https://arxiv.org/abs/1808.08487)

The minimum-weight words span $C_U$. For each nonzero component $f$ and each linear form $a$ on $V$, the unique $f+a+\epsilon_a$ of minimum weight is specified by the sign of the Walsh coefficient at $a$. The differences with $f+\epsilon_0$ are $a+\epsilon_a+\epsilon_0$ and have all possible linear parts. If their span omitted the constant $1$, that span would be the graph of a linear map on the space of linear forms. The sign function $a\mapsto (-1)^{\epsilon_a}$ would then be an affine character. Fourier inversion of the Walsh transform in this case would give zero for the function $z\mapsto(-1)^{f(z)}$ outside a single point, which is impossible. The minimum words therefore span the affine subcode as well as each component class. As a result the minimum-weight support design determines its code by incidence span, with the same coordinate automorphisms and equivalence relation. Polujan and Pott previously established the design-equivalence implication conjectured in Ding–Munemasa–Tonchev, Note 24. [On design-theoretic aspects of Boolean and vectorial bent functions](https://arxiv.org/abs/2003.12308)

## 2. Generic asymmetry of an entire lattice of projected codes

**Theorem 1.** Choose $\pi$ uniformly from the permutations of $K$ and $h:K\to K$ uniformly and independently. With probability $1-\exp(-\Omega(N))$, every $C_U(\pi,P_Uh)$, for $0\ne U\le K$, has trivial coordinate automorphism group. The only coordinate equivalence between any two of these codes occurs for identical $U$ and is the identity. The same assertions hold for the minimum-weight support designs. For each $\ell$, a single maximal-output code therefore contains $\left[\begin{smallmatrix}m\\\ell\end{smallmatrix}\right]_2$ pairwise inequivalent asymmetric bent-derived subcodes of dimension $2m+1+\ell$ containing $\operatorname{RM}(1,2m)$.

Write $D_a f(v)=f(v+a)+f(v)$. We first record four simultaneous high-probability properties. All random exposures of $\pi$ are without replacement.

1. **Uniqueness of the subspace of linearity.** For each $c\ne 0$, the component $f_c(x,y)=\operatorname{Tr}(cx\pi(y)+ch(y))$ has a unique $m$-dimensional subspace $L\le V$ such that $D_vD_wf_c=0$ for every $v,w\in L$. That subspace is $X$. To prove this, exclude the following two events, using only $\pi$. First, for nonzero independent $a,b\in K$, the condition $D_aD_b\pi=0$ requires that the fourth image of each 4-element coset of $\langle a,b\rangle$ be forced by the first three. Expose $N/16$ disjoint cosets for $m\ge4$. The probability for this fixed pair is at most $(2/N)^{N/16}$, since at least $N/2$ unassigned outputs remain at each forced step. Second, for $a,u\ne 0$, the condition $\operatorname{Tr}(uD_a\pi)=0$ requires that on each input pair of direction $a$, the two outputs have the same $\operatorname{Tr}(u\,\cdot)$-parity. Expose $N/8$ pairs. Each required parity has conditional probability at most $2/3$, since its class has size $N/2$ and at least $3N/4$ values remain. Both union bounds involve at most $N^2$ pairs. If the projection of $L$ to the $y$-space has dimension at least two, choose vectors in $L$ projecting to independent $a,b$. The $x$-linear coefficient in their second derivative is $\operatorname{Tr}(cxD_aD_b\pi(y))$, forcing the first excluded event. If the projection has dimension one, choose a nonzero $(v,0)\in L$ and an element of $L$ projecting to $a\ne0$. Their second derivative is $\operatorname{Tr}(cvD_a\pi(y))$, forcing the second excluded event. Projection dimension zero gives $L=X$. These tests work for all $c$ and every offset $h$. The subspace of linearity is the $\mathcal M$-subspace studied by Pasalic, Polujan, Kudin, and Zhang. Their work gives deterministic criteria and constructions for uniqueness. [Design and analysis of bent functions using $\mathcal M$-subspaces](https://arxiv.org/abs/2304.13432)

2. **Affine conjugation of $\pi$.** For $D,R\in\operatorname{AGL}(m,2)$, $\pi D=R\pi$ entails $D=R=1$. A nonidentity affine $D$ moves at least $N/2$ inputs. From each cycle of length $j\ge 2$ choose $\lfloor j/2\rfloor\ge j/3$ disjoint directed edges, giving at least $N/6$ disjoint pairs. Expose $N/8$ of them. Each second image is forced by the first, so the probability for a fixed $D,R$ is at most $(2/N)^{N/8}$. Union over at most $2^{2(m^2+m)}$ affine pairs. This is the trivial-stabilizer condition for the affine double-coset action used by Langevin and Polujan. [Some classification results on Maiorana–McFarland bent functions, Section 2.1](https://langevin.univ-tln.fr/recherche/slides/Maiorana-bfa2024.pdf)

3. **Input shears.** For every nonzero affine $s:K\to K$ and $c\ne 0$, the function $y\mapsto\operatorname{Tr}(c\,s(y)\pi(y))$ is nonaffine. Fix $s,c$ and a candidate affine Boolean function $\lambda$. At least $N/2$ inputs have $s(y)\ne 0$. Expose $N/4$ such inputs. The equation $\operatorname{Tr}(c\,s(y)\pi(y))=\lambda(y)$ restricts the output to a half-space, so the probability of satisfying all these equations is at most $(2/3)^{N/4}$. There are at most $2^{m^2+3m+1}$ choices of $s,c,\lambda$.

4. **Offset relations.** For every $t\in K^\times\setminus\{1\}$, $c\ne 0$, and affine $s:K\to K$ and $\lambda:K\to\mathbb F_2$, there is at least one $y$ for which
$$
 \operatorname{Tr}(c(1+t)h(y))\ne \operatorname{Tr}(c\,s(y)\pi(y))+\lambda(y).
$$
Conditional on any $\pi$, the left sides are independent fair bits as $y$ varies, so each fixed forbidden relation has probability $2^{-N}$. The union bound is $2^{m^2+4m+1-N}$.

Each error estimate is $\exp(-\Omega(N))$ as $m\to\infty$, with absolute constants. For example, at $m=10$ each of the five union-bound contributions is less than $2^{-18}$, and each decreases thereafter.

Suppose $T$ pulls $C_{U'}(\pi,P_{U'}h)$ back to $C_U(\pi,P_Uh)$. It induces a linear isomorphism $\beta:U'\to U$ on component labels modulo affine words. By property 1, the same subspace $X$ is distinguished by each nonzero component, including each component plus an affine function. Thus $T$ has form
$$
 T(x,y)=(A x+s(y),D(y)),
$$
with $A$ invertible linear, $s$ affine, and $D$ an invertible affine map. Comparing $x$-linear coefficients gives
$$
 A^*(c\pi(D(y)))=\beta(c)\pi(y)+k_c
\quad(c\in U'),
$$
where $A^*$ denotes the trace adjoint and $k_c$ is independent of $y$. For a fixed $c\ne 0$, this says $\pi D=R\pi$ for an invertible affine $R$. Property 2 forces $D=1$. Since $\pi(y)$ exhausts $K$, setting $\pi(y)=0$ gives $k_c=0$, and then $A^*$ is multiplication by some $t\in K^\times$ with $\beta(c)=tc$ for all $c\in U'$. Comparing the remaining terms yields precisely the relation forbidden by property 4 when $t\ne 1$. Hence $t=1$, $\beta=1$, $U'=U$, and $A=1$. Property 3 forces $s=0$. This proves the assertion. The quotient by $\operatorname{RM}(1,2m)$ in the maximal code is identified with $K$, giving exactly the stated subspace lattice.

For fixed $U$, $P_Uh$ is a uniform $W$-valued offset. Thus the theorem also gives a $1-\exp(-\Omega(N))$ fraction of rigid maps in each fixed projected family, uniformly over all $U$. If $\ell=1$, properties 1–3 already suffice for every offset simultaneously, because the only possible $t$ preserving a one-dimensional $U$ is $1$.

## 3. Asymptotically exact count in each projected family

**Theorem 2.** Fix $0\ne U\le K$, choose $c_0\in U\setminus\{0\}$, and let $H=\mathbb F_2(U/c_0)$ denote the subfield of $K$ generated by the normalized coefficient subspace. Put $q=|H|$ and $d=[K:H]$, and define
$$
 T(U)=\sum_{\sigma\in\operatorname{Gal}(H/\mathbb F_2)}
       \bigl|\{t\in K^\times:t\sigma(U/c_0)=U\}\bigr|.
$$
Here $T(U)$ is the number of invertible maps of the form $z\mapsto a\sigma(z)$ on $H$ preserving $U/c_0$. Indeed, each admissible $t$ has $t/c_0\in H^\times$ because $1\in U/c_0$. Setting $a=t/c_0$ gives the stabilizer description. Replacing $c_0$ by any other nonzero element of $U$ rescales $U/c_0$ by an element of $H^\times$, preserves $H$, and conjugates the stabilizer by that rescaling. The count is therefore independent of the normalization.

The number of inequivalent codes represented by $F_{\pi,h}$ with this $U$ equals
$$
 \frac{N!2^{\ell N}}{|\operatorname{AGL}(m,2)|\,2^{m^2+m}\,
  2^{\ell(m+1)}\,N\,|\operatorname{GL}_d(q)|\,T(U)}
 \bigl(1+O(\exp(-\Omega(N)))\bigr).
$$
The error is uniform in $U$. In particular $T(K)=m(N-1)$ and $|\operatorname{GL}_d(q)|=N-1$ when $U=K$, while $T(U)=1$ and $|\operatorname{GL}_d(q)|=|\operatorname{GL}(m,2)|$ when $\ell=1$.

Call a representative regular if it has trivial code automorphism group and $X$ is its unique $m$-dimensional common subspace of linearity, meaning all second derivatives in $X$ vanish for every component. These properties are intrinsic under code equivalence. In this family the coordinate realization of the distinguished subspace is always $X$, since every representative has $X$ as a subspace of linearity. Thus any equivalence between regular representatives has the form $T(x,y)=(Ax+s(y),D(y))$ as in Theorem 1.

Take the equality $F_{\pi',h'}(T(x,y))=B F_{\pi,h}(x,y)+J(x,y)$ and compare $x$-linear coefficients. For $c\in U$, with $M_c$ denoting multiplication by $c$, we obtain
$$
 A^*M_c\pi'(D(y))=M_{B^*c}\pi(y)+k_c.
$$
The equation for $c=c_0$ shows that $\pi'(D(y))=R\pi(y)+r$ with $R$ linear invertible and $r\in K$. The constant terms determine $k_c=A^*(cr)$ for each $c$. The linear coefficients give
$$
 A^*M_cR=M_{B^*c},\qquad
 R^{-1}M_{c/c_0}R=M_{(B^*c)/t},\qquad t=B^*c_0.
$$
Conjugation by $R^{-1}$ takes the field of multiplication operators by elements of $H$ onto the multiplication operators of the subfield generated by $U/t$. The image subfield has the same order as $H$, so uniqueness of finite-field subfields makes it $H$. Consequently $R^{-1}$ is semilinear over $H$ for some $\sigma\in\operatorname{Gal}(H/\mathbb F_2)$, and $B^*c=t\sigma(c/c_0)$.

Conversely, choose such $\sigma,t$, and any invertible $R^{-1}$ semilinear for $\sigma$. There are $|\operatorname{GL}_d(q)|$ choices of $R^{-1}$ for each fixed $\sigma$. Set $A^*=M_tR^{-1}M_{c_0}^{-1}$, and use $B^*c=t\sigma(c/c_0)$ to define $B$. For each $r\in K$, $D\in\operatorname{AGL}(m,2)$, affine $s:K\to K$, and affine $J_0:K\to W$, put
$$
\begin{aligned}
 \pi'(D(y))&=R\pi(y)+r,\\
 h'(D(y))&=B h(y)+P_U(s(y)\pi'(D(y)))+J_0(y).
\end{aligned}
$$
The resulting pair is equivalent to $(\pi,h)$ via $T$. The $x$-part of the affine offset is forced by the determined $k_c$, while $J_0$ is its unrestricted $y$-part. Every equivalent pair arises in this way. If two choices yield the same pair, the two coordinate equivalences differ by an automorphism of $C_U(\pi,h)$ and hence are identical. The output map and affine offset are then unique, and the coefficient equations recover all listed parameters. The denominator is therefore the exact number of family representatives of every regular class.

Theorem 1 gives a $1-\exp(-\Omega(N))$ fraction of regular pairs. The denominator is at most $2^{O(m^2)}$, while the total number of irregular equivalence classes is bounded by the number of irregular pairs, so they contribute at most $\exp(-\Omega(N))$ relative to the main term. This proves the uniform asymptotic. The result counts classes of the explicitly displayed projected family. Potapov and Özbudak count labelled functions in a broader two-output Maiorana–McFarland family where the two component permutations need not be proportional. [Asymptotic bounds on the numbers of certain bent functions](https://link.springer.com/article/10.1007/s12095-024-00726-x)

## 4. Inequivalent extensions of one fixed code

**Theorem 3.** For every sufficiently large $m$ and $1\le\ell<r\le m$, there is a fixed dimension-$(2m+1+\ell)$ bent-derived code that has at least
$$
  (1-2^{m^2+4m+1-N})\,2^{(r-\ell)(N-m-1)}
$$
pairwise permutation-inequivalent dimension-$(2m+1+r)$ bent-derived extensions on the same coordinates. Their automorphism groups are trivial.

Take a pair $(\pi,h_0)$ satisfying the four properties of Theorem 1. Fix nested coefficient subspaces $U\le U_1\le K$ of dimensions $\ell,r$, and fix $P_U h=P_U h_0$. Choose each $h(y)$ uniformly and independently from its prescribed coset of $U^\perp$. The first three properties are unchanged. For each relation in property 4, if $c(1+t)\in U$, the left side is fixed and the relation is excluded by $h_0$. Otherwise the left side is a fair bit at each $y$, independently. The same union bound $2^{m^2+4m+1-N}$ applies. The projection $P_{U_1}h$ is uniform over $2^{(r-\ell)N}$ possible lifts of $P_Uh_0$, so at least the stated fraction arise from good full offsets.

All these extensions contain the identical anchored code $C_U(\pi,P_U h_0)$. A coordinate equivalence between two good extensions must send that anchor to a subcode of the target containing $\operatorname{RM}(1,2m)$. Every such subcode is determined by a subspace of $U_1$. Theorem 1 applied to the target full offset says that its only intermediate subcode equivalent to the anchor is the anchor itself. The anchor has trivial automorphism group, so the coordinate equivalence is the identity. Two projected offsets give the identical code exactly when their difference is an affine function valued in the kernel of $U_1^*\to U^*$. Indeed, comparing $x$-slopes for an equivalence with identity coordinate map forces the output map on component labels to be the identity and the $x$-affine offset to vanish. There are $2^{(r-\ell)(m+1)}$ such affine differences. The stated bound follows.

This is a quantitative extension result in the sense of code containment used by Meidl, Polujan and Pott, Section 5. The result concerns the explicitly constructed anchors. [Linear codes and incidence structures of bent functions and their generalizations](https://arxiv.org/abs/2012.06866)

## 5. Coordinate orbit counts in the full population

**Theorem 4.** Uniformly in $1\le\ell\le m$, the fraction of all Ding–Munemasa–Tonchev code classes whose coordinate automorphism groups have at most $\lfloor N(1+(m-2)/\ell)\rfloor$ coordinate orbits is at most
$$
 2^{-(2-\log_2 e)N+O(m^4)}.
$$
The number of fully coordinate-transitive classes is at most $2^{O(m^3)}$.

Any subgroup of $\operatorname{AGL}(2m,2)$ can be generated by at most $4m^2+2m$ elements, since successively adjoining an element outside the subgroup at least doubles its size. For a code automorphism group with at most $k$ point orbits, record those generators, their unique output maps and affine offsets, and the function values at a canonical representative of each orbit. The equivariance relation from Section 1 determines all function values from these data. The resulting upper bound on labelled bent maps, hence on classes, is $2^{O(m^4)+\ell k}$. The number of classes in the full population is at least $N!2^{\ell N}/M$. Together with $\log_2(N!)\ge mN-(\log_2 e)N$, this gives the displayed density.

For the transitive bound, any transitive group on $2^{2m}$ points has a transitive Sylow 2-subgroup. Choose one containing a Sylow 2-subgroup of a point stabilizer, and compare the orbit-stabilizer formula with the 2-parts of the group orders. Inside that 2-group, build a transitive subgroup by adding a generator that sends a fixed point outside its current orbit until the orbit is the whole set. Each increase at least doubles the orbit size because both sizes are powers of 2, so at most $2m$ generators are needed. Their affine lifts and a single seed value give at most $2^{O(m^3)}$ records. This also yields a direct uniform proof of the vanishing transitive fraction when $\ell$ varies with $m$, and the permutation family gives a factorial-scale lower bound on the number of classes. Ding–Munemasa–Tonchev state the original two-transitivity conjecture and prove the scalar case in Theorem 18. [Bent Vectorial Functions, Codes and Designs](https://arxiv.org/abs/1808.08487)

## 6. A counterexample to the Langevin–Polujan equivalence conjecture

Langevin and Polujan, Conjecture 1, ask whether extended-affine equivalence of the zero-offset bent functions $f_{\pi,0}(x,y)=x\cdot\pi(y)$ and $f_{\phi,0}(x,y)=x\cdot\phi(y)$ implies that $\pi$ and $\phi$ lie in the same left-right affine double coset. Their Theorem 3 gives the converse implication. [Some classification results on Maiorana–McFarland bent functions, Section 4](https://langevin.univ-tln.fr/recherche/slides/Maiorana-bfa2024.pdf)

**Theorem 5.** There are counterexamples in every permutation dimension $m\ge5$. The bent functions in the counterexamples are equivalent by permuting the $2m$ input variables.

Give $\mathbb F_2^5$ coordinates $(b,c)$, with $b=(b_0,b_1,b_2)$, $c=(c_1,c_2)$. Let $L_c=I+e_0(0,c_1,c_2)$, where $e_0$ is the first column basis vector. The added matrix squares to zero, so $L_c$ and $L_c^\mathsf{T}$ are invertible for every $c$. Define the two permutations
$$
 \pi(b,c)=(L_c b,c),\qquad
 \phi(b,c)=(L_c^\mathsf{T}b,c).
$$
For $x=(d,e)$ and $y=(b,c)$, the scalar product defining $f_{\pi,0}$ is $d^\mathsf{T}L_c b+e\cdot c$. This is exactly $f_{\phi,0}((b,e),(d,c))$, so swapping the three $b,d$ variable pairs gives the asserted equivalence.

For a vector-valued permutation $p$, the dimension of its scalar component span modulo affine functions is invariant under invertible affine maps on both sides of $p$. An affine output map changes the component basis and adds constants. An affine input map induces an invertible linear transformation on the quotient by the affine functions. For $\pi$ the only nonzero class in this component space is generated by $b_1c_1+b_2c_2$. For $\phi$ there are two independent classes $b_0c_1,b_0c_2$. Thus $\pi,\phi$ cannot be affine-double-equivalent. Padding the permutation by identity coordinates preserves this distinction and preserves the equivalence of the bent functions.

**Theorem 6.** A single zero-offset bent extended-affine class can be represented by at least $2^{\lfloor\sqrt{m+4}-2\rfloor}$ pairwise affine-double-inequivalent permutations on $\mathbb F_2^m$.

For $k\ge1$, take the direct product of blocks indexed by $s=2,\dots,k+1$. Block $s$ uses $2s+1$ coordinates, with $b=(b_0,\dots,b_s)$, $c=(c_1,\dots,c_s)$, and $L_c=I+e_0(0,c_1,\dots,c_s)$. Use either the original or transposed map in each block, independently. The total dimension is $k^2+4k$, and the bent functions for all choices are linearly equivalent by independently swapping the corresponding variable pairs. Pad by identity coordinates when necessary.

For each vectorial quadratic permutation, count the rank-2 elements of its scalar component space modulo affine functions, using the rank of the polar bilinear form of each class. Affine input changes preserve the rank, and affine output changes preserve the component space, so this count is a double-coset invariant. Each original block has only one nonzero class, of polar rank $2s$. Each transposed block has $2^s-1$ nonzero classes of polar rank 2, since each is $b_0$ times a nonzero linear form in the $c$-coordinates. Ranks add over disjoint blocks. The number of rank-2 classes is therefore $\sum_{s\in S}(2^s-1)$, where $S$ indexes the transposed blocks. The weights $2^s-1$, for $s=2,\ldots,k+1$, are superincreasing, so this sum distinguishes all $2^k$ subsets. Taking $k=\lfloor\sqrt{m+4}-2\rfloor$ proves the bound. For $k=0$, a single representation gives the claimed value.

Theorem 5 resolves the stated Langevin–Polujan implication negatively. When either permutation has the unique subspace of linearity in Section 2, the implication holds. Every equivalence then preserves $X$ and comparison of the $x$-coefficients expresses one permutation as the composition of the other with invertible affine maps on the two sides. Thus the implication holds for a $1-\exp(-\Omega(N))$ fraction of permutations against all potential partners. The counterexamples exploit distinct subspaces of linearity and are compatible with this generic statement.


**Theorem 7.** The number of bent-code equivalence classes represented by the zero-offset scalar functions $f_{\pi,0}$ is
$$
 \frac{N!}{|\operatorname{AGL}(m,2)|^2}
 \bigl(1+O(\exp(-\Omega(N)))\bigr).
$$
In particular these classes form a fraction $2^{(m+1)^2-N}(1+O(\exp(-\Omega(N))))$ of the scalar Maiorana–McFarland code classes.

Properties 1 and 2 in Section 2 hold simultaneously for a $1-\exp(-\Omega(N))$ fraction of the permutations. For each such permutation, any equivalent zero-offset representative has the same unique subspace of linearity and must correspond to a permutation in the same affine double coset. Conversely, if $\phi=R\pi D$ for affine permutations $R,D$, the linear part of $R$ can be absorbed in the $x$-change by taking its adjoint, and the translation part of $R$ gives an affine function of $x$. This gives an extended-affine equivalence of the zero-offset representatives. Property 2 makes the double coset have exactly $|\operatorname{AGL}(m,2)|^2$ elements. Both properties are preserved under passing to this double coset. For property 1, use the extended-affine equivalence just proved. For property 2, left and right affine composition conjugate the stabilizer. The exceptional permutations contribute at most their own number of classes, negligible relative to the main term. Comparing with Theorem 2 at $\ell=1$, whose denominator is $|\operatorname{AGL}(m,2)|^2 2^{(m+1)^2}$, gives the fraction.
