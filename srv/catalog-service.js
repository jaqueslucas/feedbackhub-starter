const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {
  // const { Avaliacoes, Treinamentos } = this.entities;

  // ────────────────────────────────────────────────────────────────────
  // TODO #2 — Bloco 2: validar a nota antes de criar uma avaliação.
  // Requisitos:
  //   - nota deve estar entre 1 e 5 (inclusive)
  //   - use req.error(400, '...') para sinalizar erro
  //
  // Dica:
  //   this.before('CREATE', 'Avaliacoes', (req) => { ... });
  // ────────────────────────────────────────────────────────────────────

  // ────────────────────────────────────────────────────────────────────
  // TODO #2 — Bloco 2 (parte b): impedir avaliação duplicada do mesmo
  // participante para o mesmo treinamento.
  //
  // Dica:
  //   const exists = await SELECT.one.from(Avaliacoes).where({...});
  //   if (exists) req.error(409, 'Você já avaliou este treinamento');
  // ────────────────────────────────────────────────────────────────────

  // ────────────────────────────────────────────────────────────────────
  // TODO #3 — Bloco 3: implementar a action submitAvaliacao.
  // Dica:
  //   this.on('submitAvaliacao', async (req) => {
  //     const { treinamento, participante, nota, comentario, recomendaria } = req.data;
  //     // ... insira em Avaliacoes e retorne o registro criado
  //   });
  // ────────────────────────────────────────────────────────────────────

  // ────────────────────────────────────────────────────────────────────
  // TODO #3 — Bloco 3 (parte b): implementar a function mediaTreinamento.
  // Dica:
  //   this.on('mediaTreinamento', async (req) => {
  //     const { treinamento } = req.data;
  //     const rows = await SELECT.from(Avaliacoes).where({ treinamento_ID: treinamento });
  //     if (!rows.length) return 0;
  //     return rows.reduce((s, r) => s + r.nota, 0) / rows.length;
  //   });
  // ────────────────────────────────────────────────────────────────────
});
