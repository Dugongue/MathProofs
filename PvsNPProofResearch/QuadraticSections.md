# Affine witnesses for high-rank Boolean quadratic systems

Let \(Q\colon\mathbb F_2^n\to\mathbb F_2^r\) be given by explicit quadratic polynomials, evaluated as functions on bits. Put \(q(v)=Q(v)+Q(0)\) and write
\[
 B(u,v)=Q(u+v)+Q(u)+Q(v)+Q(0).
\]
This is a vector of alternating bilinear forms. For \(r\ge1\), let \(\rho\) be the minimum rank of the matrix of \(\lambda\cdot B\) over \(0\ne\lambda\in\mathbb F_2^r\). An affine section is an affine map \(\sigma:\mathbb F_2^r\to\mathbb F_2^n\) with \(Q(\sigma(y))=y\) for every \(y\).

**Theorem 1.** If \(\rho>2r(r-1)\), a deterministic polynomial-time algorithm constructs an affine section. It uses just linear algebra and bilinear evaluations. It receives the system itself, with no promise certificate or rank oracle. It always either outputs a verifiable affine section or exhibits a nonzero polar combination of rank at most \(2r(r-1)\).

**Theorem 2.** The sharp universal minimum polar rank guaranteeing surjectivity is \(2r\). For each \(r\ge2\) there exists a quadratic map with all nonzero polar ranks equal to \(2r-2\) whose image omits exactly one output. In contrast, for arbitrarily large \(r\), there are surjective maps of minimum polar rank at least \(r(r+1)/2-O(\sqrt r)\) that have no affine section. Thus the guaranteed rank for extracting an affine section has quadratic order in \(r\).

**Theorem 3.** A deterministic preprocessing algorithm extracts a subsystem of \(s\) quadratic constraints and a subspace \(K\) on whose cosets their values are fixed. On every coset, the remaining output coordinates admit a polynomial-time constructible affine section. Thus any output-fiber problem for the original map reduces to one \(s\)-equation system, with decision, witness construction and exact solution count for that *subsystem* in \(2^{\min(s,\operatorname{codim}K)}\operatorname{poly}(n,r)\) bit time. Decision and witness construction for the original system have this same bound.

**Theorem 4.** Exact fiber counting is \(\#\mathsf P\)-complete under one-call metric reductions even on explicitly guaranteed instances covered by Theorem 1 and with every fiber nonempty. Their output distributions can be exponentially close to uniform. The construction gives an affine witness for any requested output in polynomial time.

These results concern an explicitly stated subclass of quadratic encodings of SAT. The general equivalence of Boolean quadratic feasibility and SAT follows from the usual gate equations for Boolean circuits.

## A polynomial-time affine section

Maintain a basepoint \(a\) and vectors \(v_1,\dots,v_{i-1}\) such that \(B(v_j,v_k)=0\) for all existing vectors. The existing derivative columns are
\[
  c_j=q(v_j)+B(a,v_j).
\]
Maintain their linear independence. At the first step set \(a=0\) and take no vectors. Let \(C\) be the span of the columns and
\[
 W=\{w:B(w,v_j)=0,\ \ 1\le j<i\}.
\]
It is an explicitly computable linear space of codimension at most \(r(i-1)\). Compute \(B(u,v)\) for pairs of vectors from a linear basis of \(W\), and find one outside \(C\).

If none exists, bilinearity gives \(B(W,W)\subseteq C\). A nonzero linear functional \(\lambda\) vanishing on \(C\) then makes \(\lambda\cdot B\) vanish on \(W\times W\). Restricting a bilinear form to subspaces of codimensions \(h,k\) in the two slots loses at most \(h+k\) rank. Indeed a zero restricted matrix leaves only the omitted rows and columns to contribute to rank. More generally the original matrix differs from its padded restricted submatrix by a matrix supported on those rows and columns. Thus the exposed combination has rank at most \(2r(i-1)\). This is a checkable failure certificate for the rank promise.

Otherwise take \(v_i=v\). The new vector is isotropic with the old ones and cannot be in their span, since \(B(u,v)\notin C\) and \(u\in W\). Leave \(a\) unchanged or replace it by \(a+u\). The old columns are fixed by this choice, while the two candidate values of the new column differ by \(B(u,v)\notin C\), so at least one candidate extends the independent list. Choose it by a span test. After \(r\) steps put \(V=\operatorname{span}(v_1,\dots,v_r)\). The polar form vanishes on \(V\times V\), hence \(Q\) on \(a+V\) is affine and its linear matrix has the independent columns \(c_j\). Its inverse on this affine \(r\)-plane is the required affine section. Nullspace and span computations, scanning basis pairs, and the final inversion are polynomial in the explicit quadratic-system size. The certificate can also be checked directly by testing pairwise polar vanishing and independence of the derivative columns.

## Sharp distinction between existence and affine extraction

For a single Boolean quadratic \(P\) of polar rank \(d\), write \(\beta(P)=\mathbb E_x(-1)^{P(x)}\). Squaring this sum, and substituting \(x+v\) for the second summation variable, gives
\[
 |\beta(P)|^2
 =\mathbb E_v (-1)^{P(v)+P(0)}\,\mathbb E_x(-1)^{B_P(x,v)}.
\]
The inner sum vanishes off the radical of \(B_P\), so \(|\beta(P)|\le2^{-d/2}\). Fourier inversion therefore gives
\[
 \Pr[Q(x)=y]\ \ge\
 2^{-r}\big(1-(2^r-1)2^{-\rho/2}\big).
\]
This is positive if \(\rho\ge2r\). The rank-bias argument and the Fourier expansion are standard quadratic equidistribution methods. [Green and Tao, *The distribution of polynomials over finite fields*](https://arxiv.org/abs/0711.3191)

For sharpness, use variables \(a_i,b_i,d_i\) for \(1\le i<r\), and variables \(c_{ij}=c_{ji}\) indexed by \(1\le i<j<r\). Set
\[
 Q_i=d_i(a_i+1)+b_i+\sum_{j\ne i,\ j<r}c_{ij}a_j \quad (i<r),
 \qquad Q_r=\sum_{i<r}b_i a_i.
\]
Then \((a,1)\cdot Q=0\). The terms containing \(d_i\) cancel because \(a_i(a_i+1)=0\) on bits, the mixed \(c\)-terms occur twice, and the \(b\)-terms cancel against the last coordinate. In particular the output \(e_r\) is absent. Conversely, any output \((w,t)\ne(0,1)\) permits an \(a\) with \(a\cdot w=t\). Set \(b=w\) and the remaining variables to zero to attain that output.

The polar matrix of any combination \(\lambda\cdot Q\) is bipartite between the \(a\)-variables and the remaining variables. Its rank is twice the rank of the rectangular block. In that block the coefficients of \(d_i,b_i,c_{ij}\) against an \(a\)-direction \(x\) are
\[
 \lambda_i x_i,\qquad \lambda_r x_i,\qquad \lambda_i x_j+\lambda_j x_i.
\]
If \(\lambda_r=1\), the \(b_i\) test detects any \(x\ne0\). Otherwise \((\lambda_1,\dots,\lambda_{r-1})\ne0\). A shared nonzero position of \(\lambda\) and \(x\) is detected by a \(d_i\). If the nonzero supports are disjoint, take one index in each support and use the corresponding \(c_{ij}\). Thus the rectangular block has full rank \(r-1\). For \(r=1\) a constant map supplies the rank-zero failure. All polar ranks are even, which gives the stated exact threshold.

The need for a higher rank for affine sections follows by counting. Take \(r\) independent uniformly random alternating matrices on \(n\) coordinates. For any fixed \(r\)-dimensional subspace, the probability that all forms vanish on that subspace is \(2^{-r\binom r2}\). The number of \(r\)-dimensional subspaces of \(\mathbb F_2^n\) is less than \(4\cdot2^{r(n-r)}\). Indeed the product formula bounds the ratio by \(\prod_{j\ge1}(1-2^{-j})^{-1}<4\): the first three factors give reciprocal \(64/21\), and the product of all the remaining factors is at least \(1-\sum_{j\ge4}2^{-j}=7/8\). So the chance of a simultaneous isotropic \(r\)-plane is less than
\[
 4\cdot 2^{r(n-r)-r\binom r2}.
\]
For every fixed nonzero combination, its matrix is uniformly random alternating. For a fixed \(k\)-plane in the radical, all its \(\binom{k}{2}\) internal entries and \(k(n-k)\) cross entries must vanish, in a basis adapted to the plane. Union bounds over planes and combinations show that the chance of *some* nonzero combination with radical dimension at least \(k\) is less than \(4\cdot2^{r-\binom{k}{2}}\). Take
\[
 n=\frac{r(r+1)}2-4,\qquad k=\lceil 2\sqrt r\rceil+2.
\]
For all sufficiently large \(r\) the two bad-event bounds sum to less than one, and \(n-k+1\ge2r\). Any resulting map is surjective, with \(\rho\ge n-k+1\). An affine section would give an affine \(r\)-plane on which \(Q\) is affine, so its direction would be simultaneously isotropic, excluded by construction. This proves the claimed gap.

## Separating a tractable subsystem by preprocessing

Transform the equations by an invertible linear change of output coordinates. Maintain peeled output rows \(L\) and remaining output rows \(R\) with \(h=\dim R\). Define \(K\) to be the set of \(v\) satisfying both \(B_L(v,w)=0\) for every \(w\) and \(q_L(v)=0\). On the common radical of \(B_L\), \(q_L\) is linear. Thus \(K\) is a computable subspace and \(L\) is invariant on all its cosets.

Inside \(K\), attempt to construct polar pairs \((u_i,v_i)\) with independent \(w_i=B_R(u_i,v_i)\). Require \(B_R(v_i,v_j)=0\) and both \(B_R(u_i,v_j)=B_R(u_j,v_i)=0\) for \(j<i\). To preserve these conditions, search for \(u_i\) in the common polar annihilator \(U_i\) of the old \(v_j\)'s, and \(v_i\) in the common annihilator \(V_i\) of the old \(u_j\)'s and \(v_j\)'s. Both annihilators are taken in \(K\). Scanning pairs of basis vectors finds a pair with output outside the old span whenever one exists. If it fails, select a nonzero combination of the \(R\)-coordinates annihilating that span. The corresponding bilinear form vanishes on \(U_i\times V_i\), and has rank at most \(3h(i-1)\) on \(K\). Move that combination to \(L\) by an invertible change of coordinates on \(R\), recompute \(K\), and restart the search. There are at most \(r\) failures. If all restrictions of nonzero remaining polar combinations to the current \(K\) have rank \(>3h(h-1)\), this round must succeed.

When all \(h\) pairs have been constructed, fix any coset \(x_0+K\). At baseline \(x_0+\sum_i t_i u_i\), the derivative columns along \(v_i\) are
\[
 q_R(v_i)+B_R(x_0,v_i)+t_iw_i.
\]
Use the \(w_i\) as an output basis. A choice of \(t_i\) changes only the \(i\)-th diagonal entry of this square matrix. Choosing the diagonal entries inductively makes every pivot nonzero: after pivoting in row one each still adjustable diagonal entry is shifted by a known value and all other remaining entries are fixed, so one makes the next pivot one. Then \(R\) is bijective affine on the translated span of the \(v_i\)'s, within the same coset of \(K\). The construction depends on the coset representative but the fact of surjectivity on the coset is uniform.

Now \(Q(x)=(y_L,y_R)\) is soluble if and only if \(L(x)=y_L\) is soluble. One option enumerates the \(2^{\operatorname{codim}K}\) cosets of \(K\) and checks their \(L\)-values. A second option uses character orthogonality to count roots of \(L\) via \(2^s\) quadratic sign sums. Each sign sum is evaluated by repeatedly removing a mixed pair \(x,y\): for \(P=xy+xA+yB+C\), the sum over \(x,y\) is \(2(-1)^{C+AB}\). An affine remainder has sign sum zero unless constant. Self-reduction with this count finds a witness for \(L\). Use the faster option, then complete on its coset using the section. The preprocessing and its output certificate use only linear algebra in the quadratic coefficients. There is no promise that the method peels few rows on every input.

## Hardness carried by the small bias of an explicit quadratic mask

Let \(Q(x)\) be an arbitrary \(r\)-equation Boolean quadratic map, with \(N\) variables, and let \(C_y(Q)=|\{x:Q(x)=y\}|\). This count is \(\#\mathsf P\)-complete, because each gate variable of a Boolean circuit can be enforced by a linear or quadratic equation and is uniquely fixed given the free inputs. The final output constraint can be linear.

Take \(t\) a power of two at least \(\max(1,r^2)\), set \(F=\mathbb F_{2^t}\), and choose a coordinate projection \(\pi:F\to\mathbb F_2^r\). Use
\[
 Q'(x,u,v)=Q(x)+\pi(uv)\qquad(u,v\in F).
\]
Given \(u\ne0\), multiplication by \(u\) permutes \(F\), and precisely \(2^{t-r}\) values of \(v\) give each output after projection. When \(u=0\), all \(2^t\) choices give zero. Hence
\[
 C_y(Q')=2^N(2^t-1)2^{t-r}+2^t C_y(Q).
\]
This is a one-call metric reduction. The integer subtraction and division are exact, and all operands have polynomial bit size. The law of \(Q'\) on independent uniform coordinates is the convex combination of the uniform output law with weight \(1-2^{-t}\) and the law of \(Q\) with weight \(2^{-t}\). In particular it differs from uniform by at most \(2^{-t}\) in total variation. Yet its exact count retains all of \(C_y(Q)\).

For any nonzero \(\lambda\), the functional \(\ell=\lambda\cdot\pi\) on \(F\) is nonzero. The bilinear form \((u,v)\mapsto\ell(uv)\) has full rank \(t\), since multiplication by every nonzero \(u\) is a permutation. The polar part on the two field copies therefore has rank \(2t>2r(r-1)\), independently of the original \(Q\). All high-rank promises used by Theorem 1 hold. There is even an explicit affine section obtained by fixing \(x\), taking \(u=1\), and lifting \(y+Q(x)\) through the coordinate projection.

The field and its multiplication table on the binary basis can be built in deterministic polynomial time for these \(t\). Start from \(\mathbb F_2\) and repeatedly double the dimension, adjoining a root of \(Z^2+Z+a\) with absolute trace \(1\) for \(a\) in the previous field. The trace is a nonzero linear map because its displayed polynomial has degree less than the field size and is nonzero. Test basis elements to find one of trace \(1\). The image of \(z\mapsto z^2+z\) is the trace-zero hyperplane, by its two-element kernel and translation invariance of trace under squaring. The quadratic extension is consequently irreducible. Computing a multiplication table in the doubled basis from the smaller table uses a polynomial number of bit operations in the new dimension. This yields an explicit polynomial-sized list of the binary coefficients of \(\pi(uv)\).

## Scope and next conjectures

The classical reductions yield quadratic systems for all of SAT. They need not have large minimum polar rank or a small peeled subsystem. These results prove unconditional decision and witness guarantees in the stated tractable regimes and a one-call reduction from arbitrary quadratic counting to exact counting at arbitrarily high rank. They leave the uniform complexity of unrestricted SAT open. [Williams, *Beating brute force for systems of polynomial equations over finite fields*](https://people.csail.mit.edu/rrw/polyEqSoda2017Submit.pdf) · [Bouillaguet et al., *On the complexity of solving quadratic Boolean systems*](https://arxiv.org/abs/1112.6263)

1. **Witnesses at the sharp existence threshold.** There is a deterministic polynomial-time algorithm for producing a preimage of any specified output of a Boolean quadratic map promised to have \(\rho\ge2r\). It may use a nonlinear choice of witness. The preceding theorems separate the existence and affine-certificate thresholds, leaving this explicit search problem.
2. **Affine threshold leading constant.** Define \(R(r)\) to be the least even rank threshold guaranteeing an affine section for all Boolean quadratic maps with \(r\) outputs, regardless of source dimension. Conjecturally \(R(r)=(1/2+o(1))r^2\). The proved bounds have leading constants \(1/2\) and \(2\). Finite nonsection examples and asymptotically stronger constructions test this statement.
3. **Finding a decomposition in time singly exponential in the core size.** Suppose some subspace of the space of output linear functionals has dimension \(s\le k\) and common invariant space \(K\) of codimension at most \(k\). Set \(h=r-s\). Assume that either \(h=0\) or every nonzero residual output combination has polar rank greater than \(3h(h-1)\) on \(K\). The restricted polar form is independent of the choice of representative modulo the chosen subspace. Conjecture that a uniform deterministic algorithm finds a decomposition with core dimension and invariant-space codimension both \(O(k)\), together with a verifiable uniform completion certificate, in \(2^{O(k)}\operatorname{poly}(n,r)\) time. The preprocessing proof supplies a computable decomposition. The quality bound relative to the best available core is open.

The proofs above are written arguments. The exact replay controls check a deterministic affine solver, the sharp surjectivity examples, adaptive peeling, and the one-call counting identity.
