# Controle de Volumes de Mercadoria — Excel + Power BI

Projeto de portfólio em análise de dados e logística: planilha de controle de volumes de mercadoria em **Excel**, preparada para alimentar um relatório em **Power BI**.

## Fluxo do projeto (Excel + Power BI juntos)

1. **Lançamentos no Excel** — entradas, saídas e avarias são registradas na tabela de lançamentos.
2. **Dashboard no Excel** — cartões e gráficos resumem a operação a partir dos lançamentos.
3. **Relatório no Power BI** — a mesma tabela de lançamentos é importada no Power BI, onde as **medidas DAX** calculam os indicadores e alimentam os visuais.

## Destaques do dashboard

- 📦 **Cartões de indicadores**: total de volumes, entradas, saídas, saldo e avarias.
- 📊 **Gráfico de colunas**: volumes por categoria.
- 📈 **Gráfico de linhas**: entradas x saídas por mês.
- 🗂️ **Tabela por status**: volumes agrupados por status da mercadoria.

## Abas da planilha

- **Dashboard** — cartões de total, entradas, saídas, saldo e avarias, gráfico de colunas de volumes por categoria, gráfico de linhas de entradas x saídas por mês e tabela por status.
- **Lançamentos** — tabela estruturada de movimentações (data, categoria, tipo de movimentação, volumes e status), pronta para ser importada no Power BI.
- **Apoio/Cadastros** — listas e parâmetros usados na validação dos lançamentos (categorias, tipos e status).

## Principais indicadores

| Indicador | Descrição |
|---|---|
| Total de volumes | Soma de todos os volumes movimentados |
| Entradas | Volumes recebidos no período |
| Saídas | Volumes expedidos no período |
| Saldo | Entradas − saídas |
| Avarias | Volumes avariados no período |
| % de avarias | Avarias ÷ entradas |

## Como importar no Power BI

1. Abra o **Power BI Desktop** e clique em **Obter dados → Pasta de trabalho do Excel**.
2. Selecione o arquivo `Controle_Volumes_Mercadoria_PowerBI.xlsx`.
3. No Navegador, marque a **tabela de lançamentos** e clique em **Transformar dados** para conferir tipos (data, texto e número).
4. Clique em **Fechar e aplicar**.
5. Crie as medidas DAX abaixo e monte os visuais: cartões (total, entradas, saídas, saldo, avarias), colunas por categoria, linhas de entradas x saídas por mês e tabela por status.

## Medidas DAX

```dax
Total Volumes = SUM(Lancamentos[Volumes])

Entradas =
CALCULATE([Total Volumes], Lancamentos[Tipo] = "Entrada")

Saidas =
CALCULATE([Total Volumes], Lancamentos[Tipo] = "Saída")

Saldo = [Entradas] - [Saidas]

Avarias =
CALCULATE([Total Volumes], Lancamentos[Status] = "Avariado")

% Avarias = DIVIDE([Avarias], [Entradas])
```

> Ajuste os nomes de tabela e colunas (`Lancamentos`, `Volumes`, `Tipo`, `Status`) conforme os cabeçalhos da sua tabela de lançamentos.

## Autor

**Kleiton Almeida Moraes** — análise de dados e logística.
São José dos Pinhais / Curitiba — PR e remoto.

## Novidades da versão atualizada (v3)

A planilha `Controle_Volumes_Mercadoria_PowerBI_v3.xlsx` traz duas abas novas:

### 🖱️ Aba Interativo — painel interativo com filtros clicáveis

- Painel interativo no Excel com filtros clicáveis por **categoria, tipo, status e local**.
- Ao clicar em uma categoria, tipo, status ou local, os **cartões de indicadores e os gráficos mudam na hora**, mostrando só o recorte selecionado.
- Permite explorar entradas, saídas, saldo e avarias por recorte sem precisar mexer na tabela de lançamentos.

### ⚙️ Aba Automacao — automação Excel + Power BI

- Roteiro de automação do fluxo Excel + Power BI: a tabela de lançamentos do Excel alimenta o relatório do Power BI sem retrabalho manual.
- **Power Query** para tratar e padronizar os dados na importação (consulta disponível em `Consulta_PowerQuery.pq`).
- **Medidas DAX** para os indicadores (arquivo `Medidas_DAX.txt`).
- **Atualização agendada** no Power BI Service para o relatório refletir os lançamentos mais recentes automaticamente.

## Arquivos do repositório

| Arquivo | Descrição |
|---|---|
| `Controle_Volumes_Mercadoria_PowerBI_v3.xlsx` | Planilha atualizada, com as abas Interativo e Automacao |
| `Consulta_PowerQuery.pq` | Consulta Power Query do projeto |
| `Medidas_DAX.txt` | Medidas DAX do projeto |
