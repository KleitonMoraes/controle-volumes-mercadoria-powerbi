// Consulta Power Query — Controle de Volumes de Mercadoria
// Troque o caminho abaixo pelo local do arquivo no teu PC ou OneDrive
let
    Fonte = Excel.Workbook(File.Contents("C:\Users\Kleiton\Documentos\Controle_Volumes_Mercadoria_PowerBI.xlsx"), null, true),
    Tabela = Fonte{[Name="Lancamentos"]}[Data],
    Tipos = Table.TransformColumnTypes(Tabela, {
        {"ID", Int64.Type}, {"Data", type date}, {"Tipo_Movimentacao", type text},
        {"Documento_NF_CTe", type text}, {"Fornecedor_Cliente", type text},
        {"Categoria", type text}, {"Produto_SKU", type text}, {"Descricao_Produto", type text},
        {"Unidade", type text}, {"Quantidade_Volumes", Int64.Type}, {"Peso_Kg", type number},
        {"Valor_Unitario", Currency.Type}, {"Valor_Total", Currency.Type},
        {"Status", type text}, {"Local_Armazem", type text}, {"Responsavel", type text},
        {"Observacoes", type text}}),
    SemBrancos = Table.SelectRows(Tipos, each [Data] <> null and [Quantidade_Volumes] <> null),
    TextoLimpo = Table.TransformColumns(SemBrancos, {
        {"Tipo_Movimentacao", Text.Trim, type text}, {"Categoria", Text.Trim, type text},
        {"Status", Text.Trim, type text}})
in
    TextoLimpo
