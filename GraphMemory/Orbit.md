# Universal responses of one fixed maximizing source

There is a connected graph $`X`$ of diameter two on 4033 vertices, a **single computable mixing law** $`\mu`$ on its vertices, and a computable sequence of commuting involutions $`R_i`$ of the full shift such that

```math
h(\mu)=D_X(\mu)=C=\log_2\Theta(X)=\log_2(32\sqrt{63}),
```

```math
D_X((R_i)_*\mu)=C-\frac{2^{-i-4}}{126}(1-\rho_i).
\tag{1}
```

Here $`(\rho_i)_{i\ge0}`$ is a uniform enumeration of **all** lower semicomputable reals in $`[0,1]`$. Each involution is a deterministic sliding block code of memory $`i+1`$ and zero anticipation. There is no external phase, auxiliary randomness or change to the graph. All the recoded inputs have entropy $`C`$. For any prescribed finite $`l\ge1`$ the original law can be fixed so that the entire group of recodings preserves all input block laws through length $`l`$.

This graph has no finite-power attainment and no finite hidden Markov maximizer. The value of its ordinary capacity is computable. The universality in (1) concerns responses **within the orbit of one maximizer**.

## Consequences

* On indices $`i`$, preservation of the unrestricted maximum is $`\Pi^0_2`$-complete. This remains true on the tail $`i\ge m`$ for every fixed $`m`$. The recodings in that tail each change at most a fraction $`2^{-m-2}`$ of the sites almost surely under $`\mu`$.
* A single finite-window involution of this particular maximizing law gives a coupling value of halting degree. More generally all computably enumerable degrees occur.
* For any nonempty finite graph $`J`$, a finite-window involution can be specified effectively from $`J`$ such that its value on this same source determines $`\Theta(J)`$ by an explicit affine change in logarithms.

Indeed enumerate programs listing rationals, take the running maximum starting at zero with all outputs clipped to $`[0,1]`$, and use finite time stages. Index the programs with unbounded effective padding. For totality use the sum of $`2^{-j-1}`$ over halted inputs $`j`$. For a set $`K`$ of computably enumerable degree use a computably enumerable representative and the sum of $`4^{-j}/2`$ over $`j\in K`$. The gap after each digit is three times the remaining tail in the sense that each weight is three times the sum of all later weights. Conversely each lower semicomputable real has computably enumerable degree by its strict rational lower cut, with rational reals handled separately. For the last assertion use $`\rho_i=\log_2\Theta(J)/\log_2\max(2,|V(J)|)`$, which admits increasing rational approximations by the finite definition of independence numbers. Equality $`\rho_i=1`$ is a countable conjunction of recognizable strict lower bounds. Totality is complete for this class since a program can search for a witness to a decidable relation on each input.

## Graph and inputs

Use the complementary pair graph $`F`$ with 126 letters and the independent-sign stack source $`Y`$ of [Information across cuts](Coding.md) with all shifts zero. Its entropy is $`1+\frac12\log_2 63`$, each letter has mass $`1/126`$, and confusable stationary copies agree almost surely. Its law is a computable finitary factor of independent finite-alphabet symbols.

Use eight four-vertex paths labeled by $`(z,w,v)`$ with $`z,w,v`$ binary. Within a path the order of the last two bits $`(r,b)`$ is

```math
(0,1),\ (1,1),\ (0,0),\ (1,0).
```

Take the strong product of $`F`$ and this disjoint union. Fix one color with its sign $`y_*`$ in $`F`$. Join the endpoints of the one path at $`(Y,z,w,v)=(y_*,0,1,0)`$. Add a universal vertex. This is $`X`$.

As in [the one-edge theorem](Edge.md), the path alphabet contributes a factor $`16^n`$ to the code size of the $`n`$th power of $`F`$, before or after the insertion. Partition the paths into edges at fixed $`b`$ for the upper bound and fix $`r=0`$ for the lower bound. The universal vertex can be projected away. This proves the capacity assertion and finite nonattainment. For clarity, the proof excluding finite hidden Markov maximizers in that theorem applies with $`A+4`$ in place of $`A+3`$, where $`A=\frac12\log_2 63`$. At fixed signs the log code bound becomes $`n(A+4)-t|S_n|`$ with $`t=A-\log_2 7>0`$ and signed sum $`S_n`$. Thus maximizing forces fair independent signs and a finite presentation on $`m`$ states would require $`\log_2 m\ge t\mathbb E|S_n|`$ for every $`n`$, which is impossible.

Independently of $`Y`$ use four independent fair bit streams $`z,w,r,b`$. Let $`E_i`$ consist of sites $`j`$ with $`z_j=0`$ and exactly $`i`$ consecutive zeros immediately before $`j`$, preceded by a one. These disjoint events have probabilities $`2^{-i-2}`$. On the set $`A_i`$ of sites in $`E_i`$ with $`w_j=0`$, construct a forest with conditional pinned probability $`\rho_i`$. Mark all sites outside the union of the $`A_i`$.

Here are the details justifying simultaneous construction. Run the forest proof of [the one-edge theorem](Edge.md) separately at each index with initial live singletons only on $`A_i`$ and every mass target relative to membership of zero in $`A_i`$. This is a positive-probability finite cylinder. Probabilities at each stage remain computable by enumerating the finite inspections of $`(z,w)`$ and dividing by this cylinder probability. The real read from future $`z`$ digits of the leader remains atomless even under this conditioning since every single value at any specified leader is null. Hence the same strict threshold searches apply. Positive remaining conditional mass gives positive unconditional leader intensity. Requiring a chosen word of $`s`$ consecutive $`z`$ bits at a leader again retains positive intensity at most $`2^{-s}`$ at stage $`s`$. Pointers go to earlier remaining leaders of this same index, so different forests do not interfere. The countably many probability-one conclusions hold simultaneously, and to answer any one query only its own index is needed. The exceptional infinite initial zero runs form a null event.

Form the parity reading $`u_j=r_j`$ at a mark and $`u_j=r_j\oplus r_k`$ at a pointer to $`k<j`$. Use the delayed reading $`v_j=u_{j-l}`$. Output the letter $`(Y_j,z_j,w_j,v_j,r_j,b_j)`$. This defines $`\mu`$. It is computable and mixing by almost surely finite inspection of independent inputs, as in the previous proofs. The bits $`u`$ are independent fair conditional on $`z,w`$ by triangular independence of every finite set of rows. The map retains $`Y,z,w,r,b`$ and adds only a deterministic track, hence has entropy rate $`C`$.

## Commuting recodings

On $`E_i`$ flip the $`w`$ bit, doing nothing elsewhere. This defines $`R_i`$ on the full shift if the universal vertex is treated as having $`z=1`$ and is left alone. Decisions use only $`z`$, which is unchanged. Thus the maps are involutions and commute. Their modification frequencies follow from ergodicity.

Over a window of length at most $`l`$, conditional on the full $`z,w`$ tracks, the observed $`v`$ bits are independent fair and use only $`r`$ bits strictly before the window. Thus the window of $`v,r,b`$ is uniform product and independent of $`z,w,Y`$. Flipping $`w`$ on any selected $`E_i`$ preserves the joint law of $`z,w`$ by conditioning on $`z`$. This proves the common window assertion for every finite composition.

## Exact maximum over all joinings

Write $`w'`$ for the transmitted bit, allowing any finite set $`I`$ of indices to be flipped. In a confusable stationary joining the $`Y`$ tracks agree by the stack property. The $`z,w',v`$ tracks agree by the edge rule. Hence so do $`w`$ and $`u`$ on the full sequences. The difference of the $`r`$ bits is constant along pointers and vanishes at pinned sites.

The control process $`(Y,z,w',v,r)`$ has rate $`h(Y)+3`$ and contains the shared factor $`(Y,z,w',v)`$ of this same rate. The two controls together therefore have that rate even after adjoining the pinned indicator, a function of $`z,w`$. Conditional on these joint controls, each marginal data bit $`b`$ is fair. Indeed adjoining that data stream adds a full bit of entropy rate by the marginal entropy, forcing conditional entropy one even given every finite control window by the chain rule. Passing to the full controls gives the claim.

Outside the completed square, the path permits at most one off-diagonal cell in the conditional law of the two data bits. The two off-diagonal masses are equal by fairness, so the bits agree. They also agree on pinned sites. The only possible additional joint data entropy is one bit at unpinned sites with $`(Y,z,w',v)=(y_*,0,1,0)`$. Such sites belong to $`A_i`$ for some $`i\in I`$, since all originally one-valued $`w`$ sites are pinned. Their probability is exactly

```math
\sum_{i\in I}\frac{2^{-i-4}}{126}(1-\rho_i).
```

Indeed each $`A_i`$ has mass $`2^{-i-3}`$, the $`v`$ test costs one fair bit independently of the forest, and $`Y`$ is independent. As in the single-edge proof, use common $`Y,z,w`$, flip $`r`$ on every unpinned component, and resample $`b`$ independently just at these exceptional sites. This preserves both marginal laws, keeps $`v`$ equal and attains the upper bound on joint entropy. Subtracting from twice $`C`$ gives the loss displayed above. Taking $`I`$ empty and then singleton proves the theorem.
