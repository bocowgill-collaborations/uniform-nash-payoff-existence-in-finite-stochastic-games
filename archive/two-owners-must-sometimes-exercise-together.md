# Two owners must sometimes exercise together, even with a history-dependent selector

## Game and theorem

There is one live state. Two owners simultaneously choose between waiting and exercising. A third player simultaneously chooses A, B, or C. If both owners wait, all actions are observed, play stays live, and only the selector receives a possibly nonzero live reward: $-1$ for C, zero otherwise. Any exercise gives a permanent prize beginning on that date. For a current selector distribution $(a,b,c)$, the conditional expected prizes are

| Exercise event | Expected prize vector |
| --- | --- |
| Only 1 | $(3a-1,\ 0,\ (b-a)/2-c)$ |
| Only 2 | $(0,\ 3b-1,\ (a-b)/2-c)$ |
| Both | $(1,1,0)$ |

The table specifies an ordinary finite game by its values at the three pure selector choices. The product assumption on current moves gives these conditional expectations at every public history. Each player's entire future behavior may depend on the observed selector actions. All bounds below apply to behavioral strategies.

**Theorem.** For any horizon $N\ge1$ and any profile from the live state, let $r$ be its largest unilateral gain in expected average payoff. If $T$ is the first exercise date, define

$$
p=\mathbb E\!\left[\mathbf1_{\{T\le N,\ {\rm both\ exercise\ at}\ T\}}\frac{N-T+1}{N}\right].
$$

Then

$$
102p+340r\ \ge\ 1.
$$

The same inequality holds for any deterministic probability weights on stages, with $p$ the expected weight at and after simultaneous exercise. In particular, across vanishing-error uniform witnesses the limiting lower bound on the probability of eventual simultaneous exercise is $1/102$. The bound is not claimed sharp. Cashing together immediately is an exact equilibrium. The theorem excludes equilibria that dispense with simultaneous exercise in this game; it does not exclude a uniform equilibrium.

## 1. Comparisons at a public history

Work at a live history before the next actions. Use the normalized remaining evaluation. Let $V_i$ be the prescribed value, and $d_i$ the largest unilateral continuation gain, allowing a deviation that depends on the whole public history. Put

$$
U=V_1+V_2+3V_3,\qquad D=d_1+d_2+3d_3,
$$

and let $P$ be the expected remaining evaluation weight at and after a joint cash, normalized by the total weight remaining at this history. An owner who always waits guarantees zero. The selector guarantees zero by fresh fair A/B draws: conditional on either solo exit its expected permanent receipt is zero, and its live and joint receipts are zero. Thus $U\ge-D$.

Let $D_1^*=3a-1,\ D_2^*=3b-1$. An owner's immediate exercise pays the mixture of its solo receipt $D_i^*$ and the joint receipt one determined by the rival's current hazard. Together with its waiting guarantee this ensures at least $\min(1,\max(0,D_i^*))$. These two clipped caps sum to at least $\max(0,1-3c)$: before clipping their sum is $1-3c\le1$; if one exceeds one its clipped contribution alone is enough. Consequently

$$
U\ge 1-3c-D.
$$

The aggregate of the three stage payoffs with weights $(1,1,3)$ has mean $-3c$ on an all-wait date, $1/2-9c/2$ at either solo exit, and two on a joint exit. Independence of the current selector from the owners preserves these expectations conditional on the current exercise type. Partition the future evaluation into single safe dates and permanent prizes weighted by their remaining duration. This yields, at every live history,

$$
U\le \tfrac12+\tfrac32 P.
$$

This estimate does not condition the selector's action on future survival; that conditioning could change its distribution.

## 2. Backward induction

We prove the following inequality at every live history of a finite evaluation:

$$
U+\tfrac18\le \tfrac{51}{4}P+\tfrac{15}{2}D. \tag{1}
$$

If $\tfrac32P+D\ge1/12$, then

$$
U+\tfrac18\le\tfrac58+\tfrac32P
\le\tfrac{15}{2}\bigl(\tfrac32P+D\bigr)+\tfrac32P,
$$

which is (1). Otherwise the two bounds on $U$ in Section 1 imply $3c\ge 1/2-3P/2-D\ge5/12$. Hence the safe-date aggregate is at most $-5/12$, and the expected solo terminal aggregate is at most $1/2-(9/2)(5/36)=-1/8$.

Let $j$ be the current probability of joint exercise. At a safe successor history $k$ let $a_k$ be its unconditional probability from the present node times the normalized fraction of evaluation weight strictly after the current date. The accounting identities and one-sided comparison are

$$
P=j+\sum_k a_kP_k,\qquad
D\ge\sum_k a_kD_k.
$$

For the second bound, each player can follow its prescribed current move, and then use a best reply at each publicly observed safe successor. All histories are finite here. A maximizing deviation need not use the same continuation at different successors.

The weights of the current safe reward, the full residual weight of each current exercise, and all safe continuations sum to one. Add $1/8$ to the aggregate on each such piece. The current safe and solo contributions are nonpositive. A joint exit contributes $17/8$ per unit of its weight, which is at most $51/4$. Apply (1) at the safe successors and use the two comparisons above. This gives (1) at the current node. On the last positive-weight date there are no positive-weight children, proving the induction's base case. A date before the last with zero present weight has the same decomposition, with zero safe-date contribution.

At the root $U\ge-D$, so (1) implies $1\le102P+68D$. Since $D\le5r$ this proves the theorem. To allow countably many nonzero stage weights, truncate and renormalize the sequence. All honest and deviating evaluations change by at most the reward bound times the $\ell^1$ change in weights. The supremum over deviations and the fraction of weight on a joint prize therefore pass to the limit. For fixed uniform witnesses the finite-horizon joint weight is bounded by eventual joint-exit probability and converges to it by bounded convergence as $N\to\infty$.

## Verification

The [Lean file and replay record](strategic-selector-collision-verification.md) verify the finite weighted Bellman step, backward induction over arbitrary finite branching with decreasing remaining height, and the root implication giving the displayed constants. Their hypotheses are the normalized row identities and the upper and lower payoff comparisons. Section 1 and the behavioral best-reply argument establish these hypotheses for the physical game on paper. An independent reviewer reconstructed the resulting bound, including the last date and public branching. Two readers also checked a direct stopped-history proof with the weaker numerical constants $1717p+5140r\ge1$. The two arguments agree on the use of residual-time weights.

## 3. Which stronger assertions fail

The total mass of simultaneous exercise need not concentrate on any calendar date. Let the selector use fresh fair A/B draws and both owners wait in successive blocks of $K$ dates. After the first block consisting entirely of A, both owners exercise on the following date. The trigger is publicly observed play. Honest mean time to cash is finite for each $K$. Each date's unconditional probability of cash is at most $2^{-K}$. An owner changing its timing cannot earn more than one in expected average payoff: on early solo exercise its conditional mean is $1/2$, on joint cash it gets one, and on waiting it gets zero. Against a selector deviation the two owners always make identical decisions, so the selector can earn at most zero on every date. Thus this is a uniform witness for $(1,1,0)$ at any desired accuracy once the horizon is sufficiently large. The earlier [date-specific result](asymmetric-simultaneous-quitting.md) assumes the ordinary quitting model, in which continued play has only one public action history at each date.

Holding the selector fixed when owners change their hazards would test only a small class of strategies. Testing all-safe profiles also leaves open settlement by one owner. Inequality (1) avoids both restrictions. At each public history it uses only the original player's ability to wait, cash immediately, or follow the current move and optimize after observing the next history.

For the main conjecture the remaining issue is whether genuinely simultaneous exercise can be made incentive compatible at some attainable continuation vector when its success returns to an unsolved strategic state. A necessity bound for simultaneous exercise alone cannot contradict existence in a finite game; in this example both owners can exercise on date one. A counterexample to the FC assertion would have to rule out every limiting payoff and every fixed all-large-horizons profile for it.
