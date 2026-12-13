# Simultaneous recovery and parallel mismatch tests

All circuits use two-input AND gates and free XORs, constants, and fan-out. A vector output may share all of its gates. Work over $\mathbb F_2$. Let $N=2^d$, and let $S$ be the truth tables of multilinear output polynomials computed by at most $d^2$ binary additions and multiplications on $d$ variables. Only the output is required to be formally multilinear.

Let $H$ be a rank-$h$ binary linear map on truth tables, injective on $S$, with $h=\Theta(d^2\log d)$. Put $r=N-h$, $B=H(S)$, and write $Y(b)$ for the unique member of $S$ mapping to $b\in B$. For the first two results assume that on the truth tables of squarefree monomials, in binary exponent order, the first $h$ columns of $H$ are independent. This holds for evaluation at $(a,a^2,\ldots,a^{2^{d-1}})$ when $a$ has degree $h$ over the binary field. The columns are then $1,a,\ldots,a^{N-1}$ in field coordinates.

## 1. Every independent combination costs gates

Fix a sufficiently small constant $c>0$. For all sufficiently large $d$, put

$$
t=\lfloor c d^2\log_2 d\rfloor,\qquad G=2t-\operatorname{popcount}(t).
$$

For any matrix $L$ with $N$ columns let $k$ be the rank of its restriction to $\ker H$. If $k>0$, a circuit computing $LY(b)$ on $B$ needs at least

$$
k-1+G
$$

AND gates. The outputs may be arbitrary on the other fingerprints. In particular, recovering the full table on occupied fingerprints needs at least $N-h-1+G$ gates.

**Proof.** First consider a linear form $\ell$ nonzero on $\ker H$. Denote the truth tables of the squarefree monomials by $u_0,\ldots,u_{N-1}$. These vectors are a basis, by triangularity of the subset incidence matrix. For every $j\ge h$ there is a unique vector

$$
w_j=u_j+\sum_{i<h}\lambda_{ji}u_i\in\ker H.
$$

The $w_j$ form a basis of this kernel, by their last $r$ coordinates in the monomial basis. Choose $j$ with $\ell(w_j)=1$.

We show that every sum of at most $t$ of $u_0,\ldots,u_{h-1},u_j$ belongs to $S$, uniformly in $j$. Let $p=\lceil (\log_2 h)/2\rceil$ and $A=2^p$. The first $h$ monomials use at most $2p$ variables. Splitting their binary exponents into two groups of $p$ bits places them in an $A$ by $A$ array of products of a row monomial and a column monomial. The two sets of variables are disjoint. All row and column monomials together cost at most $2A$ gates by successive multiplication.

Fix $C$ such that $A^2\le C d^2\log_2 d$ eventually, and take $K>32C$. Split the columns into blocks of length at most $u=\lceil K\log_2 d\rceil$. Choose $0<\rho<1/2$ with $K H_2(\rho)<1/3$, where $H_2$ is the binary entropy function. Precompute within each block all sums of at most $v=\lfloor\rho u\rfloor$ column monomials. The binomial bound gives at most $2^{uH_2(\rho)}$ sums per block. Even using $u$ gates per sum costs $o(d^2)$ in total because $A=O(d\sqrt{\log d})$.

Within each row and each block split the desired entries into groups of size at most $v$. There are at most

$$
A\lceil A/u\rceil+t/v
$$

groups. The first summand is at most $d^2/32+o(d^2)$ and the second is at most $d^2/16$ for sufficiently small $c$. Each group takes at most two gates to multiply its precomputed sum by the row monomial and add the result. Even allowing $d+1$ more gates to compute and add the exceptional monomial $u_j$ leaves the total below $d^2$ for large $d$.

Let $V$ have columns $u_0,\ldots,u_{h-1},u_j$. A decoder for $\ell Y$ on $B$ therefore recovers the linear form $\ell Vz$ from $HVz$ for all $z$ of weight at most $t$. This form is nonzero on $\ker(HV)$ because $w_j$ has a preimage in that kernel. The [sparse ball theorem](Sparse.md) gives the lower bound $G$ for each such scalar decoder.

For the simultaneous result choose $k$ rows of $L$ independent on $\ker H$. If a circuit has $q$ ANDs then $q\ge G$ by any of these rows. Each output is affine in the input and the ordered AND outputs. Some nonzero combination of the chosen $k$ outputs cancels the last $\min(k-1,q)$ AND outputs, by linear algebra. Its label is still nonzero on $\ker H$, so at least $G$ gates must remain. This proves the bound.

**Independence of fewer than $h$ addresses.** For the extension-field fingerprint, any nonzero linear combination of coordinate forms that vanishes on $\ker H$ must involve at least $h$ coordinates. Indeed, it factors through $H$ via a nonzero binary linear functional $\varphi$ on the field. Its values on the monomial tables are $\varphi(a^j)$. Set $p=\lfloor d/2\rfloor$ and arrange these values as a matrix indexed by the low and high bits of $j=u+2^p v$. The matrix has entries

$$
\varphi\big(a^u(a^{2^p})^v\big).
$$

Both lists of powers span the field since their lengths exceed $h$ for large $d$ and Frobenius preserves the degree of $a$. The pairing $\varphi(xy)$ is nondegenerate because multiplication by a nonzero field element is bijective. Hence this matrix has rank $h$. Each single coordinate form, evaluated on the same monomial tables, has matrix rank one since the evaluation of a monomial at a Boolean address factors across the two groups of variables. Rank subadditivity proves the assertion. In particular every single address incurs the scalar bound $G$.

## 2. Many addresses supplied at once

Suppose a circuit on an $N$-bit input $x$ and $m$ independently supplied addresses $i_1,\ldots,i_m$ must output all $m$ bits

$$
x_{i_j}+Y_{i_j}(Hx)\qquad(1\le j\le m)
$$

whenever $Hx\in B$. For $m\ge1$ it requires at least

$$
r+\min(m,r)-2+G
$$

AND gates. In particular $r$ parallel requests require at least $2r-2+G$ gates. This bound allows complete sharing among the requests.

**Proof.** Write $x=Rb+Uz$ using a linear right inverse $R$ of $H$ and a basis matrix $U$ of $\ker H$. Here $z$ has $r$ data bits. Treat $b$ and all addresses as parameters. Order the AND gates topologically and express their inputs as affine forms in the raw bits and earlier AND outputs. At the first AND with an input containing a raw data bit, solve for such a bit to make that input zero. Substitute everywhere and delete the gate. Earlier AND outputs are independent of the remaining data. Thus each step expresses the original data as an affine function of the remaining data with an injective linear part independent of all parameters. Only the offset can depend on the parameters.

If two or more data bits remain, the slopes of the first requested output as its address varies span the dual of the remaining data space. Indeed they are the rows of $UT$, where $T$ is the current injective linear part. This holds at any fixed occupied fingerprint with the other addresses fixed. With no AND input involving data, the first output could have only one fixed slope. Thus $r-1$ eliminations are possible.

Fix $\min(m,r)$ of the addresses to coordinates whose rows of $U$ are independent. Fix any other addresses arbitrarily and set the last data bit to zero. The original input can be reconstructed by XORs in reverse elimination order using the surviving signals. Adding back its selected coordinates gives the simultaneous predictions at the chosen fixed addresses. Section 1 applies with $k=\min(m,r)$, proving the claim.

## 3. Total decoding with a prescribed value off the image

Here any rank-$h$ linear fingerprint injective on $S$ suffices. Suppose $|B|<2^{h-1}$ and write $D=h-\lfloor\log_2 |B|\rfloor$. A circuit required to return $Y(b)$ on $B$ and the zero vector elsewhere needs at least

$$
N+D-2
$$

AND gates. If it also returns the occupancy bit it needs at least $N+D-1$. In particular, when $|B|\le 2^{h/2}$ the latter bound is at least $N+\lceil h/2\rceil-1$.

**Proof.** The set $S$ contains zero and all the monomial tables. Therefore the $N$ output functions and the occupancy bit are linearly independent. Every nonzero combination has support contained in $B$ and hence Boolean degree at least $D$. Indeed, a degree-$e$ Boolean polynomial with a degree-$e$ monomial has at least one nonzero value for each fixing of the other $h-e$ variables, since that monomial survives every such fixing.

With $q$ AND gates the first $D-2$ AND outputs, when present, have degree below $D$. For the first $j$ gates, substituting their affine-input products in reverse order raises the Boolean degree of an affine output by at most $j$, since squares reduce to first powers. Modulo functions of degree below $D$, each later gate contributes at most one dimension. The required dimension is $N$ or $N+1$, proving both bounds.

This last result concerns a vector output with a prescribed extension. The parallel request theorem allows arbitrary answers outside the image. Neither vector bound implies the same cost for one addressed request.

