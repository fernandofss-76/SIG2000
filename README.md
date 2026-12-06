Delphi Rio – só componentes nativos

Firebird: Firebird-2.5.9.27139-0_Win32

O arquivo do banco de dados, deve ser “BANCO.FDB” e deve estar no mesmo diretório do Executável “Sig.exe”;

	Sig.exe
	BANCO.FDB
Alterei o projeto para salvar o “Sig.exe” no mesmo local tanto em Dedug ou Release;

Dentro da pasta Arquivos existem os arquivos utilizados no banco e uma cópia inicial do mesmo (já com a carga inicial);

	01_estrutura.sql
	02_carga_inicial.sql
	BANCO_inicial.FDB
	delete pedido 3 produto 157.sql
	delete pedido 4 cliente 4.sql


SALDO

1.	Dentro função CarregaProdutosVenda existe o MemTablePedido que reúne todos os pedidos, para somar as quantidades dos mesmos produtos em mais de um item utilizei o MemTableResumoPedido para totalizar as qtde dos produto, na sequencia valido a quantidade disponível com a função SaldoDisponivelProduto;
2.	Na função GravaPedido, criei uma transaction local para controlar o commit e o possível rollback e para garantir a atualização dos dados, a função AtualizarReserva utiliza a mesma transaction para atualizar a Reserva, e existe a função Reconectar para garantir os commits;
3.	Na function GravaMovimentacaoEstoque trabalhei da mesma forma que na GravaPedido, só criando a função AtualizarFisico para atualizar as qtde física, também utilizando a mesma transaction;
	
PEDIDOS
1.	Dentro da função ProcessarPedido, no ínicio do processamento criei uma função que valida se o pedido já existe no banco “ExistePedidoPortal”

FALHAS E CONCORRÊNCIAS
1.	Para simular os itens CA08, C09 criei um tela que permite forçar os erros de acesso ao site https://dummyjson.com; 
Montei para simular os erros 401, 404, 503
2. Para simular o CA10a excluí o produto portal 157 e importei o pedido 3
(Arquivos\delete pedido 3 produto 157.sql);
3. Para simular o CA10c, CA10d, CA10e, CA10f excluí o cliente portal 4 e importei o pedido 4;
(Arquivos\delete pedido 4 cliente 4.sql);
