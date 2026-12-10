"use strict";

// Rational interval certificate for the three-phase cycle in oriented-triple-calendar.md.
// No packages are required. Run with node check_three_phase_interval.js.
const places = 10n ** 12n;
const inversePlaces = 10n ** 6n;
const Hbit = 1 << 9;
const schedule = [[0, 1, 2, -1], [5, -1, 3, 4], [-1, 6, 7, 8]];
const left = [10049147, 9268716, 213294, 6405863, 11356132, 2429956,
              7235985, 11058830, 2380464];
const right = [9905225, 8983462, 76022, 6658528, 11041062, 2373085,
               7329028, 10774097, 2330774];

function assert(condition, message) {
  if (!condition) throw new Error(message);
}

// Each mask describes a squarefree monomial in the nine odds and 10H.
function add(...polys) {
  const terms = {};
  for (const poly of polys) {
    for (const [mask, c] of Object.entries(poly)) terms[mask] = (terms[mask] || 0) + c;
  }
  return Object.fromEntries(Object.entries(terms).filter(([, c]) => c !== 0));
}

function negate(poly) {
  return Object.fromEntries(Object.entries(poly).map(([m, c]) => [m, -c]));
}

function product(a, b) {
  const out = {};
  for (const [m, c] of Object.entries(a)) {
    for (const [n, d] of Object.entries(b)) {
      assert((m & n) === 0, "non-multiaffine product");
      out[m | n] = (out[m | n] || 0) + c * d;
    }
  }
  return out;
}

function derivative(p, j) {
  const bit = 1 << j;
  return Object.fromEntries(Object.entries(p)
    .filter(([m]) => (m & bit) !== 0).map(([m, c]) => [m ^ bit, c]));
}

// This returns ten times the absorbing reward as an integer polynomial.
function reward(i, mask) {
  const quit = [0, 1, 2, 3].filter(j => (mask & (1 << j)) !== 0);
  if (quit.length === 0) return {};
  if (quit.length === 1) return {0: i === quit[0] ? 0 : i === (quit[0] + 2) % 4 ? 40 : -10};
  if (quit.length === 2) return {0: quit.includes(i) || Math.abs(quit[0] - quit[1]) === 2 ? 1 : 10};
  if (quit.length === 4) return {0: 1};
  const missing = [0, 1, 2, 3].find(j => !quit.includes(j));
  if (i === missing) return {0: 10};
  return i === (missing + 3) % 4 ? {[Hbit]: 1} : {0: 1};
}

function accounts(phase, i) {
  let D = {}, J = {}, C = {};
  for (let coalition = 0; coalition < 16; coalition++) {
    if (coalition & (1 << i)) continue;
    const others = [0, 1, 2, 3].filter(j => coalition & (1 << j));
    if (others.some(j => phase[j] < 0)) continue;
    const mask = others.reduce((s, j) => s | (1 << phase[j]), 0);
    const monomial = {[mask]: 1};
    D = add(D, monomial);
    J = add(J, product(monomial, reward(i, coalition | (1 << i))));
    C = add(C, product(monomial, reward(i, coalition)));
  }
  return {D, J, C, L: add(J, negate(C))};
}

function equations() {
  const accountsByPhase = schedule.map(phase => [0, 1, 2, 3].map(i => accounts(phase, i)));
  const active = Array(9), inactive = [];
  for (let k = 0; k < 3; k++) for (let i = 0; i < 4; i++) {
    const row = schedule[k][i], u = accountsByPhase[k][i];
    const v = accountsByPhase[(k + 1) % 3][i], w = accountsByPhase[(k + 2) % 3][i];
    let residual = add(product(u.L, v.D), negate(v.J));
    if (row < 0) {
      assert(schedule[(k + 1) % 3][i] >= 0, "consecutive inactive stages");
      inactive.push(negate(residual));
    } else {
      if (schedule[(k + 1) % 3][i] < 0) {
        residual = add(product(add(product(u.L, v.D), negate(v.C)), w.D), negate(w.J));
      }
      active[row] = residual;
    }
  }
  return {active, inactive};
}

// Section enclosures below use only integers. Floating point supplies
// candidate preconditioners; their verified contraction bounds imply invertibility.
function precondition(matrix) {
  const n = matrix.length;
  const a = matrix.map((row, i) => [...row, ...row.map((_, j) => Number(i === j))]);
  for (let k = 0; k < n; k++) {
    let pivot = k;
    for (let i = k + 1; i < n; i++) if (Math.abs(a[i][k]) > Math.abs(a[pivot][k])) pivot = i;
    [a[pivot], a[k]] = [a[k], a[pivot]];
    const divisor = a[k][k];
    assert(divisor !== 0, "singular candidate");
    a[k] = a[k].map(v => v / divisor);
    for (let i = 0; i < n; i++) {
      if (i === k) continue;
      const c = a[i][k];
      a[i] = a[i].map((v, j) => v - c * a[k][j]);
    }
  }
  return a.map(row => row.slice(n).map(v => BigInt(Math.round(Number(inversePlaces) * v))));
}

function monomials(lo, hi) {
  assert(lo.every((a, i) => 0n < a && a <= hi[i]), "nonpositive endpoint");
  const terms = [[places, places]];
  for (let j = 0; j < lo.length; j++) {
    const n = terms.length;
    for (let k = 0; k < n; k++) {
      const [l, u] = terms[k];
      terms.push([l * lo[j] / places, (u * hi[j] + places - 1n) / places]);
    }
  }
  return terms;
}

function sumIntervals(terms) {
  let lo = 0n, hi = 0n;
  for (const [c, [a, b]] of terms) {
    lo += c * (c >= 0n ? a : b);
    hi += c * (c >= 0n ? b : a);
  }
  return [lo, hi];
}

function evaluate(p, terms) {
  return sumIntervals(Object.entries(p).map(([m, c]) => [BigInt(c), terms[m]]));
}

const abs = x => x >= 0n ? x : -x;
const max = (x, y) => x > y ? x : y;
const min = (x, y) => x < y ? x : y;
const bound = ([a, b]) => max(abs(a), abs(b));

function verify() {
  const {active, inactive} = equations();
  const jac = active.map(p => Array.from({length: 9}, (_, j) => derivative(p, j)));
  const radius = 3n * places / 1000n, unit = places * inversePlaces;
  let worstError = 0n, worstJacobian = 0n, leastMargin = 1000n * places;
  for (let a = 0; a < 12; a++) {
    const center = left.map((x, i) => BigInt(Math.floor(((23 - 2*a)*x + (2*a + 1)*right[i] + 12) / 24)) * (places / 10000000n));
    const hLo = BigInt(418 + a) * places / 10n, hHi = BigInt(419 + a) * places / 10n;
    const box = monomials([...center.map(x => x - radius), hLo], [...center.map(x => x + radius), hHi]);
    const mid = [...center, (hLo + hHi) / 2n];
    const point = monomials(mid, mid);
    const K = precondition(jac.map(row => row.map(p => {
      const [l, u] = evaluate(p, point);
      return Number(l + u) / (2 * Number(places));
    })));
    const jBox = jac.map(row => row.map(p => evaluate(p, box)));
    for (let i = 0; i < 9; i++) {
      let rowSum = 0n;
      for (let j = 0; j < 9; j++) {
        const [l, u] = sumIntervals(K[i].map((v, k) => [v, jBox[k][j]]));
        const ident = i === j ? unit : 0n;
        rowSum += bound([ident - u, ident - l]);
      }
      worstJacobian = max(worstJacobian, rowSum);
    }
    for (const h of [hLo, hHi]) {
      const p = [...center, h], t = monomials(p, p);
      const values = active.map(r => evaluate(r, t));
      for (const row of K) {
        worstError = max(worstError, bound(sumIntervals(row.map((v, k) => [v, values[k]]))));
      }
    }
    for (const g of inactive) leastMargin = min(leastMargin, evaluate(g, box)[0]);
  }
  assert(worstJacobian * 4n < unit, "Jacobian enclosure exceeds 1/4");
  assert(worstError * 2000n < 3n * unit, "center residual exceeds 3/2000");
  assert(leastMargin > 50n * places, "outsider margin too small");
  return {
    blocks: 12, denominator: unit.toString(),
    jacobianNumerator: worstJacobian.toString(), residualNumerator: worstError.toString(),
    marginNumerator: leastMargin.toString(), marginDenominator: places.toString()
  };
}
console.log(JSON.stringify(verify(), null, 2));
