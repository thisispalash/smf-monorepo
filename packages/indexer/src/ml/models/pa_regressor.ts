import { Vec, vec_dot, add_in_place } from "../vector";

export class PARegressor {
  constructor(public C = 1.0, public eps = 1.0) {}
  w: Vec = new Map();
  b = 0;

  update(x: Vec, y: number): void {
    const yhat = vec_dot(this.w, x) + this.b;
    const err = yhat - y;
    const aerr = Math.abs(err);
    if (aerr <= this.eps) return;

    let x2 = 0;
    for (const v of x.values()) x2 += v * v;
    if (x2 === 0) return;

    const tau = Math.min(this.C, (aerr - this.eps) / x2);
    const sign = err > 0 ? 1 : -1;

    add_in_place(this.w, x, -tau * sign);
    this.b += -tau * sign;
  }

  score(x: Vec): number {
    return vec_dot(this.w, x) + this.b;
  }
  predict(x: Vec): number {
    return this.score(x);
  }
}