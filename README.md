# Oficina do Bolo v0.3
Next.js + TypeScript + Supabase. Sem login, setor Automação. CSS existente, ícones Lucide.

## Configuração
1. Crie um projeto no Supabase. No SQL Editor, execute todo o arquivo `supabase/schema.sql`.
2. Copie `.env.example` para `.env.local`. Preencha SUPABASE_URL e SUPABASE_SERVICE_ROLE_KEY (chave service_role, exclusivamente servidor), e ADMIN_PIN com os seis dígitos combinados. Nunca publique `.env.local`.
3. Node.js 22 recomendado. Execute `npm install` e `npm run dev`. Abra http://localhost:3000.
4. Para publicar, envie o código a um repositório GitHub, importe-o na Vercel como Next.js e configure as três variáveis de ambiente em Settings > Environment Variables. Faça deploy. Verifique elegibilidade do plano Hobby.

## Regras e limites
Qualquer pessoa com o link pode consultar e publicar registros. PIN protege cadastro/edição de participantes, edição/exclusão de registros e configurações. Limite de tentativas por IP persistido no banco. Um ponto por participante por dia válido, mínimo inicial 10 pessoas; mudança do mínimo vale para novos registros ou editados. Ranking anual e atraso contínuo. Fotografias de momentos até 3 MB; fotos de perfil não implementadas. Não há importação automática do SQLite anterior. O banco começa vazio. Para uso público real, considere proteção contra spam e consentimento para fotos. Dashboard consulta até 10 mil registros (sujeito ao limite de linhas da API Supabase; configure-o conforme necessário). Não homologado em produção.
