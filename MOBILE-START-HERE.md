# FNF Mobile — primeiros passos (Windows)

Este repositório é uma adaptação comunitária **não oficial** do código-fonte de Friday Night Funkin'. O Android será distribuído como APK e o iPhone usará uma PWA (Adicionar à Tela de Início no Safari).

## Importante: o ZIP original está incompleto para compilar

O ZIP enviado contém o código-fonte, mas as pastas `assets/` e `art/` estão vazias. Elas são submódulos Git (`.gitmodules`) e não vieram dentro do ZIP. O guia oficial de compilação também alerta que os assets têm licença própria e podem ser proprietários. Portanto, não publique nem distribua arquivos de arte, músicas ou outros assets sem ter autorização/licença para isso.

**Não envie este ZIP diretamente como repositório final se você precisa compilar o jogo.** Um ZIP de código-fonte não preserva os registros Git (gitlinks) que apontam para os submódulos. Para manter esses registros, faça assim:

1. Instale o Git para Windows.
2. Abra o Prompt de Comando na pasta em que quer guardar o projeto.
3. Clone a revisão original correspondente ao ZIP, preservando os submódulos:

```bat
git clone https://github.com/FunkinCrew/funkin.git FNF-Mobile
cd FNF-Mobile
git checkout 94ee0f2a9386d80e445be39ee2ed4b4a630cfbac
git switch -c main
git submodule update --init --recursive
```

4. Extraia este ZIP em outra pasta e copie os arquivos modificados/adicionados para dentro de `FNF-Mobile`, substituindo os arquivos correspondentes. **Não copie a pasta `.git`** e não apague os metadados Git dos submódulos do clone.
5. Depois, crie seu repositório vazio no GitHub, adicione-o como remoto e envie o projeto:

```bat
git remote rename origin upstream
git remote add origin https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git
git add .
git commit -m "Prepare FNF Mobile starter"
git push -u origin main
```

Se os submódulos exigirem acesso privado, você precisará de uma conta autorizada. Se não tiver acesso/licença aos assets, não distribua builds que incluam esses arquivos. Não tente contornar permissões.

## 1. Preparar ferramentas no Windows

Siga `docs/COMPILING.md` para instalar Haxe, Git, HMM, dependências Haxe e Visual Studio Build Tools. Para Android, siga também `docs/COMPILING_MOBILE.md`, que especifica JDK 17, Android command-line tools, Build Tools 35.0.0, NDK 29.0.13113456 e as plataformas Android 29 e 35.

Depois de instalar as dependências e inicializar os submódulos, abra o Prompt de Comando na pasta do projeto e execute:

```bat
haxelib run lime build windows -release
```

Confirme que o jogo compila para Windows antes de tentar os alvos móveis.

## 2. Gerar APK Android

Configure Android SDK/NDK e JDK conforme `docs/COMPILING_MOBILE.md`. Depois execute:

```bat
scripts\build-android.bat
```

O resultado deve aparecer em `export\release\android\bin\`. Verifique o nome exato do APK nessa pasta. A compilação não foi executada nesta preparação: depende das ferramentas Android e dos submódulos completos.

## 3. Gerar a versão web para iPhone/Android

Execute:

```bat
scripts\build-web.bat
```

O script compila HTML5 e copia a saída para `pwa\game\`. A pasta `pwa/` contém o manifesto, ícones, service worker e uma página que abre o jogo compilado.

## 4. Publicar a PWA no GitHub Pages

1. Envie o projeto para um repositório seu no GitHub.
2. Garanta que a pasta `pwa/game/` contenha a compilação HTML5 antes de publicar.
3. Em **Settings → Pages**, escolha **GitHub Actions** como fonte de publicação.
4. Envie um commit para a branch `main` (ou execute manualmente o workflow `Publish FNF Mobile PWA`).
5. Aguarde a ação terminar e abra o endereço do GitHub Pages no Safari do iPhone.
6. No Safari, toque em **Compartilhar → Adicionar à Tela de Início**.

A PWA precisa estar publicada em HTTPS. O iPhone não instala um APK; ele adiciona o site como um app web à tela inicial. A compatibilidade de áudio, tela cheia e controles deve ser testada no aparelho real.

## 5. Identidade do aplicativo

Em `project.hxp`, o pacote Android foi alterado para `com.community.fnfmobile`. Antes de publicar, troque por um identificador exclusivo seu (formato de domínio invertido, sem espaços), pois identificadores podem colidir.

## Licenças e créditos

- O código-fonte deste projeto indica licença Apache 2.0; mantenha os avisos e créditos exigidos.
- Os diretórios `assets/` e `art/` são submódulos separados e têm termos próprios. Consulte a licença do repositório de assets antes de distribuir qualquer build.
- Friday Night Funkin' e seu logotipo são marcas dos respectivos titulares. Este projeto não é oficial nem afiliado à equipe original.
- Não remova créditos do jogo nem apresente esta adaptação como lançamento oficial.

## O que esta preparação ainda não faz

- Não inclui APK compilado.
- Não inclui o conteúdo de `assets/` e `art/` ausentes do ZIP.
- Não garante que o jogo inteiro funcione no navegador iOS: é necessário compilar HTML5 e testar a jogabilidade no Safari.
- Não altera nem cria novos controles de toque dentro do jogo; isso exige desenvolvimento e testes adicionais no código do jogo.
