# The missing continuation in a finite calendar game with a uniform origin

Consider an ordinary positive recursive quitting game with one live state, bounded terminal payoffs, and a fixed number $k\ge1$ of named date slots arranged in a circle. An agent $(i,t)$ chooses independently whether physical player $i$ flags slot $t$. After these choices, an origin is chosen uniformly, play visits the $k$ slots in cyclic order, and the agents of each physical player receive that player's actual receipt at the first flagged slot. If there are no flags they receive $w_i$. The uniformly chosen origin is part of this auxiliary payoff calculation. The strategy prescribed in the physical game instead starts from a fixed phase and repeats the calendar with fresh independent coins. An actual owner may change its own decisions at all phases.

Write $p_{it}$ for a flag probability, $S_t=\prod_j(1-p_{jt})$, $e_{it}=\prod_{j\ne i}(1-p_{jt})$, $H=\prod_t S_t$, $H_{-t}=\prod_{u\ne t}S_u$, and assume $H<1$. For a fixed origin $o$, $L_{o:t}$ is the honest probability of reaching phase $t$ during that pass; it is the product of $S_u$ over the phases from $o$ up to but excluding $t$, with $L_{t:t}=1$. Set $A_t=k^{-1}\sum_o L_{o:t}>0$. Write $V_{i,t}$ for the honest terminal payoff of the repeated calendar starting from phase $t$ and $\bar V_i=k^{-1}\sum_t V_{i,t}$. These quantities need not agree at different phases. Let $g_{it}$ compare waiting once and resuming the physical calendar against quitting immediately, from phase $t$.

**Exact formula.** The ex ante one-pass gain to agent $(i,t)$ of waiting over quitting is
$$
 A_t g_{it}+e_{it}H_{-t}(w_i-\bar V_i). \tag{1}
$$
Indeed, given that phase $t$ was reached, the only missing part of the repeated-calendar comparison occurs if all its rivals wait there and every subsequent slot of that pass survives. The resulting cutoff pays $w_i$ in place of $V_{i,o}$, the value when the origin next recurs. The product of the honest probabilities of survival from $o$ to $t$ and from just after $t$ to the end is $H_{-t}$, independently of $o$. Summing over origins gives (1). The same calculation permits an origin-dependent fallback $w_{i,o}$ with $w_i$ replaced by the arithmetic mean of these fallbacks.

Thus a positive-hazard equilibrium profile of the finite agent game at a *self-consistent* $w=\bar V$ satisfies every true one-step equilibrium inequality. Conversely any proper periodic terminal equilibrium that is sequentially optimal at each reached phase, and satisfies those inequalities also at the other named phases, is a Nash profile of the one-pass game with this choice of $w$. In positive recursion, one-step inequalities at all phases bound every physical deviation: iterate the bounded continuation inequalities to any finite date, then discard the nonnegative remaining account and pass to the limit. Bounded convergence gives honest average convergence, while every finite expected average under any deviation is bounded by that deviation's terminal expectation. With arbitrary live payoffs the same transfer works if every player faces positive rival hazard per circle. This self-consistency condition gives no general existence proof: $w$ depends on the very profile the agent game selects and the conditional expression for it is singular at all-continue.

**If the origin is disclosed before flagging.** This is a different finite experiment. Suppose one common profile $p$ passes every origin-contingent deviation test, and $w_i$ lies between the smallest and largest $V_{i,o}$ for every player. The individual, pre-averaging formula from origin $o$ is $L_{o:t}g_{it}+e_{it}H_{-t}(w_i-V_{i,o})$. For a supported try, choose an origin with $w_i\ge V_{i,o}$ to deduce $g_{it}\le0$. For a supported wait choose one with the reverse inequality to get $g_{it}\ge0$. If $e_{it}H_{-t}>0$ every required $L_{o:t}$ is positive; if the correction vanishes, take origin $t$. Consequently a *single* profile optimal in all the disclosed-origin tests and satisfying this bracketing condition already gives an exact periodic terminal equilibrium. Ordinary finite-agent existence separately for each disclosed origin does not supply a common profile. In the example below a phase-1 agent told its origin was 1 would profitably wait for $31/30$. The adverse result concerns choosing flags before the origin draw, as specified above.

## Quantitative one-sided errors

Let $(p_{it})$ be an exact Nash profile of the fixed-price finite agent game. Conditional on playing this physical calendar, the advantage of one-step waiting over the honest current mixed action, with honest continuation, equals $p_{it}g_{it}$. The advantage of a single certain quit is $-(1-p_{it})g_{it}$.

* For $w_i\ge\bar V_i$, every one-step wait advantage is nonpositive. Indeed a supported try requires (1) to be nonpositive. A quit can gain at most $(w_i-\bar V_i)H/A_t$, because a supported wait requires (1) to be nonnegative and $(1-p_{it})e_{it}H_{-t}=H$. Thus any physical deviation from any start gains at most $(w_i-\bar V_i)\max_t H/A_t$. Waiting can be chosen repeatedly, while an own quit terminates the game and incurs its error at most once. Truncation followed by discarding a nonnegative remaining continuation proves the bound for arbitrary adaptive strategies.
* For $w_i<\bar V_i$, a certain quit never improves the one-step payoff. A wait can gain at most $(\bar V_i-w_i)s_{it}/A_t$, where
$$
              s_{it}=p_{it}e_{it}H_{-t}.
$$
This is exactly the probability that $(i,t)$ is the sole flag among all agents across the entire sampled circle. Write $H_i=\prod_t e_{it}$ and $L^i_{o:t}$ for the product of rival survival probabilities from $o$ to just before $t$. If $H_i<1$, the expected number of visits to phase $t$, even against an arbitrary deviation from $o$, is at most $L^i_{o:t}/(1-H_i)$. The total gain is consequently at most
$$
 \frac{\bar V_i-w_i}{1-H_i}\sum_t L^i_{o:t}\frac{s_{it}}{A_t}.
$$
If $H_i=1$, only $i$ is active, and in ordinary binary positive quitting $H<1$ gives its solo receipt with certainty, already optimal.

A finite-agent selection with these defects tending to zero would therefore suffice. For instance, two surely flagged distinct dates eliminate every defect irrespective of $w$. Two sure participants at the same sole surely flagged date likewise eliminate every correction in (1). No external origin draw is needed for the resulting physical Nash payoff. The exact [periodic best-response formula](periodic-calendars.md) can give sharper values in a particular game.

## An equilibrium of every finite circle that fails at the physical minmax cutoff

Three players $A,B,C$ each choose quit or wait. $A$ earns one if it quits, $1/10$ if only $C$ quits, two if only $B$ quits, and one if $B,C$ quit without $A$. Both $B$ and $C$ earn one on every terminal. Each live flow is zero. The physical uniform minmax vector is $(1,1,1)$: any player can take one immediately by quitting, and a sure $C$-quit caps $A$ at one. Use precisely $w=(1,1,1)$ in the finite agent game.

Take any $k\ge2$. At phase 1, $A$ flags surely and $C$ flags with probability $1/3$. At phase $k$, $B$ flags with probability $1/2$. All other flags are zero. Every honest finite pass absorbs, so its expected payment uses no no-flag reward. Its honest physical payoff from the named initial phase 1 is exactly $w$.

Conditional on phase 1 being reached in the finite pass, origin 1 has probability $2/(k+1)$. Every other origin must have previously passed the $B$-flag without absorption, an event of probability $1/2$. If $A_1$ instead waits and $C$ does not quit, its continuation from origin 1 pays $3/2$ in expectation, since the $B$-flag remains ahead; in any other origin it pays the cutoff one. Hence $A_1$'s conditional payoff from waiting is
$$
 \tfrac1{30}+\tfrac23\!\left(1+\tfrac1{k+1}\right)
 =\tfrac7{10}+\tfrac2{3(k+1)}<1 .
$$
At any other reached $A$-slot, the impending $B$-slot has not passed, and after its failure $A$'s sure phase-1 flag is still ahead. Waiting thus earns $3/2$, while quitting earns one. Both other players receive one everywhere, including the no-flag event. These are exact Nash comparisons for every finite agent, including those whose unconditional probability of reaching their slot is small.

In the indefinitely repeated physical calendar from phase 1, the deviation that waits forever gives $A$
$$
 \frac{(1/3)(1/10)+(2/3)(1/2)\,2}{1-(2/3)(1/2)}
       =\frac{21}{20}.
$$
From every other named phase the same deviation earns $(1/2)2+(1/2)(21/20)=61/40$ against the honest $3/2$, for a gain of $1/40$. Thus selecting a different physical starting phase does not repair the profile. All stopping times in this comparison have geometric tails in whole periods, so the $1/20$ gain persists at every sufficiently large horizon for each fixed $k$. The honest repeated payoff remains one from phase 1, while its origin average is $3/2-1/(2k)$. Thus a true minmax fallback, agreement with the honest value from the intended physical initial phase, zero honest probability of the fallback, and arbitrarily many named dates can coexist with a fixed positive regret.

**Scope.** This counterexample rules out a transfer of an arbitrary fixed-price finite-agent equilibrium by this prescription. Other selections or games with endogenous cutoff prices remain possible. An independent reviewer reconstructed (1), its two sign-dependent one-step bounds, the need for nonnegative promises or rival absorption for the unlimited horizon, and the finite-circle game. No computation or Lean build was run.
