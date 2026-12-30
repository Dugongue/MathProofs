# Local transport without multiplying the numbers of branches

**Status.** AI-assisted informal proofs for review. These are sufficient conditions for symbolic joins and a transfer through large code stabilizers. Unrestricted GI in UP and coUP remains unresolved.

[Theorem 1](Codes.md) removes a factorial witness multiplicity on graph-derived codes. [Lemma 2](Strings.md) gives the string-transport bound used below.

## Theorem 3

Suppose there are polynomially many distinguished pieces, matched across inputs. On piece $i$ the possible maps form a given coset $f_i H_i$ with $H_i$ acting on the source. Impose polynomially many constraints, each requiring a string on a product of at most a fixed number $a$ of piece domains to be transported to its target string. Repeated domains use the same permutation. Domains and strings are explicit.

For every $i$ suppose we have generators of $B_i\le H_i$ such that for fixed $d$ both $[H_i:B_i]$ and $\mu_d(B_i)$ are uniformly polynomially bounded in total input length. Here $\mu_d$ is the product of orders of nonabelian composition factors larger than $d$. Then the entire simultaneous transporter is computable in deterministic polynomial time. The product of indices over all pieces can be exponential.

### Proof

Use private copies of the domains and start with the product coset. Maintain the survivors as $fL$, with $L\le\prod_i H_i$. On the next constraint let $J$ be its distinct pieces and project $L$ to $P$ on these pieces. Write
$$
                    B=P\cap\prod_{i\in J} B_i.
$$
Act by $P$ on the tuple of base cosets $(B_i)_{i\in J}$ by left multiplication. Its orbit has size at most $\prod_{i\in J}[H_i:B_i]$, polynomial since $|J|\le a$. Equality is tested by component membership. Schreier generators and traversal supply $B$ and its cosets in $P$.

On each coset solve the single string condition, absorbing the current and coset representatives into the comparison. By subgroup monotonicity,
$$
                       \mu_d(B)\le\prod_{i\in J}\mu_d(B_i).
$$
Apply [Lemma 2](Strings.md) on the product domain. Pull back to $B$ if its action has a kernel. Combine nonempty answers by generators and ratios as in that lemma. This is exact because the successful elements of $P$ form one coset if any succeed. Pull it back through $L\to P$, including the full projection kernel. Update $fL$ and continue.

All choices have been combined before the next constraint. Every new subgroup remains inside the original product, so the same index estimates apply afresh.

### Overlapping graph pieces

Make a private copy of each shared vertex in each piece containing it. Impose binary matching relations recording equality of original vertices. Preserving them ensures that maps and inverses agree on every overlap. They glue to a bijection. Impose adjacency as further binary relations if needed. The pieces must be matched correctly, for example by invariant names.

A sufficient condition is that in each $H_i$ the stabilizer of a fixed number of points has all orbits of bounded size $b$. It has polynomial index and embeds in a product of groups of order at most $b!$, so $\mu_{b!}=1$ there. Seek these tuples independently in each piece. Their total length can be unbounded.

A different projected action can be used for each constraint when the comparison factors through it and the answer can be pulled back. See [the rational block criterion](Spectral.md).

With a fixed deterministic decomposition one may first obtain exact local cosets by unique certificates, as in [the self-comparison test](../PrimeShiftCertificates/Verifier.md). Reject on any cutoff. All remaining steps are deterministic. In the [two-star-forest reduction](../IsomorphismOnOverlaps/Join.md) arbitrarily large symmetric groups can permute identical stars. The theorem supplies no general small-index reduction of those actions.
