# Forcing inclusion before selecting a layer

Let $G=\operatorname{Aut}(X)$. Test a subgroup $H\le G$ with transitive solvable radical. Assume inductively that all of $G$ acts on the current parts $\Omega$ and is covered by the previous local comparisons. Write
$$
       L=G^\Omega,\qquad J=H^\Omega,\qquad
       F=\operatorname{Fitt}(L),\qquad T=\operatorname{Fitt}(J).
$$
The image of a transitive solvable normal subgroup is again transitive, solvable and normal. We use only $H$ and its images for the computations.

In each containment test use [lifting](Lifting.md) on the **original graph** with the previous tower, any temporary layers and the indicated top action. Demand that all returned generators lie in $H$. A failed containment rejects the proposal. Check group actions and local test requirements, discarding an unavailable construction. Colors may be constant. Otherwise require transport by graph maps respecting the current parts and the indicated prior structures, as in [the local lemma](Frames.md). Never use presumed fullness of $H$ to restrict the maps.

## 1. One prime at a time

For each prime $p$ dividing $|\Omega|$ start with $J_0=J$ on $\Omega_0=\Omega$.

* At stage $i$ finish this prime if $p\nmid|\Omega_i|$. One can also finish by completing the [patch tests](Patches.md) for $p$ with $J_i$ on $\Omega_i$ and doing the containment test for **every** product listed there.
* To continue require $W=O_p(J_i)\ne1$. Use the orbits of $\{z\in Z(W):z^p=1\}$ as one temporary layer, with its local translation images. Require the local lemma to pass. Test containment with the identity on the new set $\Omega_{i+1}$ of parts. Take $J_{i+1}$ to be the induced image of $J_i$ on this set.

Use a fixed local rule. Try finishing at each prefix, stopping at the first available finish. Failed containment always rules out $H=G$. The construction must finish for each prime. The orbits in a continuation are nontrivial and uniform by characteristicity, transitivity and faithfulness. Their local images are regular by commutativity. Thus at most $\log_2|\Omega|$ continuations occur. Discard temporary layers before treating another prime or making a permanent selection.

**Claim.** Success forces $F\le J$.

Suppose $A_0=O_p(L)\not\le J$ for some $p$. Its equal orbit sizes show that $p$ divides $|\Omega|$. Maintain a $p$-group $A_i$ on $\Omega_i$ normalized by $J_i$ with $A_i\not\le J_i$. Every element has a graph automorphism lift transporting the parts and temporary structures so far. Every element of $H$ preserves these structures by characteristicity in its successive images.

Nondivisibility is impossible, by uniform orbit sizes under $J_i$. At a finish by patches apply that lemma with ambient group $A_iJ_i$. It has transitive solvable radical since $A_i\operatorname{Rad}(J_i)$ is solvable normal and transitive. Its elements preserve the chosen colors by the lift property. Some listed product contains a member of $A_i$ outside $J_i$. Its graph lift is covered at all lower layers and is outside $H$, contradicting containment.

At a continuation, $A_i\cap J_i\le W$ and $A_iW$ is a $p$-group properly containing $W$. Its normalizer of $W$ properly contains $W$, by the normalizer condition in finite $p$-groups. Removing the $W$ factor gives
$$
                      B=N_{A_i}(W)\not\le J_i .
$$
This subgroup is normalized by $J_i$. Every element transports the new orbits and conjugates the local translations, hence its lifts satisfy the added local rules. If the image of $B$ on $\Omega_{i+1}$ lies in $J_{i+1}$, take a lift of a member outside $J_i$ and cancel the top action by a member of $H$. This gives a graph automorphism still outside $H$, covered by the tower and fixing every new part. This contradicts the identity test. Otherwise the image of $B$ serves as $A_{i+1}$. Induction excludes success for this prime. Since $F$ is the product of the normal prime cores, the claim follows.

A prime reaching a coprime degree by center steps needs no patch hypothesis. No temporary layer has to be invariant under the full unknown group.

## 2. A separate procedure for a transitive Fitting subgroup

Here assume the **true** $F$ is transitive, independently of the proposal. Require $T$ transitive too. This procedure can replace all prime tests. Starting from $T$ take the least prime dividing its order, take the elementary center of its Sylow subgroup as above and pass to its orbits. Require the local lemma at every step. Continue with the **image of the original $T$**, choosing the least prime of the current image, until the set is a singleton. Transitivity and nilpotence persist. Perform the containment test on this complete temporary tower.

Every member of $N_L(T)$ transports the construction, since it normalizes the successive images of $T$. Thus **every** graph lift of such a member passes the local restrictions. Containment implies $N_L(T)\le J$. By [Selection, Section 5](Selection.md), $FT$ is nilpotent and hence $F\le T\le J$. Compute $T$ afresh at each permanent stage. Transitivity of the initial true Fitting subgroup suffices throughout, since its images lie in the new true Fitting subgroups.

## 3. When selection can be omitted

Suppose the original $F=\operatorname{Fitt}(G)$ is transitive and a Hall subgroup, so $\gcd(|F|,[G:F])=1$. The primes of $F$ are exactly the divisors of the vertex count, by transitivity and uniform orbits of normal Sylow subgroups. In Section 2 at the initial stage the primes of the required transitive $T$ are the same. The image of $T$ in $G/F$ must be trivial. Hence success gives $F=T$. Now $N_G(T)=G$, so the single containment test proves $H=G$. On two inputs passing this proof, their full temporary towers are transported by every graph isomorphism by characteristicity. The lifting lemma gives the entire comparison coset.

The transitive-Fitting and Hall assumptions in these variants are promises about the true group. A test on a proposal alone does not authorize either shortcut.
