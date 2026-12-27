# 🎲 ARA 5422 · Cronista · Jogos em Família

[![CI](https://github.com/allyxzs/ara5422/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5422/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5422/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5422/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5422/)

## Sobre
Agent local-first e trilíngue para **Jogos em Família** no papel de **Cronista**. Conduza o dia: roteiro, boas-vindas e plano B.

- 🎲 Fundamentos de jogos em família
- 🎲 Plano semanal de jogos em família
- 🎲 Checklist de jogos em família
- 🎲 Notas de jogos em família

## Print
![ARA 5422 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5422 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Nenhum dado de crianças sai deste aparelho; conteúdo educativo seguindo segurança infantil.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5422.cr` with specs in `spec/ara5422_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
