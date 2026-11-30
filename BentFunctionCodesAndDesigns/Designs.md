# Reconstruction and translation-design collisions for vectorial bent functions

The proofs below are mathematical proofs written for review. The finite checks at the end exercise the formulas on specific instances. We use $V=\mathbb F_2^{2m}$, $W=\mathbb F_2^\ell$, $1\le \ell\le m$, and $F:V\to W$ vectorial bent. Put $N=|V|=2^{2m}$, $L=|W|=2^\ell$, $q=2^m$, and
$$
 C_F=\{x\mapsto a(x)+u(F(x))+c\colon \ a\in V^*,\ u\in W^*,\ c\in\mathbb F_2\}.
$$
Here code equivalence is coordinate-permutation equivalence. Extended-affine (EA) equivalence allows affine input permutations, invertible linear output maps, and addition of an affine $W$-valued function.

## 1. Universal vanishing-flat reconstruction

**Theorem.** For every such $F$, $C_F^\perp$ is spanned by its weight-four words. Consequently the abstract vanishing-flat incidence structure determines $C_F$ up to coordinate permutation, and its binary incidence rank is $N-2m-\ell-1$. For bent $F,F'$ with the same parameters, every isomorphism between their vanishing-flat structures induces EA equivalence with that point map as the input permutation. In particular their full coordinate permutation groups agree with the automorphism groups of the respective vanishing-flat structures.

The span assertion extends the six-variable computation in Theorem 3.5 of Meidl, Polujan and Pott. It applies also at maximal output dimension $\ell=m$. [Linear codes and incidence structures of bent functions and their generalizations](https://arxiv.org/abs/2012.06866).

**Proof.** Write $M=V\times W$, $M_0=\{0\}\times W$, and $G=\{(x,F(x)):x\in V\}$. A weight-four word of $C_F^\perp$ has support given by four distinct graph points summing to zero. Let $f:G\to\mathbb F_2$ annihilate every such support. We show that $f$ extends to an affine map on $M$.

For $g\in M\setminus M_0$, put $A_g=G\cap(G+g)$. All $A_g$ have size $\lambda=N/L$ by balanced derivatives. In fact the Fourier coefficient of the distribution of $F(x+a)+F(x)$, for $a\ne 0$ and nonzero $u\in W^*$, is the autocorrelation of the bent component $uF$. It vanishes by the flat Walsh spectrum. This gives the stated uniformity. The translates of $G$ at distinct indices of the same first coordinate are disjoint.

For any $s,t\in G$ with $s+t=g$, define $d(g)=f(s)+f(t)$. Two different unordered pairs with sum $g$ are disjoint, so their union is a vanishing flat. The value of $d(g)$ is therefore well-defined. Set $d(0)=0$. For any three graph points $s,t,z$, their three pair sums satisfy
$$
 d(s+t)+d(t+z)=d(s+z).
$$
This remains valid if points coincide.

We prove $d(g)+d(h)=d(k)$ whenever $g,h,k=g+h$ all have nonzero first coordinate. Suppose there is a defect. Write $a,b$ for the first coordinates of $g,h$, and $S_g,S_h,S_k$ for the first-coordinate projections of $A_g,A_h,A_k$. These three projections are pairwise disjoint. A point in $S_g\cap S_h$, for example, lifts to the same point $s\in G$ in both $A_g$ and $A_h$. The triple $s,s+g,s+h$ realizes the forbidden identity. The pairs involving $k$ give the same identity by $g+h+k=0$.

Define
$$
 B_1=A_g,\qquad B_2=g+A_h,\qquad B_3=A_k.
$$
Their projections are $S_g,a+S_h,S_k$ and are also pairwise disjoint. The possible intersection of $S_g$ with $a+S_h$ translates by $a$ into $S_g\cap S_h$, since $S_g+a=S_g$. The possible intersection of $a+S_h$ with $S_k$ translates by $a+b$ into $S_h\cap S_k$, since $S_h+b=S_h$ and $S_k+(a+b)=S_k$.

For $t\in M$, let $R_i(t)=|(B_i+t)\cap G|$. If all three counts are positive, three actual graph triangles give
$$
 d(g)+d(t)=d(g+t),\qquad
 d(h)+d(g+t)=d(k+t),\qquad
 d(k)+d(t)=d(k+t).
$$
For the middle triangle, the witness in $B_2$ is $g+s$ with $s\in A_h$, and the graph points are $s,s+h,g+s+t$. These identities contradict the defect. Thus at most two of the counts are positive, and
$$
 2\sum_{i<j} R_i(t)R_j(t)\le \sum_i R_i(t)^2.
$$

Average over uniformly chosen $t\in M$. Any two points from distinct $B_i,B_j$ have distinct first coordinates, so both translated points lie in $G$ for exactly $\lambda$ values of $t$. Within a single $B_i$, the same statement holds for distinct points, while a repeated point has $N$ translations into $G$. Therefore for $\mu=N/L^2$,
$$
 \mathbb E[R_iR_j]=\frac{\lambda^3}{NL}=\mu^2\quad(i\ne j),\qquad
 \mathbb E[R_i^2]=\frac{\lambda N+\lambda^2(\lambda-1)}{NL}
                =\mu^2+\mu(1-1/L).
$$
The inequality gives $6\mu^2\le 3\mu^2+3\mu(1-1/L)$, which is impossible because $\mu\ge 1$.

For $v\in M_0$, extend $d$ by $d(v)=d(g)+d(g+v)$ for any $g\in M\setminus M_0$. To verify independence when $g,h$ have distinct nonzero first coordinates, apply the proved identity to $(g+v,h)$ and $(g,h+v)$ with their common sum $g+h+v$. When $g,h$ have the same first coordinate, compare both with a third point of different nonzero first coordinate. The extended $d$ is additive on mixed pairs by definition, and also on pairs of nonzero equal first coordinate. On $M_0$ itself, additivity follows by writing $d(v)+d(w)=d(g)+d(g+v)+d(g+v)+d(g+v+w)=d(v+w)$. Thus $d$ is linear on $M$. For a fixed $s_0\in G$, $f(s)=d(s+s_0)+f(s_0)$, giving the promised affine extension.

The restrictions of ambient affine maps to $G$ are precisely $C_F$, so dualizing the annihilator identity proves generation. The code dimension is $2m+\ell+1$, since no nonzero component of $F$ is affine, giving the rank. Relabeling the flat design permutes its incidence vectors and hence preserves the generated dual code. Conversely a code equivalence preserves the weight-four supports in its dual. To see the EA statement directly, all its weight-$N/2$ words are the nonconstant affine words, since nonzero bent components plus affine have weights $(N\pm q)/2$. The span of the weight-$N/2$ words is the first-order Reed–Muller code. A coordinate permutation preserving that span is affine, since the coordinate functions composed with the permutation are affine. The induced isomorphism on the $\ell$-dimensional quotient by the affine words supplies the invertible output map and the remaining discrepancy is affine. This proves the assertion for isomorphisms and for automorphism groups.

## 2. Local incidence counts reconstruct affine geometry

Let $r(T)$ count the minimum-weight supports of $C_F$ containing $T$. For any $T\subseteq V$, write $s(T)=\sum_{x\in T}x$, $F(T)=\sum_{x\in T}F(x)$, and set
$$
 \Delta(T)=F(T)+F(s(T)),\qquad
 K(w)=\begin{cases}L-1& w=0,\\-1& w\ne 0.\end{cases}
$$
For a triple $T$ of distinct points,
$$
 8r(T)=(L-1)(N-3q)-qK(\Delta(T)).
$$
For $m\ge 2$ this has exactly two values, differing by $qL/8$. The lower value occurs exactly when $T$ lies in a vanishing flat. For a fixed pair of points there are $N/L-2$ choices of third point of the lower type and $N-N/L$ of the upper type. In particular, the minimum-weight supports form a 2-design with two distinct triple multiplicities for $m\ge 2$.

For a four-element $Q$, define the integer
$$
 R(Q)=16r(Q)-8\sum_{T\subset Q,\ |T|=3}r(T)+(L-1)(3N-8q).
$$
Then $R(Q)$ is $N(L-1)$ on vanishing flats, $-N$ on other affine planes, and zero on four-sets that are outside the affine planes. Thus the minimum-support design's three- and four-point counts reconstruct both the full affine plane geometry and its vanishing-flat subdesign. In particular, these counts alone suffice to certify EA equivalence and recover any coordinate isomorphism of the codes.

**Proof.** For $u\ne 0$ and $a\in V^*$, write $W_u(a)=\sum_z(-1)^{u(F(z))+a(z)}$. Let $c_{u,a}$ satisfy $(-1)^{c_{u,a}}=W_u(a)/q$. The unique minimum word for $(u,a)$ is $w_{u,a}=uF+a+c_{u,a}$. The incidence of $T$ in its support is $2^{-|T|}\prod_{x\in T}(1-(-1)^{w_{u,a}(x)})$. Expand, then sum over $a$ using character orthogonality. An even subset $S$ of the expansion contributes $N(-1)^{u(F(S))}$ if $s(S)=0$, and zero otherwise. An odd subset contributes $-q(-1)^{u(\Delta(S))}$, by Walsh inversion. Summing also over $u\ne 0$ gives
$$
 2^{|T|} r(T)
 =
 N \sum_{\substack{S\subseteq T\\ |S|\ {\rm even},\ s(S)=0}}K(F(S))
 -
 q \sum_{\substack{S\subseteq T\\ |S|\ {\rm odd}}}K(\Delta(S)).
$$
For a triple, the even sum only has the empty set and the odd sum has three singletons and the triple itself. Its fourth point $s(T)$ is distinct from the three given points. For a pair $x,y$, the possible third points $z$ giving $\Delta(\{x,y,z\})=0$ are those with $F(z)+F(z+x+y)=F(x)+F(y)$, excluding $x,y$. Balanced derivatives give the two multiplicities. For a four-set the even sum has the empty set and possibly the four-set itself, while the odd sum has four singletons and four triples. Substitution yields $R(Q)=N\,\mathbf 1_{s(Q)=0}K(F(Q))$. Now apply the reconstruction theorem to the selected vanishing flats.

Ding, Munemasa and Tonchev proved that the minimum-word design spans $C_F$, and its EA-equivalence theorem was proved by Polujan and Pott. The formulas here give the stronger local incidence recovery statement, using only counts on triples and quadruples. [Bent Vectorial Functions, Codes and Designs](https://arxiv.org/abs/1808.08487). [On design-theoretic aspects of Boolean and vectorial bent functions](https://arxiv.org/abs/2003.12308).

## 3. Translation-design collisions in every output dimension

**Theorem.** For every $\ell\ge 2$, there exist EA-inequivalent $(6\ell,\ell)$-bent functions whose graph translation designs are isomorphic. For fixed $\ell$ and every sufficiently large $m$, a single graph translation design of $(2m,\ell)$-bent functions represents $2^{\Omega_\ell(m^3)}$ distinct EA classes.

The first assertion answers Open Problem V.1 of Polujan and Pott affirmatively. Their Boolean example compares degrees two and three in six binary variables. Wu, Wang and Hyun give the same cubic shear over the binary field in Lemma III.1(iii) of their study of the separate Boolean conjecture V.2. We extend that shear to characteristic-two fields so that all nonzero binary output components remain bent simultaneously. [On design-theoretic aspects of Boolean and vectorial bent functions](https://arxiv.org/abs/2003.12308). [A Novel Approach to Counterexamples of the Polujan–Pott Conjecture via Set-Partition Permutations](https://arxiv.org/abs/2609.13968).

**Proof.** Let $k=\mathbb F_{2^\ell}$, $x,y\in k^t$, $t\ge 3$, and let $H(y)=\sum_{i<j<j'}c_{ijj'}y_i y_j y_{j'}$ be any square-free homogeneous cubic over $k$. Define
$$
 F_H(x,y)=x\cdot y+H(y),\qquad F_0(x,y)=x\cdot y,\qquad
 A_H(y)=(\partial H/\partial y_1,\ldots,\partial H/\partial y_t).
$$
Each $F_H$ is vectorial bent. In a direction $(a,b)$ with $b\ne 0$, the derivative as a function of $x$ contains the surjective $k$-linear functional $x\mapsto x\cdot b$. In a direction with $b=0$ and $a\ne 0$, it equals $a\cdot y$. Hence all nonzero directions have balanced derivatives.

The involution $\sigma_H(x,y)=(x+A_H(y),y)$ satisfies
$$
 F_0(\sigma_H(p)+\sigma_H(q))=F_H(p+q).
$$
To check this, for each cubic monomial use
$$
 (A_H(y)+A_H(v))\cdot(y+v)=H(y+v).
$$
The diagonal terms for a monomial are three copies of $H(y)$ and three copies of $H(v)$, each reducing to one copy in characteristic two. Each of the six mixed terms occurs once. Summation gives the identity for arbitrary $H$.

A point $(p,w)$ belongs to the translated graph block indexed by $(q,b)$ precisely when $w+b=F_H(p+q)$. Relabel points by $(p,w)\mapsto(\sigma_H(p),w)$ and blocks by $(q,b)\mapsto(\sigma_H(q),b)$. The identity proves that these are isomorphisms from every $F_H$ graph translation design to that of $F_0$. With $t=3$, $H=y_1y_2y_3$, the binary algebraic degrees are $3$ and $2$, since the third derivative of $H$ in the three coordinate unit directions is $1\in k$. Degree distinguishes these EA classes.

For general $t$, the coefficients give $2^{\ell\binom t3}$ distinct functions, since evaluation at three selected coordinates set to $1$ and all others zero recovers any individual coefficient. An EA orbit in binary input dimension $2m$ has size at most
$$
 2^{(2m)^2+2m+\ell^2+\ell(2m+1)}
$$
by counting input affine maps, linear output maps, and affine added functions. To get every sufficiently large half-dimension $m$, choose $t=\lfloor m/\ell\rfloor-1$, leaving $s=m-\ell t$ with $\ell\le s<2\ell$. Add a fixed $k$-valued vectorial bent summand on $2s$ binary variables. For example use $P(uv)$ on $\mathbb F_{2^s}^2$ with any surjective binary linear map $P\colon \mathbb F_{2^s}\to k$. The direct sum is bent because the Walsh sums of every nonzero component factor. The relabeling extends by the identity on the added variables, so all functions have the same graph translation design. Dividing the family size by the orbit bound gives the claim.

## 4. One graph translation design with distinct code symmetry behavior

For the unpadded family of Section 3, the shared graph translation design represents a 2-transitive DMT code and $2^{\Omega_\ell(m^3)}$ EA classes of DMT codes without 2-transitivity, along $m=\ell t$ for fixed $\ell$ and growing $t$.

The polar form of $F_0=x\cdot y$ over $k$ is symplectic on $k^{2t}$. Its symplectic group preserves the polar form, so for each symplectic map $M$, $F_0(M\cdot)+F_0$ is additive and therefore binary linear. Translations change $F_0$ by affine functions as well. These coordinate automorphisms give 2-transitivity, since symplectic maps are transitive on nonzero vectors by extending to symplectic bases.

For $H\ne 0$ the vector-valued third derivative $T_H$ of $F_H$ is nonzero and vanishes if any argument is entirely in the $x$ variables. Its radical
$$
 \{v:T_H(v,w,z)=0\text{ for all }w,z\}
$$
is a nonzero proper binary subspace. Every coordinate automorphism of $C_{F_H}$ is affine and supplies an EA self-equivalence by the weight-$N/2$ argument in Section 1. Taking third derivatives shows that its input linear part preserves the radical, since the output map is invertible. Hence a point stabilizer cannot be transitive on the nonzero directions. The orbit count of Section 3 applies to the remaining nonzero cubics. Thus the abstract graph translation design alone cannot decide whether the DMT code has a 2-transitive automorphism group.

## 5. Exact isomorphism criterion for graph translation designs

Let $F,F':V\to W$ be vectorial bent. Their graph translation designs are isomorphic if and only if there are permutations $\sigma,\rho$ of $V$, an invertible binary-linear map $A:W\to W$, and functions $d,e:V\to W$ satisfying
$$
 F'(\sigma(x)+\rho(y))=A(F(x+y))+d(x)+e(y)
 \qquad (x,y\in V).
$$
Every isomorphism has the point map $(x,w)\mapsto(\sigma(x),Aw+d(x))$ and block-index map $(y,b)\mapsto(\rho(y),Ab+e(y))$ for such a tuple. For $F=F'$, the kernel of the action on the pair of point-fiber and block-fiber sets is exactly the subgroup of simultaneous translations on the $W$-coordinate.

**Proof.** Two distinct points with the same first coordinate occur together in zero blocks. Points with different first coordinates occur together in precisely $N/L$ blocks by balanced derivatives. Likewise, two distinct blocks are disjoint precisely when their indexing first coordinates are equal. Thus the point and block fiber partitions are intrinsic. Any isomorphism has point map $(x,w)\mapsto(\sigma(x),\tau_x(w))$ and block-index map $(y,b)\mapsto(\rho(y),\eta_y(b))$ for some permutations $\sigma,\rho,\tau_x,\eta_y$.

Write $f_{xy}=F(x+y)$, $f'_{xy}=F'(\sigma(x)+\rho(y))$, and write $t_v(w)=w+v$. The incidence equation $w+b=f_{xy}$ gives
$$
 \eta_y=t_{f'_{xy}}\,\tau_x\,t_{f_{xy}}.
$$
Fix $x_0,y_0$. Comparing the two formulas for $\eta_{y_0}$ using $x$ and $x_0$ expresses $\tau_x$ in terms of $\tau_{x_0}$. Substitute in the formula for $\eta_y$, then compare with its formula using $x_0$. This gives
$$
 \tau_{x_0}t_r\tau_{x_0}^{-1}=t_{r'},\qquad
 r=f_{xy}+f_{xy_0}+f_{x_0y}+f_{x_0y_0},\qquad
 r'=f'_{xy}+f'_{xy_0}+f'_{x_0y}+f'_{x_0y_0}.
$$
For fixed $x\ne x_0$, the inside rectangle sum $r$ takes every value in $W$ as $y$ varies, again by balanced derivatives. Hence $\tau_{x_0}$ conjugates every additive translation into the translation group. In particular $\tau_{x_0}(w+v)+\tau_{x_0}(w)$ is independent of $w$, so $A(v)=\tau_{x_0}(v)+\tau_{x_0}(0)$ is additive and bijective. The expressions for $\tau_x,\eta_y$, obtained by composition with translations, have the same linear part $A$. Inserting their affine formulas into the incidence equation gives the stated criterion. Conversely that identity shows that the supplied pair of permutations preserves incidence, proving sufficiency.

If both fiber actions are trivial for a design automorphism, then $\sigma=\rho=\mathrm{id}$. The rectangle sums can take every value and the criterion gives $Ar=r$ for each such sum, so $A=I$. The criterion then forces $d(x)=e(y)$ for every $x,y$, giving one common constant translation. Every simultaneous constant translation is an automorphism, which establishes the kernel.

## 6. Quantitative count for the DMT minimum-support designs

The number of nonisomorphic minimum-support designs of the parameters in Ding, Munemasa and Tonchev's equation (15) is at least
$$
 \frac{(2^m)!\,2^{\ell\,2^m}}{|\operatorname{AGL}(2m,2)|\,|\operatorname{GL}(\ell,2)|\,2^{\ell(2m+1)}}.
$$
In particular, for every fixed $\ell>1$ this yields $2^{\Omega(m2^m)}$ designs, sharpening the exponential growth asked about in their concluding remarks. For $\ell\ge 2$ the DMT Theorem 19 gives the three specified block intersection numbers. The code-to-design implication is their Corollary 14, and transfers both the previously established exponential growth and the stronger factorial-family lower bound here. [Bent Vectorial Functions, Codes and Designs](https://arxiv.org/abs/1808.08487).

For the count, use $K=\mathbb F_{2^m}$ and a fixed surjective binary-linear $P:K\to W$. For each permutation $\pi$ of $K$ and each function $H:K\to W$, let $F_{\pi,H}(x,y)=P(x\pi(y))+H(y)$. If the $y$ part of a direction is nonzero, the derivative of $F_{\pi,H}$ as a function of $x$ is affine with surjective linear part, since $\pi$ is injective. If the $y$ part vanishes and the $x$ part is $a\ne 0$, the derivative is $P(a\pi(y))$, balanced as a function of $y$. Thus all members are bent. Their values at $x=0$ give $H$. If $\pi(y)\ne\pi'(y)$, the corresponding two functions of $x$ differ by a surjective linear map in their linear parts. Thus the family has exactly $(2^m)!\,2^{\ell\,2^m}$ distinct members. Changing inputs, outputs and adding affine terms gives an EA orbit of size at most the denominator. Section 1's Reed–Muller argument identifies these orbits with code classes, and DMT Corollary 14 identifies the code classes with addition-design classes. Finally, $(2^m)!\ge (2^{m-1})^{2^{m-1}}$ and the base-two logarithm of the denominator is $O(m^2)$ in the admissible range.


## Verification status

The results are proved above at the stated scope. They have informal mathematical proofs. Bibliographic checks compared the claims with the cited primary papers. The examples below are finite consistency checks of the exact identities.


| Example | Triples | Four-sets | Vanishing flats | Binary incidence rank |
|---|---:|---:|---:|---:|
| 2-variable quadratic | 4 | 1 | 0 | 0 |
| 4-variable field product | 560 | 1820 | 20 | 9 |
| 6-variable Polujan-Pott C^2_7 | 41664 | 635376 | 2352 | 55 |
| 6-variable Polujan-Pott C^3_13 | 41664 | 635376 | 1008 | 54 |

All listed triples and four-sets were enumerated. The checks independently formed the minimum supports, tested the incidence formulas against their counts, and row-reduced the vanishing-flat incidence vectors over the binary field. The six-variable inputs are taken from Table A.2 of Polujan and Pott.

The translation identity was also tested on all 331776 ordered pairs of vectors for three field and dimension examples, including a four-coordinate polynomial with all four cubic monomials present.
