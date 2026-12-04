// Cloudflare giriş noktası: bütün istekler tek bir Durable Object'e (SQLite) gider.
// Böylece ayrı veritabanı izni gerekmez; Workers izni yeter.
import { DurableObject } from "cloudflare:workers";
import { route, ApiError, respond } from "./index.js";
import { SCHEMA } from "./schema.js";

/** Durable Object SQL'ini D1 benzeri arayüzle sarar (index.js iki ortamda da çalışsın). */
function d1Like(sql) {
  const stmt = (text, args = []) => ({
    bind: (...a) => stmt(text, a),
    first: async () => sql.exec(text, ...args).toArray()[0] ?? null,
    all: async () => ({ results: sql.exec(text, ...args).toArray() }),
    run: async () => {
      const c = sql.exec(text, ...args);
      const results = c.toArray();
      return { results, meta: { changes: c.rowsWritten } };
    },
  });
  return {
    prepare: (text) => stmt(text),
    batch: async (list) => {
      const out = [];
      for (const s of list) out.push(await s.run());
      return out;
    },
  };
}

export class Topluluk extends DurableObject {
  constructor(ctx, env) {
    super(ctx, env);
    for (const s of SCHEMA.split(";").map((x) => x.trim()).filter(Boolean)) ctx.storage.sql.exec(s);
    this.db = d1Like(ctx.storage.sql);
  }

  async fetch(request) {
    return respond(() => route(request, { ...this.env, DB: this.db }));
  }
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (request.method === "OPTIONS" || url.pathname === "/") return respond(() => route(request, env));
    if (!env.TOPLULUK) return respond(() => Promise.reject(new ApiError("not_configured", 503)));
    return env.TOPLULUK.get(env.TOPLULUK.idFromName("tek")).fetch(request);
  },
};
