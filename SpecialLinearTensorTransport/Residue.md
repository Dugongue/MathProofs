# Residual isometries for the pinned comparison

This is the semisimple calculation for [the pinned quotient lemma](Pinned.md). Let $k=\mathbb F_q$ have fixed characteristic $p$ and fixed size. Write
$$
 \bar R=R/J=\prod_i M_{n_i}(E_i)
$$
in explicit matrix coordinates, with the induced $k$-linear involution and an augmentation onto $k$. Fix the augmentation coordinate to one. For an invertible self-adjoint $D\in\bar R$ of augmentation one, we solve
$$
 b^*Db=1,\qquad \epsilon(b)=1. \tag{1}
$$
For the group $G$ obtained by taking $D=1$ we compute its order and a polynomial-size list of elements whose images generate the image of **every homomorphism**
$$
 G\longrightarrow A\times(k^\times)^h
$$
in which $A$ is an elementary abelian $p$-group and the last coordinates are products of powers of the norms $N_{E_i/k}(\det b_i)$. All calculations are deterministic polynomial time in the explicit input and output lengths. We need no generators of the large cyclic groups $E_i^\times$.

The augmentation singles out one fixed $k$ factor and contributes order one. The remaining factors split into orbits of size one or two under $*$. Multiply the orders and use the union of the lists extended by identities. When (1) is solvable all solutions are one solution times $G$ on the right.

**Use with a radical.** In odd characteristic these calculations apply to the full unitary group of augmentation one after also treating its congruence kernel. Indeed an arbitrary lift $y$ of any solution of (1) has error $a=y^*Dy-1\in J$ for the full self-adjoint $D$. Replacing $y$ by $y(1-a/2)$ squares the error ideal and preserves the residue and augmentation. Iteration gives an exact lift. For a homomorphism out of the full group, quotient its target by the image of the congruence kernel. The resulting map factors through $G$. Thus lifts of the list together with the kernel images suffice. The determinant coordinates are trivial on the kernel. For the additive coordinates the quotient is still elementary abelian. In characteristic two the residue calculation alone makes no assertion about surjectivity of the reduction map.

## 1. Field calculations

All degrees and field sizes below refer to the relevant matrix factor. Finding roots of split polynomials of bounded degree is deterministic in fixed characteristic. For example take the gcd with $X^{|E|}-X$ to isolate the distinct roots in $E$. Split these by the functions $\operatorname{Tr}_{E/\mathbb F_p}(aX)$ for a prime-field basis of coefficients $a$, taking gcds with each possible prime-field value. The trace pairing separates the roots, and modular powering keeps the degrees small. This also applies to an extension of degree two represented by an explicit quadratic polynomial.

For a prime $\ell\mid q-1$, construct an element of order $\ell^{v_\ell(|E|-1)}$ in $E^\times$. Start with any nontrivial $\ell$-th root of unity and repeatedly take $\ell$-th roots until reaching that order. Cyclicity ensures that every step before the last is possible and increases the order by exactly $\ell$. Its norm generates the $\ell$-part of $k^\times$ because the norm is the power $(|E|-1)/(q-1)$. There are only constantly many such primes and they are bounded for fixed $k$. In odd characteristic this procedure with $\ell=2$ also gives a nonsquare in any of the fields.

For a quadratic finite extension $E/F$, solve $N_{E/F}(x)=a$ for $a\in F^\times$. For square $a$ take a square root in $F$, covering all inputs in characteristic two. Otherwise the element of maximal two-power order in $E^\times$ has nonsquare norm. Divide $a$ by this norm and use a square root for the remainder. Only the prime two is needed even when $|F|$ is large.

## 2. Exchanged factors

An exchanged pair has an anti-isomorphism $\theta$ from its first matrix algebra to the second. For (1) choose $b_1=I$ and $b_2=\theta(D_1^{-1})$. The group is a copy of $\mathrm{GL}_n(E)$ via
$$
 g\longmapsto (g,\theta(g^{-1})).
$$
Write $Q=|E|$. The order is $\prod_{i=0}^{n-1}(Q^n-Q^i)$ by counting independent columns.

Include elementary additions on every ordered pair of distinct indices with parameters from a prime-field basis of $E$. Also include the matrices $\operatorname{diag}(t,1,\ldots,1)$ for the elements $t$ of maximal $\ell$-power order from Section 1 for $\ell\mid q-1$. Include their indicated partners throughout. Elementary additions generate $\mathrm{SL}_n(E)$ by row reduction. All diagonal elements have order prime to $p$ and contribute zero to any additive image. Their two norm determinants are reciprocal, since $\theta$ is transpose followed by a field identification and inner conjugation. The listed elements therefore suffice, also for $n=1$.

## 3. Fixed factors and change of form

On a fixed factor $M_n(E)$ solve the linear intertwining equations for $H$ such that
$$
 x^*=H^{-1}x^{\sigma t}H .
$$
Here $\sigma$ is the induced automorphism of $E$, with square one, and the superscript means entrywise application followed by transpose. After removing transpose and $\sigma$, the resulting automorphism is inner by matching the two systems of matrix units on the column space. Hence the equations have a one-dimensional solution space over $E$ whose nonzero members are invertible. The involution identity gives $H^{\sigma t}=cH$ with $c\,\sigma(c)=1$. When $\sigma\ne1$, scaling by a nonzero solution of $a=c\,\sigma(a)$ gives a Hermitian matrix. Such a solution exists by cyclicity since $a/\sigma(a)$ runs over the norm-one group. Find it by linear equations over the fixed field. For $\sigma=1$ the matrix is symmetric or skew-symmetric.

Equation (1) compares $H$ with $HD$ by $b^{\sigma t}HD b=H$. The two are nondegenerate and have the same symmetry sign. Reduce both to the standard forms described below and use the two basis changes to obtain $b$, rejecting if the types differ. Transport every listed standard isometry back to the original basis of $H$.

In odd characteristic a symmetric matrix diagonalizes by successively splitting off nonzero lengths, found among basis vectors and pair sums by polarization. Normalize entries to $1$ or to a single nonsquare $\nu$. Two copies of $\nu$ can be replaced by two ones since $x^2+y^2=\nu$ has a constructive solution. When $-1$ is a square, prescribe the two linear factors of $x^2+y^2$ to be $1,\nu$. Otherwise use the quadratic norm calculation of Section 1. The columns $(x,y),(-y,x)$ in the identity form then have Gram matrix $\nu I_2$. Thus the determinant square class decides equivalence.

For a Hermitian matrix, a vector of nonzero length exists constructively. If all basis lengths vanish, use a pair with nonzero pairing and vary one scalar in an additive basis to obtain nonzero trace. Normalize the length to one by Section 1 and continue on its orthogonal complement. For a nondegenerate alternating matrix split off successively pairs of vectors of pairing one. These reductions give unique standard forms in their respective dimensions. Symmetric nonalternating matrices in characteristic two are treated in Section 7.

## 4. Alternating factors

Write the form as $B$, the dimension as $2d$ and $Q=|E|$. The order of the symplectic group is
$$
 \prod_{j=1}^d(Q^{2j}-1)Q^{2j-1}.
$$
Indeed in dimension $2j$ choose a nonzero vector and then a partner pairing to one. Their perpendicular complement takes the rest of the symplectic basis.

The group is generated by the transvections
$$
 T_v(a)x=x+aB(x,v)v .
$$
To verify this, two nonzero vectors $x,y$ with $B(x,y)\ne0$ are matched by taking $v=y-x$ and $a=1/B(x,y)$. Otherwise pass through a vector outside the union of their perpendicular hyperplanes. Next fix the matched first vector $x$ and match its partners $y,y'$ of pairing one with $x$. Their difference is perpendicular to $x$, so the same formula fixes $x$ when $B(y,y')\ne0$. If this pairing vanishes pass through $y+x$, which pairs nontrivially with both. Induction on the complement proves generation.

For the required list **one fixed nonzero $v$** and a prime-field basis of parameters $a$ suffice when $d>0$. Indeed all nonzero vectors are conjugate, conjugating transvections transports $v$, and the parameter is additive. Every transvection has determinant one. In dimension zero the list is empty.

## 5. Symmetric factors in odd characteristic

Let the bilinear form be $B$. A reflection in a vector $w$ of nonzero length is
$$
 x\longmapsto x-2 B(x,w)w/B(w,w).
$$
It has order two and determinant $-1$. Reflections generate the orthogonal group. For two vectors $v,u$ of equal nonzero length, one of $v-u,v+u$ has nonzero length since the lengths sum to $4B(v,v)$. The first reflection where available matches $v$ to $u$. The second matches $v$ to $-u$, followed by reflection in $u$. Induct on the perpendicular complement of a matched basis vector. Thus every additive image vanishes and a single reflection suffices for all norm determinants.

Here is an order algorithm avoiding any type conventions. Set $Q=|E|$, and let $\eta$ be the quadratic character, extended by zero. For each successive diagonal tail $C$ of the standard Gram matrix, let $a$ be the first diagonal entry of that tail. Multiply the following counts for all nonempty tails.
$$
 \begin{array}{c|c}
 \dim C& \#\{x:x^t C x=a\}\\ \hline
 2j& Q^{2j-1}-\eta((-1)^j\det C)Q^{j-1}\\
 2j+1& Q^{2j}+\eta((-1)^j a\det C)Q^j
 \end{array}
$$
The product counts ordered bases with the specified Gram matrix, since every choice of first vector gives the same perpendicular type by reflections.

For the formula choose a nontrivial additive character $\psi$. Put $G_0=\sum_x\psi(x^2)=\sum_t\eta(t)\psi(t)$. For nonzero $b$ the sum $\sum_x\psi(bx^2)$ equals $\eta(b)G_0$. We have $G_0^2=\eta(-1)Q$ since conjugation multiplies $G_0$ by $\eta(-1)$ and its absolute square is $\sum_{x,y}\psi((x-y)(x+y))=Q$. Orthogonality gives the count in dimension $n$ as
$$
 Q^{n-1}+\frac{\eta(\det C)G_0^n}{Q}
 \sum_{b\ne0}\eta(b)^n\psi(-ba).
$$
The last sum is $-1$ for even $n$ and $\eta(-a)G_0$ for odd $n$, giving the displayed counts.

## 6. Hermitian factors

Write $E/F$ for the quadratic extension with fixed field $F$, put $Q=|F|$, and take $H=I$. In dimension $j$ the number of unit vectors is $Q^{2j-1}-(-1)^jQ^{j-1}$. Indeed each nontrivial additive character of $F$ summed over a single norm gives $1-(Q+1)=-Q$ by the sizes of the norm fibers. Character orthogonality at length one gives the formula. Counting successive orthonormal vectors gives order
$$
 \prod_{j=1}^n\big(Q^{2j-1}-(-1)^j Q^{j-1}\big).
$$

Each isometry has determinant of norm one to $F$, hence also to $k$. In odd characteristic its additive image is always zero. In characteristic two include the swap of the first two orthonormal vectors if $n\ge2$. This suffices by the following argument.

Use the Hermitian pairing $h$ linear in its second input. To match unit vectors $v,w$ first try $u=cw$ with $c$ of norm one such that $d=v-u$ has nonzero length. For $h(v,w)\ne0$ there are at most two excluded choices, since after multiplying the length equation by $c$ it is a nonzero quadratic in $c$. There are $Q+1>2$ choices. For zero pairing in odd characteristic the length is two. With $\alpha=h(d,v)$ one has $\alpha+\sigma(\alpha)=h(d,d)\ne0$. The map
$$
 z\longmapsto z-d\,h(d,z)/\alpha
$$
takes $v$ to $u$, fixes $d^\perp$ and scales $d$ by $-\sigma(\alpha)/\alpha$. This is an isometry of order dividing $Q+1$. Scaling $u$ to $w$ on its line uses another such element. In the remaining case of orthogonal vectors in characteristic two, interchange $v,w$ and fix their perpendicular complement. Such swaps are all conjugate by extension to orthonormal bases. Inducting on the perpendicular complement gives generation by the indicated kinds of elements. The line scalings have order prime to the characteristic, so only the listed swap can be needed.

## 7. Nonalternating symmetric factors in characteristic two

In fact the stabilization test of [Pinned, Section 3](Pinned.md) excludes every such fixed factor apart from the augmentation. Take any lift of the identity on that factor and zero on the other factors. Its augmentation is zero, so its adjoint times itself must be alternating in the algebra sense. Projecting back would give $I=x+x^*$, impossible since $H(x+x^*)$ has zero diagonal for symmetric $H$. For use independently of that test, here is the full residue calculation.

For a nondegenerate nonalternating symmetric form $B$, the function $l(x)=\sqrt{B(x,x)}$ is linear and nonzero. Compute the unique $\omega$ with $B(x,\omega)=l(x)$. It is fixed by all isometries. Also $l(\omega)=l(\omega)^2$.

If $l(\omega)=1$, its perpendicular complement is nondegenerate alternating. The group fixes $\omega$ and is exactly the symplectic group on that complement. This occurs in odd dimension.

If $l(\omega)=0$, choose $u$ with $B(u,\omega)=1$. Necessarily $B(u,u)=1$. The complement $W=\langle u,\omega\rangle^\perp$ is nondegenerate alternating of dimension $2d$, so the total dimension is even. Together these constructions give a standard basis in either parity. All isometries in the even case are
$$
 \omega\longmapsto\omega,\qquad
 u\longmapsto u+t+a\omega,\qquad
 v\longmapsto Sv+B(t,Sv)\omega\quad(v\in W),
$$
where $S\in\mathrm{Sp}(W)$, $t\in W$ and $a\in E$. This follows by preserving pairings with $\omega,u$ and then on $W$. Conversely these formulas preserve every pairing. Thus the order is $|E|^{2d+1}|\mathrm{Sp}(W)|$. Extend the symplectic list by fixing $u,\omega$. Add the elements with $S=1$ and parameters $(t,0)$ or $(0,a)$ from prime-field bases of $W,E$. These generate the kernel since its product on parameters adds the vectors and adds the scalars with the extra term $B(t,t')$. The determinant is one throughout.

All counts have polynomial bit length, being bounded by products of orders of general linear groups on the explicit matrix factors. No field enumeration beyond the fixed base field is used.
