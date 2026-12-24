# O Último Herói — versão online com placar de líderes 🏆

Jogo de navegador (um arquivo HTML) com placar de speedrun:
quem matar o Rei Demônio no menor tempo fica no topo.
O cronômetro conta **só o tempo em fase** — escolher bênção,
menu e criação de personagem não contam.

## Controles

| Tecla | Ação |
|---|---|
| **W A S D** (ou setas) | Mover |
| **M1** (clique esquerdo, pode segurar) | Atacar — mira automática no inimigo mais próximo |
| **Q** | Skill da classe |
| **E** | Skill da raça |
| **Espaço** | Desvio / esquiva |
| **L** | Placar de líderes (no menu) |
| **M** | Liga/desliga a música |

No celular continua com joystick e botões na tela.
O jogo ocupa a janela inteira do navegador, sem barras pretas.

## Arquivos

- `index.html` — o jogo
- `config.js` — onde você cola a URL e a chave do placar online
- `supabase.sql` — script que cria a tabela do placar (rodar 1 vez)
- `README.md` — este guia

---

## Parte 1 — Criar o placar online (grátis, ~5 minutos)

O GitHub Pages só guarda arquivos; ele não guarda dados.
Por isso o placar mora no **Supabase** (banco de dados grátis).

1. Entre em **https://supabase.com** e crie uma conta (pode ser com o GitHub).
2. Clique em **New project**, dê um nome (ex.: `rei-demonio`),
   crie uma senha de banco (guarde ela; não precisa me passar)
   e clique em **Create new project**. Espere ~1 minuto ele ficar pronto.
3. No menu da esquerda, abra **SQL Editor**.
4. Abra o arquivo **`supabase.sql`** desta pasta, copie **tudo**,
   cole no editor e clique em **Run**. Tem que aparecer "Success".
5. No menu da esquerda, abra **Project Settings** (engrenagem) → **API**.
6. Copie dois valores:
   - **Project URL** (algo como `https://abcdefgh.supabase.co`)
   - A chave **`anon` `public`** (um texto longo começando com `eyJ...`)
7. Abra o arquivo **`config.js`** desta pasta e cole os valores:

   ```js
   window.REI_DEMONIO_CONFIG = {
     SUPABASE_URL: "https://abcdefgh.supabase.co",
     SUPABASE_ANON_KEY: "eyJhbGciOiJIUzI1NiIs..."
   };
   ```

   > A chave `anon` é pública de propósito — ela foi feita para
   > ficar visível no site. Quem protege o placar são as regras
   > do `supabase.sql` (só dá para ler e inserir tempos válidos).
   > **Nunca** coloque a chave `service_role` aqui: essa é secreta.

## Parte 2 — Subir no GitHub Pages

1. Crie um repositório novo no GitHub (ex.: `rei-demonio`), público.
2. Envie os arquivos desta pasta para o repositório
   (`index.html`, `config.js`, `supabase.sql`, `README.md`).
   Pelo site: **Add file → Upload files**, arraste os arquivos e
   clique em **Commit changes**.
3. No repositório, vá em **Settings → Pages**.
4. Em **Branch**, escolha `main` e a pasta `/ (root)`, e clique em **Save**.
5. Espere ~1 minuto e atualize a página: vai aparecer o endereço
   do jogo, algo como `https://SEU-USUARIO.github.io/rei-demonio/`.
6. Manda esse link pra galera jogar. 🎮

## Como testar se o placar funcionou

1. Abra o link do jogo e clique em **🏆 PLACAR DE LÍDERES**.
   - Se aparecer **"Placar online • menor tempo vence"**, conectou. ✅
   - Se aparecer **"Placar online não configurado"**, o `config.js`
     ainda está vazio ou não foi enviado.
   - Se aparecer **"Sem conexão com o placar online"**, confira a URL
     e a chave no `config.js` e se o `supabase.sql` rodou sem erro.
2. Vença o jogo (mate o Rei Demônio): seu nick, classe, raça e tempo
   entram no placar automaticamente e aparecem na tela de vitória.

Sem o Supabase configurado o jogo funciona igual, só que o placar
fica salvo localmente em cada aparelho.

## Aviso honesto

Placar público sem login pode ser fraudado por quem souber mexer
no código do navegador (dá para enviar um tempo falso direto).
Para jogar entre amigos isso é normal e aceitável; se um dia
quiser um placar à prova de trapaça, aí precisa de login e
validação no servidor.
