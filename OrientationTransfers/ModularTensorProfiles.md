# What modular linear homomorphism counts retain about a tensor

*Research note with informal proofs*

For trilinear forms over $\mathbb F_q$ let $h(S,T)$ count triples of linear maps from the three source spaces to the three target spaces pulling $T$ back to $S$. All maps are allowed, including singular maps and maps between different dimensions. Allow zero-dimensional spaces. The profile consists of these counts for every finite source $S$.

## 1. Exact and prime-modulus profiles

Exact integer profiles distinguish ordinary tensor orbits. For each prime $\ell$ the profile modulo $\ell$ distinguishes precisely the ordinary isomorphism types remaining after the following reduction. Whenever the target has a nonidentity automorphism of order $\ell$, restrict it to the three fixed subspaces of this automorphism. Repeat until no such automorphism remains. The terminal isomorphism type is independent of choices. This parallels the modular graph homomorphism method of [Faben and Jerrum](https://arxiv.org/abs/1309.4033).

Indeed the order-$\ell$ action by postcomposition on triples of maps fixes exactly those landing in the three fixed subspaces. All other orbits have size $\ell$. The total dimension strictly decreases. For any source, partition maps by their three exact kernels. Each kernel must be contained in the corresponding contraction kernel of $S$. The number with a specified kernel triple is the number of injective triples from the corresponding quotient form. Subtracting the terms for nonzero kernel triples recursively therefore recovers the injective profile, with no division, over integers or modulo any modulus.

At a terminal target $T$ the injective count from itself is its automorphism order, nonzero modulo $\ell$ by Cauchy's theorem. Thus two terminal targets with equal profiles modulo $\ell$ inject into one another, giving equal dimensions mode by mode and an isomorphism. This proves the assertion and uniqueness. For integers the same argument needs no reduction. This proof is a characterization, not an efficient method for finding an order-$\ell$ automorphism.

A sharp degeneracy follows immediately. For every prime $\ell\mid q-1$, the entire profile modulo $\ell$ is identical for **all** targets. Scale the first two modes reciprocally by a nontrivial element of order $\ell$. Only the third mode survives, with zero form. Scale that remaining space as well. In fact modulo $q-1$ the count is one for the zero source form and zero otherwise: among triples with a nonzero first or second map the reciprocal scaling action is free, and the remainder consists of all third maps for a zero form.

## 2. Two opposite congruences on one construction

Let $T_C$ be the seven-position encoding from *A decision reduction through tensors with exponentially large symmetry degree*. For this proof its only needed feature is the displayed form
$$
 T_C=T_0+\sum_{i=1}^3 a_{i+2}B(v_i,v_{i+1})
$$
in cyclic order. Here $T_0$ uses the nonsymplectic spaces, $a_i$ is an anchor coordinate there and $v_i$ belongs to a separate copy of a common symplectic space of dimension $2d$. Let $n>0$ be the sum of source dimensions and put $r=\min(n-1,d)$. Then
$$
 \begin{aligned}
 h(S,T_C)&\equiv0\pmod{q^{2d+dr-\binom r2}},\\
 h(S,T_C)&\equiv h(S,T_0)\pmod{q^{2d}-1}.
 \end{aligned}
$$
Both statements hold for arbitrarily large sources. For $n=1$ the first modulus $q^{2d}$ is a uniform lower bound on divisibility. For $n>d$ its exponent reaches $2d+d(d+1)/2$.

For the second congruence act by the common symplectic group. Triples with zero symplectic coordinates give exactly the smaller count. In any other orbit select the first nonzero vector of the symplectic outputs on a fixed ordered source basis. Projection to it is equivariant and surjective onto the $q^{2d}-1$ nonzero vectors, by extension to symplectic bases. All fibers are equal, proving the congruence.

For the first congruence fix all outputs except the $n$ symplectic vectors. If the three pulled-back anchors vanish, there are zero or $q^{2dn}$ completions, sufficient for the bound. Otherwise simultaneously replace every symplectic output $v$ by $v+a u$, using its anchor value $a$ and a common arbitrary $u$. The linear cross terms cancel in pairs by alternation and $B(u,u)=0$. Exactly one choice kills a chosen vector with nonzero anchor. This extracts a free factor $q^{2d}$. The remaining constraints depend only on the alternating Gram matrix of $n-1$ vectors. Sum the following divisibility lemma over all acceptable matrices.

## 3. Gram matrix divisibility

For $h$ vectors in symplectic dimension $2d$ the number $N(d,h,M)$ realizing any fixed alternating matrix $M$ is divisible by
$$
 q^{dr-\binom r2},\qquad r=\min(h,d).
$$
When $h\le d$, use Fourier inversion on the $\binom h2$ upper entries with a nontrivial additive character $\psi$. In symplectic coordinates each hyperbolic pair of rows contributes the sum of $\psi(x^{\mathsf T}Ay)$ over two $h$-vectors. It equals $q^{2h-\operatorname{rank} A}$ by summing first over $y$, where $A$ is alternating with the given upper frequencies. This works also in characteristic two. Hence
$$
 N(d,h,M)=q^{-\binom h2}\sum_A\psi(-\langle A,M\rangle)q^{d(2h-\operatorname{rank} A)}
$$
with upper-entry pairing. Dividing by the claimed power gives a rational algebraic integer and thus an integer.

For $h>d$ induct on $h+d$, with $d=0$ immediate. If $M\ne0$, change basis on the list to split off a standard hyperbolic pair. The first two vectors have $(q^{2d}-1)q^{2d-1}$ choices. The remaining count is $N(d-1,h-2,M')$ in their orthogonal complement. Since $h-2\ge d-1$, the total exponent is at least $2d-1+d(d-1)/2\ge d(d+1)/2$. For zero $M$ separate the first vector according to whether it vanishes. Passing to its perpendicular modulo its span in the nonzero case gives
$$
 N(d,h,0)=N(d,h-1,0)+(q^{2d}-1)q^{h-1}N(d-1,h-1,0).
$$
The two terms have the required divisibility since $h-1\ge d$.

## 4. Orientation requires different data

All ordinary profiles are unchanged by target isomorphism, even over the integers. Thus no selection of these counts can distinguish special-linear orbits inside one ordinary orbit. For equal mode dimensions one can instead restrict to invertible triples and weight each by a multiplicative character of its determinant triple. The resulting sum vanishes for characters nontrivial on the stabilizer image, by translating the sum. Otherwise it is the ordinary count times the character value of any match. Fourier inversion over the finite determinant group recovers the joint fibers exactly.

Even this refinement has an arithmetic caveat. In the seven-position family the common symplectic group acts freely on invertible comparison triples and fixes all three determinant labels. Every fiber count is therefore divisible by the symplectic group order, in particular by $q^{d^2}$ (count symplectic bases by successively choosing hyperbolic pairs). Reducing the counts first can erase all the orientations. Normalizing by a stabilizer order after reducing modulo a divisor of that order is invalid.
