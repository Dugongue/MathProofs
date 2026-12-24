# The lower growth exponent of b_{k,l} for l-1 ≤ k ≤ l^2-1

## Statement

Fix l ≥ 2 and write k = al + r with 0 ≤ r ≤ l-1. Let b(n) = b_{k,l}(n) be the number of sequences (a_p) with a_p ∈ [0,k] and Σ a_p l^p = n.

Set $c = l-1-r$. At $k=l-1$ put $L=1$. For $1 \le a \le l-1$ define

$$
L =
\begin{cases}
a & a+r \le l-1,\\
\displaystyle\frac{a+1+\sqrt{(a+1)^2-4c}}{2} & a+r > l-1.
\end{cases}
$$

At $a+r=l-1$ with $a\ge1$, the two expressions agree because the roots are $a$ and $1$. For $c\le a$ the discriminant is at least $(a-1)^2$ and the larger root is at least $a$. If $r=l-1$ then $L=a+1$.

**Theorem L.** Let 1 ≤ a ≤ l-1, so l ≤ k ≤ l^2-1. For fixed k and l, the following estimates hold.

1. For some C_1 > 0, b(n) ≥ C_1 L^m for every m ≥ 1 and every n with l^m ≤ n < l^{m+1};
2. For each ε > 0 there is a C_2 > 0 such that b(l^m) ≤ C_2 (L+ε)^m for all m ≥ 1, and b(l^m) = O(m^2) when L = 1.

Consequently

  liminf_{n→∞} log b_{k,l}(n) / log n = log_l L(k).

For k = l-1 one has b ≡ 1, so the exponent is 0 = log_l 1, and the formula L = a+1 = 1 still applies.

Examples. l = 3: L = 1, 1, 2, 2, (3+√5)/2, 3 for k = 3, ..., 8. l = 4, k = 13: L = 2+√2. l = 5, k = 23: L = (5+√21)/2.

## Corollaries

**C1 (Coons's liminf question, complete answer).** For every l ≥ 2 and every k ≥ l-1, the liminf exponent of b_{k,l} is 0 if and only if k ≤ 2l-2. For k ≥ 2l-1 it is at least log_l 2.

*Proof.* For l-1 ≤ k ≤ l^2-1 read off Theorem L: L = 1 exactly when a = 0, or a = 1 with r ≤ l-2. For k ≥ l^2 use b_{k,l} ≥ b_{2l-1,l} coefficientwise, since the digit sets are nested, together with L(2l-1) = 2. ∎

This extends the counterexamples in [CalkinWilfMaximalGrowth.md](../FrontierOpenQuestionsI/CalkinWilfMaximalGrowth.md), which covered l-1 ≤ k ≤ max(l, 2l-3). The new boundary case k = 2l-2 can also be seen directly: b_{2l-2,l}(2l^m - 1) = 1, as in the proof of Theorem L below.

**C2 (strictness of the liminf exponent).** On [l-1, l^2-1] the liminf exponent is nondecreasing in k. It is constant exactly on the runs

  [al + l - 1, (a+1)l + (l-2-a)]   for 0 ≤ a ≤ l-2,

and strictly increasing elsewhere. So exactly l(l-1)/2 of the l^2-l consecutive pairs (k, k+1) in this range are not strict. For l = 3 the non-strict pairs are (2,3), (3,4), (5,6).

*Proof.* Inside each block with a ≥ 1, L = a for 0 ≤ r ≤ l-1-a. For r ≥ l-1-a, L is the larger root of x^2 - (a+1)x + (l-1-r), which increases strictly as r increases, from a up to a+1 at r = l-1. The value at r = 0 of block a+1 is a+1 again. Count: the l-1 pairs across consecutive blocks, plus Σ_{a=1}^{l-1} (l-1-a) = (l-1)(l-2)/2 pairs inside blocks, gives l(l-1)/2. ∎

**C3 (the growth exponent exists only at k ≡ -1).** For l-1 ≤ k ≤ l^2-1, the limit lim log b_{k,l}(n)/log n exists if and only if k ≡ -1 (mod l).

*Proof.* The limsup exponent is log_l ρ(k), where ρ is the positive root of x^2 = ax + min(r+1, a+1) (Theorem 1 of [CalkinWilfMaximalGrowth.md](../FrontierOpenQuestionsI/CalkinWilfMaximalGrowth.md)). For k = l-1 the result follows directly from b ≡ 1. For a ≥ 1 and r = l-1 we have ρ = L = a+1. Suppose r < l-1.
- If r ≥ a then ρ = a+1 > L, since x^2 - (a+1)x + c is positive at a+1 when c > 0.
- If r < a then a < ρ < a+1 ≤ l. If L = a we are done. Otherwise put g(x) = x^2 - (a+1)x + c. Using ρ^2 = aρ + r + 1 we get g(ρ) = r + 1 + c - ρ = l - ρ > 0. Since ρ > a ≥ (a+1)/2, this gives ρ > L. ∎

So, in this range, the k ≡ -1 cases are exactly those where b_{k,l} has a single growth exponent. For larger k, see [ResidueMinusOne.md](ResidueMinusOne.md).

## Proof of Theorem L

**Digit-pair encoding.** This step is the same as in the limsup proof. Since k = al + r < (a+1)l with a ≤ l-1, each digit splits uniquely as a_p = u_p + l v_p with u_p ∈ [0, l-1], v_p ∈ [0, a], and v_p = a forces u_p ≤ r. Put U = Σ u_p l^p and V = Σ v_p l^p. Then V is an ordinary base-l number, because a ≤ l-1, and n = U + lV. So b(n) is the number of V ≥ 0 such that

- lV ≤ n,
- every digit of V is at most a,
- there is no *clash*, meaning no position p with v_p = a and u_p > r, where U = n - lV.

**Borrow automaton.** Let n have base-l digits n_0, n_1, .... For a digit string v_0, v_1, ..., set v_{-1} = 0 and β_0 = 0, and

  x_p = n_p - v_{p-1} - β_p,   u_p = x_p mod l,   β_{p+1} = [x_p < 0].

Since v_{p-1} ≤ l-1 and β_p ≤ 1, we have x_p ≥ -l, so u_p and β_{p+1} are the digit and the borrow of the subtraction n - lV. Crucially, u_p and β_{p+1} depend only on v_0, ..., v_{p-1}.

A string (v_0, ..., v_{p-1}) is *good* if no position q < p has a clash. A good string is *special* if u_p > r, which means it cannot be extended by v_p = a. Write T_p for the number of good strings of length p and s_p for the number of special ones.

**(R1)** T_{p+1} = (a+1) T_p - s_p.

A good string σ of length p extends to a good string (σ, w) for every w ∈ [0, a], except w = a when σ is special.

**(R2)** s_{p+1} ≤ c T_p, where c = l-1-r.

Fix a good σ of length p. The residue u_{p+1} = (n_{p+1} - w - β_{p+1}(σ)) mod l depends on w only through the subtraction of w. As w runs over [0, a] the residues are a+1 ≤ l distinct values. At most c of them exceed r, so at most c of the good extensions of σ are special.

**(R3)** s_p ≤ T_p, and s_0 = [n_0 > r] ≤ 1.

*Lower bound.* Let l^m ≤ n < l^{m+1} and m ≥ 1. Take any good string v_0, ..., v_{m-2} and put v_q = 0 for q ≥ m-1. Then V < l^{m-1}, so lV < l^m ≤ n. A clash would need a digit equal to a ≥ 1, so no clash is possible at positions m-1 and beyond. Hence V is counted, and

  b(n) ≥ T_{m-1}.

By (R1) and (R3), T_{p+1} ≥ a T_p, so T_p ≥ a^p. This proves part 1 when L = a.

Now suppose a + r ≥ l-1 and let λ ≥ μ be the roots of x^2 - (a+1)x + c, so λ = L, λ + μ = a+1 and λμ = c ≥ 0. Then μ ≥ 0, and μ = a + 1 - λ ≤ 1. By (R1) at p+1, then (R2),

  T_{p+2} = (a+1) T_{p+1} - s_{p+1} ≥ (λ+μ) T_{p+1} - λμ T_p.

So D_p := T_{p+1} - μ T_p satisfies D_{p+1} ≥ λ D_p. Also D_0 = T_1 - μ ≥ a - μ, using T_0 = 1 and T_1 = a + 1 - s_0 ≥ a.
- If a ≥ 2 then D_0 ≥ 1.
- If a = 1 then a + r ≥ l-1 means r ∈ {l-2, l-1}. For r = l-1 we have c = 0, so μ = 0 and D_0 = T_1 ≥ 1. For r = l-2 we have L = 1 and part 1 is trivial.

In all cases with L > 1, D_p ≥ λ^p D_0 > 0, and T_{p+1} ≥ D_p because μ T_p ≥ 0. For m ≥ 2 we obtain b(n) ≥ T_{m-1} ≥ D_0 λ^{m-2}. For m = 1 use b(n) ≥ 1 and decrease C_1 if necessary.

*Upper bound at n = l^m.* Here n_0 = ... = n_{m-1} = 0 and n_m = 1. Let V be counted by b(l^m). Then V ≤ l^{m-1}, so V = v_0 ... v_{m-1}. If V ≠ 0, let j be the least index with v_j ≠ 0.

- For p ≤ j: x_p = 0, so u_p = 0 and there is no borrow.
- If $j+1<m$, the first borrow occurs at position $j+1$. The incoming borrow is zero, so $u_{j+1}=l-v_j$. Hence $u_{j+1}>r$ if $v_j\le c$.
- For $j+2\le p\le m-1$ the incoming borrow is one and persists, giving $u_p=l-1-v_{p-1}$. Thus $u_p>r$ exactly when $v_{p-1}<c$.

If $j=m-1$ there is no transition to check. Otherwise the first transition obeys a slightly stronger restriction than the later ones. We use only the common restriction for the upper bound.

So the absence of clashes at positions j+1, ..., m-1 implies the following: whenever v_{p-1} < c, the next digit v_p is not a. Let M be the (a+1)×(a+1) 0/1 matrix with M_{w,w'} = 0 exactly when w < c and w' = a. The string v_j, ..., v_{m-1} is then a path of length m-1-j in M. This is a necessary condition only, which is all an upper bound needs. Hence

  b(l^m) ≤ 1 + Σ_{j=0}^{m-1} a·‖M^{m-1-j}‖_∞,

and by Gelfand's formula limsup b(l^m)^{1/m} ≤ max(1, ρ(M)).

*ρ(M) = L.*
- If c > a, column a of M is zero, and every other entry is 1. So ρ(M) = a = L. (Here a + r < l-1.)
- If $c=0$, every entry is one and the spectral radius is $a+1$.
- If $1\le c\le a$, every vector in the image of $M$ is constant on each of the classes $w<c$ and $w\ge c$. Thus every eigenvector for a nonzero eigenvalue lies in this two-dimensional subspace. On it the matrix is

$$
\begin{pmatrix}c&a-c\\c&a+1-c\end{pmatrix}.
$$

Its characteristic polynomial is $x^2-(a+1)x+c$, so its larger root $L$ is the spectral radius. This argument also covers the repeated root when $a=c=1$.

The spectral radius estimate gives part 2 for every ε > 0. If $L=1$, then $a=1$ and $c\ge1$. For $c=1$ the rows of $M$ are $(1,0)$ and $(1,1)$, so the maximum row sum of $M^t$ is $t+1$. For $c>1$ both rows are $(1,0)$ and the maximum row sum is always one. Summing the path bound gives $b(l^m)=O(m^2)$ in both cases.

*Exponent.* Part 1 gives b(n) ≥ C_1 L^m ≥ C_1 L^{-1} n^{log_l L} on [l^m, l^{m+1}). Part 2 gives an upper limit of at most log_l(L+ε) along n = l^m for every ε > 0. Let ε decrease to zero. ∎

**Remark (the boundary k = 2l-2 by hand).** Take k = 2l-2, so a = 1, r = l-2, c = 1, and n = 2l^m - 1, whose digits are n_p = l-1 for p < m and n_m = 1. For p < m there are no borrows and u_p = l-1-v_{p-1}. A clash at p means v_p = 1 with v_{p-1} = 0 (taking v_{-1} = 0). So v_0 = 0, hence v_1 = 0, and so on through v_{m-1}. Since lV ≤ n forces V < l^m, this gives V = 0 and b_{2l-2,l}(2l^m - 1) = 1.

## Checks

The optional [numerical check](certificates/check_liminf.py) compares successive window minima with L for all 112 pairs with 2 ≤ l ≤ 7 and l ≤ k < l². For slow convergence it also compares successive counts at powers of l through m = 300. These experiments play no role in the proof.
