# Fixed-index kernels modulo a fixed integer

Fix $n\ge1$, $m\ge2$. The input is any finite group presentation $W$, with no finiteness promise on its group. We write $\nu_n(W)$ for its number of normal subgroups of index $n$. Use $\mathsf{Mod}_m\mathsf P$ in the convention **nonzero modulo $m$** of a $\#\mathsf P$ count. All decision reductions below are deterministic polynomial-time many-one reductions.

## The prime-power classification

**Theorem.** For every prime $\ell$ and $e\ge1$, consider the test $\nu_n(W)\not\equiv0\bmod\ell^e$.

* If some group of order $n$ is nonnilpotent, the test is $\mathsf{Mod}_{\ell^e}\mathsf P$-complete.
* If every group of order $n$ is nilpotent, the test is $\mathsf{Mod}_{\ell^e}\mathsf P$-complete when $p^3\mid n$ for some prime $p\ne\ell$. In this case one can even realize any $\#\mathsf P$ count **with its full residue preserved** using finite nilpotent sources of class at most two.
* In the other cases one can compute the entire remainder in deterministic polynomial time.

As usual, the completeness statement entails no separation of classes. In particular, counting modulo two at index eight is easy, while testing nonzero modulo three there is $\mathsf{Mod}_3\mathsf P$-complete. At index 24 every fixed modulus gives completeness.

**Proof.** Membership follows from the one-word-per-kernel argument in [Kernels](Kernels.md). Its Theorem 1 gives the first case even for arbitrary fixed $m$. Whether this case applies is determined by the classical nilpotent number criterion cited there.

Otherwise one has
$$
                    \nu_n(W)=\prod_{p^a\parallel n}\nu_{p^a}(W).
$$
In fact intersecting the chosen kernels realizes the full product quotient. Its image projects onto every factor, so its order is divisible by every coprime factor order. Conversely the Sylow projections in any nilpotent quotient recover that tuple uniquely. This includes the empty product for $n=1$.

For $p\ne\ell$ and $a\ge3$, use [Prime powers, Theorem 1](PrimePowers.md) with the complementary cyclic factor, taking a circuit for the desired witness predicate. If no such prime exists, apply Theorem 2 there at $\ell$ and count all remaining factors exactly. Their target types are abelian since groups of orders $p$ and $p^2$ are abelian. For a fixed abelian type, count homomorphisms by linear equations on the abelianization via Smith form, subtract counts onto proper subgroups by increasing subgroup order and divide by the automorphism order. These computations have polynomial bit length. $\square$

## General moduli

For clarity we give the full reduction for composite moduli too. Assume throughout this section that every order-$n$ group is nilpotent, and let
$$
                  B=\{p:p\text{ prime},\ p^3\mid n\}.
$$

**At least two primes in $B$.** Every $\#\mathsf P$ count $c$ can be preserved modulo $m$. In particular the nonzero test is $\mathsf{Mod}_m\mathsf P$-complete.

Choose distinct $p,q\in B$. For a construction at index $p^a$ with sufficiently large $b$, the residue at $p^u\parallel m$ is the known unit
$$
                U_p=\prod_{i=1}^a(1-p^i)^{-1}\pmod{p^u}.
$$
Indeed the Gaussian numerator factors are one there and the multiplier of the circuit count is zero. This follows for $b\ge a+u$. Omit this clause when $p\nmid m$. The construction at $q$ has the analogous property.

Use the following prescribed circuit counts, separately modulo each primary part of $m$.

| Part of $m$ | Circuit for the $p$-group | Circuit for the $q$-group |
|---|---|---|
| $p$-part | arbitrary | $U_p^{-1}c$ |
| $q$-part | $U_q^{-1}c$ | arbitrary |
| all others | $c$ | $1$ |

Choose nonnegative coefficients of an affine function of $c$ in each column by the Chinese remainder theorem. Such counts are implemented by a constant number of tagged copies and constant alternatives, forcing unused bits to zero. Use Theorem 1 on each column modulo the prime-to-own-characteristic part of $m$, omitting a vacuous modulus one. Take the direct product of the resulting groups and a cyclic group of the remaining order in $n$. Coprime splitting gives $c$ modulo every required prime power. All sources here are finite nilpotent groups of class at most two.

**No prime in $B$.** The exact count is in FP by the abelian calculation above.

**Exactly one prime $p$ in $B$.** Write $p^a\parallel n$, $m=p^u r$, $(r,p)=1$. The complete residue is computable for $r=1$ and can realize arbitrary witness counts for $u=0$. When both parts are nontrivial, one can compute the $p$-part and realize arbitrary witness counts on the prime-to-$p$ part. The **nonzero decision** admits a more precise description below. At $n=p^a$ itself the decision is in P whenever $u>0$, although recovering the full remainder still recovers arbitrary witness counts modulo $r$.

Form the finite set $\mathcal T$ of possible residues modulo $m$ of
$$
                    t(W)=\prod_{q^j\parallel n,\ q\ne p}\nu_{q^j}(W).
$$
Use integer representatives from zero to $m-1$. Use one tag for each distinct number
$$
       s=\frac{r}{\gcd(r,t)}>1,\qquad
       t\in\mathcal T,\quad p^u\mid t .
$$

The decision is many-one equivalent to the following single language. Allow a fixed yes and a fixed no input. Otherwise the input is a tag $s$ and a Boolean circuit and the question is whether its count is nonzero modulo $s$. Invalid inputs are rejected. This formulation avoids any closure assumption about combining modular counting classes.

Indeed compute $t\bmod m$. If $d=\dim\operatorname{Hom}(W,C_p)$ is bounded by the cutoff of Theorem 2, evaluate the remaining factor exactly. Otherwise $\nu_{p^a}(W)$ is a unit at $p$. If $p^u\nmid t$, accept. If $p^u\mid t$, the product vanishes modulo $m$ exactly when $\nu_{p^a}(W)$ vanishes modulo $r/\gcd(r,t)$. A modulus of one always gives vanishing. Use the circuit for the kernel count at $p^a$ in the other cases.

Conversely, realize each tag by a fixed finite abelian group of order prime to $p$ giving the requisite $t$. Such groups suffice because all these quotient types are abelian of exponent dividing $q^2$, so only the finite quotients of the abelianization modulo $q^2$ matter, independently for each $q$. Adjoin the group of Theorem 1 for the given circuit modulo $s$. The product count is nonzero modulo $m$ exactly on the desired inputs. A cyclic group of order $n$ and the trivial group realize the two constant answers.

For effectiveness, on $C_{q^2}^i\times C_q^{d-i}$ with $0\le i\le d$ the two relevant counts are
$$
 \nu_q=\frac{q^d-1}{q-1},\qquad
 \nu_{q^2}=\frac{(q^d-1)(q^d-q)}{(q^2-1)(q^2-q)}
                +\frac{q^d(q^i-1)}{q^2-q}.
$$
The terms count lines in the dual, two-dimensional subspaces, and surjections onto a cyclic group of order $q^2$ up to automorphisms. Compute powers of $q$ modulo $m$ times a common denominator before exact division modulo $m$. The sequence of powers is eventually periodic in this finite ring. The possible pairs of residues for $i,d$ are obtained by taking each reachable state and then every state reachable from it, allowing zero steps. Multiplying the finite lists for the different primes gives $\mathcal T$. Thus even the exceptional list of moduli can be determined from $n,m$ alone.
