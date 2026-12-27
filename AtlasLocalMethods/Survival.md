# Prescribed classes in cyclic extensions

## Simultaneous survival

Let $k$ be a number field, $E/k$ an elliptic curve and $p$ an odd prime. Write $\mathcal S_p(E/k)$ for the kernel of localization on $H^1(k,E)[p]$, the subgroup of the Tate–Shafarevich group killed by $p$. It is finite by Selmer finiteness.

**Theorem 1.** Fix a finite subspace $W\subset H^1(k,E)[p]$. At each place in a finite set $S$ containing its local support prescribe a cyclic extension of degree $p$ or the trivial extension killing the localization of all of $W$. There are infinitely many cyclic extensions $F/k$ of degree $p$, successively disjoint from the compositum of the previous ones and any fixed finite extension, with these completions and with an injection by restriction

$$
W+\mathcal S_p(E/k)\ \hookrightarrow\ \mathcal S_p(E/F)^{\mathrm{Gal}(F/k)}.
$$

A trivial prescription means complete splitting. Thus compatible local splitting is necessary and sufficient for this simultaneous conclusion when extra ramification is allowed.

The support is finite by spreading out the torsors and using Lang's theorem and Hensel lifting. For each nonzero class of the finite sum on the left let $C$ be its torsor. An $F$-point would yield a rational trace divisor of degree $p$. If $\mathrm{Pic}^p_{C/k}(k)$ is empty we are done with this class. Otherwise take representatives $D$ modulo $pE(k)$, finitely many by Mordell–Weil. Translating a point by $R\in E(k)$ translates the trace class by $pR$. We only need Picard scheme points for the representatives.

The fiber $T_D=\{x\in C\mid [p x]=D\}$ of the repeated-point Abel map is a torsor under $V=E[p]$, nontrivial since $C(k)$ is empty. Pass to a finite Galois quotient carrying the affine action and the action on $V$. Restriction to a Sylow $p$-subgroup is injective on first cohomology by transfer. Its linear image has order at most $p$ by the order of $\mathrm{GL}_2(\mathbb F_p)$. If a kernel element translates nontrivially, it has no fixed point. Otherwise the affine action factors through the cyclic linear image, whose generator cannot have a fixed point because the restricted class is nonzero. In either case a fixed-point-free element of $p$-power order exists. It acts trivially on $\mu_p$ by the Weil pairing.

Choose a different good prime $v$ outside $S$ away from $p$ for each representative with that Frobenius conjugacy class, by Chebotarev. Exclude the finite set where the curve, Picard torsor, Abel sum and finite étale fiber fail to spread out with the indicated properties. Thus the residue field has size $1\bmod p$ and $T_D$ has no residue point. Prescribe a totally ramified cyclic extension of degree $p$ there by tame Kummer theory.

If $C(F)$ were nonempty, translate a point to put its trace class among the representatives. At the corresponding prime all its conjugates specialize to one residue point by properness and total ramification. Specializing the Abel sum gives a point of $T_D$ over the residue field, a contradiction. Do this for every class and prescribe total ramification at one further fresh prime of norm $1\bmod p$ unramified in the compositum to be avoided. Grunwald–Wang for odd $p$ supplies the field. The fresh prime ensures disjointness by primality of the degree. Local triviality follows from the prescriptions and invariance from restriction.

## Two independent dimensions per selected prime

**Corollary.** There is a positive-density Chebotarev set of good primes from which any finite set $S$ of size $s$ can be selected. The space $W_S$ of classes killed by $p$ and locally trivial off $S$ satisfies

$$
W_S/\mathcal S_p(E/k)\ \simeq\ \bigoplus_{v\in S} H^1(k_v,E)[p]\ \simeq\ \mathbb F_p^{2s}.
$$

All these classes survive simultaneously as in Theorem 1. In particular the invariant subgroup over $F$ modulo the restricted base subgroup has dimension at least $2s$.

Take primes away from $p$ splitting completely in a finite Galois extension carrying $V$ and representative cocycles of the entire finite $p$-Selmer group. Thus Selmer localization vanishes there. The Poitou–Tate comparison sequence for the Kummer conditions $\mathcal L$ and the relaxation $\mathcal R$ to unrestricted conditions at $S$ is exact at the middle term in

$$
H^1_{\mathcal R}(k,V)\longrightarrow
\bigoplus_{v\in S} H^1(k_v,V)/\mathcal L_v
\longrightarrow H^1_{\mathcal L^\perp}(k,V^\vee(1))^\vee .
$$

The last arrow pairs with dual Selmer localizations. The Weil pairing and local Tate duality identify the dual conditions with the same Kummer conditions. This arrow is zero. The middle summands are $H^1(k_v,E)[p]$, dual to $E(k_v)/p$, each of dimension two by good reduction, divisibility of the formal kernel and local rationality of $V$. Projecting the relaxed classes to $H^1(k,E)$ proves the isomorphism.

At each selected prime any totally ramified cyclic degree-$p$ extension kills the local group in question. Its norm on points reduces to multiplication by $p$ on the unchanged residue field. Lift the residue preimage and use divisibility of the formal kernel to see that the norm lands in $pE(k_v)$. Apply local duality and Theorem 1.

Unbounded growth alone is known more generally from [Ouyang and Xie](https://doi.org/10.1112/S0010437X22007734). See also [Potential Sha for abelian varieties](https://arxiv.org/abs/1010.3349). The emphasis here is on retaining a prescribed subspace with specified local behavior. These results give no bound on the full group for a fixed field as requested in Atlas 50.

## Many pairs of plane cubics over one cyclic cubic field

**Theorem 2.** For each $r\ge1$ there are infinitely many cyclic cubic fields $F/\mathbb Q$ over each of which at least $(3^r-1)/2$ different projective genera of smooth plane cubics each have exactly two rational projective classes. All members are everywhere locally soluble and have no $F$-point. Even as abstract curves the indicated representatives are pairwise nonisomorphic over $F$. The common Jacobian is the base change of the single curve

$$
E \colon\quad y^2+xy-4y=x^3.
$$

Here a genus means projective equivalence over every completion of $F$. We spell out the sign argument as the distinction between projective and abstract classes matters.

The point $P=(0,0)$ is a flex of order three with origin at infinity. We have $c_4=97$, $\Delta=-64\cdot109$, so $j$ is neither zero nor 1728. The nonzero three-torsion abscissae other than zero satisfy $3x^3+x^2-12x+48=0$. With $z=9x+1$ this becomes $z^3-327z+11990=0$, with roots $-a^2-a$ for $a^3=109$. These are distinct conjugates of degree three. The action on the four lines of $V=E[3]$ has scalar kernel fixing $P$, hence trivial. Thus $L=\mathbb Q(V)=\mathbb Q(\zeta_3,\sqrt[3]{109})$ has group $S_3$.

For a transposition $\tau$ take a negative eigenvector $Q\ne0$ and choose the three-cycle $\sigma$ with $\sigma Q=Q+P$. Then

$$
h(\sigma)=Q-P,\qquad h(\tau)=0
$$

defines a crossed homomorphism. Indeed $1+\sigma+\sigma^2=0$ on $V$ and $\tau(Q-P)=-\sigma^{-1}(Q-P)$. Its restriction to the three-cycle subgroup is nonzero modulo coboundaries since $(\sigma-1)V=\mathbb F_3P$.

Choose $r$ different primes $\ell_i$ outside $2,3,109$ splitting completely in $\mathbb Q(\zeta_3,\sqrt[3]2,\sqrt[3]3,\sqrt[3]{109})$, by Chebotarev. Take nonzero cubic characters $\chi_i$ from the degree-three subfields $K_i$ of the corresponding prime cyclotomic fields. They vanish locally at $2,3,109$ by cubic residuacity. Distinct ramification gives independence, and $S_3$ has no quotient of order three.

The span of $h,\chi_iP$ maps injectively into $H^1(\mathbb Q,E)[3]$. At $\ell_i$, only $\chi_iP$ has nonzero inertia restriction, while Kummer classes are unramified at good primes away from three. At $109$, inertia maps onto the three-cycle subgroup by the Eisenstein cubic and the presence of $\zeta_3$ locally. The curve has multiplicative reduction of type $I_1$ since the discriminant valuation is one and $c_4$ is a unit. Over the maximal unramified field its points are three-divisible by the trivial component group, divisibility on the geometric multiplicative special fiber and Hensel lifting on the formal kernel. Kummer classes therefore vanish on inertia there too. This proves injectivity and also disjointness from the base locally trivial subgroup.

At $2,3$, $109$ is a cube by Hensel and $109\equiv1\bmod9$, respectively, so $h$ is locally trivial by the group order. Elsewhere away from the indicated primes the classes are unramified at good places and give trivial torsors by Lang and Hensel. At infinity use the order two. At $109$ prescribe $\mathbb Q_{109}(\sqrt[3]{109})$, cyclic of degree three. At $\ell_i$ prescribe the completion of $K_i$ there. These prescriptions kill every local image. Theorem 1 gives infinitely many $F$ disjoint from the compositum of $L$ and all $K_i$ and preserving the entire space.

For each nonzero $\chi$ in the span of the characters modulo overall sign take $h+\chi P$ and $h-\chi P$. Their translation twists of the embedding by $3O$ exist as plane cubics over $F$. Indeed every underlying torsor is locally soluble, so its ambient twisted plane has points everywhere and splits by Brauer injectivity. The torsors have no global points by injectivity. An abstract curve isomorphism would identify their torsor classes up to a Jacobian automorphism, here just a sign. This is impossible for distinct listed representatives by linear independence.

The two twists in a pair are locally projectively equivalent. At $2,3,109$ they coincide and at every $\ell_i$ the $h$ part vanishes as $L$ splits. Elsewhere the decomposition image is cyclic. For a generator projecting to a three-cycle the difference lies in $(\sigma-1)V$ and is a coboundary. Otherwise $h$ is a coboundary on the cyclic group because it factors through a group of order at most two, so opposite signs agree. These comparisons persist over $F$.

Finally the projective stabilizer of the embedding by $3O$ is $V\rtimes\{\pm1\}$ since a translation preserves the line bundle exactly for a three-torsion point. The sign projection of any twist in this genus is locally trivial, hence trivial by Chebotarev. Translation cocycles are identified precisely up to coboundary and overall sign. For two such cocycles $c,d$, Chebotarev on a finite quotient carrying both gives $d(g)=\pm c(g)$ modulo $(g-1)V$ for each $g$. On the absolute group over $FL$ the restrictions are homomorphisms, so one sign works on the whole subgroup (a group cannot be covered by two proper subgroups). Normalize the sign. The difference now inflates from $H^1(S_3,V)$, which injects by transfer on restriction to the three-cycle subgroup. Evaluation at a chosen lift of $\sigma$ modulo $(\sigma-1)V$ distinguishes these restricted classes, and local comparison allows at most two residues. This proves exactness of the count per genus.
