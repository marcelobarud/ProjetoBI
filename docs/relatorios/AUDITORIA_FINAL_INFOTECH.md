# Auditoria final do InfoTech

**GO.** O encerramento confirmou sincronização de Canal e Loja, isolamento de Categoria e Produto, comportamento sem dados e restauração do contexto. O histórico das pendências anteriores permanece registrado abaixo.

## Git

A worktree candidata é `D:/Codex/ProjetoBI-v0.2`, branch `projeto-bi-v0.2`. HEAD inicial `6f58f92`, correção técnica `8a6df10`. Na entrada havia 19 arquivos modificados, sem staging ou novos arquivos. As alterações de visuais eram de serialização e a página inicial local passou de Comercial para Visão Executiva. Essas diferenças locais foram preservadas. Os caches `.pbi/` estão ignorados.

`git fetch origin` confirmou `main` e `origin/main` em `cf561c8`, ancestral comum e ponto da tag `v0.1-demo`. A candidata iniciou oito commits à frente e zero atrás. A worktree original está em `feat/infotech-visual-lab` (`a8e1660`), com 21 commits exclusivos. Os oito commits exclusivos da candidata não incluem os protótipos HTML/PBIViz do laboratório. A diferença da candidata para a main abrange 213 arquivos na entrada, incluindo evolução do PBIP, evidências e configuração de agentes.

Recomendo fast-forward após a homologação e revisão do inventário público de arquivos. Ele preserva os commits e exclui a linha experimental. Squash faz sentido se a política pública pedir um único commit ou se o inventário exigir preparar uma árvore distinta. Merge convencional faria sentido se a main divergisse. Integração seletiva é menos atraente porque páginas, modelo e bookmarks compartilham referências. Antes da integração, atualizar as referências e conferir novamente o ancestral. Comandos propostos, em checkout limpo de main: `git fetch origin`, `git switch main`, `git merge --ff-only projeto-bi-v0.2`. Em caso de divergência, reavaliar. Para reverter alterações após publicação, preferir novos commits de reversão.

## Modelo e regras

O processo aberto aponta para `powerbi/ProjetoBI.pbip`. Relatório PBIR, modelo TMDL em Import e PostgreSQL como origem pelo Power Query. O índice e os arquivos têm oito páginas visíveis, 136 visuais e 16 bookmarks. A revisão analisou 164 JSONs e verificou referências explícitas a colunas e medidas. O modelo tem 15 tabelas, incluindo sete dimensões, sete fatos e a tabela de medidas, 79 medidas e 44 relacionamentos. A integração de ciclo e pagamentos usa coorte pela data do pedido e permite análise por datas alternativas com relações inativas. As consultas e contratos estão documentados no registro de enriquecimento.

A revisão independente conferiu os contratos e expressões. O COGS ajustado desconta reversão vendável e incorpora a perda não vendável. Valor comercial devolvido e reembolso financeiro são conceitos distintos. Ticket inclui frete e considera pedidos concluídos. A duração usa os primeiros marcos válidos por pedido. Pagamentos têm grão de operação, e o valor liquidado soma operações liquidadas antes de reembolsos. Taxas de pagamento usam operações como denominador. Essas verificações foram estáticas. Reconciliação com a base atual e medição de desempenho seguem pendentes.

## Revisão visual

A leitura abaixo usa as oito capturas do Desktop registradas no commit `6f58f92`. O agente Visual Designer não estava entre as instâncias existentes, e a tarefa restringiu a criação de novos agentes.

| Página | Evidência e encaminhamento |
|---|---|
| Visão Executiva | Receita, lucro e margem legíveis. Rótulos das bolhas se sobrepõem em categorias próximas. |
| Análise Comercial | Legenda inferior ampliou o espaço da rosca. Ranking apresenta membro em branco. |
| Produtos e Categorias | Matriz hierárquica rola para categorias adicionais. Dispersão depende do tooltip para identificar os pontos. |
| Custos e Margens | Matriz separa COGS original, reversão, COGS ajustado e perda. Rolagem atende ao detalhamento. |
| Devoluções | P1: dois eixos em milhões repetiam ticks com uma casa decimal. Ajustados para duas casas no PBIR, sem alteração de medidas ou escala. Último tick da barra pode truncar. Conferir no Desktop. |
| Comercial | Rosca exibiu Físico, E-commerce e Marketplace. Série mista identifica escala secundária no subtítulo. |
| Equipe e Ciclo | Durações acumuladas acima de 24 horas aparecem em hh:mm. Matriz de vendedores mostra linha sem atribuição. |
| Operações | Montantes e contagens têm escalas distintas, identificadas no subtítulo. A matriz mantém valores monetários por meio. |

As abreviações nativas K e M são um refinamento P2. A alternativa de formatação localizada precisa ser testada em zoom normal antes de substituir as unidades globalmente. O membro de loja em branco é compatível com `store_id` opcional e pode reunir vendas digitais e físicas sem loja informada. O contrato não permite atribuir automaticamente o grupo a um único canal. Validar a composição antes de trocar por “Sem loja associada”. Sobreposições em dispersões e legibilidade de nomes longos são P2/P3. Nenhum P0 foi identificado na inspeção estática.

## Segurança e publicação

Gitleaks examinou 73 commits alcançáveis do HEAD inicial e os arquivos da worktree, sem ocorrências. A inspeção de caminhos rastreados não encontrou caches do Power BI, PBIX, arquivos .env reais ou dumps por extensão. A licença do projeto é MIT. As definições da candidata usam recursos registrados do Power BI e não incluem artefatos PBIViz/HTML do Visual Lab. A revisão não certifica licenças de todos os recursos externos nem a ausência de dados reais em todos os binários históricos. Revisar direitos de distribuição dos recursos e manter a distinção entre a licença do código e a dos materiais de terceiros.

## Divulgação e homologação pendente

O [índice de divulgação](../publicacao/linkedin/README.md) reúne as referências visuais e os dados verificáveis para a postagem. O próximo gate é reabrir a candidata no Desktop, comparar os eixos de Devoluções, testar navegação e filtros compartilhados e locais, validar indicadores em contextos equivalentes e recolher as oito imagens finais. As capturas existentes antecedem a correção e a página Devoluções tem filtro de loja diferente. A auditoria não executou refresh nem consultou o banco ativo.

## Homologação complementar

Candidata confirmada em `projeto-bi-v0.2`. Após fetch, a main remota continua em `cf561c8`, ancestral da candidata. Os 19 arquivos locais preexistentes correspondem a 18 serializações de visuais e uma preferência de página ativa. Foram preservados.

A correção `53bea5a` diferencia, nos rankings de ticket de Comercial e Análise Comercial, E-commerce sem loja de outros pedidos sem loja associada. A coluna usa o canal do pedido e o nome da loja relacionada. As contagens estruturais de tabelas, medidas, páginas, visuais e bookmarks permanecem iguais. Gitleaks examinou o commit da correção sem ocorrências.

O Desktop aplicou o PBIP e exibiu os dois eixos de Devoluções com duas casas decimais e sem repetição entre os ticks legíveis. O último rótulo horizontal ainda ficou truncado no enquadramento observado. O total devolvido exibido permaneceu R$ 224.497,50 na página com loja Campinas no rodapé. A nova coluna calculada acionou a mensagem de refresh manual. O refresh ficou pendente conforme a instrução da homologação. Também ficaram pendentes as capturas definitivas, a bateria de navegação e filtros e a comparação completa de indicadores. Parecer mantido em GO condicionado.

Depois da homologação, a partir da worktree candidata, a sequência proposta é criar um checkout temporário com `git worktree add D:/Codex/ProjetoBI-main main`, executar `git -C D:/Codex/ProjetoBI-main merge --ff-only projeto-bi-v0.2` e, após autorização, `git -C D:/Codex/ProjetoBI-main push origin main`.

## Conferência após atualização do modelo

As oito abas foram abertas no Desktop, cada uma com o destino correspondente destacado. Os rankings de Comercial e Análise Comercial exibiram E-commerce e Sem loja associada separadamente. Ambas exibiram receita antes de devoluções de R$ 232.724.478,46, ticket médio de R$ 8.171,63 e conclusão de 95,78%. Receita após devoluções de R$ 226.843.905,59 coincidiu entre Visão Executiva e Produtos. Lucro de R$ 52.187.165,33 e margem de 23,01% coincidiram entre Visão Executiva, Produtos e Custos. Equipe e Ciclo exibiu 28.504 conclusões registradas, mediana de 23:00 e média de 121:32. Operações exibiu 31.587 operações, 29.807 liquidações e R$ 236.792.166,71 liquidados antes de reembolsos.

Os oito PNGs do portfólio foram recapturados e abertos para validar dimensões de 978 × 550. A página Devoluções mostrou ticks distintos nos valores legíveis e ainda truncou o extremo direito do eixo horizontal. O rodapé mostrou Campinas nessa página e Todos nas demais. Foram conferidos os estados visíveis dos filtros e a navegação por abas. Os testes de alteração de período, canal e loja, combinação, limpeza, sincronização, contexto vazio e botão interno de filtros seguem pendentes. Mantém-se GO condicionado.

## Encerramento da rodada de homologação

O Desktop renderizou o último tick horizontal completo com fonte 12. No recorte Campinas, o extremo mostrou R$ 0,07M e o total permaneceu R$ 224.497,50. Com todos os canais e lojas, o extremo mostrou R$ 1,50M e o total foi R$ 5.880.572,87. Apenas a fonte do eixo foi alterada, preservando unidades e duas casas decimais. O PNG de Devoluções foi recapturado a 978 × 550 px com o período de 03/01/2026 a 30/09/2026, painel fechado e sem seleção cruzada. Os outros sete PNGs foram preservados.

Os oito destinos foram acionados pelo navegador interno com seleção e Ctrl+Enter. O destaque acompanhou cada destino. Os botões Abrir e Fechar filtros foram testados em Devoluções. Loja física e Campinas alteraram os visuais e o rodapé em seleção combinada. A limpeza devolveu ambos para Todos e esse estado sobreviveu à navegação. A data inicial foi alterada para 15/02/2026 e a final para 10/08/2026. O recorte propagou de Visão Executiva para Análise Comercial, persistiu no retorno e foi restaurado. A bateria de propagação de Canal e Loja, o isolamento de filtros locais e o cenário sem dados ficaram pendentes.

Comparação semântica com 23859f2 confirmou que as 18 serializações e a preferência de página ativa não têm mudanças necessárias fora dos commits. Recursos registrados incluem tema do projeto, monograma geométrico desenhado localmente e fundo abstrato gerado para o projeto. Os recursos compartilhados são do Power BI. A licença MIT cobre o projeto, e o histórico consultado não apresenta uma licença separada para redistribuição autônoma dos recursos compartilhados.

## Homologação definitiva

Canal E-commerce próprio e Loja Unidade Sintética Campinas foram selecionados na Visão Executiva. Ambos chegaram selecionados em Produtos e Categorias, conforme observado nos segmentadores e no rodapé. A definição PBIR confirma os grupos compartilhados InfoTech.Canal e InfoTech.Loja nas oito páginas. A combinação retornou cartões em branco e gráficos sem pontos nas duas páginas, sem erro de renderização. A limpeza de Loja restaurou os dados do canal selecionado. A limpeza de Canal devolveu os totais gerais e propagou de volta à Visão Executiva.

Categoria Acessórios e Produto Acessório Fluxo 036 alteraram os visuais e o rodapé de Produtos e Categorias. Ao navegar para Custos e Margens, os indicadores mantiveram o contexto geral. Ao retornar a Produtos, as duas seleções locais continuavam aplicadas. A limpeza recuperou o contexto inicial. Visão Executiva, Produtos e Devoluções foram conferidas no recorte de 03/01/2026 a 30/09/2026, com todos os canais e lojas e painel fechado. Não foi realizado refresh, seleção cruzada nem recaptura.

A licença MIT do projeto não concede automaticamente direitos sobre recursos de terceiros. A revisão anterior identificou o tema e o monograma do projeto, o fundo criado para o relatório e os recursos compartilhados nativos do Power BI. Não foi identificado impedimento concreto à divulgação das capturas existentes ou à integração do projeto atual. Redistribuição autônoma de recursos de terceiros continua sujeita aos termos aplicáveis.

Parecer GO para integração e divulgação dos artefatos existentes. Após fetch, a main remota permaneceu ancestral da candidata. Os arquivos locais preexistentes e a worktree Visual Lab foram preservados. O commit de encerramento contém apenas esta atualização documental.
