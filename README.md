# Formatura Cyber Maker 2026

Página da formatura do Cyber Maker (SENAI, Polo Inovale e Prefeitura de Joaçaba), com a capa animada e os 4 jogos dos alunos. É um site estático servido por nginx.

## Estrutura

```
site/
  index.html            capa + seleção de jogos
  img/                  miniaturas dos jogos (960x540)
  logos/                SENAI, Polo Inovale, Prefeitura de Joaçaba
  fonts/                Poppins (servida pelo próprio site)
  jogos/
    cyberkombat/        Vitor Dalvez e Mateus Reina
    vila-vagalume/      Laura e Emilly
    drift-world/        Dhominik e Guilherme
    glow/               Larissa, Nicoly e Loisy
Dockerfile, nginx.conf  imagem para o Coolify
```

Os jogos são cópias dos repositórios da organização [Cyber-Maker-Games](https://github.com/Cyber-Maker-Games), neste commit:

| Pasta | Repositório | Commit de origem |
|---|---|---|
| jogos/cyberkombat | CyberKombat | 46566a9 |
| jogos/vila-vagalume | vila-vagalume | 94baf1d |
| jogos/drift-world | drift-world-1 | 80ffd28 |
| jogos/glow | glow-cuidados-femininos | 9fe49d0 |

Para atualizar um jogo, copie para a pasta dele os arquivos do repositório (menos `.git` e `README.md`).

## Testar no computador

```
docker build -t formatura-cybermaker .
docker run --rm -p 8080:80 formatura-cybermaker
```

Depois abra http://localhost:8080. Sem Docker, `python3 -m http.server 8080 -d site` também funciona.

## Subir no Coolify

1. Suba esta pasta para um repositório no GitHub.
2. No Coolify: New Resource, escolha o repositório e marque Build Pack **Dockerfile**.
3. Porta exposta: **80**.
4. Em Domains, coloque o domínio público e faça o deploy.

## Internet no dia

O site e as logos vêm do servidor, mas alguns jogos carregam bibliotecas de CDNs: Tailwind (jogo do Drift World), ícones (jsDelivr, unpkg) e Google Fonts. Sem internet, esses jogos perdem o visual. Teste o link público no computador do telão antes da cerimônia.
