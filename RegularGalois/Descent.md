# A reduction that allows extra constants

**Target.** For a finite group $G$, write $R(G)$ for a regular $G$-extension of $\mathbf Q(T)$ existing. Write $A(H)$ for the existence of a geometrically integral cover of the line defined over $\mathbf Q$, of any degree, whose geometric monodromy is $H$. Its Galois closure may have arbitrary constants. These are the regular and absolute versions in [Fried, Appendix A.1](https://arxiv.org/pdf/math/0611591#page=38).

## 1. An individual equivalence

For every $G$ we construct an explicit $W$ for which
$$
                   R(G)\iff A(W).
$$
The kernel of $W\to G$ is metabelian. This preserves solvability when $G$ is solvable. The implication from right to left uses no rationality assumption on a marking of the geometric group.

**Construction.** Set $n=|G|$ and let $D$ consist of the identity and any generating set. Use colors $X,Y,Z_d$ for $d\in D$, each indexed by $i\in G$. Inside the space of binary vectors on these positions take the subspace
$$
 C=\{(x,y,z): z_{d,i}=x_i+y_{id}\}.
$$
Choose distinct odd primes $p_c$ for the colors. Put $V_c=\mathbf F_{p_c}^{G}$ additively and $V=\prod_c V_c$. A bit in $C$ acts by its sign on the corresponding coordinate of $V$. Let $G$ permute the indices by left translation throughout. Set
$$
 W=V\rtimes(C\rtimes G).
$$

**Automorphisms.** We show that there is a homomorphism $\rho\colon \operatorname{Aut}(W)\to G$ whose restriction along conjugation by $W$ is the original projection $W\to G$.

1. The action of $C\rtimes G$ on $V$ is faithful, so $C_W(V)=V$. Every minimal normal subgroup lies in $V$, since one disjoint from $V$ would centralize it. Each $V_c$ is minimal normal. Indeed all coordinate sign patterns occur in its color, so invariant subspaces are sums of coordinate lines, and the shifts act transitively. Thus $V$ is the socle and the distinct prime parts $V_c$ are characteristic.
2. In $W/V$ the subgroup $C$ is the unique largest abelian subgroup by order. An abelian subgroup with image $H\le G$ has intersection with $C$ contained in $C^H$. For $h=|H|>1$ its order is at most $h\,2^{2n/h}<2^{2n}=|C|$, by the free action on the two index sets for the independent bits. The strict inequality follows from $h<4^{h-1}$ and $n\ge h$. Thus every automorphism induces an automorphism of $C$ in the quotient.
3. The simultaneous character spaces for $C$ within each $V_c$ are its distinct coordinate lines. Each automorphism therefore permutes these lines separately within each color. Conjugation transports the signs accordingly, so the permutations preserve the displayed binary subspace. Write $\pi,\tau,\sigma_d$ for these permutations on $X,Y,Z_d$. Comparing the independent $x,y$ bits in the defining relation gives
$$
 \sigma_d(i)=\pi(i),\qquad \sigma_d(i)d=\tau(id).
$$
Taking $d=1$ identifies $\tau=\pi$, then $\pi(id)=\pi(i)d$ holds for generators and hence for every group element. Thus $\pi(i)=\pi(1)i$. Reading the common left translation gives $\rho$, a homomorphism. The inner action visibly gives $W\to G$.

**Descent.** In a witness for $A(W)$ let $\Gamma$ be the arithmetic group of the Galois closure and identify its normal geometric subgroup with $W$. Conjugation followed by $\rho$ gives $\Gamma\to G$ already surjective on $W$. The kernel field has group $G$ and geometric group $G$, hence has constants exactly $\mathbf Q$. This proves $R(G)$.

**Reverse implication.** Regular realizations lift along split extensions with finite abelian kernel in characteristic zero over $\mathbf Q$. See [Fried's wreath argument](https://webapps.math.uci.edu/~mfried/deflist-cov/RIGP-splitab.html). In detail, if $H$ is regularly realized and $M$ is a finite abelian $H$-module, start with a regular realization of the abelian group $M$. Over the $H$-field translate its independent parameter by a generic rational multiple of an element with trivial $H$-stabilizer, after moving infinity away from the branch locus. Disjoint geometric branch sets give $M^H\rtimes H$ with $H$ acting by regular permutation, as in [§4 of the main proof](Wreath.md). Here $M^H$ denotes a product indexed by $H$. The map on that product given by $(m_h)\mapsto\sum_h h\cdot m_h$ is an equivariant surjection. Take the corresponding quotient and a general line by Bertini. Apply this first to $C$ and then to $V$ to obtain $R(W)$, which implies $A(W)$.

**What remains.** There is no construction here of $A(W)$ for all inputs. The equivalence identifies the exact geometric realization that would suffice. Replacing $W$ by an arbitrary overgroup containing it as a subgroup would lose the argument.

## 2. What conjugating an auxiliary realization can recover

Let $K/\mathbf Q$ have degree $d$ and let $F/K(T)$ be regular Galois. Take all $d$ conjugates over a normal closure $L$ of $K$, and form their compositum over $L(T)$. Suppose a rationally regular Galois quotient with group $H$ occurs over $\mathbf Q(T)$. Write $\Gamma$ for the arithmetic group of the compositum and $N$ for its geometric subgroup, which maps onto $H$ by regularity. After extension of constants to $\overline{\mathbf Q}$, $N$ embeds into a product of $d$ coordinate groups. Denote the coordinate kernels by $N_i$.

All $N_i$ have the same image $B$ in $H$. Each image is normal because $N$ surjects, and arithmetic conjugation permutes the coordinates transitively. A left-nested commutator from $N_1,\ldots,N_d$ vanishes in each coordinate. Thus $\gamma_d(B)=1$ for $d\ge2$. For $d=1$ the kernel is trivial. The regular quotient $H/B$ is therefore geometrically present in every individual coordinate field. In particular when $H$ has trivial Fitting subgroup the entire quotient must already be common to all conjugates.

If the branch sets are pairwise disjoint, $N$ is the full direct product. Distinct factors commute and have identical normal images, so $H$ is abelian for $d>1$.

There is a useful intermediate bound when the constant permutations are $S_d$. For $I\subseteq\{1,\ldots,d\}$ let $N[I]$ be the subgroup supported on $I$. Its image is normal and unchanged on replacing $I$ by any translate. Two such images with support sizes summing to at most $d$ commute, since the supports can be moved apart. If each geometric branch point lies in at most $\lfloor d/2\rfloor$ conjugate branch sets, all geometric inertia images commute pairwise. These generate $H$, so it is abelian. This last argument still works after a nonconstant rational substitution over $\mathbf Q$, since the pulled-back supports are contained in inverse images of the original supports and the action on constant embeddings is unchanged.

## 3. A stabilized embedding problem

Here is an additional consequence of the symmetric construction. Let $k=\mathbf Q(u)$ and let $L/k$ be a given regular $A$-extension. Let $B\to A$ be an epimorphism with kernel $N$. Assume the map from the absolute Galois group of $k$ to $A$ lifts continuously to $B$, without requiring surjectivity. Then for every sufficiently large $n$ one can regularly realize
$$
 B^n_A\rtimes S_n,\qquad B^n_A=\{(b_i)\in B^n\mid \text{all images in }A\text{ coincide}\},
$$
above the original $L/k$.

**Proof.** Let $B_0$ be the image of the lift, with field $L_0$. Apply [Koenigsmann, Theorem 1.1](https://ems.press/content/serial-article-files/31526#page=2) over $k$ to the split problem $N\rtimes B_0\to B_0$, with conjugation action through $B$. This gives a pointed curve $C/k$ and a solution over $k(C)(z)$ regular over $L_0(C)$ in the sense that this is the full constant field relative to $z$.

At its rational point $P$ choose a general function with pole $nP$, $n\ge 2g(C)+3$. It has simple distinct finite branch values. Indeed length-four jet separation by Riemann–Roch excludes a higher finite critical point or two finite critical points with equal values by incidence dimension. Its geometric group is transitive and generated by transpositions, hence $S_n$. The closure is regular over $k$ and disjoint from $L_0$.

Use the translations of §4 in [the main proof](Wreath.md) over $k(s,z)$, where $s$ is the chosen function. The conjugates have disjoint branch sets in $z$ over $\overline{k(s)}$. The resulting group is
$N^n\rtimes(B_0\times S_n)$.
Indeed choose transversal lifts of the $n$ embeddings fixing $L_0$, possible by disjointness. In the wreath embedding the $B_0$ coordinates therefore coincide, and the geometric kernel over $\overline{k(s)}(z)$ has full order $|N|^n$. The projection onto $B_0\times S_n$ is surjective and the field of constants relative to $k$ is exactly $L_0$, by the degree calculation after extension to $\bar k$.

The map $((x_i),b,\pi)\mapsto((x_i b),\pi)$ is a surjection onto the displayed target. Its kernel projects onto $\ker(B_0\to A)$, so the quotient's constants relative to $k$ equal $L$. As $L/\mathbf Q$ is regular, this is a rationally regular cover in three variables. Geometric Bertini twice gives a general rational line $s=au+b,\ z=cu+d$. Its projection onto $u$ is an isomorphism, so the given $A$-quotient is preserved. This proves the assertion.

For $n\ge5$ and $n!/2>|N|$, any surjection over $A$ from this group back to $B$ forces $N$ abelian. It kills $A_n$. The coordinate copies of $N$ have identical commuting images and the image of $S_n$ is cyclic of order at most two and centralizes them. Together they must generate $N$. Conversely, for abelian $N$ and $n\equiv1\pmod{\exp N}$ the formula $(x_i b)_i\mapsto(\prod_i x_i)b$ ignoring the permutation is independent of the common lift $b$, multiplicative and surjective. This isolates the failure of this particular extraction for nonabelian kernels.
