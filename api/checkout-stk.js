// Pagamento M-Pesa via Zumbo. Variáveis no servidor (nunca no chat):
// ZUMBO_API_KEY, ZUMBO_MERCHANT_ID, ZUMBO_WALLET_MPESA, ZUMBO_WEBHOOK_SECRET
export default async function handler(req, res) {
  if (req.method !== 'POST') return res.status(405).json({ error: 'method' });
  const { amount, phone, orderId } = req.body || {};
  if (!amount || !phone) return res.status(400).json({ error: 'dados em falta' });
  if (!process.env.ZUMBO_API_KEY || !process.env.ZUMBO_WALLET_MPESA)
    return res.status(503).json({ error: 'pagamento nao ligado' });
  const r = await fetch('https://api.zumbo.co.mz/v1/charges', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: 'Bearer ' + process.env.ZUMBO_API_KEY },
    body: JSON.stringify({ amount, currency: 'MZN', method: 'mpesa', wallet_id: process.env.ZUMBO_WALLET_MPESA, merchant_id: process.env.ZUMBO_MERCHANT_ID, phone, reference: String(orderId || Date.now()) })
  });
  const data = await r.json().catch(() => ({}));
  return res.status(r.ok ? 200 : 502).json(data);
}
