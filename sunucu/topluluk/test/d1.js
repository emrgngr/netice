// Testler için Cloudflare D1 benzeri küçük katman (node:sqlite ile).
import { DatabaseSync } from "node:sqlite";
import { SCHEMA } from "../src/schema.js";

class Stmt {
  constructor(db, sql, args = []) {
    this.db = db;
    this.sql = sql;
    this.args = args;
  }
  bind(...args) {
    return new Stmt(this.db, this.sql, args);
  }
  _p() {
    // D1 ?1 biçimini node:sqlite da destekler.
    return this.db.prepare(this.sql);
  }
  async first() {
    const r = this._p().get(...this.args);
    return r ?? null;
  }
  async all() {
    return { results: this._p().all(...this.args) };
  }
  async run() {
    if (/RETURNING/i.test(this.sql)) return { results: this._p().all(...this.args), meta: { changes: 1 } };
    const r = this._p().run(...this.args);
    return { meta: { changes: Number(r.changes) } };
  }
}

export function fakeD1() {
  const db = new DatabaseSync(":memory:");
  db.exec(SCHEMA);
  return {
    prepare: (sql) => new Stmt(db, sql),
    batch: async (stmts) => Promise.all(stmts.map((s) => s.run())),
  };
}
