# 💾 ARA 5784 · Curador · Formatos Digitais Duradouros

[![CI](https://github.com/allyxzs/ara5784/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5784/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5784/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5784/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5784/)

## Sobre
Agent local-first e trilíngue para **Formatos Digitais Duradouros** no papel de **Curador**. Explore tradições, etiqueta e ideias econômicas.

- 💾 Metas de formatos digitais duradouros
- 💾 Kit de formatos digitais duradouros
- 💾 Calendário de formatos digitais duradouros
- 💾 Favoritos de formatos digitais duradouros

## Print
![ARA 5784 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5784 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: guarde os originais e respeite privacidade e direitos sobre acervos de família.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5784.cr` with specs in `spec/ara5784_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
