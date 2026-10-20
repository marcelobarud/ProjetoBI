# Orientações do projeto para o Codex

## Finalidade e localização

- Projeto: **ProjetoBI**, iniciativa de estudo e prática de Business Intelligence.
- Diretório desta worktree: `D:\Codex\ProjetoBI-v0.2`, branch `projeto-bi-v0.2`. Confirme a raiz e a branch antes de operar; `D:\Codex\ProjetoBI` permanece congelado e não deve ser alterado.
- O domínio planejado é uma empresa fictícia do segmento de informática. Não invente requisitos de negócio que ainda não foram definidos.
- O banco operacional deve representar um ecossistema empresarial coerente e não apenas as necessidades imediatas do dashboard. Campos administrativos e operacionais realistas podem fazer parte do banco, mesmo quando não forem usados na análise.

## Ambiente e ferramentas

- O ambiente de trabalho é Windows; use PowerShell para operações locais.
- PostgreSQL será a fonte operacional de dados. Não crie, altere ou remova bancos, schemas, tabelas, usuários, dados ou outros objetos sem autorização expressa na fase correspondente. Inspecionar ou usar uma conexão também deve respeitar o escopo aprovado para a fase.
- A database alvo aprovada é `projeto_bi`, em PostgreSQL 18. O modelo relacional operacional aprovado em `docs/database/` é a fonte de verdade; mantenha migrations SQL versionadas e não o converta em modelo estrela nesta fase.
- Nunca use `DROP DATABASE` ou recrie uma database preexistente automaticamente. Inspecione e pare diante de objetos inesperados; credenciais ficam em variáveis locais e nunca no Git.
- Regras de concorrência, custo médio, movimentos e devoluções devem seguir `docs/database/operational-transactions.md` quando a camada operacional for implementada.
- Python implementa o gerador sintético em `data-generator/`; use o `.venv/` local e mantenha dependências isoladas. Configuração não sensível fica em TOML versionado e credenciais somente em `.env` local.
- Derive sub-seeds estáveis por domínio; não compartilhe estado aleatório entre domínios. Use `Decimal` para dinheiro e timestamps com fuso explícito.
- Smoke PostgreSQL autorizado para o gerador deve validar alvo/schema/vazio antes de escrever, usar transação com `ROLLBACK` explícito e verificar em conexão nova que todos os dados foram revertidos. Nunca persista dados sem autorização de fase.
- Dados de estudo devem ser 100% sintéticos, determinísticos por seed/configuração e sem defeitos intencionais. Respeite o cutoff comercial aprovado para cada conjunto; nunca desabilite constraints de integridade para facilitar cargas.
- Power BI será a camada analítica, com Power Query, modelo semântico, DAX e relatórios. O Power BI Project (`.pbip`) deverá ser usado quando a fase do Power BI for autorizada; seus arquivos de definição necessários devem ser versionados.

## Forma de trabalhar

- Divida o trabalho em fases pequenas e conclua apenas o escopo autorizado.
- Antes de modificar qualquer arquivo, inspecione o estado atual do diretório, os documentos relevantes e o estado do Git. Preserve conteúdo válido e não sobrescreva arquivos sem avaliá-los.
- Valide as mudanças pertinentes antes de criar um commit e descreva o que foi verificado.
- Mantenha a documentação sincronizada com mudanças arquiteturais relevantes.
- Não gere dados, não modele o negócio e não avance etapas sem que o usuário solicite ou aprove o escopo correspondente.

## Fontes de verdade

- Regras e decisões de negócio aprovadas definem o comportamento esperado; modelos, contratos e documentos arquiteturais aprovados definem a estrutura autorizada.
- Código e testes demonstram o comportamento implementado. Documentação histórica fornece contexto e deve ser revalidada.
- Ao encontrar divergências relevantes entre essas fontes, investigue e comunique evidências e incertezas; não escolha uma versão por suposição.

## Delegação, revisão e encerramento

- O agente principal usa GPT-6.1 Sol com raciocínio `low` como padrão e responde pelo entendimento do pedido, planejamento integrado, decisões arquiteturais, integração e avaliação final. Em tarefas complexas, comunique quando um esforço maior de raciocínio for necessário; não presuma equivalência entre modelos e níveis de raciocínio.
- Delegue seletivamente aos subagentes Luna quando houver benefício concreto. Tarefas pequenas não exigem subagentes. Não imponha sequência fixa, revisão automática ou paralelismo desnecessário; mantenha no máximo dois subagentes simultâneos, normalmente um executor.
- Use `explorer` (Luna `high`) para investigar arquivos, dependências, contratos e comportamentos; ele entrega evidências e incertezas para o principal planejar. Use `implementer` (Luna `medium`) para toda implementação delegada e delimitada. Use `reviewer` (Luna `high`) como apoio independente em mudanças com risco; seu parecer não substitui a avaliação final do principal. Não há papéis separados de planner ou architect.
- Cada delegação deve informar objetivo, escopo, arquivos permitidos, restrições, critérios de conclusão e validações esperadas. Não execute mutações concorrentes nos mesmos arquivos. Preserve alterações de outros trabalhos e não delegue novamente a outros subagentes sem instrução expressa do principal.
- Retorne evidências concisas, arquivos/locais relevantes, validações executadas e limitações. Reutilize resultados já obtidos; não repita investigações sem uma dúvida concreta. O principal confere o diff, os critérios de conclusão e os pontos críticos sem refazer toda a execução.
- As permissões efetivas seguem a sessão principal; configurações dos especialistas não devem ser tratadas como isolamento de segurança. Explorer e reviewer não editam arquivos. Nenhum papel recebe autorização adicional de banco, Git ou publicação pela delegação.
- Priorize revisão de persistência, estoque, pedidos, pagamentos, migrations, integridade e cálculos monetários. Registre achados concretos com arquivo, evidência, impacto e recomendação.
- Valide proporcionalmente ao escopo. Mudanças apenas documentais ou de configuração não exigem a suíte completa; nunca declare uma verificação que não foi executada.
- Ao concluir, resuma mudanças, verificações, limitações e commit quando autorizado. Todos os subagentes seguem este arquivo; poder editar arquivos não autoriza acesso ou alteração ao banco de dados.

## Git e credenciais

- Use commits locais pequenos no padrão Conventional Commits, com título descritivo e corpo, quando houver, em PT-BR.
- Não configure um remoto nem faça push automaticamente. Só publique alterações quando o usuário solicitar explicitamente.
- Nunca versionar senhas, tokens, chaves, arquivos `.env` reais, connection strings com credenciais ou outros segredos. Use `.env.example` apenas com nomes de variáveis e valores vazios ou fictícios explicitamente seguros.
- Antes de commitar, confira o conteúdo staged e o `git status` para garantir que não há credenciais ou arquivos locais indevidos.
  - Crie commits somente quando o usuário ou a fase correspondente os autorizar explicitamente.
  - Se a revisão imediata da tarefa encontrar um erro no commit local mais recente antes do início de outra tarefa, trate a correção como continuação da tarefa e atualize esse commit com `git commit --amend`, em vez de criar um commit corretivo separado.
  - Antes de emendar um commit, confira a branch, o histórico e o estado da worktree. Inclua somente arquivos da tarefa e preserve alterações staged, unstaged ou não rastreadas que não pertençam a ela. Confira o conteúdo staged antes de atualizar o commit.
  - Se outra tarefa já tiver começado quando um erro anterior for descoberto, registre a correção em um novo commit. Nunca emende commits publicados ou compartilhados sem autorização explícita para reescrever esse histórico.
  - Não faça merge, rebase ou push sem solicitação explícita. Se o commit a corrigir não for o mais recente ou não puder ser identificado com segurança, não use reset ou rebase por suposição; peça orientação antes de reescrever o histórico.
