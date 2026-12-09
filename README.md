# Portfólio Oficial — shinllus

Pacote completo e pronto para publicação online (GitHub + Cloudflare Pages / Vercel + Supabase).

## Arquivos incluídos
- `index.html` — Site completo (galeria interativa + lightbox com zoom/paleta + painel admin em nuvem).
- `config.js` — Onde você cola as 2 chaves do Supabase (único arquivo que precisa editar).
- `supabase-setup.sql` — Script pronto para criar banco de dados, segurança e buckets no Supabase.
- `assets/` — Os 5 desenhos iniciais já otimizados e protegidos com marca d'água (`© shinllus`).

---

## Passo a Passo para Colocar no Ar (5 minutos)

### 1. Configurar o Supabase (Banco + Login + Storage)
1. Acesse [supabase.com](https://supabase.com) e crie um novo projeto gratuito (ex: `shinllus-portfolio`).
2. No menu lateral, clique em **SQL Editor** → **New Query**.
3. Abra o arquivo `supabase-setup.sql`, copie todo o conteúdo, cole no editor e clique em **Run**.
4. No menu lateral, vá em **Authentication** → **Users** → **Add user** → **Create new user**.
   - Cadastre o e-mail e a senha que serão usados para entrar no **Painel Admin** do site.
   - Marque **Auto Confirm User** e salve.
5. Vá em **Project Settings** (engrenagem) → **API** e copie:
   - `Project URL`
   - `anon` `public` key

### 2. Colar as chaves no `config.js`
1. Abra o arquivo `config.js` em qualquer editor de texto (Bloco de Notas / VS Code).
2. Substitua `COLE_AQUI_SUA_PROJECT_URL` e `COLE_AQUI_SUA_ANON_PUBLIC_KEY` pelos valores copiados do Supabase.
3. Salve o arquivo.

### 3. Subir no GitHub e Publicar no Cloudflare Pages
1. Crie um novo repositório no **GitHub** (ex: `shinllus-portfolio`).
2. Faça upload de todos os arquivos desta pasta (`index.html`, `config.js`, `assets/`, etc.).
3. No **Cloudflare** → **Workers & Pages** → **Create** → **Pages** → **Connect to Git**.
4. Escolha o repositório `shinllus-portfolio`.
5. Em *Build settings*, deixe tudo em branco (é HTML puro) e clique em **Save and Deploy**.

### 4. Alimentar o Portfólio pelo Painel Admin
1. Abra o site publicado e clique no ícone de **cadeado (Admin)** no canto superior direito.
2. Entre com o e-mail e a senha criados no Supabase.
3. Arraste seus desenhos (pode enviar vários de uma vez!):
   - O sistema grava a marca d'água `© shinllus` automaticamente na versão pública.
   - O arquivo **original sem marca d'água** fica salvo em um cofre privado no Supabase — **somente o Admin logado consegue baixar**.
