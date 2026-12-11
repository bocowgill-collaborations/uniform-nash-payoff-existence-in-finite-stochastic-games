# Can simultaneous quits implement a neutral public lottery?

In the four-player partner quitting game, every continuing date with at least two mixing players fails the following test. Some participant can change the expected payoff vector by changing its current action alone. This holds for every payoff promised after unanimous waiting. An adjacent pair of mixers always permits a change of at least $1/2$ in some payoff coordinate, opposite partners permit a change of at least $2$, and four mixers permit a change of at least $9/20$.

The test arises when a construction calls for a public signal whose law is invariant under every individual signaler's choice. Such a signal preserves the mean of every fixed payoff assignment to its outcomes. With binary quit-or-wait actions there is only one public history on which play survives to the next date. One might nevertheless try to realize the signal's promised payoffs by treating terminal collision prizes as some of its outcomes. The result below rules out this particular implementation. A Nash equilibrium requires each player's comparisons only in its own coordinate. Indeed the same game has an exact independent two-phase equilibrium with simultaneous quits. [Partner game and equilibrium proof](generic-partner-pair-cycle.md)

## The stage test

There are $n$ players. For a nonempty quitting coalition $J$, let $r^J\in\mathbb R^n$ be its terminal prize vector. Let $w\in\mathbb R^n$ be the continuation on unanimous waiting. These are terminal-payoff comparisons. At a given date players quit independently with probabilities $p_i$. A *continuing date* has $p_i<1$ for every $i$. Its set of mixers is $S=\{i:p_i>0\}$. Let $C_i$ and $W_i$ be the expected vectors when $i$ chooses quit and wait respectively, against the prescribed independent choices of its rivals. Write $D_i=C_i-W_i$. These expectations remain defined even at $p_i=0$ or $1$ by fixing $i$'s action directly. The honest vector $V$ satisfies

$$
V=p_iC_i+(1-p_i)W_i,\qquad C_i-V=(1-p_i)D_i.
$$

Call the stage *neutral in the whole payoff vector* if $D_i=0$ for every $i\in S$. This is the precise condition that every unilateral change of a mixer's current quit probability preserves every coordinate of $V$. On a continuing date it requires $C_i=V$ for all mixers. If there is only one mixer $i$, neutrality forces $w=r^{\{i\}}$, so the two outcomes have the same payoff vector.

## The partner table

Index players by $\mathbb Z/4\mathbb Z$ with opposite players partnered. Set $c=1/10$. A sole quitter gets zero, its partner gets $4$, and its neighbors get $-1$. On an adjacent double, quitters get $c$ and outsiders get $1$. On an opposite double everyone gets $c$. On the triple $\{i,i+1,i+2\}$, the three displayed players get $c,c,11/10$ in that order and the outsider gets $1$. A four-player quit pays $c$ to everyone. The live reward is $-1$ in the source game. We allow arbitrary $w$ below.

**Proposition.** No continuing date at this table is neutral in the whole payoff vector if it has two, three, or four mixers.

### Two mixers

Let $i,j$ be the mixers and choose the sign of $L(v)=\pm(v_i-v_j)$ so that $L(r^{\{i\}})=a>0$. Then $L(r^{\{j\}})=-a$ and $L(r^{\{i,j\}})=0$, with $a=1$ for neighbors and $a=4$ for partners. Direct conditioning gives

$$
L(D_i)=a-(1-p_j)L(w),\qquad L(D_j)=-a-(1-p_i)L(w).
$$

If $L(w)\ge0$, the second contrast has magnitude at least $a$. If $L(w)\le0$, the first has magnitude at least $a$. Since $|L(d)|\le2\|d\|_\infty$, this proves the stated $a/2$ bound for every choice of the two probabilities.

### A contrast for opposite partners

For $i$ and $i+2$ use $L_i(v)=v_{i+2}-v_i$. Conditional on $i$ quitting and $i+2$ waiting, its expected value is

$$
A_i=\tfrac9{10}+\tfrac{31}{10}(1-p_{i+1})(1-p_{i+3}).
$$

Indeed its value is $4$ when both neighbors wait and $9/10$ when at least one neighbor quits. When both neighbors quit, $i$ is the middle member of the resulting triple and its partner is the outsider. Exchanging the two opposite players changes the expectation to $-A_i$. When both opposite players quit, the contrast is $1$ if only neighbor $i+1$ joins, $-1$ if only neighbor $i+3$ joins, and zero otherwise. Its conditional expectation is $p_{i+1}-p_{i+3}$. Independence therefore gives

$$
L_i(C_i-C_{i+2})=(2-p_i-p_{i+2})A_i
 +(p_{i+2}-p_i)(p_{i+1}-p_{i+3}). \tag{1}
$$

### Three mixers

By rotation let the mixers be $0,1,2$, with $p_3=0$. Conditional on either outer player quitting, middle player $1$ gets $-1$ if that player is the sole quitter and $c$ in every other possible coalition. Thus

$$
(C_0)_1=c-(1+c)(1-p_1)(1-p_2),\qquad
(C_2)_1=c-(1+c)(1-p_1)(1-p_0).
$$

Equality $C_0=C_2$ forces $p_0=p_2$ because $p_1<1$. Equation (1) then gives $L_0(C_0-C_2)=2(1-p_0)A_0>0$. This contradiction proves the three-mixer claim.

There is also a strictly positive lower bound on $\max_{i=0,1,2}\|D_i\|_\infty$ if $w$ ranges over a fixed compact box, even when probabilities approach the boundary. To see this, extend the three derivatives continuously to $[0,1]^3$. A common zero still requires $C_0=C_1=C_2$. If $p_1<1$, the preceding argument forces $p_0=p_2=1$. If $p_1=1$, then $(C_0)_1=(C_2)_1=c$, whereas $(C_1)_1=c[1-(1-p_0)(1-p_2)]$. At least one outer player quits surely. Now (1) has $A_0=9/10$ and $p_1-p_3=1$. With $p_0=1$ it equals $-(1-p_2)/10$, and with $p_2=1$ it equals $19(1-p_0)/10$. Hence both outer players quit surely in this case as well. But then $D_1=r^{\{0,1,2\}}-r^{\{0,2\}}\ne0$. Compactness gives the bound.

### Four mixers

Add (1) for $i=0$ and $i=1$. The product terms cancel exactly, and $A_0,A_1\ge9/10$. Write $s_i=1-p_i$. The sum of the two contrasts is at least $(9/10)\sum_i s_i>0$, precluding simultaneous equality of the four conditional vectors. For the quantitative claim, put $M=\max_i\|D_i\|_\infty$. The identities $C_i-V=s_iD_i$ bound the absolute value of each contrast by $2M(s_i+s_{i+2})$. Summing gives $M\ge9/20$. This completes all cases.

## Generic obstruction from the double-quitting prizes

**Proposition.** Let $n\ge4$. Fix all singleton and higher-than-double prizes, with pairwise distinct singleton vectors. Outside a proper real algebraic subset of the space of double-prize tables, there is no continuing stage neutral in the whole payoff vector with two or more mixers, for any $w$. In particular the conclusion holds on an open dense subset of double tables with these fixed remaining prizes.

**Proof.** Fix the mixer set $S$ of size $m\ge2$. For $i\in S$ put $x_i=p_i/(1-p_i)>0$, $x_J=\prod_{j\in J}x_j$, and write

$$
Z=\prod_{i\in S}(1+x_i),\qquad
N=w+\sum_{\varnothing\ne J\subseteq S}r^J x_J .
$$

The honest value is $N/Z$, while $ZC_i=(1+x_i)\partial_i N$. Consequently all vector rows $(1+x_i)\partial_iN$ must be identical. Their equality is independent of $w$.

For $S=\{i,j\}$ equality reads

$$
(1+x_i)r^{\{i\}}-(1+x_j)r^{\{j\}}
 +(x_j-x_i)r^{\{i,j\}}=0 .
$$

Distinct singleton prizes rule out $x_i=x_j$. Otherwise the double lies on the affine line through the two singleton prizes, a proper algebraic condition.

For $m\ge3$, in any one payoff coordinate the coefficient matrix of the double prizes inside $S$ in the $m$ rows is

$$
\operatorname{diag}_{i\in S}\big((1+x_i)/x_i\big)
 \operatorname{Inc}(K_m)
 \operatorname{diag}_{\{i,j\}\subseteq S}(x_ix_j),
$$

where $\operatorname{Inc}(K_m)$ is the unsigned vertex-edge incidence matrix of the complete graph. Its row rank is $m$. A left null vector must satisfy $b_i+b_j=0$ on every edge. Any triangle forces its three coordinates to vanish, and the remaining edges force every other coordinate to vanish. Both diagonal factors are invertible. Subtracting one fixed row from every other row therefore gives rank $m-1$. The $n$ payoff coordinates use disjoint double-prize variables, giving $r=n(m-1)$ independent scalar affine constraints on the table for each fixed positive $x$.

Here is a polynomial argument that handles the varying probabilities. Let $D=n\binom n2$ be the dimension of the double table. On each chart where a fixed $r$-column minor of the constraint matrix is invertible, solve for those $r$ coordinates by Cramer's rule. All $D$ coordinates of a possible table are now rational functions of the $m$ odds and the $D-r$ free table coordinates. The number of arguments is $D-r+m<D$, since $n(m-1)>m$. Thus the $D$ rational functions are algebraically dependent over $\mathbb R$. One elementary proof writes them with a common denominator. After clearing the denominator to power $k$, their monomials of total degree at most $k$ become polynomials of degree $O(k)$ in the arguments. The count of the former grows as $k^D$, while the dimension of the latter polynomial space is $O(k^{D-r+m})$. For large $k$ this gives a nonzero polynomial relation in the $D$ coordinates. Each chart is therefore contained in a proper polynomial zero set. There are finitely many minors, the positive-odds locus is covered by their charts, and there are finitely many mixer sets. Taking the product of the finitely many nonzero defining polynomials gives the claimed proper exceptional set. $\square$

## Implication for the existence question

A nonconstant public lottery whose distribution survives every unilateral resampling would satisfy the stage test whenever its outcomes are implemented directly as fixed prizes or a single continuation vector. The exact partner table precludes this implementation even though its ordinary two-phase equilibrium exists and uses simultaneous quits. The quantitative bounds measure a change to the vector under a unilateral switch. That change can accrue entirely to other players. Establishing uniform Nash existence for general four-owner quitting games still requires control of each player's own incentives over all sufficiently long horizons. This stage obstruction supplies neither a counterexample to that existence assertion nor a restriction on every history-dependent method of implementing equilibria.

The arguments here are paper proofs. The computations are displayed identities in the physical stage table and use no numerical search or Lean verification.
