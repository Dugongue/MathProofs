# A sharper bound from pairs with opposite orientations

In the notation of [the clipping argument](Clipping.md), the discarded fraction $0\le t<1/3$ and $x=1-t$ satisfy

$$
 P_x\ge x^3-\frac{(3x-1)^3}{12}-\frac{t^3}{2}. \tag{1}
$$

In particular for $r=Q_3(n)$,

$$
 \frac{347}{2925}r^2+\frac{13}{30}r+\frac16\le n,\qquad
 \limsup_{n\to\infty}\frac{Q_3(n)}{\sqrt n}\le\sqrt{2925/347}<2.90335 .
$$

We retain the notation and the reference counts from Sections 1–4 of that argument. We refine the local corrections by separating the cases where a full packet has an entry exceeding both entries of a pair.

## 1. Changing the neighbour sets

For $D=(u,v,z)$ full and $E=(a,b',*)\in I_{D,C}$ call this incidence **large** if $z>\max(a,b')$. Replace $I_{D,C}$ by the set $I'_{D,C}$ left after deleting these incidences, leaving $O_{D,C}$ unchanged. Make this replacement in all corrections that combine to $I'O-(I')^2/2-O^2/2$. Retain the extra negative correction for two full packets containing the same pair in their original inside sets, with one subtraction for each threshold strictly below both distinguished entries.

For three full packets nothing changes. For two full packets and a pair, a positive correction centred at $D$ to handle three successes requires $z<a-Q_A$ or $z<b'-Q_B$ after both first tests succeed. A large incidence cannot be needed for this, so the local estimate remains valid. The separate negative corrections for this type are unchanged.

For one full packet and two pairs, keep the exceptional positive correction of the clipping proof only for $E\in I'_{D,C}$. If $z>E_j$ with $j\ne C$, the entry $E_j$ must then be the unique smaller entry. This bounds the cases in which the pair supplying the inside incidence is in $I'$. We now give the rule covering a large incidence.

Order the pairs as before by increasing smaller entry, using auxiliary labels for ties. If $D,E$ is large, give a correction for each **earlier** pair $F$. Add one if the smaller entry of $F$ lies on row $C$ and subtract one otherwise. The local justification is as follows.

* The omitted row $C$ of a large incidence is unique for fixed $D$, since $z>1/2$. Within a triple the later pair is unique. The pair $E$ belongs to no outside set of $D$, and its inside incidence has been deleted. Thus none of the negative corrections using two inside neighbours or two outside neighbours applies here.
* If the smaller entry of $F$ is on row $C$, the extra one permits two successes, an upper bound by the tests for different omissions.
* Otherwise the smaller entry of $F$ has row $A$ or $B$ and value $\eta\le\min(a,b')$. The larger entry $1-\eta$ cannot be used with either entry of $E$. Using the smaller entry would require the other of rows $A,B$ from $E$ and row $C$ from $D$, which also fails since $z>\max(a,b')$ and $a+b'=1$. Thus there are no successes, allowing subtraction of one.
* Finally if two successes require a large inside incidence, the other pair has its smaller entry on $C$ strictly below both entries of $E$ by the two-success tests. Thus the added correction applies. The subtraction cannot be double counted even when both pairs have large incidences, because only the later one can supply it.

This proves that the changed corrections still bound the local counts.

## 2. Combining the losses

Use original packet masses throughout. For a pair $E$ missing $C$, write $S$ for the earlier mass of pairs and $R$ for the earlier mass with smaller entry on $C$. The exact loss in Section 2 of the clipping argument from using $S^2/4$ in place of $R(S-R)$ is $(R-S/2)^2$ per unit mass of $E$.

Write $h$ for the mass of full packets $D$ giving a large incidence with $E$. Choose $j$ as the row of the smaller entry of $E$, breaking a tie as in the pair ordering. Let $m$ be the mass of $D$ with $E\in I'_{D,C}$ and $D_C>E_j$. If the two entries tie, $m=0$. Let $f$ be the earlier mass of pairs missing $j$ with smaller entry on $C$.

The terms involving $I'$ and $O$ sum to a nonpositive quantity by the same square as before. At $E$, the two extra negative corrections for two full packets give $-((h+m)^2+h^2)/2$, since the two threshold masses are $h+m$ and $h$. The exceptional positive corrections for $I'$ give at most $mf$. The new signed corrections give $h(2R-S)$. Thus the surplus after the pair loss is bounded above per unit mass by

$$
 h(2R-S)-\frac{(h+m)^2+h^2}{2}+mf-(R-S/2)^2
 =-(h-R+S/2)^2-hm-\frac{m^2}{2}+mf
 \le\frac{f^2}{2}.
$$

To bound its integral, pad the three classes by omitted row to mass $t$ with dummy packets. For $t>0$ draw one representative independently from each normalized class. A directed edge from $F$ to $E$ requires both real, $F$ earlier, and the smaller row and omitted row of $F$ respectively equal to the omitted row and smaller row of $E$. This relation exchanges the two rows. Each representative can therefore have at most one incident edge, and with just three representatives there is at most one edge. Taking expectations gives $\int f\,d\mu(E)\le t^2$, where $\mu$ is the original measure on pairs. Since $f\le t$, the integrated surplus is at most $t^3/2$. When $t=0$ there are no pair packets. This proves (1).

## 3. Finite correction from flags

For $r=Q_3(n)$ the exact flag formula gives a table of width $r$ with distinct weights in each row, no nondiagonal ties and a dense incidence for vanishing of the negative entries. In each mode sort by increasing weight, keeping the correspondence of the original labels. Within any three prefix lengths $s_i$ the number of negative entries is at most

$$
 \sum_{i=1}^3\left(ns_i-\frac{s_i(s_i+1)}2\right).
$$

Indeed the negative positions in this box form an order ideal and give independent conditions for fixed flags. The incidence for the restricted conditions remains dominant, and the sum displayed is the dimension of the three partial flag spaces.

Choose each $s_i$ independently to be the floor or ceiling of $xr$ with expectation $xr$, where $t=2/15$ and $x=13/15$. The expected negative count is thus at most $3nxr-3xr(xr+1)/2$ by convexity. The expected number of zero entries is at most $xr$, since only the diagonal has weight zero. The resulting expected nonpositive count is $r^3P_x$. Indeed fractional retention of the cutoff label with probability $xr-\lfloor xr\rfloor$ is equivalent to making fifteen copies and retaining the corresponding number, independently across the rows in the product computation. Now (1) gives $P_x/(3x)\ge347/2925$, proving the stated finite inequality.
