import { rff_transform as make_rff, rff_dot } from './kernels/rff';

export type Vec = Map<number, number>; // uint32 -> tf-idf (q64x64?)

export function vec_dot(a: Vec, b: Vec): number {
  if (a.size > b.size) return vec_dot(b, a);

  let sum = 0;
  for (const [k, v] of a) {
    sum += v * (b.get(k) ?? 0);
  }

  return sum;
}

export function add_in_place(w: Vec, x: Vec, scale: number) {
}

export function shrink_in_place(w: Vec, factor: number) {
}


/** Kernels (TODO) */

/** Random Fourier Features */
export function rff_transform(x: Vec, eps: number): Vec {
  // TODO
  return new Map<number, number>();
}