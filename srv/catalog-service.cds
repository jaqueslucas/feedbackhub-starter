using sps.feedback as feedback from '../db/schema';

/**
 * Serviço público — leitura de treinamentos e submissão de avaliação.
 */
service CatalogService @(path: '/catalog') {

  @readonly
  entity Treinamentos as projection on feedback.Treinamentos;

  // TODO #3 — Bloco 3: descomente após criar a entidade Avaliacoes (TODO #1)
  // @readonly
  // entity Avaliacoes as projection on feedback.Avaliacoes
  //   excluding { createdBy, modifiedBy };

  // TODO #3 — Bloco 3: declare a action e a function
  // action submitAvaliacao(
  //   treinamento  : UUID,
  //   participante : UUID,
  //   nota         : Integer,
  //   comentario   : String,
  //   recomendaria : Boolean
  // ) returns Avaliacoes;
  //
  // function mediaTreinamento(treinamento: UUID) returns Decimal;
}
