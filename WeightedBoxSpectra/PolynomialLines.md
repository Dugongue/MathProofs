# Polynomial loss for extraction along a normalized line

We sharpen the extraction step of [A unique tensor spectral point along each normalized line](../QuantumBoxHeights/LineSpectra.md). This concerns the ordinary tensor spectrum and the identity edges of the anonymous project *gln*, [Functional](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean). We use the internal flags and expansion proved in Sections 2–5 and 7 of the linked line theorem.

For a nonzero tensor $T$ on $d=l+1$ ordered sites over any field, take positive adjacent weights $w_1,\dots,w_l$ summing to one. Write $Z$ for the value of the normalized line point, with adjacent identity wires of size $b$ priced at $b^{w_i}$ and the endpoint identity priced at its size.

**Theorem.** At every power $n\ge1$ one can append adjacent identity wires of sizes $r_i\le\exp(O(n))$ and restrict by local linear maps to an endpoint identity of size $R$ with
$$
 R/\prod_i r_i^{w_i}\ \ge\ Z^n/(n+1)^{O(1)} .
$$
Constants may depend on the tensor and weights. For $l=1$ use matrix rank directly.

## 1. Inputs from the line theorem

Use the minimal train of $T^n$. Layer $i$ has coordinates indexed by words with additive weights $L_i,Q_i$ and product probabilities $p_i=\exp((L_i-Q_i)/w_i)$. We have $Q_1=0$, $L_l=-n\log Z$. At each layer the number of joint weight pairs is bounded by a common polynomial $B=B(n)\ge1$ by word types. Each probability is at least $e^{-an}$ for a fixed $a>0$. Appending a wire of size $r_i$ repeats each coordinate $r_i$ times and divides its probability by $r_i$.

Between layers $i,i+1$ we can choose a map from the corresponding train matrix space tensored with all matrices between the wire labels. The rank of the product gives an attainable endpoint size. Entries vanish unless the output $Q_{i+1}$ is at most the input $L_i$. Between the two levels with equal weight $t$, the induced matrix space has the following expansion. For every input subspace, the minimum total probability of a coordinate basis on it is at most the maximum total probability of a coordinate basis on its image span. Coordinate bases here consist of restrictions of coordinate functionals. This is (6) of the cited proof, including its extensions to powers, repeated labels and finite field extensions.

## 2. One step

Read pivots greedily in decreasing $L_i$, then decreasing $Q_i$. Use a subspace $W$ of dimension $M$ in the current image whose pivots have one pair $(t,q)$, each of probability $u$. First give the next layer just one copy and call the resulting space of maps $\mathcal A$. For each possible output weight $s=L_{i+1}$ at $Q_{i+1}=t$, put
$$
 c_s=\exp((s-t)/w_{i+1}),\qquad P_s=\text{projection retaining }L_{i+1}\ge s .
$$
For every $J\subseteq W$ we have
$$
 u\dim J\le\sum_s c_s\dim P_s\mathcal A J.
 \tag{1}
$$
Indeed the pivots of $J$ belong to those of $W$, since dependence on earlier functionals persists after restriction. Hence $J$ projects injectively to $L_i=t$, with no higher support, and its pivots there minimize probability by decreasing $Q_i$. Apply level expansion. At $Q_{i+1}=t$ only input level $t$ contributes. The number of independent output coordinates of weight pair $(s,t)$ is at most $\dim P_s\mathcal A J$, proving (1).

For each $s$ minimize $u\,\operatorname{codim}_W J+c_s\dim P_s\mathcal A J$ over $J\subseteq W$. The sum of these minima is at least $uM$ by applying (1) to the intersection of minimizers and bounding its codimension by the sum. Choose $s$ with minimum at least $uM/B$.

Assume $u\le c_s$ as ensured below. Set $r_{i+1}=\lceil c_s/u\rceil$. This multiplies every projected image-span dimension by $r_{i+1}$, since the output copies are independent. Choose a map $A$ maximizing the rank $b$ of $P_s A|_W$. Over a sufficiently large field its kernel $J$ has projected image span under all enlarged maps contained in $P_s AW$, by the linear coefficient of the $(b+1)$-minors of a pencil through this maximal-rank map. Thus
$$
 uM/B\le ub+c_s b/r_{i+1}\le 2ub .
$$

In the actual image $AW$ there are $b$ pivots with $L_{i+1}\ge s$, since these form an initial segment. All have $Q_{i+1}\le t$. Retain the span of echelon vectors belonging to a most frequent joint pair $(t',q')$ among them, without inserting any projection into the train. Its dimension $M'$ and common pivot probability $u'$ satisfy
$$
 M'\ge M/(2B^2),\qquad
 u'\ge c_s/r_{i+1}\ge u/2,\qquad
 \exp((t-q')/w_{i+1})\le 2u'/u.
 \tag{2}
$$
The last inequality uses $t'\ge s$.

## 3. Iteration

Take $r_1=\lceil e^{Cn}\rceil$ with $C$ sufficiently large. Start with a first-layer bucket of largest total probability, giving $M_1u_1\ge1/B$. By (2), at each stage $M_i u_i\ge1/[B(4B^2)^{i-1}]$. Since this mass is at most one, $u_{i+1}/u_i$ is polynomially bounded above, and at least $1/2$. Thus $C$ can be chosen in advance to ensure $u_i\le e^{-an}\le c_s$ throughout. All copy counts are at most exponential because $u_1\ge e^{-an}/r_1$, $u_i\ge2^{1-i}u_1$ and $c_s\le1$.

Write the chosen pairs as $(t_i,q_i)$. Then (2) gives $0\le t_i-q_{i+1}=O(\log(n+1))$. Since $q_1=0$ and $t_l=-n\log Z$, we get
$$
 \sum_i w_i\log(r_i u_i)=\sum_i(t_i-q_i)=-n\log Z+O(\log(n+1)).
$$
All $u_i$ are within polynomial factors of $u_l$ and the attained rank is at least $M_l\ge u_l^{-1}/(n+1)^{O(1)}$. This proves the bound.

Over a finite field take an extension of degree $O(n+1)$ larger in cardinality than all matrix dimensions plus one. Expansion persists by the restriction of scalars argument in the cited Section 7. The minors in the pencil argument have degree smaller than the field size. Expand each selected map in a field basis. One of the resulting products over the original field has rank at least the attained rank divided by the extension degree to power $l-1$, by rank subadditivity. This polynomial factor completes the proof. $\square$
