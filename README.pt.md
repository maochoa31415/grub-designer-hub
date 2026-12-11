<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/logo-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/logo-light.png">
  <img alt="Logo do Grub Designer" src="assets/logo-dark.png" width="96">
</picture>

# Grub Designer

**Estúdio visual de desktop gratuito para criar, emular 1:1 e exportar temas gráficos do GNU GRUB 2.**

[English](README.md) · [Español](README.es.md) · **Português**

[![Última Release](https://img.shields.io/github/v/release/maochoa31415/grub-designer-hub?style=flat-square&label=Release&color=10b981)](https://github.com/maochoa31415/grub-designer-hub/releases/latest)
[![Plataformas](https://img.shields.io/badge/Plataformas-Linux%20%7C%20Windows%20%7C%20macOS-3b82f6?style=flat-square)](#download-e-instalação)
[![Licença](https://img.shields.io/badge/Licen%C3%A7a-Freeware-6366f1?style=flat-square)](LICENSE)
[![Website](https://img.shields.io/badge/Web-grubdesigner.dev-0f172a?style=flat-square)](https://grubdesigner.dev/pt)
[![Buy Me a Coffee](https://img.shields.io/badge/Apoiar-Buy%20Me%20a%20Coffee-ffdd00?style=flat-square&logo=buy-me-a-coffee&logoColor=000000)](https://www.buymeacoffee.com/maochoa3141)

</div>

---

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/demo-dark.gif">
    <source media="(prefers-color-scheme: light)" srcset="assets/demo-light.gif">
    <img alt="Demo do Grub Designer" src="assets/demo-dark.gif" width="100%">
  </picture>
</p>

<details>
<summary><strong>Ver capturas da interface em alta resolução (Escuro e Claro)</strong></summary>

<br>

**Tema Escuro (Studio Dark)**
![Prévia do Grub Designer no modo escuro](assets/preview-dark.png)

**Tema Claro (Studio Light)**
![Prévia do Grub Designer no modo claro](assets/preview-light.png)

</details>

---

## Principais Recursos

- **Canvas Visual Interativo:** Crie, redimensione e alinhe widgets do GRUB 2 (`boot_menu`, `label`, `image`, `progress_bar`, `circular_progress`) com guias inteligentes, zoom/pan, gerenciamento de camadas e histórico completo de Desfazer/Refazer.
- **Emulador 1:1 do GRUB 2:** Navegue pelo menu de inicialização com o teclado e simule a contagem regressiva diretamente no app antes de alterar seu sistema.
- **Compilador de `theme.txt` em Tempo Real:** Edite propriedades em um inspetor dinâmico com geração instantânea de `theme.txt` e validação de IDs de componentes.
- **Caixas 9-Slice e Recursos Gráficos:** Crie molduras 9-slice escaláveis (`_nw` até `_se`) e exporte imagens PNG RGBA compatíveis com o GRUB 2.
- **Conversor Integrado de Fontes `.pf2`:** Converta fontes `.ttf` / `.otf` para fontes bitmap `.pf2` do GRUB 2 localmente via FreeType WASM.
- **Exportação em ZIP Pronta para Instalar:** Empacote `theme.txt`, fontes e imagens em um clique para copiar em `/boot/grub/themes/`.
- **100% Local e Privado:** Funciona totalmente offline, sem telemetria, com temas Claro/Escuro e interface em Português, Inglês e Espanhol.

---

## Download e Instalação

Baixe os binários oficiais em [**GitHub Releases (`v0.1.2`)**](https://github.com/maochoa31415/grub-designer-hub/releases/latest).

| Plataforma | Pacote | Arquitetura | Checksums |
| :--- | :--- | :--- | :--- |
| **Linux** | `Snap Store` / `Grub Designer-0.1.2.AppImage` / `grub-designer_0.1.2_amd64.deb` | `x86_64` | [SHA256SUMS.txt](releases/v0.1.2/SHA256SUMS.txt) |
| **Windows** | `Grub Designer Setup 0.1.2.exe` (Instalador) / `Grub Designer 0.1.2.exe` (Portátil) | `x64` | [SHA256SUMS.txt](releases/v0.1.2/SHA256SUMS.txt) |
| **macOS** | `Grub Designer-0.1.2-mac.zip` | `x64` | [SHA256SUMS.txt](releases/v0.1.2/SHA256SUMS.txt) |

### Linux

**Snap Store (Ubuntu / distros com Snap):**
```bash
sudo snap install grub-designer
grub-designer
```

Também disponível na [Snap Store](https://snapcraft.io/grub-designer). Para desinstalar: `sudo snap remove grub-designer`.

**AppImage (Universal):**
```bash
chmod +x "Grub Designer-0.1.2.AppImage"
./"Grub Designer-0.1.2.AppImage"
```

**Debian / Ubuntu (`.deb`):**
```bash
sudo apt install ./grub-designer_0.1.2_amd64.deb
grub-designer
```

Para desinstalar o pacote `.deb`:
```bash
sudo apt remove --purge grub-designer
```

### Windows

- **Instalador:** Execute `Grub Designer Setup 0.1.2.exe` para instalar com atalhos no Menu Iniciar e desinstalador.
- **Portátil:** Execute `Grub Designer 0.1.2.exe` diretamente sem instalação.

> **Nota:** Como esta versão ainda não possui certificado EV comercial, o Windows SmartScreen pode exibir um aviso na primeira execução. Verifique o checksum SHA-256 e clique em **Mais informações → Executar assim mesmo**.

### macOS

1. Extraia `Grub Designer-0.1.2-mac.zip`.
2. Mova `Grub Designer.app` para `/Applications`.

> **Nota:** Como esta compilação ainda não é notarizada pela Apple, clique com o botão direito em `Grub Designer.app` e selecione **Abrir**, ou execute:
> ```bash
> xattr -cr "/Applications/Grub Designer.app"
> ```

### Verificar Checksums

```bash
# Linux
sha256sum -c SHA256SUMS.txt --ignore-missing

# macOS
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

```powershell
# Windows (PowerShell)
Get-FileHash "Grub Designer Setup 0.1.2.exe" -Algorithm SHA256
```

---

## Documentação e Comunidade

- **Site e Documentação:** [grubdesigner.dev/pt](https://grubdesigner.dev/pt)
- **Reportar um Bug:** [Abrir relato de bug](https://github.com/maochoa31415/grub-designer-hub/issues/new?template=bug_report.yml)
- **Sugerir um Recurso:** [Abrir sugestão de recurso](https://github.com/maochoa31415/grub-designer-hub/issues/new?template=feature_request.yml)
- **Histórico de Alterações:** [CHANGELOG.md](CHANGELOG.md)
- **Política de Segurança:** [SECURITY.md](SECURITY.md)

---

## Apoie o Projeto

O Grub Designer é **gratuito para baixar e usar**. Se ele economiza seu tempo ou ajuda a criar o tema de boot ideal, considere apoiar o desenvolvimento contínuo:

<a href="https://www.buymeacoffee.com/maochoa3141">
  <img src="https://img.shields.io/badge/Buy%20Me%20a%20Coffee-Apoiar%20Grub%20Designer-ffdd00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=000000" alt="Buy Me a Coffee">
</a>

---

## Licença e Aviso Legal

O Grub Designer é distribuído como software gratuito de código fechado sob os termos de [LICENSE](LICENSE). Todos os temas e recursos do GRUB 2 que você criar ou exportar com o Grub Designer são **100% de sua propriedade**.

> GNU GRUB is a project and trademark of the Free Software Foundation (FSF). Grub Designer is not affiliated with FSF.
