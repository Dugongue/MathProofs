# A representation theorem for the cost of ruling out possibilities

## From witnesses to set functions

Let $Z$ be the set of possible common values. A system $J$ has a nonempty set $X_J$ of private witnesses and a family of predicates on $Z\times X_J$. A test chooses finitely many predicates and asks whether one pair satisfies all of them. Its price is the number chosen. For a finite subfamily $P$ write
$$
 E_J(P)=\{z\in Z: \text{no }x\in X_J\text{ satisfies all of }P\text{ at }z\},
 \qquad
 f_J(S)=\min_{P: \ S\subseteq E_J(P)}|P|.
$$
The minimum of the empty family is infinity. Thus $d_J=f_J(Z)$ measures the least price of a finite contradiction. With infinitely many predicates, $d_J=\infty$ need only imply finite satisfiability.

**Theorem 1 (representation).** The functions so obtained are exactly the monotone, subadditive maps $f: \mathcal P(Z)\to\mathbb N_0\cup\{\infty\}$ with $f(\varnothing)=0$ and $f(S)>0$ for nonempty $S$. Finite $Z$ permits a finite realization.

*Proof.* Necessity follows from $E_J(P\cup Q)\supseteq E_J(P)\cup E_J(Q)$ and the availability of a private witness for an empty test.

For sufficiency introduce one private coordinate $x_U\in\{1,\ldots,f(U)\}$ for each $U$ with finite positive price. Allow all tuples. For each label $j$ of this coordinate put in one predicate
$$
 z\notin U\quad\text{or}\quad x_U\ne j .
$$
A test excludes exactly the union of those $U$ whose labels it exhausts. Indeed for each unexhausted coordinate take the least unused label, and for each exhausted coordinate take $1$ if $z$ is outside the union. Thus excluding $S$ costs at least $f(S)$ by monotonicity and finite subadditivity. Buying all the labels of $S$ attains equality for finite positive price. The remaining cases follow from the lower bound and the empty test. $\square$

If predicates depend only on $z$, every finite exclusion is a union of price-one exclusions. Private witnesses therefore change the class of possible laws. Even $f(\{z\})=2$ on a singleton needs such a witness under unit pricing.

## Joining systems

When systems $J,R$ share only $Z$ and their private witnesses are independent, joining the systems gives
$$
 f_{J\cup R}(S)=\min_{U\subseteq S}\big(f_J(U)+f_R(S\setminus U)\big).
$$
Indeed a pair of tests excludes exactly the union of the two excluded sets, because any two surviving witnesses at one $z$ can be paired. Assign each excluded point of $S$ to one responsible test. Conversely any partition yields the upper bound by taking both tests. A repeated join minimizes over ordered partitions into the corresponding number of parts. This proves associativity. Joining a system with an independent copy of itself preserves its function by subadditivity.

Order set functions pointwise. The join formula is the greatest subadditive monotone function below both functions. It is bounded above by either by taking the other part empty. Every common lower bound $g$ of that kind satisfies $g(S)\le g(U)+g(S\setminus U)\le f_J(U)+f_R(S\setminus U)$ for every partition. This identifies gluing with a meet.

If $q:Z\to Y$ forgets part of the interface, the new price of excluding $S\subseteq Y$ is $f_J(q^{-1}S)$, by existential quantification over the forgotten data. Use a surjection to keep the positivity convention. If another system $R$ lives on $Y$, its pullback to $Z$ has price $f_R(qT)$ on $T$. Joining with this pullback and then forgetting agrees with forgetting first and joining on $Y$. At a fixed $y$, one needs some $z$ above $y$ satisfying the first test and an independent witness for the second at $y$. This is equivalent to the two separate existential conditions. Independence is essential. Two equations $x=0,x=1$ become individually satisfiable after forgetting a shared $x$, whereas their conjunction is impossible.

## Which prices can another system see?

Say two systems are interchangeable if every surrounding system with fresh private variables gives the same price of a finite contradiction after joining. Assume $Z$ nonempty.

**Theorem 2 (replacement).** Complete invariants for interchangeability are
$$
 d_J,\qquad h_J(S)=\min\{d_J,1+f_J(S)\}\quad(S\subseteq Z).
$$
It suffices to compare each system alone and with each single predicate on $Z$.

*Proof.* Append the predicate $z\in S$. A contradiction either avoids it or uses it and excludes $S$ internally, so the observed price is $h_J(S)$. Conversely the partition formula at $Z$ gives
$$
 d_{J\cup R}=\min\{d_J,\inf_{S\subsetneq Z}(h_J(S)+f_R(Z\setminus S)-1)\}.
$$
The nonempty complement costs at least one to exclude. Thus capping at $d_J$ leaves the outer minimum unchanged. $\square$

This invariant can lose information. On $Z=\{a,b\}$ take prices $f(Z)=2$, $f(\{b\})=1$, $f(\{a\})=1$ or $2$. Both choices satisfy Theorem 1 and have the same invariant. They differ if an external restriction to $\{a\}$ comes free.

**A smaller family of predicates.** Call $A$ attainable if it is the set of surviving shared values for some finite test in the allowed systems. Suppose that for each disjoint pair of nonempty attainable sets $A,B$ there is an allowed single predicate with truth set $H$ containing $B$ and missing $A$. Then the internal price and the prices with just these single predicates still determine interchangeability within the allowed systems.

Indeed consider a least contradiction after joining $J$ and $R$. If one side already contradicts itself, transfer its internal price. Otherwise the two finite tests have disjoint nonempty survivor sets $A,B$. Adjoin a separating predicate to $J$. Its measured price is at most one plus the cost paid on $J$. For a system $J'$ agreeing in all the specified measurements, the same bound holds. Either $J'$ has an internal contradiction within that bound, which suffices since the test on $R$ costs at least one, or it excludes $H$ for at most the cost paid on $J$. This excludes $B$ as well. Transfer in both directions to get equality, including infinite prices.

For affine systems over a field the attainable nonempty sets are affine subspaces. For disjoint $a+U,b+V$, choose a functional annihilating $U+V$ but nonzero at $a-b$. Its level through $b$ separates the two sets. This explains why a single scalar equation is enough even when each observation returns an entire vector.

## The limit of finite evidence

If the total assignment space is compact and each predicate defines a closed set, infinite contradiction price is equivalent to a global solution by the finite intersection property. Without such a hypothesis, on a singleton interface take a private natural number $x$ with predicates $x\ge n$ for every natural $n$. Its entire function $f$ agrees with that of the empty system. Exactly one has a global witness. Thus even access to every finite contradiction price under every gluing cannot in general recover existence.
