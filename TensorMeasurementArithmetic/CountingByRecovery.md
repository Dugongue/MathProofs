# Reading a zeta function from adaptive recovery costs

Fix a finite system $X$ of integer polynomial equations in $v$ variables. We construct one integer three-tensor $T$ of format $n\times n\times m$, with $n\ge2$, and full diagonal restrictions over every finite field. For a finite field of size $Q$ and $a\ge1$, let $D_{a,Q}$ be the minimum worst-case number of adaptive scalar linear queries needed to recover an unknown triple of restriction maps from $T^{\otimes a}$ to the diagonal of size $n^a$. Queries read linear forms on the concatenated entries of the maps. Computation is unrestricted.

Put $u=n^a$, $h=a n^{a-1}$ and

$$
B_{a,Q}=\log_Q(u!)+2u\log_Q(Q-1).
$$

**Theorem.** With any fixed number of substitutions and marked erasures allowed,

$$
\lim_{a\to\infty}\frac{D_{a,Q}-B_{a,Q}}{h}
 = \log_Q(1+\#X(\mathbb F_Q)).
\tag{1}
$$

Thus even among tensors where existence is automatic, equality of the normalized price limits for every $Q=p^s$ at one prime is equivalent to equality of the point-count zeta functions at that prime. The normalization uses the known format for each tensor separately.

For noiseless readings there is also a finite guarantee. Set

$$
C_Q=1+\left\lceil\left(1+\frac{Q}{2(\sqrt Q-1)}\right)^2\right\rceil .
$$

Given any estimate $\widehat D$ of $D_{a,Q}$ with absolute error at most $E$, a single power satisfying

$$
 h>(C_Q+2E)(1+Q^v)\ln Q
\tag{2}
$$

suffices to recover the exact point count.

## 1. Removing the zero-count exception

Adjoin a disjoint point to $X$ to get $Y$. Explicitly use a selector satisfying $s^2=s$, multiply the original equations by $s$, and impose $(1-s)x_i=0$ for each variable. Name circuit values by quadratic equations. Over any field $Y$ has exactly $1+\#X$ points. Each intermediate value is unique.

Apply the paired matrix construction in [Uniform sensors, Section 2](UniformSensors.md) to this quadratic system, without the final parameter changes. Give each variable and equation a pair of indices. Write $I$ for their union and take the matrix indices $0,I,\bar I$. Off the core $0,I$ allow only the two independent units at $(i,\bar i),(\bar i,i)$ for each $i$. On the core use symmetry, equal zeroth-row entries for mates, and constant two-by-two blocks within each pair. Set the zeroth-row entries of equation pairs to zero and their constant blocks to the linearizations of the equations, with $1,x_i,x_ix_j$ represented by the zeroth diagonal entry, the zeroth-row variable entry and the corresponding variable cross entry. Take the slices given by the free coordinates. These slices are split independent in every characteristic.

**Exact count.** For $y=\#Y(\mathbb F_Q)$ the number of actual triples at power $a$ is

$$
M_a=(n^a)!\,(Q-1)^{2n^a}y^{a n^{a-1}}. \tag{3}
$$

For any witness the selected slice combinations $L_i$ obey $A L_i B^t=E_{ii}$. Summing implies that both square maps are invertible. Thus the $L_i$ are the paired outer products of the columns of two inverse bases. The coefficients selecting them are unique by slice independence, which persists under tensor products by tensoring the left inverses.

For the step to power $a$ group the column vectors into blocks of size $b=n^{a-1}$. All core rules hold as block equalities, with symmetry exchanging outer indices only. From the block row $\bar i$ of the left basis select $b$ independent columns. In each, the right vector is supported at $i$ by the support rule. The left vector has no other auxiliary block. Symmetry kills its core except possibly at $i$, and equality of the diagonal and mate blocks kills that last component. Reversing the two sides supplies the opposite class. All these classes are disjoint, with each class giving bases in the two designated blocks.

The remaining $b$ columns have zeroth blocks forming bases on both sides, by projection. Their auxiliary parts vanish by the forbidden positions. In each column symmetry $u_i v_0^t=u_0 v_i^t$ forces $u_i=x_i u_0$ and $v_i=x_i v_0$. Canceling the nonzero outer product $u_0v_0^t$ yields one free choice of a point of $Y$ per column. Each of the $n$ classes now carries one witness for the smaller power, using the designated block products, which lie in the smaller slice span. Conversely those products and points give paired bases by block triangularity and lie in the power slice space.

Ordering each class increasingly, the partition of positions costs $(nb)!/(b!)^n$ choices. Hence $M_a=(nb)! M_{a-1}^n y^b/(b!)^n$, starting at $M_0=(Q-1)^2$ for the scalar tensor one. This proves (3).

## 2. Extracting the count

For fixed budgets and $Q$, [the finite-field recovery theorem](SmallFields.md) gives

$$
D_{a,Q}=\log_Q M_a+O(\log(2+\log M_a)).
$$

The error is $O(a+\log(a+1))$ for fixed $T,Q$, so division by $h$ proves (1). By definition the local zeta function is the formal series

$$
Z_{X,p}(z)=\exp\left(\sum_{s\ge1}\#X(\mathbb F_{p^s})\,z^s/s\right).
$$

Its formal logarithm recovers every count, proving the equivalence.

For the finite statement, noiseless depth lies between $\log_Q M_a$ and $\log_Q M_a+C_Q$. Here is a direct proof. On a surviving list of size $m'$ a uniform random linear functional has expected sum of squared deviations of its bucket sizes from $m'/Q$ at most $m'$, since distinct points collide with probability $1/Q$. Thus one can ensure the next size is at most $m'/Q+\sqrt{m'}$. With $r$ questions left in a run starting at $\lceil\log_Q M_a\rceil$, the square root of the size divided by $Q^{r/2}$ starts at most one and increases per step by at most $Q/(2Q^{r/2})$, by squaring the proposed bound. Summing the geometric series leaves at most $(1+Q/(2(\sqrt Q-1)))^2$ points. Separate a pair with each further query. Counting transcripts gives the lower bound.

The possible values $B_{a,Q}+h\log_Q y$ for integers $1\le y\le1+Q^v$ have consecutive gaps at least $h/((1+Q^v)\ln Q)$ by integration. Exactly one lies in $[\widehat D-C_Q-E,\widehat D+E]$ under (2). This proves finite recovery.

For example take $X$ given by $x^2+1=0$ at the prime three. The limit is zero at odd $s$ and $1/s$ at even $s$, since the polynomial is irreducible over $\mathbb F_3$ and splits over the quadratic extension. The zeta function is $1/(1-z^2)$.

## 3. Two counting interpretations

For the same $X$, the value $y-1$ is the number of normalized designs in [Storage arithmetic](StorageArithmetic.md). Thus counting linear layouts satisfying prescribed quantum storage requirements reduces to estimating a single adaptive query budget when the layouts come from that construction.

Over the binary field one may take $X$ to be a Boolean circuit with one variable per gate and force its output to one. For fixed $E$ the needed exponent in (2) is $O(v+1)$ since $n\ge2$. The power is specified by a base tensor and exponent. This counts accepted inputs from the price of recovering a triple despite every instance having a witness. Explicitly expanding the power can take exponential space. The finite separation is a statement about information in the price and makes no efficiency assumption about obtaining it.
