# Deterministic tensor transporter recovery under errors in three modes

Fix a finite field $k=\mathbf F_q$ and let $n=\max(\dim X,\dim Y,\dim Z)$. Suppose $T\in X\otimes Y\otimes Z$ admits a decomposition

$$
 T=\sum_{i=1}^{h} x_i\otimes y_i\otimes z_i+A+B+C,\qquad n-h\le a,
$$

where the three indexed families are independent and

$$
 A\in X_E\otimes Y\otimes Z,\quad
 B\in X\otimes Y_E\otimes Z,\quad
 C\in X\otimes Y\otimes Z_E,\qquad
 \max(\dim X_E,\dim Y_E,\dim Z_E)\le a.
$$

In particular the error can be any tensor of slice rank at most $a$. No subspaces or coordinates of the decomposition are given.

**Theorem.** Given $T,a$ and an arbitrary target tensor of the same format, a deterministic Turing reduction to ordinary three-tensor isomorphism over $k$ finds generators of the full stabilizer and, when one exists, a transporter. It can compute the set of attainable determinant triples and supply a witness for each. The time outside the oracle, query count and query lengths are bounded by

$$
                       q^{O_q((a+1)^2)}(n+1)^{O_q(1)}.
$$

Thus the reduction is polynomial at $a=O(\sqrt{\log(n+1)})$ for fixed fields.

We adapt the [contraction image argument for two error supports](../TensorQuotientSearch/TwoModes.md) and finish with the [one-mode search with prescribed maps](../TensorQuotientSearch/OneModeSearch.md). The key observation is that every linear functional on a two-dimensional parameter space vanishes on at least one of its $q+1$ projective points. Intersecting images over those points bounds the dimension of the intersection even when conditioning on both labels avoiding an unknown error.

## The subspace to be covered

Fix any presentation for the proof. Project the first mode to $\bar X=X/X_E$, writing $\bar x_i$ for the images. Choose $J$ indexing a basis of the span of these images. Then $|J|\ge h-a$ and $n-|J|\le2a$. In this projection include the discarded diagonal terms in the last error, replacing $Z_E$ by

$$
                Z_0=Z_E+\langle z_i:i\notin J\rangle ,
                \qquad \dim Z_0\le2a .
$$

Let $p=1/q$ and $b=p(1-p)$. Choose an integer $d\ge1$ of order $O_q(a+1)$ with

$$
                   (q+1)q^{3a}(1-b)^d\le1/4.
$$

Call $f\in Y_E^*$ low if the projected contraction $\bar B_f\in\bar X\otimes Z$ has matrix rank distance at most $4d+2a$ from $\langle\bar x_i\otimes z_i:i\in J\rangle$. Set

$$
                    H_Y=\big(\operatorname{span}\{ f:f\text{ low}\}\big)^\perp
                           \ \subseteq Y_E.
$$

The low functionals span the dual of $Y_E/H_Y$. Moreover for each of them the **original** contraction $B_f$ has rank distance at most $4d+3a$ from $\langle x_i\otimes z_i:1\le i\le h\rangle$, by lifting a diagonal correction and restoring at most $a$ rows.

## A short list from pencils of contractions

Write $M_s:Z^*\to Y$ for contraction of the original tensor by $s\in X^*$. Choose one representative $(c,e)$ of each point in $\mathbf P^1(k)$. For a pair of labels $s,t\in X^*$ form

$$
                 L(s,t)=\bigcap_{[c:e]\in\mathbf P^1(k)}
                               \operatorname{im} M_{cs+et}.
$$

Call a pair clean when both labels annihilate $X_E$. For every clean pair,

$$
                 \dim L(s,t)\le D=2a+3a(q+1).
$$

Indeed, extend $(y_i)_{i\in J}$ to a basis of $Y$. For a given combination $u=cs+et$ call $i\in J$ erased if $u(x_i)=0$. The projection of the image of $M_u$ on these erased coordinates has dimension at most $3a$, since the surviving diagonal terms give zero there and the two remaining errors have ranks at most $a$ and $2a$. Take a maximal independent set among the $J$ coordinate functionals restricted to $L(s,t)$. At most $3a$ can be erased by any one combination, but every index is erased by some combination. The other basis coordinates add at most $2a$ to the dimension. This argument also applies when the labels are dependent.

We use a multiset of pairs with additive bias at most

$$
       \eta=\min\{q^{-2a}/8,\  q^{-5a-2d}/(8(q+1))\}.
$$

For clarity, in visible coordinates on the pair space of dimension $N=2\dim X$, use all vectors
$$
    \left(\operatorname{Tr}_{K/k}(\alpha\beta^j)\right)_{0\le j<N},
             \qquad \alpha,\beta\in K ,
$$
where $K/k$ has smallest degree with $|K|>(N+1)/\eta$. Every nonzero linear form has nontrivial character average of magnitude at most $N/|K|$ by averaging over $\alpha$ and bounding the number of roots of a nonzero polynomial in $\beta$ of degree below $N$. Hence every affine subspace has probability within $\eta$ of its uniform probability, by character orthogonality.

All field constructions, including exhaustive search for an irreducible polynomial by trial division, fit in $q^{O_q(a+1)}(n+1)^{O_q(1)}$ time.

**Claim.** On this multiset, a fraction at least $q^{-2a}/2$ of the pairs are clean and satisfy $H_Y\subseteq L(s,t)$.

To prove this, fix one combination $u=cs+et$. A uniform pair conditional on being clean gives a uniform $u$ on $\bar X^*$. If a clean pair has $H_Y\not\subseteq\operatorname{im}M_u$, some functional on $Y$ annihilates the image and is nonzero on $H_Y$. Its restriction $f$ to $Y_E$ cannot be low. Applying the functional to the last error after contraction contributes some $z\in Z_0$. Extend $(z_i)_{i\in J}$ to a basis of $Z$, write $z_i'$ for the corresponding coordinates of $z$, and write $b_i\in\bar X$ for the columns of $\bar B_f$. For every $i\in J$ this forces

$$
                 u(\bar x_i)=0\quad\Longrightarrow\quad
                          u(b_i)+z_i'=0.
$$

For each fixed $f$ that is not low there are $d$ indices with all $2d$ vectors $\bar x_i,b_i$ jointly independent. Otherwise take a maximal such collection with span $W$ of dimension at most $2(d-1)$. Whenever $\bar x_i\notin W$, subtract a multiple of $\bar x_i$ to put $b_i$ in $W$ by maximality. There are at most $\dim W$ other indices of $J$, by independence of the $\bar x_i$, and at most $2a$ columns beyond $J$. This would give rank distance at most $2\dim W+2a$, a contradiction.

For fixed $f,z$, the $d$ implications hold with conditional probability $(1-b)^d$ under uniform sampling. The event including cleanliness is a union of at most $q^{2d}$ disjoint affine atoms, by prescribing all the indicated evaluations. Write $\pi=q^{-2\dim X_E}$ for the uniform probability of cleanliness. The multiset probability of cleanliness with all these implications is at most $\pi(1-b)^d+q^{2d}\eta$. There are at most $q^{3a}$ choices for $f,z$ and $q+1$ combinations. Therefore the fraction in the claim is at least
$$
 \pi-\eta-(q+1)q^{3a}\big(\pi(1-b)^d+q^{2d}\eta\big)
          \ \ge\ \tfrac34\pi-\tfrac14 q^{-2a}\ \ge\ q^{-2a}/2.
$$

This proves the claim.

For each sample pair, discard its intersection if the dimension exceeds $D$. Otherwise enumerate the entire intersection. Keep vectors appearing on at least a fraction $q^{-2a}/2$ of **all** sample pairs. By the claim this list contains $H_Y$ in full. The list has at most $2q^{2a+D}$ entries by counting incidences with sample pairs. In particular its size is independent of $n$, and constructing it costs $q^{O_q(a+1)}(n+1)^{O_q(1)}$.

The same list guarantee holds for every presentation, since the sample controls every affine subspace. Interchange the first two modes to obtain a list containing an analogous $H_X\le X_E$. The dual of $X_E/H_X$ has a basis of functionals for which the original contractions of $A$ have rank distance at most $4d+3a$ from $\langle y_i\otimes z_i:1\le i\le h\rangle$.

## The simultaneous correction

Project onto the first two quotients by $H_X,H_Y$, and use $x_i',y_i'$ for the projected leading vectors. Let $r=4d+3a$. Expand the projected first error in a basis of $X_E/H_X$ dual to the selected low basis. Each coefficient matrix admits the indicated diagonal correction leaving rank at most $r$. Projecting its other mode cannot raise this rank. Thus the projected first error is

$$
       \sum_{i=1}^h e_i\otimes y_i'\otimes z_i + A_0,
                \qquad e_i\in X_E/H_X ,
$$

where $A_0$ is supported in a last-mode subspace of dimension at most $ar$. The analogous expansion of the second error is
$$
        \sum_{i=1}^h x_i'\otimes v_i\otimes z_i + B_0,
                \qquad v_i\in Y_E/H_Y ,
$$
with the same support bound on $B_0$.

Combine these corrections with the leading terms to use $(x_i'+e_i)\otimes(y_i'+v_i)\otimes z_i$. Subtract the extra sum $\sum_i e_i\otimes v_i\otimes z_i$ from the error. Its last support has dimension at most $a^2$, by expanding in bases of both small spaces. The total last support is now at most $a+2ar+a^2$.

Each corrected family spans dimension at least $h-a$, by projecting further modulo the corresponding original error space. Take the intersection of two index sets of bases, losing at most $2a$ terms. Move those terms to the error by adjoining their $z_i$ to the last support. The retained three families are independent. Their common length is at least $n-3a$. This is the one-mode promise on the quotient with parameter at most

$$
                           a'=3a+2ar+a^2 .
$$

## Transporters and generators

First test ordinary equivalence. If it holds, construct both lists on each input. Enumerate bases of length at most $a$ from each list and try every match between ordered bases of equal lengths in the same mode, making the choices in both modes jointly. Include empty bases. This costs $q^{O_q((a+1)^2)}$ trials. For any transporter $g$, one trial prescribes its restriction on the two source subspaces $H_X,H_Y$ chosen for a fixed presentation. Indeed the target lists cover the corresponding subspaces of the transported presentation, regardless of the visible coordinates there.

Run the one-mode algorithm on the original tensors with the two prescribed maps, using its version where only the quotient needs to satisfy the promise. Cap each run at its promised bound for parameter $a'$ and check all reported maps directly. Accept any verified transporter. The trial just described guarantees success when the inputs are equivalent.

For the stabilizer, run the same procedure on the source paired with itself regardless of target equivalence. Keep a verified transporter for every successful trial. For each trial with identities on the two subspaces also keep the verified generators given by the one-mode algorithm for their pointwise stabilizer. Every automorphism agrees on the fixed $H_X,H_Y$ with a retained witness. Canceling the witness leaves an element of the pointwise stabilizer, for which the true identity trial supplies generators. Thus the retained maps generate the full stabilizer. Extra verified automorphisms from trials outside the promise do not affect correctness.

Close the determinant triples of the generators under multiplication, recording witnesses. Compose with one transporter in the equivalent case. The trial count and the individual bounds $q^{O_q(a'+1)}(n+1)^{O_q(1)}$ give the theorem. $\square$
