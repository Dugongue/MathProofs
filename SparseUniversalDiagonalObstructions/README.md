# Universal diagonal obstructions with sparse factorizations

We strengthen *Every finite simplicial complex occurs in integral rank-two completion*. For a finite set of signed squarefree integers define the incidence graph to have one vertex for each integer and one for each positive prime dividing at least one of them. Join a prime to the integers it divides.

**Theorem.** In the universality theorem for diagonal-only symmetric integer completion of rank at most two, the entire list of fixed and optional entries can have an incidence graph of maximum degree three and girth greater than any prescribed integer $g$. Thus each entry has at most three prime factors, and each prime divides at most three entries. Each optional entry is still a single positive prime. The full list still admits rational and all integral local completions, and $-1$ is its only negative entry.

**Corollary.** Among lists satisfying these factorization restrictions and passing every local test, there are still minimally infeasible lists of unbounded size, even with girth tending to infinity.

## Proof

Use the fields $K_T$ from the prime selection lemma of the companion proof, one per maximal face $T$. We write $b_T$ for the selected narrow class of order four and $c_T=b_T^2$ for the class of the unique prime above two. The lemma lets us choose as many fresh primes as needed with any prescribed tuple of powers of $b_T$ across the fields. Each such rational prime splits in $\mathbb Q(\sqrt2)$ and in every $K_T$. Whenever we assign several primes we take them distinct and different from the two inert primes below.

Keep the three fixed entries $1,-1,a$ of the companion proof. The value $a$ is the product of two distinct primes inert in $\mathbb Q(\sqrt2)$ and is a positive norm in all $K_T$.

We describe the remaining entries by multiplication of distinct primes. For any pair of consecutive primes in a chain, add their product to the fixed entries. All primes along one chain receive the same selected class in each $K_T$. Thus each consecutive product is a norm by taking conjugate choices of prime ideals. Conversely, in any realization the anchors $1,-1$ give a norm form and knowing any one prime in the chain is a norm forces all of them to be norms by prime cancellation.

For a ground-set vertex $i$, start a chain at its optional prime $p_i$. Assign every prime on that chain the class $1$ in $K_T$ if $i\in T$ and $b_T$ otherwise. Reserve two distinct new positions $u_{i,U},v_{i,U}$ on the chain for each occurrence of $i$ in a minimal nonface $U$. These positions are used once each. A chain with no occurrences may consist just of $p_i$.

Start one additional chain at a prime $z$ having prescribed class $c_T$ in each $K_T$. All primes on this chain have that same class. Add the fixed entry $2z$. Reserve one new position $z_U$ for each minimal nonface $U$. On every chain insert enough fresh intermediate primes that between any two consecutive reserved positions, including the start, the chain has more than $g$ steps.

For each minimal nonface $U$, choose $j(U,T)\in U\setminus T$ for each $T$. Give each $i\in U$ a fresh prime $r_{i,U}$, of class $c_T$ when $i=j(U,T)$ and of class $1$ otherwise. Add the fixed entry

$$
u_{i,U}v_{i,U}r_{i,U}.
$$

When $r_{i,U}$ has trivial class in $K_T$, use opposite orientations on the first two primes to realize this norm. When it has class $c_T$ the first two primes have class $b_T$ because $i\notin T$. Use the specified orientations on both. Their combined class $b_T^2=c_T$ cancels the last class. Conversely, if $p_i$ is a norm, both chain positions are norms and two cancellations force $r_{i,U}$ to be a norm.

It remains to ensure that having all $r_{i,U}$ as norms forces $z_U$ to be a norm. List these primes as $r_1,\ldots,r_h$. For $h=1$ add the fixed product $r_1z_U$. It is represented in all $K_T$ since both classes are $c_T$. For $h\ge2$ put $s_1=r_1$, $s_h=z_U$, and choose fresh primes $s_j$ at indices $1<j<h$. Assign to $s_j$ the product of the selected classes of $r_1,\ldots,r_j$ in each field. The convention is consistent for $s_h$ since exactly one $r_i$ has class $c_T$. Add all entries

$$
s_{j-1}r_j s_j,\qquad 2\le j\le h .
$$

Each triple has product class one as every class used here has square one. In the converse direction two successive prime cancellations at each step give the required implication.

For $S\subseteq T$, the norm of $K_T$ now represents all fixed and requested optional entries. If $S$ contains a minimal nonface $U$, the preceding implications give the norm $z_U$ and hence the norm $z$. Cancel it from $2z$ to obtain the norm two. Rigidity at $1,-1,2$ contradicts representation of $a$, as in the companion proof. Local feasibility follows there as well: the hyperbolic plane works away from two and $x^2-2y^2$ at two.

All entries are distinct by construction. Each prime belongs to at most two consecutive chain products and at most one other entry, or to at most two entries in the multiplication steps. Entry degrees are at most three. On deleting the chain products from the incidence graph one gets a forest: each nonface uses a separate path of successive products with its private input branches and distinct reserved leaves. The other components are isolated edges, stars or vertices. Every cycle in the full graph must therefore use a chain product, and the intervening chain vertices have degree two until a reserved position or start is reached. Such a cycle traverses a full segment of more than $g$ steps, proving the girth assertion.

For the corollary take the complex of all proper subsets of a ground set of size $r$. The full list is infeasible. Any inclusion-minimal infeasible sublist must retain all $r$ optional primes, since deleting any one from the full list gives a feasible list. The degree, girth and local properties persist under taking sublists. Let $r$ and $g$ tend to infinity. $\square$
