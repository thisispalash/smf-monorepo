import { Vec, vec_dot } from "../vector";

/**
 * Deterministic hash-based PRNG producing uniform (0,1) from (seed, j, f) triples.
 * Simple xorshift* style; good enough for feature mapping reproducibility.
 */
function u32(x: number): number {
  x |= 0;
  x ^= x >>> 16;
  x = Math.imul(x, 0x7feb352d);
  x ^= x >>> 15;
  x = Math.imul(x, 0x846ca68b);
  x ^= x >>> 16;
  return x >>> 0;
}

function mix3(a: number, b: number, c: number): number {
  return u32(a ^ u32(b + 0x9e3779b9) ^ u32(c + 0x85ebca6b));
}

function uniform01(seed: number, j: number, f: number): number {
  const m = mix3(seed, j | 0, f | 0);
  return (m + 1) / 4294967297; // in (0,1)
}

// Box–Muller transform to N(0,1)
function gaussian01(seed: number, j: number, f: number): number {
  // two independent uniforms
  const u1 = Math.max(1e-12, uniform01(seed ^ 0xA5A5A5A5, j, f));
  const u2 = Math.max(1e-12, uniform01(seed ^ 0x5A5A5A5A, j + 91771, f + 1337));
  const r = Math.sqrt(-2.0 * Math.log(u1));
  const theta = 2.0 * Math.PI * u2;
  return r * Math.cos(theta); // one N(0,1) sample
}

/**
 * Compute Random Fourier Features z(x) for RBF kernel.
 * k(x,z) ≈ <z(x), z(z)>, where z_j(x) = sqrt(2/D) * cos(ω_j·x + b_j)
 *   ω_j ~ N(0, 2*gamma * I),  b_j ~ Uniform[0, 2π]
 *
 * We generate ω_j implicitly via hash-based Gaussians per feature coordinate,
 * so ω_j·x = sum_f x_f * g_{j,f}, where g_{j,f} ~ N(0, 2*gamma).
 *
 * @param x sparse hashed vector
 * @param D number of RFF components
 * @param gamma RBF gamma
 * @param seed integer seed to make features reproducible
 * @returns Float64Array of length D
 */
export function rff_transform(
  x: Vec,
  D: number,
  gamma: number,
  seed: number
): Float64Array {
  const out = new Float64Array(D);
  const scale = Math.sqrt(2.0 / D);
  const sig = Math.sqrt(2.0 * gamma); // std for ω ~ N(0, 2γ)

  for (let j = 0; j < D; j++) {
    // compute s = ω_j·x
    let s = 0;
    for (const [f, v] of x) {
      const g = gaussian01(seed, j, f) * sig;
      s += v * g;
    }
    // random phase b_j
    const bj = 2 * Math.PI * uniform01(seed ^ 0xDEADBEEF, j, 0);
    out[j] = scale * Math.cos(s + bj);
  }
  return out;
}

/**
 * Dot product in RFF space (dense)
 */
export function rff_dot(a: Float64Array, b: Float64Array): number {
  let s = 0;
  for (let i = 0; i < a.length; i++) s += a[i] * b[i];
  return s;
}
