# Minimal nonsemimonotone supports and prescribed positive continuation prices

This independently reconstructs the radial fixed-point argument. All notation and physical assumptions are those of [the singleton dichotomy](semimonotone-or-feasible-atom.md). Choose an inclusion-minimal $S$ such that there is $t>0$ on $S$ with $A_{SS}t<0$, and set $M=-A_{SS}$. A proper nonempty supported vector whose $M$-image is positive on its support would contradict minimality. In particular no nonnegative vector on the orthant boundary has strictly positive $M$-image in every coordinate.

**Inverse positivity.** If $v\ne0$ belongs to the kernel of $M$, one of the rays $t\pm av$ meets the boundary at a finite positive $a$. The boundary vector $y\ge0$ satisfies $My=Mt>0$ and is nonzero, which is impossible. Thus $M$ is invertible. For any $q>0$, the segment from $Mt$ to $q$ stays strictly positive. Its inverse image starts at $t>0$ and cannot meet the boundary by the same argument. Thus $M^{-1}q>0$ for all $q>0$, giving $M^{-1}\ge0$ entrywise by closure.

Let $J_{ij}=r_i(\{i,j\})$ for distinct $i,j\in S$, set its diagonal to zero and write $D_{SS}=J+M$. The stationary minmax argument shows that $J_i z\ge0$ whenever $z\ge0$ and $M_i z>0$. The assertion extends to $M_i z=0$ by applying it to $z+at$ and sending $a\downarrow0$. Farkas' lemma on the cone $\{z\ge0:M_i z\ge0\}$ gives $J_i\ge\lambda_i M_i$ coordinatewise for some $\lambda_i\ge0$. Accordingly $D_i\ge(1+\lambda_i)M_i$. If $z\ge0$ and $Dz\le0$, this implies $Mz\le0$, hence $z=M^{-1}Mz\le0$. Consequently
$$
 c=\min_{u\in\Delta(S)}\max_{i\in S}(Du)_i>0.
$$

**Every sufficiently small strictly positive target on $S$.** For $i\in S$, let
$$
 P_i(z)=\sum_{\varnothing\ne T\subseteq S\setminus\{i\}}
          z_T\big[r_i(T\cup\{i\})-r_i(T)\big].
$$
Uniformly in $u\in\Delta(S)$, $P_i(ru)=r(Du)_i+O(r^2)$. For given $w_S>0$ define $f_i(u,r)=P_i(ru)-w_i$ and $F=\max_i f_i$. On $\Delta(S)\times[0,R]$, with $R=3\|w_S\|_\infty/c$, take the correspondence
$$
 (u,r)\mapsto\Delta(\arg\max_i f_i(u,r))
  \times\{\operatorname{clip}_{[0,R]}(r-F(u,r))\}.
$$
It has a closed graph and nonempty compact convex values. At $r=0$ its $F$ is strictly negative. At $r=R$ its $F$ is strictly positive if $\|w_S\|_\infty$ is small enough, uniformly in the target's direction. Kakutani therefore gives $0<r<R$ and $F=0$. At $z=ru$, every $P_i(z)\le w_i$ and every positive coordinate of $z$ attains equality. There are at least two positive coordinates: a lone active $i$ has $P_i(z)=0<w_i$. The atom mixing odds $z_i$ and zero outside $S$ satisfy all active indifferences and inactive comparisons inside $S$. No common lower bound on the ratios of the positive target coordinates is required.

The physical stationary comparison used in the companion proof shows $m_i=0$ for every $i\in S$. Every outside $k$ also prefers waiting if its fixed continuation reward meets $w_k\ge P_k(z)$, with the same formula involving active rivals, and lies above its physical floor when $w_k\ge m_k$. In particular, strictly positive outside prices bounded below independently of $\|w_S\|$ suffice. A bound of the form $w_k\ge C\|w_S\|_\infty$ also suffices with the appropriate game-dependent constant. For all coordinates satisfying both conditions the resulting before-price $U_i$ respects the physical floor automatically. Indeed all hazards are below one and at least two are positive. Write $R_i$ for the probability no rival attempts in a stage and $C_i$ for the unconditional terminal reward contribution if $i$ waits and some rival attempts. Then $R_i\in(0,1)$, $U_i=C_i+R_iw_i$ and $Q_i\le U_i$, where $Q_i$ is the return from quitting now. If $U_i<m_i$, then $Q_i<m_i$ and $C_i/(1-R_i)<m_i$, contradicting the true upper-minmax bound against these stationary rivals.

**A support-confined hazard budget.** Set $\ell^\top=\mathbf1^\top M^{-1}$, which is strictly positive, since the nonnegative invertible matrix has no zero column. Then $\ell^\top A_{SS}=-\mathbf1^\top$: every singleton in $S$ loses exactly one unit of this weighted sum of supported coordinates. More generally consider any one-date independent finite odds $z$ supported on $S$ with $r=\sum z_i$, nonnegative child $w_S$, and its true honest before-vector $U$. Write $\pi_0=\prod_{i\in S}(1+z_i)^{-1}$ and $\pi_T=\pi_0 z_T$. Honest accounting gives exactly
$$
 \ell^\top w_S-\ell^\top U_S
   =(1-\pi_0)\ell^\top w_S+\pi_0r
       -\sum_{|T|\ge2}\pi_T\ell^\top r_S(T).
$$
Put $K=\max(0,\max_{|T|\ge2}\ell^\top r_S(T))$. Because $\sum_{|T|\ge2}z_T\le e^r-1-r$, the decrease going backward is at least $\pi_0[r-K(e^r-1-r)]$, hence at least $r/3$ for all sufficiently small $r$. This identity does not require a radial fixed point or even optimal play. Therefore any sequence of such small atoms supported in $S$, with a bounded nonnegative terminal continuation and individually rational intermediate prices, has total odds at most three times the terminal weighted promise. It cannot by itself absorb with probability tending to one over an unbounded backward segment. Changing support or using genuinely larger simultaneous atoms is a substantive additional requirement.

The radial theorem supplies a best-response-compatible first step when a suitable *actual* continuation has already been found. It does not make a strictly positive target affordable. The four-player verification in [the companion proof](semimonotone-or-feasible-atom.md) excludes all finite-odds atoms having both a physically affordable and individually rational child and before-vector, for every support selection. The game itself has an exact immediate multi-quitter equilibrium. No computation or Lean verification is claimed here.
