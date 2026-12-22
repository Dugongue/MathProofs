# Minimal common recurrences for constant-stress arrays

R. H. Hardin recorded empirical recurrence orders for the rows and columns of the 22 OEIS tables linked below. We prove all 22 common order predictions by one theorem. In fact each order is minimal at every fixed index at least four. Separate diagonal predictions are outside this claim.

Count arrays with row and column indices from zero through $n,k$ respectively, where $n,k\ge1$, entries in $\{0,\ldots,z\}$ and absolute difference of the diagonal sums on each unit square equal to $d$. Tilted arrays additionally require unequal neighbors along grid edges. Order means the degree of a monic polynomial in the forward shift annihilating the sequence from index 1.

## Separating the axes

Suppose $d>0$ and $2z<3d$. Modulo $2d$ the mixed difference must equal $d$, which suffices since its magnitude is at most $2z$. Subtracting $dij$ leaves zero mixed difference. Telescoping gives the unique form

$$
a_{ij}=u_i+v_j+dij\pmod{2d},\qquad v_0=0.
$$

Indeed $u_i=a_{i0}$ and $v_j=a_{0j}-a_{00}$ modulo $2d$. Each residue represents at most one permitted entry. For tilted arrays consecutive letters of each word must differ modulo $d$. This is equivalent to the edge rule because both parities of the opposite coordinate occur and test differences zero and $d$ modulo $2d$.

For each column word $v_0,\ldots,v_k$ respecting the word rules, possible even and odd row letters form the sets

$$
A=\{s\mid (s+v_j)\bmod 2d\le z\ \forall j\},\qquad
B=\{s\mid (s+v_j+dj)\bmod 2d\le z\ \forall j\}.
$$

Use least nonnegative residues. Both sets lie in $[0,z]$ by the initial letter. Ignore empty sides. On disjoint copies of $A,B$ take the complete bipartite graph, deleting pairs congruent modulo $d$ in the tilted case. Write $M_v$ for its adjacency matrix. The choices left are walks of length $n$ starting on the first side. Replacing $v_j$ by $v_j+dj$ exchanges sides bijectively, so the count is

$$
T(n,k)=\tfrac12\sum_v\mathbf1^t M_v^n\mathbf1.
$$

## Minimality theorem

Every ordered pair reached at index $k\ge1$ persists at $k+1$ by appending the penultimate letter. Its parity matches and the tilt condition survives. There are finitely many pairs, so all sufficiently large indices realize them all.

For a real symmetric matrix the spectral expansion of this walk sum weights each eigenvalue power by the squared norm of the projection of the ones vector onto its eigenspace. Zero eigenvalues vanish for positive lengths. No positive weight can cancel in the sum over words. Distinct nonzero exponential sequences are linearly independent by the Vandermonde determinant. Consequently the minimal common polynomial is the product of $X-\lambda$ over distinct nonzero eigenvalues with positive weight in any reachable pair. It is individually minimal once all pairs occur. Transposition handles the other axis.

Use one matrix per distinct ordered pair and set

$$
h_j=\sum_{(A,B)}\mathbf1^t M_{A,B}^{j+2}\mathbf1,\qquad H_s=(h_{i+j})_{0\le i,j<s}.
$$

The two extra steps multiply each weight by the squared eigenvalue. Thus $H_s$ is a Vandermonde Gram matrix of rank the smaller of $s$ and the desired order. Order $r$ follows from $\det H_r>0$ and $\det H_{r+1}=0$. The polynomial $X^r+\sum_{i<r}c_i X^i$ is recovered by solving $H_r c=-(h_r,\ldots,h_{2r-1})^t$, since the product polynomial solves this nonsingular system.

## Exact evaluations

The flag $t=1$ means tilted. $K$ is the largest first index of a pair with nonempty sides. The column $b$ gives an index from which the full order already holds. The residue is $\det H_r$ modulo $1\,000\,000\,007$. The next determinant is tested exactly.

| Hardin table | $z$ | $d$ | $t$ | Pairs | $K$ | $b$ | Order $r$ | Residue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| [A235301](https://oeis.org/A235301) | 3 | 3 | 0 | 65 | 4 | 2 | 10 | 778123500 |
| [A235280](https://oeis.org/A235280) | 4 | 5 | 0 | 70 | 4 | 2 | 9 | 750082839 |
| [A234227](https://oeis.org/A234227) | 4 | 3 | 0 | 356 | 6 | 4 | 16 | 482655491 |
| [A234266](https://oeis.org/A234266) | 2 | 2 | 0 | 26 | 3 | 2 | 6 | 250724380 |
| [A234564](https://oeis.org/A234564) | 4 | 4 | 0 | 134 | 4 | 2 | 14 | 601170022 |
| [A234681](https://oeis.org/A234681) | 5 | 5 | 0 | 245 | 4 | 2 | 18 | 128075982 |
| [A234690](https://oeis.org/A234690) | 6 | 5 | 0 | 646 | 5 | 3 | 29 | 190499849 |
| [A234712](https://oeis.org/A234712) | 7 | 6 | 0 | 938 | 5 | 3 | 36 | 630196487 |
| [A234728](https://oeis.org/A234728) | 7 | 7 | 0 | 651 | 4 | 2 | 30 | 297432713 |
| [A234738](https://oeis.org/A234738) | 7 | 8 | 0 | 420 | 4 | 2 | 23 | 974709105 |
| [A234823](https://oeis.org/A234823) | 6 | 6 | 0 | 412 | 4 | 2 | 23 | 8446430 |
| [A235087](https://oeis.org/A235087) | 4 | 4 | 1 | 81 | 6 | 4 | 16 | 757543871 |
| [A235098](https://oeis.org/A235098) | 5 | 4 | 1 | 339 | 6 | 4 | 23 | 142260771 |
| [A235186](https://oeis.org/A235186) | 5 | 5 | 1 | 168 | 6 | 4 | 27 | 131586118 |
| [A235198](https://oeis.org/A235198) | 6 | 5 | 1 | 521 | 6 | 3 | 39 | 80120024 |
| [A235239](https://oeis.org/A235239) | 6 | 6 | 1 | 307 | 6 | 4 | 41 | 203219762 |
| [A235248](https://oeis.org/A235248) | 7 | 6 | 1 | 785 | 6 | 3 | 61 | 987108974 |
| [A235258](https://oeis.org/A235258) | 7 | 7 | 1 | 514 | 6 | 4 | 58 | 864560308 |
| [A235289](https://oeis.org/A235289) | 3 | 4 | 0 | 30 | 4 | 2 | 6 | 461180760 |
| [A235310](https://oeis.org/A235310) | 5 | 6 | 0 | 140 | 4 | 2 | 14 | 939434686 |
| [A235319](https://oeis.org/A235319) | 6 | 7 | 0 | 252 | 4 | 2 | 18 | 155644889 |
| [A235017](https://oeis.org/A235017) | 4 | 3 | 1 | 261 | 6 | 4 | 10 | 406749044 |

## Reproducing the finite calculation

Run the following Python function on each row with the four indicated arguments. It returns the pair count, latest first index and residue. To check the stronger threshold, run it again with the fifth argument set to $b$. In that run only the determinant assertions matter. Persistence makes the union of pairs reached through $b$ exactly the pairs at $b$, so the two minimal polynomials have the same degree and must coincide by divisibility. This verifies the use of the indicated single column recurrence throughout the table.

The queue explores words in increasing length, retaining the last index parity, last letter and two sets. These determine every possible continuation, so a repeated state requires no further expansion. Each transition intersects both sets with the constraints from one additional column. The loop over ordered pairs computes the moments by repeated adjacency multiplication. The last loop uses fraction-free Gaussian elimination (Bareiss elimination), whose successive diagonal pivots are the leading principal determinants by the bordered determinant identity.

~~~python
def certificate(z,d,t,r,limit=None):
    m = 2*d
    full = tuple(range(z+1))
    queue = [(0,0,full,full,0)]
    seen = set()
    pairs = {}
    for parity,last,A,B,k in queue:
        if limit is not None and k >= limit:
            continue
        e = 1-parity
        for c in range(m):
            if t and (c-last)%d == 0:
                continue
            a = tuple(x for x in A if (x+c)%m <= z)
            b = tuple(x for x in B if (x+c+e*d)%m <= z)
            if not a or not b:
                continue
            pairs.setdefault((a,b),k+1)
            state = (e,c,a,b)
            if state not in seen:
                seen.add(state)
                queue.append((*state,k+1))
    h = [0]*(2*r+1)
    for a,b in pairs:
        w = a+b
        N = range(len(w))
        adj = [[j for j in N if (i<len(a)) != (j<len(a))
                and (not t or (w[i]-w[j])%d)] for i in N]
        y = [len(row) for row in adj]
        for i in range(len(h)):
            y = [sum(y[j] for j in row) for row in adj]
            h[i] += sum(y)
    H = [h[i:i+r+1] for i in range(r+1)]
    prev = 1
    for i in range(r):
        pivot = H[i][i]
        assert pivot > 0
        for j in range(i+1,r+1):
            for k in range(i+1,r+1):
                q,rem = divmod(pivot*H[j][k]-H[j][i]*H[i][k],prev)
                assert rem == 0
                H[j][k] = q
        prev = pivot
    assert H[r][r] == 0
    return len(pairs),max(pairs.values()),prev%1000000007

~~~
