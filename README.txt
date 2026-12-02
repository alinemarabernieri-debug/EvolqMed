MEU BANCO — MÉDICO-LEGISTA | VERSÃO INICIAL

ARQUIVOS
- index.html: aplicação web
- manifest.json e icon.svg: instalação como PWA
- sw.js: cache básico da interface
- supabase_patch.sql: atualização recomendada da função de resposta

CONFIGURAÇÃO
1. A aplicação está configurada com a URL do projeto e a chave publishable fornecidas por você.
2. Nunca coloque a chave secret/service_role no navegador.
3. Publique a pasta em hospedagem estática HTTPS. GitHub Pages é uma opção gratuita, mas exige criar conta/repositório e publicar os arquivos.
4. Cadastre usuários manualmente em Supabase > Authentication > Users. Não habilite cadastro público.
5. A conta administradora precisa ter role='admin' em public.user_roles.
6. Antes de usar, execute o arquivo supabase_patch.sql no SQL Editor do Supabase.

RECURSOS
- Login por e-mail e senha.
- Questões compartilhadas e histórico privado por usuário.
- Filtros por ano, banca, concurso, disciplina, assunto e situação.
- Gabarito e comentário retornados após responder.
- Estatísticas individuais e reset do histórico individual.
- Administração de questões, edição, exclusão e backup JSON.

LIMITAÇÕES DESTA PRIMEIRA VERSÃO
- O backup exporta questões, gabaritos e respostas. A restauração pela tela importa questões e gabaritos; não reimporta respostas, pois as políticas atuais protegem o histórico individual. Guarde o JSON original como cópia integral.
- A gestão de contas é feita pelo painel Supabase (Authentication > Users), não pela aplicação.
- O service worker guarda a interface, não dados privados. É necessária internet para autenticar e sincronizar.
- A aplicação precisa ser publicada em HTTPS para instalação como PWA no iPhone.
- Plano gratuito não é garantia de gratuidade permanente; mantenha backup periódico e não adicione cartão ao projeto.
