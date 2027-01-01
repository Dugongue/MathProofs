# Selection by subgroup inclusion

Here are alternatives to [Selection, Theorem 3](Selection.md). Use its first successful pair $(p,\mathcal B)$. We know $F\le J$, hence $F\le T$, and $1\ne D_T=D_F\cap Z(T_p)\le D_F$. Also $Z(T_p)\le Z(F_p)$ since $C_L(F)=Z(F)$. Specify one rule by common data such as the selected pair and the current size. Require its tests for $B=F$ as true hypotheses and impose them for $B=T$ on the proposal. Do not let the groups choose different rules.

**Upper estimate.** Let $K_B$ be the subgroup of $B_p$ fixing each relation in $\mathcal B$ individually. Use $U_B=K_B$ if $K_B$ is nonabelian and $U_B=\{x\in K_B:x^p=1\}$ otherwise. Require that the orbits of $U_B$ equal those of $D_B$. Then $D_T\le D_F\le U_T$ gives orbit equality, since $D_F\le K_T$ has exponent $p$. Compute $K_B$ by solvable string comparison on tuples, imposing the relations successively. The abelian case uses the kernel of the $p$-power map. This includes every abelian $F_p$ with arbitrary action by the rest of the group. Using the whole $K_B$ even in the abelian case would lose the cyclic group of order $p^2$ acting regularly with an empty family.

**Central word subgroup.** Use a polynomial-time subgroup construction $W$ preserving inclusions, such as a fixed lower central, derived or lower exponent-$p$ term. Require $W(B_p)\le Z(B_p)$ and require $D_B\cap W(B_p)$ to have the same orbits as $D_B$. Then
$$
                     D_F\cap W(F_p)\le D_T\le D_F
$$
since $W(F_p)\le W(T_p)\le Z(T_p)$. In these series compute commutator subgroups of normal subgroups by normal closure of generator commutators. For the exponent-$p$ step use powers of generators modulo the commutator term, where the relevant quotient is abelian.

**Variable central powers.** Set $z(B)=\log_p\exp Z(B_p)$ and $a(B)=f(z(B))$ for any fixed efficiently computable nondecreasing integer function with $0\le f(z)\le z$. Require
$$
                  D_B\cap Z(B_p)^{p^{a(B)}}\quad\text{and}\quad D_B
$$
to have identical orbits. Put $U_0=B_p'$ and $U_{i+1}=[U_i,B_p]U_i^p$. Require $U_{a(B)}=1$ or that the largest $B_p'$-orbit have size at most $p^{a(B)}$. Either implies that the exponent of $B_p'$ divides $p^{a(B)}$, the second because the order of a permutation of $p$-power order is its largest cycle length.

Now $a(T)\le a(F)$. For $x\in Z(F_p)$ and $t\in T_p$, the commutator $[x,t]$ lies in $T_p'$ and in $Z(F_p)$ by normality of $F_p$ in $J$. It commutes with $x$, so $[x^{p^{a(F)}},t]=[x,t]^{p^{a(F)}}=1$. Hence $D_F\cap Z(F_p)^{p^{a(F)}}\le D_T$ as needed. Abelian exponents are read from generator orders and power images from powered generators. Here $z(B)\le\log_2|\Omega|$ by the cycle argument.

For these central subgroup tests take the kernel of the $p$-power map inside the indicated abelian subgroup first and stabilize the tested relations there as in Selection, Section 2. In each rule equal orbits give identical local translations by regularity.

**A different layer for a normal Sylow subgroup.** Suppose the kernel in $L$ fixing each relation individually has a normal Sylow $p$-subgroup $P$. This is a true hypothesis only. As that kernel is normal in $L$ and $P$ characteristic in it, $P\le F_p$. Thus $P\le K_F\le K_T\le P$. Now use the elementary center of $K_T$ itself as the layer. It contains $D_T$, and the group is exactly recovered and transported by graph comparisons. This rule does not require the preceding orbit tests.
