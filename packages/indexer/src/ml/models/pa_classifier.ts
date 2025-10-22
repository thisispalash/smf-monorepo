import { Vec, vec_dot, add_in_place } from "../vector";

export type PAMode = "PA-I" | "PA-II";

export class PAClassifier {
  constructor(public C = 1.0, public mode: PAMode = "PA-I") {}
  w: Vec = new Map();
  b = 0;

  update(x: Vec, y_pm1: number): void {
    const margin = y_pm1 * (vec_dot(this.w, x) + this.b);
    const loss = Math.max(0, 1 - margin);
    if (loss === 0) return;

    let x2 = 0;
    for (const v of x.values()) x2 += v * v;
    if (x2 === 0) return;

    let tau: number;
    if (this.mode === "PA-I") tau = Math.min(this.C, loss / x2);
    else tau = loss / (x2 + 1 / (2 * this.C));

    add_in_place(this.w, x, tau * y_pm1);
    this.b += tau * y_pm1;
  }

  score(x: Vec): number {
    return vec_dot(this.w, x) + this.b;
  }
  predict(x: Vec): 1 | -1 {
    return this.score(x) >= 0 ? 1 : -1;
  }
}