# Robust deterministic recovery of weighted graph states

Let $R$ be a nonzero finite commutative ring with identity and an additive character $\psi$ such that $(x,y)\mapsto\psi(xy)$ is a perfect pairing. This includes every $\mathbb Z/N$. For a known symmetric zero-diagonal matrix $A$ on $s$ vertices let

$$
q(x)=\psi\left(\sum_{i<j} A_{ij}x_i x_j\right),\qquad
T=|R|^{-s/2}\sum_{x\in R^s}q(x)|x\rangle.
$$

The label code is the uniform superposition of $|x,Ax\rangle$, with both entries at each vertex held locally. Indeed $q(x+u)/q(x)$ is a constant times the character labeled by $Au$, up to a local negation according to shift convention.

**Theorem.** Fix $0\le\rho<1/4$, write $h=1-H_2(\rho)$ using binary entropy in bits, and put $t=\lfloor\sqrt{2hs}\rfloor-1$. For large $s$ fix a partition into $b=\lceil s/t\rceil$ classes of size at most $t$. With probability $1-2^{-\Omega_\rho(\sqrt{s})}$ a uniform simple graph works simultaneously for every such ring and every matrix satisfying the following condition.

For each class $S$ and each local factor of residue characteristic two, at most $\lfloor\rho s\rfloor$ outside rows restricted to $S$ differ from the binary graph in the residue field. Exceptions may differ between classes and factors. Internal weights and odd factors are arbitrary. The parties know the actual weights, so the error allowance concerns the graph template.

Then $b$ codes give one exact state by deterministic local operations with two classical broadcasts. From $b+m$ codes one obtains at least $2m+1-\epsilon_m$ copies, with $\epsilon_m=0,1,2,0$ for residues $0,1,2,3$ modulo four respectively. In characteristic two no loss occurs.

## A simultaneous spanning condition

For a class of size $u$, replace each outside binary row $z$ by $(z_i z_j)_{i<j}$ within the class. Failure to span after some $\lfloor\rho s\rfloor$ or fewer deletions means a nonzero squarefree homogeneous quadratic evaluates to one at most $\rho s$ times among $s-u$ independent uniform rows.

The probability of one is at least $1/4$ by conditioning on all but the two variables of a mixed term. Forms of polar rank at most $R_0=\lceil4\log_2s\rceil$ number at most $2^{2uR_0}$ by factoring the polar matrix, which determines the form. The binomial lower tail gives total failure probability $2^{-\Omega_\rho(s)}$ for these forms.

For polar matrix $M$ the squared bias is $\mathbb E_{x,z}(-1)^{f(z)+x^{\mathsf T}Mz}\le 2^{-\operatorname{rank} M}$ by orthogonality. In the remaining cases each transcript has probability at most $2^{-(s-u)}(1+s^{-2})^{s-u}$. Padding by zeros bounds the number of low-weight transcripts by $2^{sH_2(\rho)}$. Summing over forms gives at most $\exp(1/s)2^{t(t+1)/2-hs}=2^{-\Omega_\rho(\sqrt{s})}$. Take a union bound over classes.

After deleting exceptions, a nonsingular binary minor remains. Its lift has unit determinant in the local factor. Thus there are coefficients with
$$
A_{ij}=\sum_{r\notin S}\lambda_r A_{ri}A_{rj}\qquad(i<j,\ i,j\in S).
$$

## Protocol

Use one code per class. Measure shifts outside the class in the standard basis and broadcast. Subtract their known contributions from the label registers. Each vertex $r$ now holds its shift $x_r$ and one register $y_r^S=\sum_{i\in S}A_{ri}x_i$ per class. The retained shifts are uniform on every branch.

Order the classes. At each vertex $r$ insert $\psi(x_r y_r^S)$ for every earlier class, accounting for every crossing edge once. Decompose the finite ring into local factors and the character into their product. In odd factors insert $\psi(2^{-1}x_r y_r^S)$ for every $r\in S$, using factor coordinates throughout.

In each remaining factor, for each outside helper $r$ use a function $Q$ with
$Q(v+w)=Q(v)Q(w)\psi(\lambda_r vw)$.
To construct it, write the additive group as a sum of cyclic groups with generators $e_i$ of orders $d_i$. Put $\beta(v,w)=\psi(\lambda_r vw)$ and choose unit complex numbers $\zeta_i$ with $\zeta_i^{d_i}=\beta(e_i,e_i)^{-\binom{d_i}{2}}$. Set

$$
Q\left(\sum n_i e_i\right)=
\prod_i\zeta_i^{n_i}\beta(e_i,e_i)^{\binom{n_i}{2}}
\prod_{i<j}\beta(e_i,e_j)^{n_i n_j}.
$$

Changing $n_i$ by $d_i$ leaves the value unchanged and expansion proves the identity. Insert $Q(y_r^S)$ at the helper and $Q(A_{ri}x_i)^{-1}$ at each $i\in S$. Only pair contributions with coefficients $\lambda_r A_{ri}A_{rj}$ remain. The spanning identity supplies all internal phases.

Fourier-measure the label registers and broadcast. Each branch introduces just a character of the retained shifts, which factors over vertices and is removed locally. This proves exact recovery for every outcome of positive probability.

## Additional copies

Fourier transformation on the second registers of another code supplies the normalized two-register phase $B(a,b)=\psi(a^{\mathsf T}Ab)$. Negation gives its inverse. The identity

$$
q(a+c)q(b+c)/q(a+b+c)=q(c)/B(a,b)
$$

and the invertible local change $(a,b,c)\mapsto(a+c,b+c,a+b+c)$ give two positive states and one conjugate from a positive seed and a code. Conjugation gives the reverse signs. Each extra code adds one of each sign while retaining a seed. Reversing phases in the initial protocol gives either seed.

Four conjugates give four positives. Express $\operatorname{char}(R)-1$ as a sum of four integer squares by Lagrange's theorem. Left multiplication by the corresponding quaternion has integral matrix $U$ with $U^{\mathsf T}U=-I$ over $R$ by the norm identity. The same change on the four registers at every vertex reverses the sum of quadratic phases. Start with a conjugate for $m\equiv3\pmod4$ and a positive seed otherwise. Discard the remaining conjugates. In characteristic two the signs coincide.

## Sharpness for the spanning method

For a predetermined class of size $u=\lceil\sqrt{2hs}+(\log_2s)^2\rceil$ take $R_1=\lceil8\log_2s\rceil$. Greedily choose forms of polar rank greater than $R_1$ whose pairwise sums also have polar rank greater than $R_1$. Removing the ball around zero and one translate at each selection gives at least $2^{\binom u2-2uR_1}-1$ forms.

Every bias is at most $s^{-4}$, including those of pairwise sums. Fourier inversion on two bits gives joint transcript probabilities $(1+o(1))4^{-(s-u)}$ uniformly, and marginal probabilities $(1+o(1))2^{-(s-u)}$. The layer of weight $\lfloor\rho(s-u)\rfloor$ gives at least $2^{(s-u)H_2(\rho)-O_\rho(\log s)}$ low-weight transcripts, including weight zero when $\rho=0$. The expected number of selected forms with low-weight transcripts tends to infinity because the positive excess of order $\sqrt{s}(\log s)^2$ dominates the packing loss. The variance is little-oh of the squared mean by the uniform pairwise estimates. With probability tending to one some transcript vanishes after the allowed deletions. This pins down the leading constant for fixed-class robust spanning. It gives no lower bound for unrestricted local protocols.

This extends the class construction in [Mack Grenfell, §§2–6](https://hexagonmath.org/pdf/2612.03109v1), which also discusses earlier label-code recovery and Diao's conversion identity. The simultaneous lifting uses unit minors and finite-ring decomposition. For comparison [Fahad Alasmari](https://hexagonmath.org/2612.04054v1) treats local-to-global restrictions over the integers in a different tensor model.
