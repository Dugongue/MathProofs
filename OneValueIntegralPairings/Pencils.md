# Two integral bilinear observations on two-dimensional factors

Fix a bilinear map from two integral lattices to a rank-two output lattice. Each edge of an input bipartite graph prescribes the entire output of its two vertex variables under the fixed map. Labels are signed integers in binary. Parallel observations on the same pair can first be merged or rejected for inconsistency.

**Theorem 1.** If each input lattice has rank at most two after quotienting by its common radical, every feasible instance has an ordinary integral vertex witness of polynomial bit length. In particular the problem is in NP. For two linearly independent output forms with singular pencil, or with regular pencil whose determinant binary quadratic has a repeated root, the decision problem is in deterministic polynomial time. The latter assertion allows arbitrary finite-index input lattices. Split pencils giving independent coordinate lattices are also in P, as are field pencils on fractional ideals of a fixed principal ideal ring of algebraic integers.

For dependent output forms, project to the primitive generator of the saturated output line, checking that every label lies on it, and use the scalar theorem. The zero map can be tested directly. Common radicals are saturated kernels, so their free quotient admits a fixed integral section. It suffices to handle independent forms. A source of rank one gives scalar times vector as below. All changes of coordinates below are fixed with the pairing. Thus applying fixed denominators or translating witness coordinates back into an integral lattice basis changes bit length by at most a constant per vertex.

## Rational normal form including the input lattices

Write the two independent matrices as a pencil. If every member is singular, each basis slice is rank one, say \(a b^t\) and \(c d^t\). The coefficient of \(s t\) in their determinant polynomial is \(\det[a,c]\det[b,d]\). Thus the two forms share a left or a right factor. Quotienting radicals gives scalar times a vector with an invertible output change. In bases of the actual scalar and vector lattices the map is ordinary scalar multiplication into a fixed rank-two output sublattice. Translate labels to that basis after testing membership. Discard vertices touching only zero labels by assigning zero. A zero edge between remaining vertices is impossible. At each vector vertex its incident nonzero labels must be collinear. Take their primitive integral direction and write that vertex as an unknown integer times its primitive direction. The resulting nonzero integer scalar products are rank-one completion. For completeness, propagate from a left root over a spanning tree as \(x_i=s_i\theta,\ y_j=t_j/\theta\), starting with \(s_{\rm root}=1\), and test all edges. Integrality requires \(\theta\in A=\bigcap s_i^{-1}\mathbb Z\) and \(1/\theta\in B=\bigcap t_j^{-1}\mathbb Z\). For fractional ideals of \(\mathbb Z\), this is equivalent to \(B^{-1}\subseteq A\), witnessed by a generator of \(A\). These operations use gcd and rational arithmetic of polynomial bit length.

Otherwise a rational linear combination \(M\) is invertible. Take an independent linear combination \(N\), and put \(T=M^{-1}N\). Its minimal polynomial has degree two since it is nonscalar. Choose a cyclic vector to identify the right plane with \(K=\mathbb Q[T]\); here \(T\) acts by multiplication by \(t\). Fix a rational functional \(\ell\) extracting the coefficient of \(t\) in the basis \(1,t\). The form \(\ell(xy)\) has Gram matrix with first row \((0,1)\) and second row \((1,*)\), so is nondegenerate. Every left covector \(u^tM\) now has the form \(\ell(x\,\cdot)\), uniquely in \(x\). The two outputs are \(\ell(xy),\ell(txy)\), an invertible rational observation of the single element \(xy\). The input lattices become fixed full lattices \(L,P\) in \(K\), independently. Choose fixed integer dilations on the two input sides and their product on the labels so that \(L,P\) are contained in the integral coordinate ring used in each case. Nonintegral transformed labels can be rejected. The three possibilities for \(K\) are a quadratic field, the split algebra \(\mathbb Q^2\), and the dual numbers \(\mathbb Q[\epsilon]/(\epsilon^2)\).

## Reduced algebras

For a field use its ring of integers \(O\). Every nonzero-product component has the tree parametrization \(x_i=s_i\theta,\ y_j=t_j/\theta\) in \(K\), and zero edges are handled as in the singular case. Products and quotients along a simple tree path have polynomial bit length. Indeed one may multiply the numerator and denominator factors separately, whose coordinate lengths are bounded by the sum of their individual lengths plus a constant per multiplication in the fixed algebra. Using conjugation and norm then gives the quotient. Choose an integer \(m>0\) with \(mO\subseteq L,P\subseteq O\). Units congruent to one modulo \(mO\) and their inverses preserve both lattices. For imaginary quadratic \(K\), \(|\theta|^2=|N\theta|\). For real quadratic \(K\), some fixed unit in this congruence subgroup has absolute value greater than one at the first embedding. This follows by raising an infinite-order unit to a multiple of the order of its image in the finite unit group modulo \(mO\). Multiplying all left variables by a power of the unit and all right variables by the inverse power allows both absolute embeddings of \(\theta\) to be bounded above by a fixed constant times \(\sqrt{|N\theta|}\). The norm of \(\theta\) is a nonzero integer dividing the norm of any incident edge label at the root. Consequently \(\theta\) and \(1/\theta\) both have polynomial-bit coordinates. The tree parametrization bounds all other vertex coordinates. This proves the witness theorem for arbitrary input lattices. [Dirichlet's unit theorem, Lecture 15](https://math.mit.edu/classes/18.785/2017fa/LectureNotes15.pdf)

If \(O\) is a PID and \(L,P\) are fractional \(O\)-ideals, there is a deterministic polynomial-time decision. Put \(A=\bigcap_i s_i^{-1}L\) and \(B=\bigcap_j t_j^{-1}P\). The exact criterion is \(B^{-1}\subseteq A\), because a generator of \(A\) meets both inclusions \(B^{-1}\subseteq(\theta)\subseteq A\). The decision procedure needs no generator. All fractional ideals are fixed-dimensional rational lattices. Intersection, inverse \(\{z:zB\subseteq O\}\), and containment use linear equations, Hermite normal form, and rational arithmetic in polynomial bit time. For a nonprincipal maximal order an exact criterion is the same interval containing a principal fractional ideal. For lattice inputs outside the ideal case the preceding witness theorem still applies.

For the split algebra take both lattices inside \(\mathbb Z^2\) and choose \(m\mathbb Z^2\) in their intersection. Starting with a solution, in each coordinate of each vertex that touches a nonzero label in that coordinate its value divides that nonzero integer. Every other coordinate is only constrained by zero products. Keep zero values zero and replace each other such value by a nonzero integer of absolute value at most \(m\) in its residue class modulo \(m\). This preserves lattice membership, every nonzero product and every zero product, and certifies the polynomial bit bound. If both lattices are coordinate products, rescale the coordinates and perform two independent scalar rank-one tests. This gives deterministic polynomial time for this subfamily.

## A deterministic polynomial-time algorithm for all dual-number lattices

Write an element as \(x+x'\epsilon\). The product formula is
\[
(x+x'\epsilon)(y+y'\epsilon)=xy+(xy'+x'y)\epsilon.
\]
A nonzero element is *regular* if \(x\ne0\) and *pure* if \(x=0\). In either case call its first nonzero coefficient its leading coefficient. Each fixed source lattice in \(\mathbb Z[\epsilon]\) has the form
\[
\{d k+(h k+f l)\epsilon:k,l\in\mathbb Z\}, \qquad d,f>0.
\]
The integers \(d,h,f\) are allowed to differ between the two sides.

1. Remove all vertices touching only zero labels, assigning them zero. A zero edge between two remaining vertices forces both pure. A nonzero regular label forces both endpoints regular; a nonzero pure label requires exactly one pure endpoint. These conditions have at most two orientations on each connected component of nonzero edges. Propagate the parity conditions and forced types. The only intercomponent zero-edge constraints are the unary requirements already recorded. Check each possible orientation independently on its own component.

2. Write \(z_v\) for the leading coefficient at each vertex. On every nonzero edge \(z_u z_v\) equals the leading label coefficient. Use rank-one tree propagation and check every edge, getting
\[
z_v=a_v\theta^{\sigma_v}, \qquad \sigma_v=1\ \text{on the left},\quad \sigma_v=-1\ \text{on the right}.
\]
The \(a_v\) are fixed nonzero rationals for this orientation. A regular vertex requires \(z_v\in d_v\mathbb Z\); a pure vertex requires \(z_v\in f_v\mathbb Z\). The sign of \(\theta\) is immaterial, so take it positive. Denote the required divisor by \(D_v\).

3. At regular vertices put \(r_v=x'_v/z_v\). On edges with regular label \(a+b\epsilon\) the remaining equation is \(r_u+r_v=b/a\). In each connected component of regular edges, including any isolated regular vertex, additively propagate to get \(r_v=\sigma_v H+q_v\), rejecting inconsistent cycles. There is one independent rational \(H\) for each such component. Lattice membership at \(v\) says
\[
H\in C_v+(f_v/z_v)\mathbb Z,\qquad C_v=\sigma_v(h_v/d_v-q_v).
\]
Product equations at pure edges impose no further restriction. Given \(\theta\), existence of \(H\) is equivalent to pairwise intersection of these cosets, by clearing denominators in the generalized Chinese remainder theorem. For vertices \(v,w\) in the same regular component with \(\delta=C_v-C_w\ne0\), this is exactly
\[
v_p(\delta)\ \ge\ \min\{v_p(f_v)-v_p(z_v),\ v_p(f_w)-v_p(z_w)\}\quad\text{for every prime }p.
\]
A zero difference is automatic.

4. Thus at each prime, with unknown integer \(k=v_p(\theta)\), impose the single inequalities
\[
v_p(a_v)+\sigma_vk\ge v_p(D_v)
\]
and the pair clauses
\[
v_p(a_v)+\sigma_vk\ge v_p(f_v)-v_p(\delta)
\quad\text{or}\quad
v_p(a_w)+\sigma_wk\ge v_p(f_w)-v_p(\delta).
\]
All required valuations occur on fixed rational data now available in polynomial bit length. To test all primes without factoring, compute a coprime base for the numerators and denominators of all their nonzero absolute values. These are pairwise coprime integers \(b>1\) such that every input rational has a representation by signed powers of the \(b\)'s. Polynomial-time coprime base algorithms are known. For each \(b\) form the same displayed clauses using signed exponents at \(b\) in place of valuations. Test these one-variable inequalities at all their endpoints and at zero. At least one left vertex and one right vertex give a lower and an upper bound on each nonzero-edge component. Each resulting feasible set on the real line is a bounded finite union of closed intervals with integral endpoints from the displayed inequalities. If \(p\mid b\), the original real feasible intervals are obtained by multiplying these intervals by \(v_p(b)>0\). Hence if any solution at \(p\) exists, an exponent solution at \(b\) exists at an integer endpoint. Conversely, accepted integers \(k_b\) realize all the prime constraints simultaneously by taking \(\theta=\prod_b b^{k_b}\); at primes outside the base all valuations vanish and zero works. Pairwise CRT now supplies all needed rational \(H\)'s. The number of vertices, pairs, bases and endpoints is polynomial, and all arithmetic so far has polynomial bit complexity. [Bernstein, *Factoring into coprimes in essentially linear time*](https://cr.yp.to/lineartime/dcba-20040404.pdf)

This procedure also gives polynomial-bit original coordinates. The selected exponents have absolute values bounded by sums of bit lengths of the rational input to the valuation tests. Their product of powers has polynomial bit length, as do the resulting \(z_v\). After clearing denominators in each system for \(H\), ordinary constructive CRT yields a representative bounded in bit length by the total bit lengths of the coset data. Reconstruction of all coefficients finishes the proof.

## Quadratic-field decision with an integer-factorization oracle

**Theorem 2.** In every quadratic-field pencil, even with arbitrary full source lattices, decision reduces in deterministic polynomial time to factoring rational integers. In particular it belongs to both NP and coNP. This refines the preceding field witness bound.

Keep \(mO\subseteq L,P\subseteq O\) and the parametrization on one connected nonzero component. The necessary and sufficient local conditions away from primes dividing \(m\) are integrality of all \(s_i\theta,t_j/\theta\). At a prime ideal \(\mathfrak p\) these bound \(k_{\mathfrak p}=v_{\mathfrak p}(\theta)\) by
\[
\max_i -v_{\mathfrak p}(s_i)\le k_{\mathfrak p}\le \min_j v_{\mathfrak p}(t_j).
\]
Use these bounds also at primes dividing \(m\), rejecting empty intervals. The nontrivial intervals and local data are available in polynomial time after factoring rational denominators and absolute norms of numerator elements, with the fixed primes of \(m\) included. To factor primes in the fixed quadratic field use the quadratic formula on its fixed quadratic integral basis polynomial for primes away from twice the discriminant. Square roots of the *fixed* discriminant modulo a varying prime are deterministically computable in polynomial bit time by Schoof; the exceptional primes are fixed. Valuations then follow by ideal membership in successive powers after denominators are cleared. Exponents and the total number of primes are polynomially bounded by input bit length. [Schoof, *Elliptic curves over finite fields and the computation of square roots mod p*](https://doi.org/10.1090/S0025-5718-1985-0777280-6)

Enumerate all valuation choices at the fixed set of bad prime ideals \(\mathfrak p\mid m\), hence polynomially many tuples. For each bad prime fix a global element \(\pi_{\mathfrak p}\) of valuation one there and zero at the other bad primes, available by CRT. Form
\[
\theta_0=u\prod_{\mathfrak p\mid m}\pi_{\mathfrak p}^{k_{\mathfrak p}},
\]
where \(u\) ranges over fixed lifts of the unit group of \(O/mO\) (use \(u=1\) for \(m=1\)). Every possible \(\theta\) with the chosen bad valuations satisfies \(\theta/\theta_0\equiv1\) locally modulo \(mO\) at all bad primes for some \(u\). Conversely such a quotient preserves all residues modulo \(mO\) of \(s_i\theta_0,t_j/\theta_0\) there, since these are locally integral by the valuation bounds. Test the full joint residues against the images of \(L\) and \(P\) in \(O/mO\). These reductions are effective with polynomial bit length: each element integral at all primes over a bad rational prime has rational integral-basis coordinates with reduced denominators prime to that prime. Chinese remaindering the joint residues retains possible coupling of prime-ideal components in the additive lattices.

For every surviving \(\theta_0\), compute the ray class modulo \(mO\), without infinite places, of the fractional ideal
\[
J_0=(\theta_0)^{-1}\prod_{\mathfrak p\mid m}\mathfrak p^{k_{\mathfrak p}}.
\]
It is prime to the modulus. For each good prime \(\mathfrak q\), multiply the current set of attainable classes by the powers of \([\mathfrak q]\) in its exponent interval. Primes outside the finite list have the single exponent zero. This is dynamic programming in a fixed finite group. The identity is reachable precisely when the resulting ideal \(J_0\prod\mathfrak q^{k_{\mathfrak q}}\) has a generator \(w\equiv1\) at the bad primes modulo \(mO\), by the definition of the ray class group. Then \(\theta=\theta_0w\) has all required valuations and satisfies the lattice constraints. Any solution supplies such a class choice. [Sutherland, ray class groups, Lecture 21](https://ocw.mit.edu/courses/18-785-number-theory-i-fall-2021/mit18_785f21_lec21.pdf)

Here computation of the class of an input ideal prime to \(mO\) has polynomial bit complexity with \(K,m\) fixed. Precompute one ideal for every class and the constant group table. For each representative divide the input ideal by it, obtaining \(J\), and test for a generator congruent to one modulo \(mO\) at the bad primes. In the imaginary quadratic case a generator has archimedean size \(\sqrt{NJ}\); in the real case a power of a fixed infinite-order unit congruent to one modulo \(mO\) balances the two embeddings within a fixed factor of \(\sqrt{NJ}\), as above. In a fixed rational coordinate basis it therefore suffices to enumerate \(z\in J\) with \(\|z\|_2\le C\sqrt{NJ}\) for a fixed effectively chosen \(C\). Every nonzero \(z\in J\) satisfies \(|N z|\ge NJ\), since \((z)J^{-1}\) is integral. The coefficient Euclidean norm is at least \(c\sqrt{NJ}\) for a fixed \(c>0\), by boundedness of the quadratic norm form on the unit circle. The enumeration is polynomial time: Gauss-reduce a rational planar basis of \(J\). The first vector is shortest and the absolute perpendicular height of the second is at least \(\sqrt3/2\) times this shortest length. The coefficient of the second vector in a candidate is therefore absolutely bounded by a fixed constant; the bounded projection of a reduced second vector on the first likewise bounds the first coefficient. Test this fixed list by ideal equality and residue. Matrix sizes and all ideal arithmetic stay polynomial in bit length by rational lattice arithmetic in dimension two. This construction proves the claimed ray-class complexity without treating principal-generator computation in varying fields as a unit-cost operation.

Finally, any polynomial-time run with the integer-factorization oracle can be certified for either answer by supplying the prime factorizations used, testing primality in polynomial time and multiplying back. All queries above have polynomial bit length and the certificates can be checked by replaying the deterministic computation.

## Scope

The input graph is arbitrary. The exact labels, both input lattices and integral congruences are retained throughout. The theorem concerns one evaluation per equation with the pair of outputs simultaneously prescribed. It supplies an NP upper bound for every two-by-two integral pencil and stronger deterministic algorithms in the stated families. The coupled split case has the NP upper bound. The general quadratic-field case has the stronger factorization reduction, with no matching lower bound claimed. The proofs are written mathematical arguments.
