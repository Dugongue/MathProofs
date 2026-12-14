# How many homology types do flag complexes have?

**Theorem.** Every finite abelian group $A$ is the sole possibly nonzero reduced integral homology group of a flag complex on

$$
O\!\left(\sqrt{\log(2|A|)}\right)
$$

vertices. The construction gives a wedge of mapping cones of sphere maps in two consecutive dimensions, up to homotopy. Its graph is computable in polynomial time from a list of cyclic factors in binary.

Consequently, among flag complexes on $n$ vertices, the number of different integral homology types and the number of different homotopy types are both

$$
2^{\Theta(n^2)}.
$$

In fact, for some absolute $c>0$ and all sufficiently large $n$, **every** cyclic group of order at most $2^{cn^2}$ occurs. The vertex bound is optimal in the worst case. The dimension is allowed to grow. For related results on general simplicial complexes see [Newman on prescribed torsion](https://arxiv.org/abs/1707.09271) and [Newman on homotopy types](https://arxiv.org/abs/1804.06787). The special orders $2^M$ also admit a smaller construction using [a Gray code](FlagTorsion.md).

The issue is how to use the quadratic number of possible edges to store a quadratic number of arbitrary input bits. We store one full row of bits in the neighborhood of a single vertex. Auxiliary generators identify all copies of a symbol across the possible rows. The relation at the actual row can then select two parents using a shared computation.

## 1. A presentation with a regular array of symbols

Write $A$ as a direct sum of cyclic groups of orders $N_\nu\ge2$. Concatenate the binary expansions of the orders, with an extra marker at the start of each block. The number of bit positions before padding is at most $2\log_2 |A|$. Pad by singleton blocks of value one up to $k^2$ positions, with $k=2^h$ the smallest power of two at least two that suffices. Use only padding for the trivial group. Index the positions in row-major order by $t=(i,j)$ in a $k$ by $k$ array. Write $b_t$ for the bit and $a_t$ for the start marker. Each row is thus a word of $2k$ bits. In particular $a_0=1$ when addressing linearly from zero.

Use a zero symbol $Z$ and symbols $X_t^+,X_t^-,D_t,Y_t,R_t,W_t$ for each position. Use the following relations, with $t^-$ the cyclic predecessor of $t$.

$$
\begin{aligned}
Z&=0,\\
D_0&=Z+Z,\qquad D_t=Y_{t^-}+Y_{t^-}\quad(t>0),\\
Y_t&=D_t+\begin{cases}X_t^+& b_t=1,\\ Z& b_t=0,\end{cases}\\
R_t&=X_t^++X_t^-,\qquad R_t=0,\\
W_t&=\begin{cases}Y_{t^-}+Z& a_t=1,\\ X_t^++X_{t^-}^-& a_t=0,\end{cases}
\qquad W_t=0 .
\end{aligned}
$$

The presentation is square. Eliminate the negative symbols using $R_t$, and the defined sums using their unit coefficients. Within each block the $W$ relations identify all positive symbols. At the beginning of the next block they set the previous output to zero, including the last output at $t=0$. Thus each block starts from zero and reads its digits by doubling and adding. More explicitly, a block of length $\ell$ gives its order times its common generator plus $2^\ell$ times the previous output, except that the first block starts at zero. Subtract the already imposed previous output relation in increasing block order. The result, up to identity blocks and integral unimodular changes, is the diagonal matrix of block values.

## 2. Realizing columns in a flag complex

On $r\ge3$ bits take the join of $r$ discrete triples $\{0_i,1_i,*_i\}$. This is a flag complex homotopy equivalent to a wedge of $2^r$ spheres of dimension $d=r-1$. Its top homology basis has one symbol $e_s$ for every string. It is the tensor of the differences $[s_i]-[*_i]$ over positions. This follows by the augmented chain formula for joins and the fact that joining with a discrete triple gives a wedge of two suspensions.

A pattern fixes certain bits and leaves others free. A single added vertex cones off an induced subjoin. Retain every triple at a free bit and the specified value and basepoint at a fixed bit. At up to two selected fixed bits, retain the two Boolean values instead. Different added vertices are nonadjacent. The result is flag, and the attaching columns, one per string matching the pattern, are respectively

$$
e_s,\qquad e_s-e_{s^i},\qquad e_s-e_{s^i}-e_{s^j}+e_{s^{ij}},
$$

where superscripts flip the selected bits. Indeed the domain is a wedge of $d$-spheres up to homotopy, and the last formula expands the two oriented differences in the tensor basis. One may use multiple patterns at the same source or none.

The homotopy type is the mapping cone of the resulting matrix on wedges of $d$-spheres. To see this, replace the base and the attaching domains by their wedge models, homotope the maps to preserve a common basepoint and collapse the tree from that basepoint to the cone tips. Since $d\ge2$, Hurewicz classifies maps of such wedges by the degree matrix. Unimodular operations come from homotopy equivalences and identity blocks contribute contractible summands. We now show that only $O(k)$ patterns and $O(k)$ bits are needed.

## 3. Storing a row in one vertex

Use an address $u$ consisting of a constant number of type bits followed by the two $h$-bit indices. Choose a single address for $Z$, and set all unused addresses to zero. The unused addresses split into $O(h+1)$ patterns by type and, for the zero type, the first nonzero index bit.

In addition use a register $s$ of $2k$ bits, two branch bits, scratch bits and phase bits. A main string has branch $00$, zero scratch and the entry phase. Write $e_{u,s}$ for its generator.

* For every address identify $e_{u,s}$ with $e_{u,0}$. This uses just $2k$ patterns, clearing the first one of a nonzero $s$, with all address bits free. Each nonzero string gets one relation. These are unit pivots because repeated clearing reaches zero.
* At $s=0$ impose unit columns for the zero symbol, unused addresses, and the outputs $R_t,W_t$.
* For each sum definition impose the two-flip column on the branch bits. For $D_t,R_t$ use $s=0$, leaving the indices free. For $Y_t,W_t$ use one pattern for each type and each row $i$, specifying $s$ to be **the actual row** of $2k$ input bits and leaving $j$ free. These are $2k$ patterns for the data-dependent sums.

The two-flip column has coefficients $+,-,-,+$ at branches $00,10,01,11$. Set the last branch to zero and identify the middle branches with the two respective parent addresses, keeping $s$ unchanged. After the identifications in the first bullet this gives the required sum relation. It is essential that an address needs its sum imposed at just one value of $s$. No test for whether an arbitrary $s$ equals the input row is needed.

## 4. Shared computation of the parent addresses

We detail the implementation of the middle branches to justify the linear bound. Given $u,s$ and branch $10$ or $01$, compute the address of the indicated parent in Section 1. If the address is not a sum, use $Z$. For a data-dependent sum, take $a_t,b_t$ from position $j$ of register $s$. The computation uses two lookup assignments and a circuit of size polynomial in $h+1$ for the type tests, cyclic decrement, zero test and address selection. Each lookup sets a scratch bit from one coordinate of $s$ selected by $j$. In the instruction patterns this is $k$ possible values of $j$, each with only a constant number of cases for the data bit and the target bit.

Use a sequence of $H=\operatorname{poly}(h+1)$ stages, including the entry stage, padded to $H\ge3$. The two lookups occur before updating the address. Use fresh scratch for each ordinary Boolean gate of fan-in at most two and compute the full answer before overwriting any address bit. Copy the answer to the address, then clear the branch and scratch bits. No assignment reads its own target to compute the desired value. The register $s$ never changes during this computation.

To realize this by single-flip columns, use one phase bit per stage. A single active bit indicates a stage. Two consecutive active bits, in cyclic order, indicate passage to the next stage.

* At entry, branch $00$ and zero scratch are the main strings already handled. Branch $00$ with nonzero scratch gets a unit column, using the first nonzero bit partition. Branch $11$ always gets a unit column. The two middle branches advance.
* At each assignment stage, flip the target if it is incorrect. Once correct, advance by turning on the next phase bit. Advancing from entry uses this same phase flip. In a consecutive pair turn off the earlier phase bit.
* Give every other phase string a unit column. These strings partition into the all-zero case, nonconsecutive pairs, and patterns specifying the first three one positions in ordinary increasing order and leaving the suffix free.

Each nonmain string has exactly one column in this list. Starting at any such string, the sequence reaches a unit or a main string in finite time. A midway state can complete its pass, and a full pass from a running entry computes the parent and clears all temporary bits. In particular no extra cycle occurs. Eliminating these columns by unit pivots in order of increasing distance to termination gives exactly the parent identifications needed in Section 3.

The number of patterns is $O(k+\operatorname{poly}(h+1))=O(k)$, since only the lookups, row storage and clearing of $s$ require linear lists. The number of bits is likewise $2k+O(\operatorname{poly}(h+1))$. With three vertices per bit and one per pattern, the result follows from Section 1. The graph can be written explicitly in polynomial time without listing its simplices.

## 5. Counting types

If necessary enlarge a flag complex to exactly $n$ vertices by successively adjoining leaves, preserving homotopy type. For sufficiently small absolute $c>0$, the construction fits within $n$ vertices for all cyclic orders up to $2^{cn^2}$. Their integral homology groups distinguish the types. The upper bound is the number $2^{\binom n2}$ of labeled graphs. The same counting bound shows that no construction using $o(\sqrt{\log B})$ vertices can realize every cyclic order up to $B$ as its sole nonzero reduced homology group.
