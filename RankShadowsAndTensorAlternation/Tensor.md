# Exact alternation of integral rank and entanglement tests

An integral tensor can have the same rank over every nonzero commutative local ring while its integral rank encodes halting. A commuting matrix-product state can hide halting from every proper physical-site marginal. We put the two constructions on the same inputs. A Boolean function of rank tests at **any** positive grouped power then agrees eventually with a sequence of partial-transpose tests on **one** chain. We determine the exact worst-case number of changes of this sequence, even if the observation lengths are chosen adaptively by an algorithm.

For example, two tensors have unequal integral ranks precisely when, at all sufficiently large lengths, exactly one of two designated cuts has negative partial transpose. This disagreement problem is complete for differences of computably enumerable sets. For every computable increasing sampling rule there is a chain on which it must see both changes of the disagreement bit, counting from its prescribed initial value.

## Two inputs to the argument

1. We use Theorem 1.1 and §11.1 of [*Undecidable integral tensor rank with one variable entry*](https://hexagonmath.org/pdf/2612.02756v1), contributed by David Ganz, 16 December 2026. Specifically, a computable fixed-format three-way tensor pencil $T(e)$ on positive integers has one varying entry, all other entries binary, and split flattenings. For a fixed $r$ and a computably enumerable (c.e.) complete set $S$ of positive integers, its integral rank satisfies
   $$
   R_a(e)=\operatorname{rank}_{\mathbb Z}(T(e)^{[a]})
          =r^a+1-\mathbf 1_S(e) \qquad(a\ge1).
   $$
   Here equal modes are grouped after taking the tensor product, and rank counts simple summands with factors over the indicated ring. Over every nonzero commutative local ring the same grouped power has rank $r^a$. We take these preprint results as hypotheses throughout.
2. We use the MathProofs construction [*Halting in the entanglement of a commuting matrix-product family*](../TensorHaltingThresholds/Network.md). For a program $t$ it gives a rational density matrix $\rho_{t,m}$ with two endpoint qubits and $m\ge1$ internal sites. Only the left boundary varies with $t$. The bulk matrices commute. The state is positive definite, invariant under internal site permutations, and maximally mixed on every proper set of sites. It lies within $2^{-m}/4$ in trace norm of a fully separable state $\tau_m$ independent of $t$.

We need the monotonicity in the second construction. Its internal classical flags contain a word with nonzero-letter counts $u$. The corresponding endpoint block has negative partial transpose (NPT) across the first qubit exactly when a fixed Diophantine polynomial $U(t,u)$ vanishes. Such a witness exists exactly when $t$ halts. The zero letter pads any witness to all greater lengths. Thus the finite NPT bit is decidable by finite search, is nondecreasing in $m$, and converges to the halting bit. In the absence of a witness at that length the full chain is fully separable.

## A single chain for all the tests

Fix $k\ge1$. For each $e$ let $t(e)$ search the enumeration of $S$ for $e$. Given $\mathbf e=(e_1,\ldots,e_k)$ form

$$
\Omega_{\mathbf e,m}=\bigotimes_{i=1}^k\rho_{t(e_i),m},
$$

grouping corresponding sites. In particular the left site contains $k$ individually specified qubits. Let $b_i(m)$ indicate NPT for the cut separating just its $i$th qubit from everything else. Set $b(0)=0^k$ as an initial convention. The transpose acts on one tensor factor and the other factors have strictly positive spectra. Hence $b_i(m)$ is exactly the NPT bit of that factor. In particular for some finite $M(\mathbf e)$,

$$
b_i(m)=r^a+1-R_a(e_i)
\quad(1\le i\le k,\ m\ge M(\mathbf e),\ a\ge1).
$$

The common length exists by finiteness of $k$ and does not depend on $a$. The same fixed bulk works for every tuple of this arity. Indeed, each grouped bulk matrix is a Kronecker product of commuting-family entries, so any two grouped matrices commute. Positivity, rationality and permutation symmetry persist. Erasing a whole grouped site erases the corresponding site in every factor, giving a maximally mixed state on what remains. This assertion concerns whole sites. The designated cuts can split the grouped left site. A telescoping difference and multiplicativity of trace norm give

$$
\|\Omega_{\mathbf e,m}-\tau_m^{\otimes k}\|_1\le k2^{-m}/4.
$$

The reference is fully separable across grouped sites. The bound controls distance even though the tests distinguish exact signs.

## Classification theorem

Fix any Boolean function $f$ on $k$ bits. Let $d$ be the maximum number of changes of $f$ along a coordinatewise increasing chain in the Boolean cube starting at $0^k$. Call a set $d$-c.e. if its indicator has a total computable binary approximation starting at zero, converging pointwise and changing at most $d$ times on each input. Completeness below uses computable many-one reductions.

**Theorem.** The bit

$$
A_f(\mathbf e)=f\big((r^a+1-R_a(e_i))_{i=1}^k\big)\oplus f(0^k)
$$

is independent of $a\ge1$ and defines a $d$-c.e.-complete set. For every total computable sampling algorithm choosing an infinite sequence of strictly increasing positive lengths, possibly using the tuple and all previous finite observations, the maximum number of changes of $f(b(m))$ on sampled lengths, starting with $f(0^k)$, is exactly $d$. For $d>0$, arbitrarily late changes are unavoidable even on tuples attaining this maximum.

**Proof.** Let $y_0=0^k<y_1<\cdots<y_d$ witness alternating values of $f$, retaining just the first point and the successive changes of a maximizing chain. The sampled vectors are nondecreasing. They eventually equal the rank success vector, since sampling continues indefinitely. Evaluating $f$ and normalizing by its initial bit gives a computable approximation with at most $d$ changes.

For hardness let $h(x,s)$ be any approximation as in the definition of $d$-c.e. For coordinate $i$ let $j_i$ be the first index at which $(y_{j_i})_i=1$, or infinity if there is none. The condition that $h(x,\cdot)$ changes at least $j_i$ times is c.e., with the infinite case interpreted as the empty set. Reduce each such test to $S$ to get $e_i(x)$. If there are exactly $c$ changes, the limiting vector is $y_c$. Thus $A_f(\mathbf e(x))=c\bmod 2=\lim_s h(x,s)$. This works simultaneously for all powers. The constant case gives the empty normalized set.

For sharpness take $d>0$. Here is a diagonal proof of the strictness needed. Enumerate partial computable functions $p_n(x,s)$. On input $n$, read $p_n(n,0),p_n(n,1),\ldots$ in order, waiting for each computation. Accept only binary outputs beginning with zero and stop just before change number $d$. Start the constructed bit at zero, then output the complement of each accepted value, keeping the last bit while waiting or after stopping. Simulating a bounded number of steps gives a total approximation with at most $d$ changes. It disagrees at $n$ with the limit of every valid $(d-1)$-change approximation indexed by $n$. By hardness, $A_f$ therefore has no $(d-1)$-change approximation.

Even allowing a total computable cutoff $L(\mathbf e)$, there must be a tuple on which the sampled sequence changes $d$ times and the last change occurs beyond that length. Otherwise simulate the sampler through the cutoff and look at the normalized values. If $d$ changes have occurred, the final bit is known to be $d\bmod 2$. On this decidable branch one could output the known bit with at most one change, sufficient when $d\ge2$. On the other branch the entire sequence would use at most $d-1$ changes. For $d=1$ the assumed cutoff directly decides the limit, which is impossible since $A_f$ is c.e.-complete. This proves the assertion. $\square$

## Consequences and scope

* **Comparison.** At a common power, $R_a(e_1)<R_a(e_2)$ corresponds to $x_1\land\neg x_2$, and inequality of ranks to $x_1\oplus x_2$. Both have $d=2$, witnessed by $00,10,11$. A two-change approximation marks the difference between the c.e. events of a first and a second change. Conversely a difference $B\setminus C$ is approximated by tracking the two enumerations. Thus both problems are complete for differences of c.e. sets, and equality is complete for their complements.
* **Parity.** Parity of the $k$ successes has $d=k$. For any fixed computable sampling rule there are inputs forcing the rule to observe every individual activation separately. No two can be bundled in one observed step on such an input, since there are only $k$ coordinates. The final change can be forced beyond any computable length bound while every proper grouped marginal stays maximally mixed and the trace distance above tends to zero.
* **Limits.** The decision inputs are indices for the specified families. At a given finite length all measurements here mean exact algebraic tests on rational descriptions. No claim about finite-precision experimental detection follows. Each $k$ has fixed site and bond dimensions, which may grow with $k$.

The finite mind-change hierarchy and Boolean alternation are established methods. See [*How to approximate fuzzy sets: mind-changes and the Ershov hierarchy*](https://doi.org/10.1007/s11229-023-04056-y) for hierarchy background and B. Borchert, [*The Complexity of Mind Changes*](https://pure.mpg.de/rest/items/item_1834249_4/component/file_2019496/content#page=8), for related complexity-theoretic methods. The deduction here concerns their simultaneous realization in integral tensor powers and the sampled cuts of one commuting chain. This is a written proof conditional on the stated source constructions. Priority for this combination has not been established.
