# Bounded arithmetic on algebraic boundaries of exact schedules

Let $a\in\mathbb N^d$, $n=\sum_i a_i$, with $0\in\mathbb N$. Use the capacity, connectivity and exponential approximation conclusions of [the algebraic forms theorem](Substitution32.md). In particular the empty schedule is exact.

**Theorem.** Let $T$ be a semilinear additive monoid on $(a,r)$, optionally intersected with finitely many homogeneous linear inequalities with real algebraic coefficients (weak or strict away from zero). Suppose $1\le r\le n$ at all its nonzero points. Let $P(a)$ be an existential predicate with nonnegative integer witnesses bounded by a fixed polynomial in $n+1$, and a Boolean combination of integer polynomial comparisons as its matrix. The following monoid is exactly realizable:
$$
 \{0\}\ \cup\ \{a: \exists r\ge2,\ (a,r)\in T\}
 \ \cup\ \{a:(a,1)\in T,\ P(a)\}.
$$
Here $r$ is hidden. The set is additive because two nonzero witnesses together have at least two marks. One can also start with more hidden counts summing to $n$ instead of $a$ and merge colors after the construction, with the predicate evaluated on the chosen lift.

**Proof.** Use the [single marked use proof](Simul32.md), including its notation for the rectangular construction. Work first with $Mn$ sites by giving each visible use $M$ distinct positions. At position one choose the input type and a mark bit, so the number $r$ of marks is at most $n$. The mark predicate $R$ is now a union of hidden labels. All positions are available for grid flags and arithmetic counts. The bounded arithmetic reduction there works with $n$ in place of $a+1$ for $n>0$, since every input is at most $n$ and $n+1\le2n$. Take $M$ large enough for all these bounds.

Require the semilinear part of $T$ and equal position totals per visible color. In addition allow only zero, the case $r=1$ with all reduced linear conditions and the odd grid size equations, or $r\ge2$ unrestricted by arithmetic. This extra constraint on refined counts is semilinear and additive even before imposing the algebraic tests. Impose the algebraic part of $T$ by the algebraic forms theorem on these types. Its extra position expansion uses the $Mn$ sites as inputs. Run the grid generators on this input class, preserving it and its complement, with no grid rules on its complement. In ordinary witnesses extend these generators by identity. The normalized restrictions of the constant vectors to the input class have the same simultaneous reading there. All tests apply to **each** all-blank basis word because their proofs work for any choice of that word.

Fix a nonzero exact schedule. If any basis word reads at least two marks, it already gives membership in the displayed set. Otherwise every basis word reads exactly one mark. Crucially its location need not be fixed. In the site times all-blank basis $R$ is diagonal with exactly one entry equal to one per basis word, hence rank $\dim H_0$. The restriction to $R$ of each repeated basis vector $e_j$ has one nonzero component $h_j$ at its own marked site. These restrictions are orthonormal, even for different locations. Thus in every grid the injectivity of restriction on the joint fixed space proved in the product lemma still makes $Ae_j$ a basis of that space. The projection identity is unchanged, giving $xy=z$ for each word, in all grids simultaneously. Therefore any one word supplies a qualifying lift and true arithmetic witnesses.

Conversely a lift with one mark and a witness gives ordinary grids sharing that chosen mark. With at least two marks take $A=X=Y=R$ in each grid and all grid permutations identity. The algebraic tests and semilinear rules have ordinary realizations on the same typed list with separate permutations. Taking the strong products for all position expansions proves the assertion, with the common integer base raised to the total expansion factor.

## A boundary that meets infinitely many primitive directions

For [Shah's two-channel question](https://hexagonmath.org/pdf/2612.11774v1#page=17) choose any positive real algebraic $\beta$ and impose $1\le r\le b-\beta a$ away from zero. This gives equality everywhere on and above $b=\beta a+2$, nowhere below $b=\beta a+1$ except zero, and precisely according to $P(a,b)$ throughout
$$
                    1\le b-\beta a<2.
$$
For example take $\beta=\sqrt[3]{2}$ and keep just the points with square $a$ in this band. Every such choice has the same schedules after allowing repetition, namely zero and $b>\beta a$. To see that even primitive points can be selected infinitely often, take $a$ prime and $\beta$ nonintegral. For large such $a$ the unique integer $b$ in the band has $b/a$ strictly between consecutive integers, so $\gcd(a,b)=1$. One may keep all of them or none by predicates true everywhere or nowhere.

