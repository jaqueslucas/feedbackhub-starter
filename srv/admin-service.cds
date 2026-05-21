using sps.feedback as feedback from '../db/schema';

/**
 * Serviço administrativo — CRUD completo.
 * TODO #4 — Bloco 4: proteja este serviço para que apenas usuários
 * com a role 'admin' possam acessá-lo.
 *
 * Dica: adicione a annotation @(requires: 'admin') antes de "service".
 */
service AdminService @(path: '/admin') {

  entity Treinamentos  as projection on feedback.Treinamentos;
  entity Participantes as projection on feedback.Participantes;

  // TODO #4 — Bloco 4: descomente após criar Avaliacoes (TODO #1)
  // entity Avaliacoes as projection on feedback.Avaliacoes;
}
