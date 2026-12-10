# Equilibrium price derivatives for two reachers and a safety player

There are three players, with a single unit assigned at each date. The safety player $A$ keeps it while the game is live. At any physical terminal the unit permanently belongs to one winner. Write $w=(w_B,w_C)$ for a proposed continuation prize, with $w_A=1-w_B-w_C$. The one-stage return game awards this vector on a live return. It awards the actual prize on any terminal exit.

## Every local price derivative is possible

**Theorem.** Let $w^0$ belong to the interior of the triangle of possible reach probabilities. Fix $0<q_0<1$ and any real $2\times2$ matrix $M$. There is a finite game with a single live state such that on an open neighborhood of $w^0$ the equilibrium payoff of its one-stage return game is unique and is exactly

$$u(w)=w^0+M(w-w^0).$$

At every such equilibrium the honest probability of return is exactly $q_0$. Every pure tuple has positive probability of each terminal winner and positive probability of return. In particular $w^0$ is an actual stationary equilibrium payoff of the infinite game. If the data are rational, all physical transition probabilities can be rational.

**Proof.** The linear parts of the utilities in reach coordinates are $L_A=(-1,-1)$, $L_B=(1,0)$ and $L_C=(0,1)$. Start with a binary decision of two distinct players $P,S$. Denote their centered action bits by $a,b\in\{-1/2,1/2\}$. Fix $\delta>0$ so that $q=q_0+\delta a$ lies strictly between zero and one. Take vectors $d,t$ with $L_Sd=0$ and $L_Pt>0>L_St$. Define

$$H=w^0+db+tab.$$

Given $a,b$, return to the live state with probability $q$. Award terminal prizes $B,C$ with respective unconditional probabilities given by $H-qw^0$. Award the remaining probability, after subtracting these probabilities and $q$, to terminal $A$. At $d=t=0$ the three unconditional terminal probabilities are $(1-q)$ times the corresponding strictly positive coordinates of the base prize. Scaling $d,t$ together makes all four transition probabilities strictly positive.

At price $w$, the expected reach vector after this decision is $H+q(w-w^0)$. The gain to $P$ from its positive bit instead of its negative bit is

$$ (L_Pt)\,\mathbb E b+\delta L_P(w-w^0). $$

For $S$ the corresponding gain is $(L_St)\mathbb E a$. Let $b^*=-\delta L_P(w-w^0)/(L_Pt)$. For $w$ sufficiently close to $w^0$ this is strictly between $-1/2$ and $1/2$. If $\mathbb E a>0$ then $S$ must use the negative bit, which forces $P$ to use its negative bit, a contradiction. A negative $\mathbb E a$ leads to the reverse contradiction. Hence $\mathbb E a=0$ and $P$'s indifference gives $\mathbb E b=b^*$. Conversely these marginals are an equilibrium. Independent randomization gives $\mathbb E(ab)=0$, so the payoff is

$$w^0+\left(q_0I-\frac{\delta d L_P}{L_Pt}\right)(w-w^0).$$

In particular the return probability is $q_0$ over the entire price neighborhood.

Use four such decisions. Players simultaneously choose their entire vectors of component bits. The physical transition kernel is the average of the four component kernels. It can equivalently draw one component uniformly after the actions, with only the ordinary next state observed. Each player can change any one component marginal independently of its other components. Thus any equilibrium has the unique marginals just calculated in every component, and prescribed independent component marginals give an equilibrium. An actor may correlate its own bits across components without changing the outcome distribution of any component, since different players randomize independently. The equilibrium payoff of the single physical stage is therefore unique.

With the standard reach-coordinate unit vectors $e_B,e_C$, the available rank-one directions include

$$e_B L_B,\quad e_B L_A,\quad e_C L_C,\quad e_C L_A.$$

In the first two decisions use $S=C$, and in the other two use $S=B$. The indicated $L_P$ belongs to another player. The first two matrices span the first row and the last two span the second row. Hence an appropriate sum of these terms realizes $M-q_0I$, including the factor $1/4$ for physical averaging. To produce a prescribed coefficient choose a vector $t_0$ with $L_Pt_0>0>L_St_0$, possible since the two rows are linearly independent. Set $t=\eta t_0$ and choose $d$ proportional to $\eta$ with the desired signed ratio. Sufficiently small positive $\eta$ in each component ensures feasible physical probabilities. All coefficients can be chosen rational for rational inputs.

Finally $u(w^0)=w^0$. Repeating its equilibrium product gives honest value $w^0$ and bounds each player's unilateral value by its one-stage equilibrium value through iteration of the one-step inequalities. Every pure tuple in the finite game has a positive lower bound on its absorption probability, so this iteration is valid for every history-dependent deviation and the time through absorption has a uniformly geometric tail. Consequently the equilibrium payoff also has the required uniform-average property. ∎

**Consequences.** The reader of a price can affect a different player's payoff without affecting the honest survival probability. The stage-game payoff can locally rotate, expand, or reverse orientation by any specified amount, even at a physically attained prize with a unique equilibrium payoff for every nearby price. Choosing $M=\operatorname{diag}(2,0)$ gives local fixed-point index $-1$ at the actual harmonic price. Choosing $M=I$ makes the entire neighborhood harmonic. In the interior the coordinates total reach probability and the conditional $B$ share smoothly parametrize the same triangle. At a fixed point the derivative is conjugated by the coordinate transformation, so those coordinates admit arbitrary derivatives as well. The theorem rules out contraction, monotonicity, or a fixed local index derived only from the three individual indifference directions and honest survival. The game itself is proper under every play.

## Exact pasting across two live entries

Let two physical pieces have entry states $s,t$. In a piece either a real terminal is reached, play remains in that piece forever, or the other entry is reached and starts a fresh copy of that piece. In an infinite stay the safety player earns one and the reachers earn zero. Suppose the local strategies in each piece are exact Nash with a return to the other entry priced by its actual honest payoff in the concatenation. This is a consistency assumption on two physical profiles and their entry payoffs. Assume the honest chance of crossing both pieces without absorption or an infinite stay is strictly below one.

For a player $i$, let $q_{u,i}$ be the supremum, over unilateral deviations in the piece starting at $u$, of crossing into the other piece. In the exact case the two reachers' local inequalities already hold against all deviations in the infinite concatenation. Indeed, iterate the local comparison until the $n$th crossing, using its nonnegative continuation price there. Discard that price for a lower bound on the truncated expected reach reward. As $n\to\infty$ every actual win occurs after finitely many crossings. Monotone convergence gives the desired upper bound on every deviating reach probability.

If $q_{s,A}q_{t,A}<1$, the chance that any deviation by $A$ reaches $2n$ crossings is at most $(q_{s,A}q_{t,A})^n$. Thus the local inequalities also pass to the physical payoff of $A$, who wins on infinitely many crossings. If both crossing suprema equal one, $A$ can make the probability of infinitely many crossings arbitrarily close to one. On its $k$th attempted crossing, choose a policy within $\epsilon 2^{-k}$ of probability one. The union bound applies conditionally across all reached crossings. Consequently exact local profiles glue to a physical Nash profile from both entries precisely when either the product of the suprema is below one or $A$ already earns one at both entries. The horizon-uniform implication for this particular payoff class follows from [the monotone cutoff proof](one-safety-player-finite-cutoffs.md).

For local errors $e_s,e_t$ with exact honest prices, the same iteration gives the regret bound $(e_s+q_{s,i}e_t)/(1-q_{s,i}q_{t,i})$ at entry $s$ whenever its denominator is positive. Interchange $s,t$ for the other entry. The exact reach bound without any return condition uses the absence of accumulating errors. The entry statements require no perfection after histories within the pieces.

**Why honest crossing control alone fails.** Only $A$ acts. At $s$ it can stop for $B$ or cross to $t$. At $t$ it can stop for $C$ or cross to $s$. If it stops with probability $1/2$ at each entry, the actual honest payoff vectors in the order $A,B,C$ are $(0,2/3,1/3)$ and $(0,1/3,2/3)$. Both single-piece profiles are exact equilibrium at these actual prices. The probability of honest absorption in a cycle is $3/4$. Yet $A$ can cross forever and get one. The example allows a different profile giving a physical equilibrium.

## Status and continuation

An independent reviewer reconstructed the binary-stage realization, tested unilateral changes to individual components of a product action, and independently derived the two-entry pasting criterion and witness. These are paper results. No numerical search or Lean proof is used. The open step is selecting a harmonic system of actual return profiles with a controlled safety deviation or an honest payoff of one for $A$ at every entry where it can force persistent crossing. The local derivative theorem shows why the three indifference directions alone do not ensure such a selection.
