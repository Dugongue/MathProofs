# Orders, images and adaptive tensor queries

A unique best record for a comparison need not give any control on the number of inferior records. The following argument uses the additional **divisibility and orbit information** in the tensor certificates. It gives a linear ambiguity bound with advice, and a separate sufficient condition for a uniform simulation. Neither conclusion is asserted for arbitrary scored verifiers.

## The input theorem and scope

Use the [full-order certificate theorem, Sections 1–5](../UnambiguousTensorComparison/counting.md) as a mathematical input. The tensor results here depend on that research proof, including its component selectors. We specify exactly what we use. Let $x$ be a named dense tensor system, $G$ its known ambient product of general linear groups and $h=|\operatorname{Stab}_G(x)|$. Use ordinary actions, with repeated spaces and duals allowed.

* For a self-comparison of $x$, every accepted record returns a positive divisor $M$ of $h$, and exactly one record returns $h$.
* For every proposed image $y$, an accepted comparison record proves $y\in Gx$. When $y\in Gx$ exactly one record returns $h$.

Records have polynomial length and deterministic polynomial-time checks. No group generators are requested from the verifier. Unlike a raw transport matrix, the record at full order is unique even on images with large stabilizers. The argument will use this once for each sampled image. The [solvable comparison theorem](Tensors.md) in this package has a different proof and does not rely on this input.

### Recording a decision in an order

Here TI denotes ordinary three-tensor isomorphism over explicitly presented finite fields. On a query comparing $x,y$ of equal format write $h_x,h_y$ for their stabilizer orders. Construct a named system $z$ with stabilizer order
$$
 h(z)=(h_xh_y)^2\,2^{[x\cong y]}.
$$
This is the two-phase case of the [cyclic construction](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Order.md). Here is the argument. Use the algebra $k^2$ with coordinatewise product. Double each of the three mode spaces and include its componentwise algebra action. Regard a tensor as a bilinear map on the duals of the first two spaces with values in the third. Use these arguments as the first two named spaces, an equivalent change of variables by inverse transpose. Put $x,y$ on the diagonal blocks of the bilinear map and zero on mixed arguments. The algebra automorphism either fixes the primitive idempotents or exchanges them. A module comparison must follow that permutation on all three spaces. The kernel has order $h_xh_y$. The transposition lifts exactly when the tensors are isomorphic. Add a separately named copy with its first idempotent marked, which contributes precisely $h_xh_y$. This proof also works in characteristic two. The group $G$ acting on the presentations includes changes on every named space. Its order is explicit from the product formula for the orders of general linear groups.

## Theorem 1. Linear ambiguity with a shared random string

For any fixed deterministic polynomial-time machine with adaptive TI queries, there is a polynomial-time verifier using one shared random string of polynomial length. With probability at least $1-2^{-n}$ it has the following property simultaneously for **all** $n$-bit inputs.

* At least one and at most $64(n+1)$ words accept.
* All accepted words supply the correct transcript and output. They also give the exact orders $h(z)$ of the systems used for the queries.

Consequently, fixing a successful string for each length gives polynomial-size nondeterministic circuits for either answer with at most $64(n+1)$ accepting words. There is no bound claimed on the ambiguity of arbitrary advice. The fields can vary from query to query.

### Proof

We adapt the [graph orbit argument](../OrbitHitTranscripts/README.md). Let $s=n+1$, let $r$ bound the number of query bits, and put
$$
 t=r+10s,\qquad d=\lceil\log_2(4s)\rceil,\qquad K=64s.
$$
Simulate a tentative transcript, enforcing the clock, canonical padding and all direct answers to malformed or incompatible inputs. For each remaining query form $z_i$ as above, with ambient group $G_i$ and actual order $h_i$. Guess its self-comparison record with value $M_i$, requiring a nonsquare for a proposed yes and a square for a proposed no. Estimate
$$
 D=2^d\left(\prod_i|G_i|/M_i\right)^t,\qquad b=\left\lfloor\log_2(D/(4s))\right\rfloor .
$$
Use the domain
$$
 \mathcal D=\{0,1\}^d\times\left(\prod_i G_i z_i\right)^t .
$$
Guess a point of this domain and require a comparison record of value **exactly** $M_i$ for each displayed image of $z_i$. Use one canonical dense encoding per image. The hash sees only the domain point, with any necessary fixed framing. It never sees the divisors, the proofs or a choice of transport matrix. Require the first $b$ hash bits to be zero.

The coefficients of a random polynomial of degree less than $K$ over $\mathbb F_{2^L}$ give $K$-wise independent uniform values on distinct points by interpolation. Choose $L$ a power of two large enough for all encodings and prefix lengths, using only the clock and input length. These sizes are polynomial, including the bit length of each order and of $D$. For uniform arithmetic start with $c=1$ over $\mathbb F_2$. In each doubling adjoin $u$ with $u^2+u=c$. A trace-one $c$ makes this irreducible since $v^2+v$ has trace zero. Then $cu$ has absolute trace one by relative trace, allowing the next doubling. Recursive arithmetic takes polynomial time in $L$.

For a fixed tentative transcript all its domain points are defined independently of the divisors. If even one divisor is proper,
$$
 D\ge 2^t|\mathcal D|.
$$
Since $2^{-b}<8s/D$, the probability of any hit is at most $8s\,2^{-t}$. This same bound holds for the union over **all** improper lists and their records. The prefix tests are nested so only the shortest improper prefix matters. A wrong transcript needs a proper divisor by the first wrong answer. A union over at most $2^r$ transcripts costs at most $8s\,2^{-10s}$.

On the true transcript with all divisors full, $D=|\mathcal D|$ by orbit-stabilizer. Each hit gives exactly one complete proof word. For its hit count $C$ the mean $\mu$ lies in $[4s,8s)$ and for $j\le K$,
$$
 \mathbb E\binom{C}{j}=\binom{D}{j}\,2^{-bj}\le \mu^j/j!.
$$
The probability of $C\ge K$ is at most $(e/8)^K$. For $C=0$ use the even Bonferroni upper bound through order $K$. It agrees with that for independent trials, exceeding the independent zero probability by at most the next binomial moment of **independent** trials by the odd lower bound. Thus
$$
 \Pr(C=0)\le e^{-4s}+(e/8)^{K+1}.
$$
The sum of the three error bounds times $2^n$ is at most $2^{-n}$ for $s=n+1$. This proves the theorem. Empty products use the same test on the padding alone.

**Extension.** The proof also gives polynomial ambiguity circuits for every language in $\mathsf{FewP}^{\rm TI}$. Treat a polynomial bound on the original choice bits as extra input length, enforce unique padding and retain just accepting branches. The same advice works for all those choices. Only polynomially many original accepting branches can contribute. The argument applies unchanged to mixtures of graph and tensor queries by using the corresponding orbit construction at each query.

## Theorem 2. Filtering by one upper estimate

Fix a field $k$ and $0<\epsilon<1$ rational. For a named tensor system $w$ let $m(w)$ be its total dimension. Consider a polynomial-time upper estimate test on unrestricted ordinary named systems over $k$. Require the following properties.

* Every accepted integer $U$ satisfies $U\ge h(w)$.
* Between one and polynomially many proof words satisfy $U\le h(w)2^{\lfloor m(w)^{1-\epsilon}\rfloor}$. The number of larger accepted estimates is unrestricted.

Then, under the stated full-order theorem, $\mathsf{FewP}^{\mathrm{TI}_k}=\mathsf{FewP}$. In particular deterministic adaptive computations with this oracle are in both FewP and coFewP. This implication would also follow from a weaker test accepting a proposed exact order with polynomial ambiguity and rejecting underestimates by a factor greater than $2^{\lfloor m(w)^{1-\epsilon}\rfloor}$, with arbitrary behavior between. A unique proof in either test gives the corresponding UP conclusions.

**Proof.** Fix the ordinary nondeterministic choices and simulate the guessed transcript using just the self-comparison records of Theorem 1. Form a single named system by taking $t$ separately named copies of every $z_i$, with no identification even of equal spaces. The dimension is $ts_0$ where $s_0=\sum_i m(z_i)$. Take a positive polynomial $t$ with $t>(ts_0)^{1-\epsilon}$. Handle no queries directly. The true order and proposed lower order are
$$
 h(w)=\left(\prod_i h_i\right)^t,\qquad
 M=\left(\prod_i M_i\right)^t.
$$
Require one upper estimate at most $M\,2^{\lfloor(ts_0)^{1-\epsilon}\rfloor}$, or apply the weaker test with proposed order $M$. If any record is inferior, then $h(w)/M\ge 2^t$, forcing rejection. Otherwise all records are forced, the transcript is correct, and only the multiplicity of the one estimate remains. This proves the claim by summing over accepting original branches. The field restriction here allows a single named system. The random construction needed no such combination.

The argument only uses a product operation multiplying orders and adding dimensions, a readable predicate of the true order, and the self-comparison records with their divisor property. In particular an exponentially large number of lower records causes no multiplicative cost. The extra upper estimate is an open sufficient condition. The hashing theorem does not supply it uniformly.
