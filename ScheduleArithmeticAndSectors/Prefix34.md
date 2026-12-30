# Exact sectors from linear-space prefix decisions

For a bit $i$ put
$$
 B(d)=\begin{pmatrix}d&1\\1&0\end{pmatrix},\qquad M_i=B(A+1-i)B(A).
$$
Use slopes second coordinate over first. Let $t$ be any infinite binary word whose length-$j$ prefix is produced in deterministic space $O(j+1)$ from $j$ in unary. For all sufficiently large integers $A$ put
$$
 \theta=[0;A+1-t_0,A,A+1-t_1,A,\ldots].
$$

**Theorem.** Two finite connected graphs with common integer base $K\ge2$ have Shannon capacity $K^{a+b}$ at every mixed strong product of counts $(a,b)$, with independence number equal to this precisely for $b\le\theta a$. The relative deficit may be required to be at most $C^{-a-b}$ for prescribed $C\ge2$.

This extends the prefix method for [Shah's Question 1](https://hexagonmath.org/pdf/2612.11774v1#page=17). Each spectral component has a definite integer input relative to its own unit. A second stack of thinner rows checks that input.

## 1. The address of a rational ray

Write $I=[0,\infty]$ and $f_i$ for the slope action of $M_i$. The intervals $f_0(I),f_1(I)$ are disjoint, in this order and strictly interior for $A\ge2$, since $f_i(s)=1/(A+1-i+1/(A+s))$. In each of the three closed intervening gaps, including the outer gaps to zero and infinity, take finite integer seeds generating all lattice points of its cone. Subtract integer parts in the primitive endpoint generators and include the nonzero integral remainders as well as the endpoints.

Every rational slope reaches a gap after finitely many inverse branch steps, since these preserve nonnegative integral vectors and reduce their length (sum of entries) by a factor of at least $A+1$. At a branch endpoint one can stop in a gap or take that branch and then stop at zero or infinity. These are the only aliases.

Assign codes $2,3$ to zero and infinity and $4,5,6$ to the interiors of the three gaps in order. For a branch $i$ with remaining code $z$ assign $8z+1+i$. At incident endpoints use the code from taking the branch to zero or infinity. The code is unambiguous. It determines comparison with $\theta$ by reading low base-eight digits first against $t$ until a difference. If all match, the next bit decides the gap comparison because the limiting tail is strictly inside its branch.

A deterministic counter program starting with the code, a unit and otherwise zero registers decides this in at most $L B^j$ steps with registers bounded by $L B^j$ for fixed integers $L,B\ge8$, on addresses of $j$ steps before the gap. Neither constant depends on $A$. Decoding in binary and producing the prefix uses linear space in $j+1$, including one possible extra alias digit. The halting machine takes at most exponential time by counting configurations. Store tape sides as stacks of fixed-base digits with bottom sentinels. Multiplication and division with remainder by a fixed base are realized by unit decrements and increments into temporary registers with finite control, also converting the unary input code. Each simulated step costs at most exponential time and all registers remain exponentially bounded. Use only increments, decrements, zero and positive guards, finite control and acceptance. Choose $A+1>B^2$.

## 2. Two stacks and bounded carries

Use the [continued fraction construction](../ExactScheduleCriteria/Cones33.md), §§3–5, with its finite permutation transfer, simultaneous reading and a fixed expansion into position colors. There is one initial site of its prescribed color per input letter. Other positions supply later rows of either stack, or are unused. Both stacks share the initial sites and horizontal successor $U$, preserving row classes and controls. Each has its own vertical permutation and private later sites. Outside a stack its vertical rules are unrestricted.

Recall the packet rule. A continuing row consists of consecutive packets of prescribed bounded positive lengths, storing serial positions and packet data. A vertical permutation $V$ takes later sites onto first slots of the preceding row, matching the data, with the complementary rule as well. On a later site corresponding to length $l$ require $VU=U^l V$ by conditional word identity. A later row records the preceding control along its whole length. A control includes branch or instruction but need not include the preceding control in turn. Require the current and preceding controls to be compatible.

On the horizontally fixed subspaces of one continuing control and of later sites recording that control, write $T$ for $V^*$ followed by projection onto that later class. It is bijective as in §4 there. Indeed taking adjoints of the word identities and summing over lengths gives horizontal invariance. The inverse sends each length component by $V$ to first slots and fills the corresponding packets by summing its $U$ translates through slot $l-1$. The last translates advance to the next first slots by the word identity. First slots determine all others by invariance.

A register is a bounded nonnegative integer label. Its operator is the compression of this diagonal label to the horizontally fixed space. A required total equation between preceding and later registers can be imposed by making the local difference of the two expressions the successor minus current value of a bounded signed carry on the later row. The preceding expression uses the sum in the corresponding packet, which the later site records and matches. The carry at the successor is prescribed by the source, so on horizontally fixed vectors the carry difference has zero expectation. Each packet slot has the mass of its first slot for a horizontally fixed vector, equal to the corresponding later mass under $T$. Thus a total equation $R_{\rm old}=S_{\rm new}$ gives exactly
$$
                  R_{\rm old}=T^* S_{\rm new} T
$$
on the indicated spaces, by polarization. Here either expression may be an integer linear combination. All carry bounds needed for ordinary witnesses are proved below.

The first stack uses the two branches as continuing controls, expanding each later color $c$ by a packet of counts $M_i e_c$. Terminal controls cycle a fixed seed word. Use registers $D,Z$, terminal totals one and the seed code respectively, stored at the first seed position. Require
$$
 D_{\rm old}=D_{\rm new},\qquad
 Z_{\rm old}=8 Z_{\rm new}+(1+i)D_{\rm new}
$$
in totals. Thus for a single ordinary stack $D$ counts a unit and $Z$ encodes the address.

## 3. Spectral decoding

Let $F$ be the compressed first-color indicator on the first stack, and consider its restriction to the initial class. All horizontally preserved classes reduce the compressed label operators. By §§4–5 of the cited construction a vector of one $F$ eigenvalue splits by control and passes under each $T$ to a vector of one eigenvalue, with slopes related by $f_i$. Here the slope at eigenvalue $x$ is $(1-x)/x$. Distinct eigenvalues stay distinct along the same history. Terminal classes have their seed slope. Moreover every initial vector exhausts its color mass in finite terminating histories, in the sense that the total transported color mass of histories still continuing after $k$ steps tends to zero. The hypotheses there use only invertible positive branch matrices, finite seed cycles and the packet rules. Explicitly the normalized maps $W=d(F_{\rm later})^{1/2}T$ with $d(x)={\bf1}^t M_i(x,1-x)^t$ are unitary between their respective control spaces. Extended by zero, they give $\Phi(B)=\sum W B W^*$ with $\Phi(I)=I-I_{\rm initial}$, so $\sum_{k\ge0}\operatorname{tr}\Phi^k(I_{\rm initial})$ is finite. On an eigenvector the normalization factors precisely restore the transported color mass. In particular every initial eigenvalue has a rational slope from some finite history.

On the initial space $D$ is positive definite and each eigenspace of $F$ of slope $s$ satisfies the operator equation
$$
                        Z h=z(s)D h
$$
for the code of that slope. Indeed expand both quadratic forms by control splitting and the transport equations. The remainder vanishes since the register maps have maximum row sum at most ten, smaller than the minimum color column sum, and site values are bounded. Each nonzero terminal contribution for an eigenvector has the indicated ratio by the alias convention, and at least one has positive unit contribution by exhaustion. Different initial eigenvalues have zero mixed entries in both forms since on every given terminating history at least one of their components vanishes. This last expansion is justified by polarization of the vanishing remainders. Polarization within each eigenspace proves the equation.

## 4. The checking stack

Start on the same initial row with precisely these $D,Z$ registers and all work registers zero. Allow an initial run of thinning steps (packets of length two or three), copying totals by the carry rules. Then run the counter program with length-one packets, carrying each total unchanged or adding or subtracting the unit as instructed. Always copy the unit. Require a zero guard by zero labels, and a positive guard by requiring the tested register to equal the unit plus a nonnegative slack register in totals, by horizontal carry on the tested row. Require positivity before decrement. Only acceptance may terminate, with no legal rejecting control.

Start with any nonzero initial eigenvector from §3. The equations $R h=rD h$ for all registers pass to some nonzero control piece with positive unit expectation because compression commutes with splitting into the checking controls. On each such piece the guard must be correct by taking expectations. The equations pass to $Th$ with the updated scalars because $T^*$ is invertible and the register equations hold as operators. Unit expectation is preserved under transport. Thus no path carrying positive unit expectation can execute a false instruction.

Some positive-unit path must leave thinning. Otherwise the total unit expectation would stay constant while total squared norms at least halve at each step by the packet sizes, contradicting bounded unit labels. After thinning, follow positive-unit pieces until the deterministic halting decision. It must accept. Hence every initial eigenvalue gives an allowed slope. The initial restriction of the simultaneous fixed vector reads the two input counts up to the common normalization, so its slope also satisfies the inequality by spectral decomposition.

## 5. Ordinary witnesses and size bounds

Take any nonzero allowed schedule. Invert branches to a gap and decompose the remaining lattice vector into seeds. Expanding each separately through that same branch word gives a sum of input words with exactly the desired counts. Each is accepted, since the entire transported gap is on the same side of the limiting slope. Use disjoint stacks for the summands.

For one seed expanded through $j$ branches let $N$ be the initial length. Then $N\ge(A+1)^j$. The first stack uses at most $2N$ sites by geometric growth. On every row the discrepancy of first-color count from proportional count in any prefix starting at the chosen word origin is uniformly bounded. Indeed at a packet boundary a discrepancy $\delta$ on the later row becomes $\delta/d(x)$ on the expanded row by determinant one, where $x$ is the later first-color proportion. A partial packet adds at most the maximum packet length. Iterate this contraction from the finite seed words. In particular the length of any prefix of whole packets differs from the number of packets times the mean length by a bounded constant, by linearity in the two counts.

Distribute each nonterminal register total $r$ on a row of length $m$ by successive differences of $\lfloor kr/m\rfloor$. Values are bounded because the code grows by at most a factor ten per level from fixed terminal data and lengths grow faster. Prefix errors from proportional totals are bounded, including on the finitely many terminal words. Therefore every first-stack register equation has bounded cumulative difference over prefixes of packets. Indeed proportional terms cancel up to bounded length discrepancy times bounded register density. These integer partial sums supply the required cyclic carries because full totals match.

Thin by replacing a row of length $m$ by one of length $\lfloor m/2\rfloor$ until the width is in $[B^j,2B^j]$, using one length-three packet in the odd case and otherwise pairs. Continue at fixed width for the program. Thinning uses at most $2N$ sites including the initial row. The program uses at most $2(L+1)B^{2j}\le2(L+1)N$ additional sites. All register densities are bounded by fixed constants, and the same floor-difference distribution, including slack for guards, gives bounded carries since whole-packet length discrepancy is at most one. The shared initial registers already have the required prefix bounds. Finitely many labels therefore suffice independently of the address length.

Choose a fixed position expansion exceeding the sum of these bounds and fill unused sites trivially. The transfer followed by grouping the position graphs gives the claimed connected graphs, common base and exponential approximation as in §6 of the cited construction. The empty product attains by convention. This establishes the stated family of exact sectors, leaving the unrestricted monoid question open.

