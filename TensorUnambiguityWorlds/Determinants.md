# A single-tensor characterization

Use the [conventions](README.md). We use rational points and the [matrix construction in Components, Sections 2–7](../PrimeFieldsAndTensorStabilizerOrders/Components.md). No unique-maximum or order-record assumption enters here.

For $N=q-1$, prime $\ell$, $\ell^j\mid N$, $j\ge1$, and $u\ne1$ with $u^\ell=1$, put $k=N/\ell^j$. Let $A(X,\ell,j,u)$ ask for an ordinary **automorphism of one tensor** with
$$
          \det g_1=\det g_2=1,\qquad(\det g_3)^k=u .
$$
Reject malformed inputs. The answer is independent of which nonidentity $\ell$th root is supplied, by the subgroup property in a group of prime order.

**Theorem 1.** We have $A\le_m^p S$. Over all explicit finite fields,
$$
 S\in\mathsf{UP}\Longrightarrow
 [S\in\mathsf{coUP}\iff G\in\mathsf{coUP}\ \text{and}\ A\in\mathsf{coUP}].
$$
In particular profile E forces $A\in\mathsf{UP}\setminus\mathsf{coUP}$ and $A\notin\mathsf P^G$.

## Encoding power constraints

Allow any comparison $X\to Y$, binary positive $k$ and nonzero $u$, including $1$. Use Section 7 of Components with dimensions $a_i=p^{v_i}b_i$, $p\nmid b_i$, $h=\max_i v_i$, primes $r_i$ there, and $w_i=r_i p^{h-v_i}$ coprime to $N$. Take the output dimensions $D=s b_1r_1$, $M'=s b_2r_2$, $P_0=s b_3r_3$ there. Sections 2–5 express every comparison uniquely by a diagram comparison and two free nonzero field scalars $\alpha,\beta$.

Add a separate scalar line with map $z$ and its dual. Encode $z^k=u^{-1}$ by repeated squaring and multiplication. Each multiplication is an ordinary bilinear map of named lines with a fresh output. Pin the last source vector $1$ to target $u^{-1}$, using the initial line itself if $k=1$. All intermediate maps are forced. The added lines have duals, balanced row multiplicities within each pair and no extra column copies. Give the dual of the initial line $w_3$ extra vector parameters. All other added pairs have balanced parameter counts. The fixed polynomial increases in the paired totals $D',P'$ precede the choice of $s$, so the size inequalities and dimension adjustment in Section 7 still apply. Each extra dual parameter contributes a positive primal power in the inverse transpose, giving determinants
$$
  \alpha^D d_1^{w_1},\qquad\beta^{M'}d_2^{w_2},\qquad
      (\alpha\beta)^{-P_0}(d_3 z)^{w_3},\qquad d_i=\det g_i .
$$

Take the unique $\lambda,\mu$ with $\lambda^{p^h}=\alpha^s$ and $\mu^{p^h}=\beta^s$. Since $a_i w_i=p^h b_i r_i$, determinant one on the output is equivalent to the corrected comparison
$$
          (\lambda g_1,\ \mu g_2,\ (\lambda\mu)^{-1}g_3)
$$
having determinants $1,1,z^{-1}$. This scalar change preserves the original tensor equation, independently of the line system. Conversely take the desired comparison, $z=d_3^{-1}$ and $\alpha=\beta=1$. The line chain costs $O(1+\log k)$ positions before matrix encoding.

To test at slot $i$ require the earlier determinants to be one, pad each later slot with a spare dimension and permute slot $i$ to last. [Padding](Queries.md) preserves exactly the constraints on unpadded slots. This convention applies equally to homogeneous tests.

## Proof of Theorem 1

Necessity follows by reduction. Conversely assume unique yes proofs for $S$ and unique no proofs for $G,A$. Give ordinary nonisomorphism its own accepting branch. Other accepting branches first certify ordinary isomorphism by padding into $S$.

Process determinants in order. At a feasible prefix the next determinant ranges over a coset $C$ of the subgroup $H$ attained by source automorphisms fixing the earlier determinants at one. Guess the sorted prime factorization of $N$ and check multiplication and [primality](https://annals.math.princeton.edu/2004/160-2/p12). This has one successful transcript. Take the empty list for $N=1$.

In increasing prime order process $j=1,\ldots,v_\ell(N)$ for each prime $\ell$. Write $\mu_b$ for the group of $b$th roots. At the current step
$$
 C\cap\mu_{k\ell}\ne\varnothing,\qquad
 B=\{z^k:z\in C\cap\mu_{k\ell}\}\subseteq\mu_\ell .
$$
The invariant is automatic at $j=1$ and follows from the preceding success for that prime thereafter. The set $B$ is a nonempty coset of $J=\{z^k:z\in H\cap\mu_{k\ell}\}$. Hence $B$ is a singleton or the entire prime-order group. For $u\in\mu_\ell$ the condition $z^k=u$ already ensures $z\in\mu_{k\ell}$, so power comparisons test membership in $B,J$.

* Continue on the unique positive proof that $1\in B$.
* Accept a failure by guessing $u\ne1$ in $\mu_\ell$, proving $u\in B$ by the positive test and $u\notin J$ by the negative test for $A$.

If $1\in B$, then $B=J$. Otherwise $B$ is a singleton and $J$ trivial. Only the first failure can accept and it determines a unique $u$.

At the end of a prime the condition says some element of $C$ has trivial $\ell$-primary component. A subgroup of a cyclic group is the product of its primary parts, and a coset has the corresponding Cartesian product description. Thus success at all primes means $1\in C$, allowing the next prefix. Reject if all three slots pass. There are polynomially many tests, even for exponentially large primes.

## The reverse direction

**Theorem 2.** Assume $S\in\mathsf{coUP}$ and $G,A\in\mathsf{UP}$. Fix a polynomial cutoff $b$ in the input length at least the three dimensions. Then $S$ has a UP verifier on either of these source promises.

1. Every prime dividing $[(\mathbb F_q^\times)^3:\det\operatorname{Aut}_{\rm GL}(X)]$ is at most $b$.
2. A specified polynomial-time relative invariant $F$ is nonzero on $X$ and has a positive third determinant weight $w$ whose prime divisors are at most $b$. Its law is $F(gX)=F(X)\prod_i(\det g_i)^{w_i}$ with $w_3=w$.

Start with a positive $G$ proof. Process only primes at most $b$. At each step list all $\ell$ roots by guessing a sorted list of $\ell$ distinct elements satisfying the equation. There is one valid list. Either prove $J=\mu_\ell$ by the positive $A$ test for the first nonidentity root, or prove absence from $B$ of **every** nonidentity root by negative $S$ proofs. The alternatives force $B=\mu_\ell$ and $B=\{1\}$ respectively by nonemptiness. They are disjoint and succeed precisely when $1\in B$.

In case 1 the three successive indices $[\mathbb F_q^\times:H_i]$ multiply to the joint index, by taking successive kernels on the determinant image. Each omitted primary part of each $H_i$ is full. In either case the first two indices divide $a_1,a_2$ respectively by compensating scalar changes on a later slot. In case 2 reject unless $F(X)=F(Y)$. With the first two determinants one, the third now belongs to $\mu_{\gcd(w,N)}$, so its omitted parts are trivial. This proves both assertions. The second does not require any smoothness of the image index.

**Exact localization.** Under $S\in\mathsf{coUP}$, unrestricted $S\in\mathsf{UP}$ is equivalent to all three of the following conditions together.

* $G\in\mathsf{UP}$.
* The homogeneous test $A$ for primes at most $b$ has a UP verifier. Use the cutoff of the underlying comparison, with its length supplied in unary for the padded tests, or assume the unrestricted $A$ verifier.
* At the last slot, for primes above $b$ and on the promise $C\cap\mu_{k\ell}\ne\varnothing$, the question $1\in B$ has a UP verifier.

Necessity follows by the reductions, also on promises. Sufficiency follows by the same sequence with the last verifier for large primes. On an unsuccessful prefix no path passes to a later test, so off-promise ambiguity cannot introduce acceptance. For precise length conventions the small-prime problem can take the original source format, slot, prime, exponent and root, with the cutoff evaluated before padding. No positive verifier for the remaining large-prime promise is asserted.
