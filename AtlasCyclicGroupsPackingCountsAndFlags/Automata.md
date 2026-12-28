# Reset words with arbitrary generating sets of cyclic translations

**Proposed theorem.** Every finite cyclic group is a Černý group. Explicitly, let an automaton on $G=\mathbb Z/n\mathbb Z$ contain translations by any generating set of $G$, as well as arbitrary further maps. If some word maps all states to one state, then one does so in length at most $(n-1)^2$.

This is a proposed proof of Conjecture 2 in B. Steinberg, *Černý's conjecture and group representation theory*, arXiv:0808.1429. It concerns cyclic regular actions. It makes no assertion for arbitrary synchronizing automata. We combine Steinberg's filtration with simultaneous averaging inspired by L. Dubuc's circular case (*Sur les automates circulaires et la conjecture de Černý*, RAIRO 32 (1998), 21–34). A short-relation lattice selects the quotient in which to do the averaging. The proof is written for independent review.

## 1. Filtration and paths

The case $n=1$ is immediate. Retain an inclusion-minimal generating list of translations and call all other letters extra. Write $D$ for the directed diameter with this list.

Assume $n>1$. For a nonempty proper set $S$ let $f=\mathbf1_S-|S|/n$ and $\rho(w)f(x)=f(xw)$, so $\rho(uv)=\rho(u)\rho(v)$. An extending word has positive coordinate sum on $\rho(w)f$, equivalently its preimage of $S$ is larger than $S$.

Distinguish the chosen generators from all extra letters. Let $W_j$ be the rational span of pullbacks of $f$ using at most $j$ extra letters, with $W_{-1}=0$. Let $s$ be the last index for which $W_s$ has only zero-sum vectors. It exists by synchronization. The inclusions through $W_{s+1}$ are strict since equality would imply invariance under every letter. Write $U_j=W_j/W_{j-1}$, $d_j=\dim U_j$ and $w=\dim W_s$.

Suppose for some $0\le i\le s$ a collection of translations of generator length at most $L$ has operators spanning the image of the group algebra on $U_i$, and a strictly positive weighted sum of these operators is zero there. Then there is an extending word of length at most

$$
1+w-d_i+L.
$$

Indeed $U_0$ is generated under translations by $f$. Each later $U_j$ is generated under translations by the extra-letter images of the preceding quotient, since these maps send $W_{j-2}$ into $W_{j-1}$. Starting from any such generating collection, translation words of length at most $d_j-1$ suffice to span by strict dimension growth until invariance. At stage $i$ use the specified collection instead. Some final extra letter followed in operator application order by coordinate summation is nonzero on $W_s$ and vanishes on $W_{s-1}$, since outer translations preserve sums. Thus some path of these choices has nonzero evaluation. Fix its choices except the translation at $i$. The weighted sum of evaluations vanishes since the average drops the vector into $W_{i-1}$ and the remaining maps kill this contribution. Some evaluation is positive. The length is bounded by $s+1+L+\sum_{j\ne i,\,0\le j\le s}(d_j-1)$ as claimed.

In particular the full group works with $L=D$, its directed Cayley diameter, since the group sum kills zero-sum vectors. With slack $e=n-1-w$, length at most $n$ follows whenever $L\le d_i+e$. Starting with a singleton at a collision of a noninjective letter gives size at least two at cost one. At most $n-2$ further extensions by preimages suffice, giving $1+n(n-2)=(n-1)^2$.

Write $t=s+1$ for the number of layers through $s$. Over the complex numbers the regular cyclic module has one line per character. Over the rationals the irreducible blocks are the characters of each exact order dividing $n$, by the cyclotomic factorization of $x^n-1$. Each layer consists of entire blocks, disjoint across layers, excluding the trivial character. In particular $t\le\tau(n)-1$, where $\tau$ counts divisors.

Insert one translation per layer with one extra letter applied immediately after each translation in operator application order. For fixed extra letters the resulting coordinate sum is a function

$$
P(g_0,\ldots,g_{t-1})=\sum_{\chi_i\in U_i} c_{\chi_0,\ldots,\chi_{t-1}}\prod_i\chi_i(g_i).
$$

Membership denotes occurrence of the character. Indeed the intermediate extra letters descend to maps between successive quotients and the last extra letter followed by summation kills $W_{s-1}$. Diagonalize the translations. Some choice of extra letters gives a nonzero function by the filtration argument. Fix it. Under failure of extension in length $n$, $P$ is nonpositive whenever the total translation cost plus $t$ is at most $n$.

By the local test we may assume $D>\varphi(n)$, since the primitive block of dimension $\varphi(n)$ lies in a layer or contributes to the slack $e$. There is a one-step allowance. If $n$ has at least two prime divisors and at most one point $z$ requires more than $\varphi(n)$ steps, with $D\le\varphi(n)+1$, the full average suffices except possibly when the primitive block alone fills its layer. In that layer take as weights the sum of indicators of the complements of $z+A$ and $z+B$ for subgroups of distinct prime orders. The weights are positive except at $z$. Each primitive character sums to zero on both cosets and on the group. All translations except $z$ span since the full sum acts as zero.

## 2. Two successive averages

Let $H\le G$ have order $h$, with quotient identified with $\mathbb Z/m\mathbb Z$, $m=n/h$. Suppose every element above label $c+j$ has a positive-generator word (allowing the empty word) of cost at most $L+j/b$ for $0\le j<m$, with a common offset $c$ and integer $b\ge1$. Let $q_i$ be the largest multiplicity of any complex $H$-character in the restriction of layer $i$.

**Lemma.** Extension in length at most $n$ follows if

$$
t(L+1)+\frac1b\max\left(m-t,\ \sum_i(q_i-1)\right)\le n. \tag{1}
$$

The term $m-t$ can be dropped if some layer has no $H$-fixed character.

**Proof.** Suppose extension fails. Average $P$ independently over the $H$-cosets at every position. If a layer has no fixed character the result vanishes identically. Otherwise each surviving term is a constant times $\prod_i\lambda_i^{j_i}$, with distinct nontrivial $m$-th roots $\lambda_i$ because layers are disjoint. The offset affects only the constant. In particular $t\le m-1$ and

$$
\sum_{j_i\ge0,\ \sum_i j_i\le m-t}\prod_i\lambda_i^{j_i}=0.
$$

Indeed the sum is the coefficient of $z^{m-t}$ in $1/((1-z)\prod_i(1-\lambda_i z))$. The denominator divides $1-z^m$ with complementary factor of degree $m-t-1$. Each summand of the resulting sum of averaged evaluations is nonpositive by (1). Thus the average vanishes throughout this simplex. If layer $i$ has $e_i$ fixed characters, then $\sum_i e_i\le m-1$. The box $0\le j_i<e_i$ lies in the simplex, so separate Vandermonde interpolation gives vanishing of the average everywhere.

Now take the larger box $0\le j_i<q_i$. By (1) all choices of lifts give nonpositive evaluations. Their average being zero, each evaluation vanishes. Yet these choices span the algebra image on every layer. Indeed Fourier separation over $H$ isolates each restriction class. Within one class the characters divided by any one member are distinct quotient characters, so the indicated consecutive labels span by Vandermonde interpolation. By multilinearity this forces $P$ to vanish identically, a contradiction.

We have

$$
\sum_i q_i\le n-1,\qquad \sum_i q_i\le m\tau(h).
$$

For the second bound, multiplicities on a layer are constant on each Galois orbit of $H$-characters by rationality. Sum over one representative per order. Each occurs at most $m$ times across the layers by regularity. Thus for $b\ge2$ it suffices that $2t(L+1)\le n$. For $h\ge3$ it suffices that $4t(L+1)\le n$, since $\tau(h)\le3h/4$ (proper divisors are at most $h/2$, with $h=3$ immediate). A unit generator is already covered by $h=b=1,L=0$.

### A letter of prime order

Suppose a generator has prime order $h$ and a second generator projects to a quotient generator modulo its subgroup $H$. Then every order works. In a layer without fixed characters the dimension is $(h-1)q_i$ by rationality. Use all $H$ shifts with the first $q_i$ powers of the second generator. This kills the layer and spans as above at cost $h-1+q_i-1\le d_i$, so the local test applies.

Otherwise $t\le m-1$. With $L=h-1,b=1$ the first average costs at most $m+t(h-1)\le n$. In the second average omit $H$ shifts on layers wholly fixed by $H$, costing $q_i=d_i$ including the extra letter. On a mixed layer with fixed dimension $e_i\ge1$ and common nontrivial multiplicity $f_i\ge1$, the cost including the extra letter is

$$
h-1+\max(e_i,f_i)\le e_i+(h-1)f_i=d_i.
$$

So both averages fit.

## 3. Short relations

Let $l$ be the length of the minimal list. We may assume $l\ge2$ and no unit generator. Its relation lattice $\Lambda\subseteq\mathbb Z^l$ has index $n$. Let $\lambda_1\le\cdots\le\lambda_l$ be the successive minima in the $\ell^1$ norm, attained by independent relations in this order. By Minkowski's second theorem for the cross-polytope of volume $2^l/l!$,

$$
\prod_j\lambda_j\le l!n,\qquad D\le\sum_j\lambda_j.
$$

For the second bound reduce each integral vector by the chosen relations into their centered parallelepiped. In coordinate $i$ shift by the floor of half the sum of absolute $i$-coordinates of the relations. All remainders are integral, so this common shift gives nonnegative representatives of total length at most the sum of the norms. It preserves coverage. Put

$$
R=n/\varphi(n),\quad Q=\prod_{j<l}\lambda_j.
$$

Since $\lambda_l\ge D/l$, we have $Q<l\,l!R$.

Take a primitive integer normal $u$ to the first $l-1$ relations. Put $b=\max |u_i|$, choosing sign so a coordinate equals $b$. Let $H$ be the image of the integral kernel of $u$ in $G$. Then $G/H$ is identified with $\mathbb Z/m\mathbb Z$ by the form $u$ modulo $m$, since $u$ maps onto the integers and $u(\Lambda)$ has index $m$. The cofactor vector of the short relations is the primitive normal times their index in the integral kernel, up to sign. Indeed take a kernel basis and extend by a vector pairing to one with $u$, then expand the determinant. That index is divisible by $h=|H|$ and the minors have magnitude at most $Q$ by Hadamard. Thus $hb\le Q$.

The same shifted parallelepiped argument in the short span gives representatives of a common translate of $H$ at cost at most $\sum_{j<l}\lambda_j\le Q$ since every minimum is at least two. To reach consecutive quotient labels, represent $j\bmod b$ by a positive word of length at most $b-1$ on the coordinates of $u$ modulo $b$, possible by primitivity. Its integer value is between $-b(b-1)$ and $b(b-1)$. Add copies of the generator of value $b$ to reach $j+b(b-1)$. The cost is at most $j/b+2(b-1)$. Combining the two words meets the hypotheses of Section 2 with $L+1\le3Q$.

Consequently it suffices that

$$
12Q\tau(n)\le n. \tag{2}
$$

Here and below there are two exceptional pairs for this shortcut. If $h=b=1$ there is a unit. If $h=2,b=1$ all generators project to $0,\pm1$ modulo $m$. In the absence of a unit $m$ must be odd, and lifts in the list of $\pm1$ have order $m$. Generation then requires the involution itself, covered by the prime-order argument.

## 4. Three or more generators

Let $r$ be the number of distinct prime factors of $n$. Then

$$
R\le r+1,\qquad
\frac{\varphi(n)}{\tau(n)}
=\prod_{p^a\parallel n}\frac{p^{a-1}(p-1)}{a+1}.
$$

The first inequality bounds the $j$-th prime below by $j+1$. The second ratio for fixed $r$ is minimized on the product of the first $r$ primes, by increasing factors separately. At $r=5,6,8$ the minima are $15,90,6480$ respectively.

Each indispensable generator has a private prime dividing every other generator but not itself, by minimality. These primes are distinct. For any ordering of the generators let $v_i$ be the successive subgroup growth factors. Then $v_i$ is at least its private prime by reduction modulo that prime, $\prod v_i=n$, and $D\le\sum_i(v_i-1)$ by lifting successive cyclic quotients. The ratio of this sum to the product decreases weakly in each variable.

If $l\ge4$, then $r\ge l+4$. For $l=4$, $D/n\le13/210$ using the first four primes, forcing $R>210/13$. For $l\ge5$, sorting the factors and using the lower bounds $i+1$ gives $D/n\le1/(2(l-1)!)$, forcing $R>2(l-1)!$. Thus $\varphi(n)/\tau(n)\ge12l\,l!$ by the eight-prime value and induction, since adding the next prime after $l+4$ primes multiplies the minimum by at least $l+4$ (all primes after two are odd). This gives (2).

For $l=3$ we must have $r\ge6$. For $r=3$ use $D/n\le7/30<4/15\le1/R$. For $r=4,5$ the generator with largest private prime has subgroup size $x\ge5$ and index at least six from the other two private primes. By taking shortest paths in the quotient followed by powers in the subgroup,

$$
D\le x+n/x-2\le n/5+3\le\varphi(n).
$$

The last inequality uses $R\le35/8$ and $n\ge210$ for four primes, $R\le77/16$ and $n\ge2310$ for five. For $r\ge6$, $Q<18R$ and $\lambda_3>\varphi(n)-Q$. Now $\varphi(n)\ge90\cdot2^r$ and $R\le r+1$ give $18R/\varphi(n)<1/40$, so $Q<6R/(1-18R/\varphi(n))<7R$. Inequality (2) follows from $84<90$.

## 5. Two generators

For $l=2$ sharpen the lattice estimate. After interchanging coordinates the primitive normal is $(b,\pm a)$ with $0\le a\le b$. Write $\lambda=\lambda_1$. Then $\lambda=h(a+b)$, since the integral kernel is generated by a primitive vector of norm $a+b$ whose image has order $h$. Representatives of a translated $H$ cost at most $(h-1)(a+b)$ by using zero through $h-1$ copies of that vector and shifting its negative coordinate if necessary.

For the quotient choose between zero and $b-1$ copies of the second generator to reach the required residue modulo $b$, then use the first generator. With the positive sign aim at $j+a(b-1)$ and with the negative sign at $j$. In both cases the cost is at most $j/b+(b-1)(1+a/b)$. Consequently

$$
L+1\le \lambda-a/b,\qquad
B=hb,\qquad
D\le L+(m-1)/b<n/B+\lambda-1,\qquad
\lambda\le\min(2B,\sqrt{2n}).
\tag{3}
$$

The construction also works with any nonzero relation: divide its coordinates by their common factor to obtain the primitive kernel direction, then use the actual order $h$ of that direction's image. It divides the common factor. The square-root bound is used only for a shortest relation.

For $r\ge5$ we have $\lambda<4R$ and $\lambda_2>\varphi(n)-\lambda$, hence $\lambda<2R/(1-4R/\varphi(n))<3R$ using $\varphi(n)\ge15\cdot2^r$. Therefore $4t\lambda\le n$ by the five-prime bound, sufficient by Section 2 and the exceptions already handled.

For $r\le2$ we have $\varphi(n)\ge n/3$. Any generator of order $3\le x\le n/3$ gives $D\le x+n/x-2\le n/3+1$. Only the final power and a farthest quotient vertex could require more than $\varphi(n)$ steps. A quotient vertex at distance $n/x-1$ is unique if present since a shortest path visits the whole quotient. Apply the one-step allowance of Section 1. Otherwise the only possible orders are two and $n/2$, and generation without a unit requires the involution, handled in Section 2.

For use below, when $B\ge6$ for a shortest relation, (3) gives

$$
D<\max(n/6+11,\ 2\sqrt{2n}-1). \tag{4}
$$

Indeed for $B\le\sqrt{n/2}$ use convexity of $n/B+2B-1$ and for larger $B$ use $\lambda\le\sqrt{2n}$.

### Four prime factors

Here $R\le35/8$ and $n\ge210$. Each generator has order or index below five, since otherwise $D\le n/5+3\le\varphi(n)$. Orders two and three were covered. For order four use its subgroup and the other generator in the quotient, so $L=3,b=1,h=4$. Both budgets in (1) are at most $3t+3n/4\le n$ since $n/\tau(n)\ge210/16$ by the prime product formula for $n/\tau(n)$.

The two indices must therefore be $2,3$ or $4,3$ since they are coprime. Each coordinate of a relation is divisible by the other generator's index. If $B\ge6$, (4) is at most $\varphi(n)$ by $n\ge210$ and $R\le35/8$. Otherwise neither coordinate can vanish since the orders exceed five. The absolute coordinates are $2,3$ or $4,3$ up to order. Thus $h=1,b\ge3,\lambda\le7$, and $7\tau(n)+n/3<n$ suffices in (1).

## 6. Three prime factors

Here $\varphi(n)\ge4n/15$ and $n\ge30$. If some generator has both order and index at least four, let $x$ be the smaller of the two. For $x\ge5$ we get $D\le n/5+3\le\varphi(n)+1$. For $x=4$ we have $n\ge60$ and $D\le n/4+2\le\varphi(n)+1$. In both cases the possible last point is unique by the quotient argument of Section 5. Orders two and three are already covered. Thus the indices are two and three.

### Saving four layers

In this case we may assume $t\le\tau(n)-5$. First a layer consisting only of prime-order blocks satisfies the local test. For each prime $p$ present take a generator projecting nontrivially modulo $p$ and use the interval of powers zero through $p-1$. The convolution of the interval sums kills the layer and costs $\sum(p-1)=d_i$. Its support spans. Indeed averaging over all intervals except the one for $p$ kills the other blocks while giving nonzero multipliers at order $p$ by coprimality of the lengths with $p$. Varying the remaining interval separates the order-$p$ characters. This proves spanning over the complex numbers and hence over the rationals.

Thus each layer uses a composite order and $t\le\tau(n)-4$. At equality every composite order occurs, each in its own layer with possible prime blocks. Consider the order-six layer. The generators project modulo six to elements of orders three and two. If order two or three occurs in this layer use all six quotient elements with uniform weights, represented by words of length at most three. This costs at most the dimension of the blocks of orders dividing six in the layer. Otherwise use the complementary coset weights of Section 1 modulo six, omitting the unique element requiring three steps. They cost two, annihilate the primitive block and span on it. In the latter construction the total weight can be seven or ten by doubling the summand with support size three.

If the third prime $p\ge5$ also occurs, choose the preceding total (six, or a choice between seven and ten) indivisible by $p$. The resulting integer-weighted sum on chosen lifts has nonzero multiplier at every order-$p$ character. Otherwise its polynomial of residues modulo $p$ would be a multiple of $1+x+\cdots+x^{p-1}$, forcing the total divisible by $p$. Convolve with the $p$-interval above. Averaging over that interval kills order $p$ and acts invertibly on all the other blocks. Averaging over the earlier weights instead isolates order $p$. Thus the support spans and the cost is at most the layer dimension. This again gives extension and proves the claimed saving.

### Bounding the relations

Put $n=6s'$ and normalize the generators to $2,3z$ with $z$ a unit modulo $2s'$. Indeed the first generator divided by two is a unit modulo $n/2$ whose inverse can be lifted to a unit modulo $n$ by choosing odd parity when necessary. Relations with absolute coordinates $(3u,2v)$ correspond to $u\equiv\pm zv\bmod s'$.

Suppose first $n\ge120$. The right side of (4) is at most $4n/15$ by direct comparison at 120 and decreasing ratios thereafter. Thus $B<6$ and the shortest relation has absolute coordinates $(3,2)$ or $(3,4)$, as neither coordinate can vanish. Hence $h=1,b\ge3,\lambda\le7$. It suffices that $7t+n/3\le n$.

Indeed $n/(\tau(n)-5)\ge21/2$ here. For exponent patterns $(1,1,1)$ and $(2,1,1)$ use $n\ge120$ directly. The minimal orders for $(3,1,1)$ and $(2,2,1)$ are 120 and 180, giving ratios $120/11$ and $180/13$. Every other pattern dominates one of these. Increasing an exponent multiplies $n$ by at least two and $\tau$ by at most $3/2$, so the ratio cannot decrease once $\tau\ge10$.

Below 120 the multiples of six with exactly three prime factors are $30,42,60,66,78,84,90,102,114$, by writing $s'$ as a product of powers of two and three and a single further prime power. At $78,84,102,114$ the right side of (4) is at most $\varphi(n)+1$ (the totients are $24,24,32,36$). The strict inequality in (4) matters at 84. Thus again $B<6$, and $7t+n/3\le n$ since $t\le7$.

For the remaining orders write $z_0$ for the smaller of the two nonnegative residues of $\pm z$ modulo $s'$. The following hand cases give a relation for each possibility, in the listed order. Each pair is read by dividing its coordinates by three and two respectively and using the preceding congruence.

| $n$ | $z_0$ | Absolute coordinates |
| --- | --- | --- |
| 30 | 1, 2 | (3,2), (3,4) |
| 42 | 1, 2, 3 | (3,2), (6,2), (3,4) |
| 60 | 1, 3 | (3,2), (9,2) |
| 66 | 1, 2, 3, 4, 5 | (3,2), (6,2), (9,2), (3,6), (3,4) |
| 90 | 1, 2, 4, 7 | (3,2), (6,2), (3,8), (3,4) |

For $(3,2)$ and $(3,4)$ we have $h=1$. The sufficient bounds are respectively $5t+n/3\le n$ and $7t+n/4\le n$, using $t\le3$ at $30,42,66$ and $t\le7$ at $60,90$. At 60 only the first of these two bounds is needed, since $(3,4)$ does not occur there. For $(6,2)$ the kernel direction has image of order two, since order one would give a unit generator. Thus $b=3$ and $L+1\le8$. The bound $8t+n/3\le n$ holds in all three occurrences.

For $(9,2)$ use $D<n/9+10$ from (3), which at 60 and 66 gives $D\le\varphi(n)$. For $(3,6)$ at 66 the kernel direction has image of order three, since order one again gives a unit. Thus $D<66/6+8<20$. Finally $(3,8)$ at 90 gives $D<90/8+10<24$. This exhausts the cases and completes the proposed proof.
