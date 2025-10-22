import { Vec, vec_dot, add_in_place, shrink_in_place } from "../vector";

export class PegasosLinear {
  
  // Hinge + L2; online variant
  constructor(public lambda = 1e-4) {}
  w: Vec = new Map();
  b = 0;
  t = 0;

  update(x: Vec, y_pm1: number): void {
    this.t += 1;
    const eta = 1 / (this.lambda * this.t);
    const margin = y_pm1 * (vec_dot(this.w, x) + this.b);

    // L2 shrink (often don't regularize bias)
    shrink_in_place(this.w, 1 - eta * this.lambda);

    if (margin < 1) {
      add_in_place(this.w, x, eta * y_pm1);
      this.b += eta * y_pm1;
    }
  }

  score(x: Vec): number {
    return vec_dot(this.w, x) + this.b;
  }
  predict(x: Vec): 1 | -1 {
    return this.score(x) >= 0 ? 1 : -1;
  }
}