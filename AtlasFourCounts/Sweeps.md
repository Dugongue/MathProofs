# Planar k-sets by a finite formula and a uniform linear estimate

For $1\le k\le n/2$ let $F(n,k)$ be the largest number of different $k$-point subsets of $n$ planar points that can be strictly separated from the rest by a line. Complementation handles larger $k$. The empty and full sets each give count one. See [The Open Problems Project, Problem 7](https://topp.openproblem.net/p7).

We give an arithmetic formula for each finite maximum and an estimate for all large sizes using smaller instances. The latter has an explicit relative error uniform in $k$. This gives no simple growth law in $k$ or improvement to the known exponent for halving lines.

## 1. Two finite counts and a coefficient

Score each point by dot product with a rotating unit vector. Count a change whenever the top $k$ labels change as a set. Assume generic position with all segment directions distinct modulo a half-turn. A small generic perturbation preserves every strictly separated subset by the finitely many positive margins. An open half-plane witness can be shifted slightly to give strict separation.

Write $A(n,k)$ for the maximum number of changes in an open semicircle whose endpoints have all scores distinct. It is also the maximum number of changes of the top $k$ among lines $a_i t+b_i$ as $t$ increases on the real line. Allow $n\ge k$, with $A(k,k)=0$.

Put $c=2k-1$. There is a number $\lambda_k$ such that for every $m,n\ge 2k$,

$$
\frac{A(m,k)+k}{m}\le\lambda_k\le\frac{A(m,k)}{m-c},
$$

$$
(n-c)\lambda_k+k\ \le\ F(n,k)\ \le\ (n+2c)\lambda_k-2k.
$$

In particular $F(n,k)=n\lambda_k(1+O(k/n))$ with absolute constants, even as $k$ varies. To approximate $\lambda_k$ within a factor $1+\epsilon$ use one open sweep calculation at $m\ge c(1+1/\epsilon)$, rounded up and at least $2k$. For $k=1$, $A(m,1)=m-1$ by the upper envelope of lines, and both estimates give $F(n,1)=n$.

## 2. Proof of the estimates

Each fixed proper nonempty subset is on top in a connected arc of directions if it occurs at all. Its conditions are strict homogeneous linear inequalities contained in an open semicircle. Thus the number of changes on the whole circle equals the number of separated subsets. When $n\ge2k$ the endpoint sets of an open semicircle are disjoint. Each exchange replaces one label, so the complementary semicircle contributes at least $k$ changes. Hence $F(n,k)\ge A(n,k)+k$.

**Joining two sweeps.** Write $A(n)=A(n,k)$. It is nondecreasing by adding lines below all scores on a compact interval containing all changes, followed by a generic perturbation. For $s,t\ge k$,

$$
A(s+t)\ge A(s)+A(t)+k.
$$

Place the first sweep in $[-2,-1]$ and the second in $[1,2]$ by affine reparametrization. Add a common term $-Mx$ to the first group and $Mx$ to the second in parameter $x$. For large $M$ each group dominates throughout its own interval. Between intervals there must be at least $k$ changes. Perturb generically preserving strict rankings sampled on either side of each required change.

**Cutting a sweep.** A label active in the top $k$ both before and after a generic cut lies among the top $c$ at the cut. Indeed at the two witnessing times it loses to at most $k-1$ other labels each. Every other label outside that union stays below it at the cut by linear interpolation.

Fix $m\ge 2k$. For $N>m$, cut just after the $m$th distinct active label has been seen, before any subsequent change. If there are fewer such labels the whole sweep costs at most $A(m)$. Otherwise delete on each side all labels never active there. Every change survives because the top sets on its two sides survive. At most $c$ labels occur in both lists. Thus

$$
A(N)\le A(m)+A(N-m+c).
$$

Iteration gives $\limsup_N A(N)/N\le A(m)/(m-c)$ and in particular finiteness. By joining equal blocks and using monotonicity, $\liminf_N A(N)/N\ge (A(m)+k)/m$ for every $m\ge 2k$. Taking $m$ along a subsequence attaining the limsup proves existence of the common limit $\lambda_k$ and both bounds on it.

Cut a full rotation at two generic antipodal directions. A label active on both sides has two witnessing directions, one in each half. They cannot be antipodal for $n\ge 2k$. The shorter arc between them passes through one of the cuts. Its cut direction is a positive combination of the witnesses, so the same top-$c$ argument applies. Hence the two active list sizes $n_1,n_2$ sum to at most $n+2c$. Each is at least $2k$ by the disjoint endpoint sets. The full count is at most $A(n_1)+A(n_2)\le(n+2c)\lambda_k-2k$. The lower estimate follows from $F(n,k)\ge A(n)+k$.

## 3. A finite formula for all levels simultaneously

Use $d=2n$ variables $(a_i,b_i)$. Take the following list of $s$ homogeneous polynomials, one per increasing pair and one per increasing triple,

$$
a_i-a_j,\qquad
\Delta_{ijh}=(a_j-a_i)(b_h-b_i)-(a_h-a_i)(b_j-b_i).
$$

Extend the signs of the triples to ordered triples by alternation. Section 4 constructs a finite list $\mathcal B_n$ of binary strings using integer arithmetic and signs. A bit one means negative. For each string and each $i<j$, set

$$
p_{ij}=\#\{h\ne i,j\mid\operatorname{sgn}(\Delta_{ijh})=\operatorname{sgn}(a_j-a_i)\}.
$$

Let $a_k'$ count pairs with $p_{ij}=k-1$ and $f_k'=a_k'+a_{n-k}'$, counting both contributions even if $2k=n$. For $g=a_k'$ or $f_k'$ write

$$
M(g)=\sum_{t=1}^{n(n-1)}
\left(1-\prod_{b\in\mathcal B_n}\mathbf 1\{g(b)<t\}\right).
$$

Then $A(n,k)=M(a_k')$ and $F(n,k)=M(f_k')$ for $1\le k<n$.

Indeed at the crossing of lines $i,j$ the excess of line $h$ over them is $\Delta_{ijh}/(a_j-a_i)$. Exactly $k-1$ higher lines give a top-$k$ change. The opposite semicircle reverses the order. Every realized strict sign string permits a perturbation removing parallel segments while retaining those signs. The product formula counts the thresholds attained by at least one string. The same list yields the whole joint range of the level counts.

## 4. Recovering all sign strings with predetermined measurements

Write the polynomials as $f_0,\ldots,f_{s-1}$, put $P=\prod_i f_i$, $h=\deg P$, $L=2h+1$, and $D=L^d$. Use the algebra with reductions

$$
x_i^L\longmapsto \partial_i(P^2).
$$

Here $x_i$ runs over the $d$ coordinates. The monomials of individual exponents below $L$ form a basis over the rationals. The leading terms are relatively prime for graded monomial order and the right sides have strictly lower degree. Equivalently reductions at different indices agree after expanding both chosen factors and termination follows by degree.

Every strict sign string realized in real space occurs at a real solution of these equations. On the closure of its region maximize

$$
P^2-\frac{1}{L+1}\sum_i x_i^{L+1}.
$$

It tends to minus infinity at infinity, is nonpositive where $P=0$, and is positive close to the origin along any ray in the region by homogeneity. Its positive maximum is interior. This proves the claim by differentiation. There are at most $D$ distinct solutions by the algebra dimension.

For any parity mask $S$ of polynomial indices compute the signature of the symmetric matrix with entries indexed by basis monomials $u,v$,

$$
H_S(u,v)=\operatorname{Tr}\left(M_{uvP^2\prod_{i\in S} f_i}\right).
$$

Here $M_y$ is multiplication by $y$ under the displayed reductions. Signature means positive inertia minus negative inertia. It is computable by exact symmetric elimination.

This signature sums the parity signs over distinct real solutions off $P=0$. Indeed decompose the real finite algebra into local factors. On each factor the trace of multiplication is the residue-field trace times the local length, by filtering by powers of the maximal ideal. Thus nilpotents contribute only a kernel. A real residue contributes the indicated sign and a complex residue contributes zero signature since the trace form of a nonzero complex multiplier has one sign of each kind. The factor $P^2$ removes the boundary.

Take the smallest power of two $q>D(s-1)$ with $q\ge2$. Use a fixed binary basis of the finite field of size $q$. For each field element $a$ hash a sign string $b$ to

$$
y_a(b)=\sum_{i=0}^{s-1} b_i a^i,\qquad a^0=1.
$$

For every binary character indexed by $w$ of the field's additive group take the mask with bits $w\cdot a^i$, and also the $s$ masks obtained by flipping one bit. Write $U(w)$ for the first signature and $U_i(w)$ for the flipped ones. For each bucket $y$ form

$$
N(y)=q^{-1}\sum_w(-1)^{w\cdot y}U(w),
\qquad N_i(y)=q^{-1}\sum_w(-1)^{w\cdot y}U_i(w).
$$

Character orthogonality gives the bucket size and the signed sum for each coordinate, counting distinct real solutions. When $N(y)>0$ and every $|N_i(y)|=N(y)$, record the string whose ones occur exactly at the negative sums. This accepts precisely nonempty buckets containing a single distinct string. Multiple solutions with the same string are harmless.

For any one realized string, each different realized string rules out at most $s-1$ choices of $a$ by the polynomial root bound. Thus each is isolated somewhere. The union of the recorded strings is exactly $\mathcal B_n$. All $(s+1)q^2$ masks were fixed before seeing a signature. This coordinate recovery step supplies the full joint list.

The number of signatures and the matrix sides are $n^{O(n)}$. The reductions for all entries also take $n^{O(n)}$ bit operations. Degrees are $O(dL)$, with at most $\binom{O(dL)+d}{d}$ monomials. Tabulate reductions by increasing degree. Coefficient bit lengths grow by at most the logarithm of the sum of absolute coefficients of the replacement polynomial per step, up to rounding. This is polynomial in $n$ by the product formula for $P$ and the degree drop. Exact matrix signatures have bit cost polynomial in matrix size and entry bit length. A field presentation can be found by exhaustive testing of binary polynomials of degree $\log_2 q$. This finite evaluation bound is too large for many numerical instances.

## 5. Consequence for varying k

For any prescribed relative tolerance, all sizes can be handled with a cost bound depending only on $k$ and the tolerance apart from arithmetic on $n$. For $0<\epsilon\le1$ take $m=\lceil 10c/\epsilon\rceil$. Evaluate exactly for $n<m$. Otherwise put $l=(A(m,k)+k)/m$ and $u=A(m,k)/(m-c)$. Use the interval

$$
[(n-c)l+k,\ (n+2c)u-2k].
$$

Its endpoint ratio is at most $(1+2x)/(1-x)^2\le 1+\epsilon$ for $x=\epsilon/10$. Understanding the dependence of $\lambda_k$ on $k$ in simpler terms, particularly in the halving regime, remains a separate asymptotic problem.

[Overview and companion proofs](README.md)
