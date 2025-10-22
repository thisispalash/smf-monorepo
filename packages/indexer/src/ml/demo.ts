import { PegasosLinear } from "./models/pegasos_linear";
import { PAClassifier } from "./models/pa_classifier";
import { PARegressor } from "./models/pa_regressor";

const xPos = new Map<number, number>([[123456, 1.0], [222, 0.5]]);
const xNeg = new Map<number, number>([[789012, 1.0], [333, 0.25]]);
const data = [xPos, xNeg, xPos, xNeg];
const labelsPm1 = [1, -1, 1, -1];

const peg = new PegasosLinear(1e-4);
for (let i = 0; i < data.length; i++) peg.update(data[i], labelsPm1[i]);
console.log("peg predict 123456-only:", peg.predict(new Map([[123456, 1.0]])));

const pa = new PAClassifier(1.0, "PA-I");
for (let i = 0; i < data.length; i++) pa.update(data[i], labelsPm1[i]);
console.log("pa predict 789012-only:", pa.predict(new Map([[789012, 1.0]])));

const par = new PARegressor(1.0, 1.0);
for (let i = 0; i < data.length; i++) par.update(data[i], i * 25); // 0..75
console.log("regress 123456-only:", par.predict(new Map([[123456, 1.0]])));