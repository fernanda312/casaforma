# casaforma

Loja de móveis casaforma, pronta a vender na SITIDY. O site fica na raiz deste repositório.

- `index.html` — loja (62 produtos, pesquisa, filtros, carrinho)
- `admin.html` — painel do comprador: logo, hero, textos, imagens/vídeos por ficheiro, produtos, taxa de entrega, WhatsApp, encomendas, clientes e chat
- `assets/` — imagens reais dos produtos
- `videos/` — vídeos das secções
- `api/checkout-stk.js` — pagamento M-Pesa via Zumbo (função de servidor)
- `supabase/migrations/0001_casaforma.sql` — tabelas de produtos, encomendas, clientes, chat e definições

## Pagamento

Definir no servidor (nunca neste repositório): `ZUMBO_API_KEY`, `ZUMBO_MERCHANT_ID`, `ZUMBO_WALLET_MPESA` e `ZUMBO_WEBHOOK_SECRET`. Sem estas variáveis, a opção «Pagamento no site» mostra que o pagamento ainda não está ligado.

## Notas

- Até o Supabase estar ligado, o painel guarda edições, encomendas, clientes e chat no aparelho.
- O número de WhatsApp é editável no painel.
