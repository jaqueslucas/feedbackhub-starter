namespace sps.feedback;

using { cuid, managed } from '@sap/cds/common';

/**
 * Treinamentos oferecidos pela SPS.
 * Vem com seed data em db/data/sps.feedback-Treinamentos.csv
 */
entity Treinamentos : cuid, managed {
  titulo       : String(100) not null;
  descricao    : String(500);
  instrutor    : String(100);
  dataInicio   : Date;
  dataFim      : Date;
  cargaHoraria : Integer;

  // TODO #1 — Bloco 1: adicione a composição com Avaliacoes
  // Dica: avaliacoes : Composition of many Avaliacoes on avaliacoes.treinamento = $self;
}

/**
 * Participantes que podem avaliar treinamentos.
 */
entity Participantes : cuid, managed {
  nome  : String(100) not null;
  email : String(100) not null;
  cargo : String(50);
}

// TODO #1 — Bloco 1: defina a entidade Avaliacoes aqui.
// Requisitos:
//   - herdar cuid, managed
//   - treinamento  : Association to Treinamentos
//   - participante : Association to Participantes
//   - nota         : Integer (1..5)
//   - comentario   : String(500)
//   - recomendaria : Boolean default true
