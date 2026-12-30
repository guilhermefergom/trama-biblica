# Trama Bíblica

Aplicativo em Python para ver e medir padrões na Bíblia: figuras de conexões, rede, estatística do texto,
estilo, gematria e códigos de letras. Interface em português ou inglês, tema claro ou escuro. Funciona sem internet.

## Como rodar

É preciso ter o Python 3.10 ou mais novo.

**No Windows:** dois cliques em `iniciar.bat`. Se faltar alguma biblioteca, ele cria a pasta `.venv` e instala tudo nela
na primeira vez (precisa de internet); depois abre direto. Se algo der errado, a mensagem fica em `trama.log`.

**No terminal do VS Code,** dentro desta pasta:

```
python -m pip install -r requirements.txt
python main.py
```

## O que há em cada página

| Página | Para quê |
|---|---|
| **Conexões** | Oito figuras: arcos, arcos duplos, círculo, feixes, espiral, fluxo AT → NT, matriz e rede. |
| **Padrões matemáticos** | Fibonacci e a proporção 5:3, o número 7, acrósticos, setes de Gênesis 1, simetria do Dilúvio, bênção sacerdotal, Enoque, as sete cartas, idades dos patriarcas, triangulares, Gênesis 1:1, π, e, φ. Começa por um resumo clicável. |
| **Repetições** | Compara dois trechos versículo a versículo (Salmo 108 e os Salmos 57 e 60, projeto e obra do tabernáculo…), lista os capítulos quase iguais e procura ritmo local. |
| **Rede** | Versículos mais conectados, afinidade entre livros, efeito da distância, distribuição de ligações, grupos naturais. |
| **Leis do texto** | Zipf, crescimento do vocabulário, tamanho de palavras e versículos, entropia, DFA, espectro, Benford. |
| **Palavras** | Onde um termo aparece e o que é típico de cada livro. |
| **Estilo** | Mapa, árvore e matriz de semelhança entre os livros. |
| **Números** | Valor dos versículos em hebraico e grego, teste do número 7, códigos de letras (ELS). |
| **Leitor** | Versículo em português, inglês e no original, com suas referências. |

### Conexões: o que dá para combinar

- **O que liga os trechos:** referências cruzadas; frases repetidas; capítulos de vocabulário parecido; uma palavra à sua escolha.
- **Filtros:** quantidade, testamentos, um livro, um par de livros, distância mínima.
- **Acaso:** a opção *Comparar com o acaso* sorteia os destinos e mantém o número de ligações de cada versículo.
- **Cores:** distância, seção de origem ou destino, testamentos, força, cor única; cinco paletas; intensidade, contraste e espessura.
- **Escala e ordem:** proporcional ao texto ou livros iguais; cânon cristão ou Bíblia Hebraica.
- **Mouse:** passar mostra o texto, clicar num livro filtra, a roda amplia os arcos, arrastar move.
- **Exportar:** PNG, PDF ou SVG em Full HD, 4K ou pôster A2 a 300 dpi; ligações em CSV. Em PDF e SVG as letras são
  vetoriais e as curvas entram como imagem de alta resolução.

### Padrões matemáticos: como cada um é testado

- **Proporção 5:3:** 40 objetos e construções com medidas em côvados. O maior lado fica e os outros são sorteados entre
  as medidas do próprio texto (20.000 vezes). A lista, com as referências, está no início de `trama/stats/patterns.py`.
- **Número 7 e famílias:** números escritos por extenso na King James, lidos automaticamente. A palavra *one* inclui usos
  que não são contagem.
- **Alfabeto:** busca em todo o texto hebraico, com 1, 2, 3 ou 8 versículos por letra.
- **Setes de Gênesis 1:** contagens no hebraico, separando as palavras unidas por hífen (*maqaf*).
- **Bênção sacerdotal:** todos os grupos de três versículos seguidos, no mesmo capítulo do Antigo Testamento hebraico,
  em que palavras e letras sobem em passos iguais.
- **Enoque e as sete cartas:** as fórmulas são procuradas no hebraico de Gênesis 5 e no grego de Apocalipse 2 e 3.
- **Evidência (0 a 4):** é uma avaliação, não uma medida. Junta o teste contra o acaso e o risco de a regra ter sido
  escolhida depois de ver os números. Esse risco vale para patriarcas, triangulares, Gênesis 1:1, π e e.

### Repetições: como cada conta é feita

- **Comparar dois trechos:** a semelhança é 2 × (palavras iguais na mesma ordem) ÷ (total de palavras dos dois versículos).
  O método é a maior subsequência comum, o mesmo princípio dos programas que comparam arquivos. Aceita vários capítulos:
  `57, 60` ou `25-31`.
- **Capítulos quase iguais:** frases de quatro palavras que aparecem em no máximo quatro versículos do texto.
- **Ritmo local:** janelas de 48 versículos, autocorrelação da diferença de tamanho (em log) entre versículos vizinhos, ciclos
  de 2 a 12. O limite é o maior valor em 20 sorteios com os versículos embaralhados dentro de cada janela.

## Cuidados ao interpretar

- As referências cruzadas foram reunidas por pessoas. Mostram a tradição de leitura, além da semelhança do texto.
  Já *frases repetidas* e *capítulos parecidos* são calculados direto do texto.
- Das 344.799 referências, ficam de fora 1.166 com votos negativos, 45 de um versículo para ele mesmo e 5 sem
  correspondência na numeração: restam 343.583.
- Hebraico: texto consonantal na leitura *qere*, com 304.879 letras na Torá (a contagem tradicional é 304.805).
  O valor das letras finais é o mesmo das comuns.
- Grego: sem acentos e sem iota subscrito. João 1:1 soma 3.617; com o iota subscrito seriam 3.627.
- Na Bíblia Livre, Salmos 46:3 vem junto com 46:2; por isso aparece vazio no Leitor.

## Dados e licenças

| Dado | Origem | Licença |
|---|---|---|
| Referências cruzadas | OpenBible.info (nov. 2024) | CC BY |
| Bíblia Livre (português) | Projeto Bíblia Livre | CC BY 3.0 BR |
| King James (inglês), Codex de Leningrado (hebraico), Textus Receptus (grego) | domínio público | – |

Arquivos obtidos em github.com/scrollmapper/bible_databases e reunidos por `tools/build_data.py`.
Ao publicar uma figura de referências cruzadas, cite o OpenBible.info (o rodapé da figura exportada já cita).

## O livro

A pasta `livro/` tem os programas que calcularam os números e desenharam as figuras de *Quanto Acaso Cabe na Bíblia?*.
Comece por `livro/LEIA-ME.md`.

## Organização do código

```
iniciar.bat           abre o aplicativo no Windows com dois cliques
main.py               inicia o aplicativo
trama/data.py         textos e referências em vetores numpy
trama/links.py        fontes de ligação, filtros e modelo do acaso
trama/raster.py       motor que desenha centenas de milhares de curvas
trama/figure.py       as oito figuras, rótulos, legenda e realce
trama/stats/          rede, leis do texto, palavras, estilo, números, padrões matemáticos, repetições
trama/ui/             janela e páginas
trama/theme.py        cores e temas
```
