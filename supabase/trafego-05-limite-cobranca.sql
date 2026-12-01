-- =====================================================
-- CENTRAL DE TRÁFEGO — limite de cobrança das contas pós-pagas
-- Rodar depois de trafego-04-criativos.sql. Já aplicado em produção em 01/12/2026.
-- =====================================================

alter table trafego_contas add column if not exists limite_cobranca numeric(12,2);
comment on column trafego_contas.limite_cobranca is 'Limite de cobrança da conta pós-paga (threshold_amount do adspaymentcycle da Meta). Quando valor_em_aberto chega nele, a Meta cobra. Nulo em conta pré-paga ou sem limite.';
