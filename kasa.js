'use strict';
// Sealed box: kapat <public.pem> <in> <out> locks a file so that only the holder of the matching private key can open it; ac <private.p8> <in> <out> opens it.
// P-256 with a one-time key, HKDF-SHA256, AES-256-GCM.
const c = require('node:crypto'), fs = require('node:fs'), [, , what, key, from, to] = process.argv, INFO = 'netice-kurum-mac-1';
const secret = (privateKey, publicKey, salt) => Buffer.from(c.hkdfSync('sha256', c.diffieHellman({ privateKey, publicKey }), salt, INFO, 32));
if (what === 'kapat') {
  const pub = c.createPublicKey(fs.readFileSync(key)), once = c.generateKeyPairSync('ec', { namedCurve: 'P-256' }), spki = once.publicKey.export({ type: 'spki', format: 'der' }), iv = c.randomBytes(12);
  const g = c.createCipheriv('aes-256-gcm', secret(once.privateKey, pub, spki), iv), body = Buffer.concat([g.update(fs.readFileSync(from)), g.final()]);
  fs.writeFileSync(to, Buffer.concat([Buffer.from([spki.length]), spki, iv, g.getAuthTag(), body]));
} else if (what === 'ac') {
  const b = fs.readFileSync(from), n = b[0], spki = b.subarray(1, 1 + n), iv = b.subarray(1 + n, 13 + n), tag = b.subarray(13 + n, 29 + n);
  const g = c.createDecipheriv('aes-256-gcm', secret(c.createPrivateKey(fs.readFileSync(key)), c.createPublicKey({ key: spki, type: 'spki', format: 'der' }), spki), iv); g.setAuthTag(tag);
  fs.writeFileSync(to, Buffer.concat([g.update(b.subarray(29 + n)), g.final()]));
} else if (what === 'acik') process.stdout.write(c.createPublicKey(c.createPrivateKey(fs.readFileSync(key))).export({ type: 'spki', format: 'pem' }));
