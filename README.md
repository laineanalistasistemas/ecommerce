# Descrição do Projeto Lógico

Este projeto tem como objetivo modelar um banco de dados para um sistema de e-commerce, refinando um modelo pré-existente para atender a requisitos específicos de negócios. O foco é na criação de um esquema lógico que suporte as operações essenciais de clientes, pagamentos, entregas e a relação com fornecedores.

## Cenário e Refinamentos

O modelo lógico foi adaptado para contemplar os seguintes pontos:

* **Cliente PJ e PF:** Uma entidade `Cliente` foi criada com a capacidade de se identificar como Pessoa Jurídica (PJ) ou Pessoa Física (PF), mas não ambos simultaneamente. Isso pode ser implementado com campos booleanos ou uma coluna que indique o tipo de cliente, ou através de uma entidade filha para informações específicas de cada tipo, com uma chave estrangeira na tabela `Cliente`.
* **Pagamento:** A entidade `Pagamento` foi refinada para permitir que um cliente tenha múltiplos métodos de pagamento cadastrados. Uma relação um-para-muitos entre `Cliente` e `Pagamento` (ou um método de pagamento associado a uma compra específica) foi estabelecida.
* **Entrega:** A entidade `Entrega` agora inclui campos para `Status` (ex: "Pendente", "Enviado", "Entregue") e `CodigoRastreio` para facilitar o acompanhamento do pedido pelo cliente e a gestão logística.
* **Fornecedores e Produtos:** Foi estabelecida uma relação para rastrear a ligação entre `Fornecedores`, `Produtos` e os `Estoques` desses produtos, refletindo a origem dos itens.

## Perguntas e Análises SQL (Exemplos)

O esquema lógico foi projetado para responder perguntas de negócio como:

* **Análise de Pedidos:** "Quantos pedidos foram feitos por cada cliente?" (Utilizando `COUNT()` e `GROUP BY` nas tabelas de `Pedido` e `Cliente`).
* **Fornecedores Duplos:** "Algum vendedor também é fornecedor?" (Verificando a sobreposição de entidades `Vendedor` e `Fornecedor`).
* **Gestão de Estoque:** "Qual a relação de produtos e seus estoques, agrupados por fornecedor?" (Fazendo a junção de `Produto`, `Estoque` e `Fornecedor`).
* **Visibilidade de Fornecedores:** "Qual a relação de nomes dos fornecedores e nomes dos produtos?" (Juntando as tabelas `Fornecedor` e `Produto`).

## Esquema Lógico (Descrição)

**Entidades Principais:** Cliente, Pedido, Produto, Fornecedor, Pagamento, Entrega, Estoque.

**Relacionamentos:**
- 1:N (Cliente para Pedido)
- 1:N (Cliente para Pagamento)
- 1:1 (Pedido para Entrega)
- N:M (Produto para Fornecedor - com tabela de junção Estoque)

### Exemplo de Estrutura das Entidades

**Cliente**
- id_cliente (PK)
- nome
- email
- tipo_cliente (PF ou PJ)
- cpf (se PF)
- cnpj (se PJ)
- data_cadastro

**Pedido**
- id_pedido (PK)
- id_cliente (FK)
- data_pedido
- status_pedido
- valor_total

**Produto**
- id_produto (PK)
- nome_produto
- descricao
- preco
- categoria

**Fornecedor**
- id_fornecedor (PK)
- nome_fornecedor
- contato

**Pagamento**
- id_pagamento (PK)
- id_cliente (FK)
- tipo_pagamento (cartão, boleto, pix, etc)
- dados_pagamento
- ativo (booleano)

**Entrega**
- id_entrega (PK)
- id_pedido (FK)
- status_entrega (Pendente, Enviado, Entregue)
- codigo_rastreio
- data_envio
- data_entrega

**Estoque**
- id_estoque (PK)
- id_produto (FK)
- id_fornecedor (FK)
- quantidade

---

Este projeto foi desenvolvido para ser avaliado como parte de um desafio de modelagem de banco de dados para e-commerce. Sinta-se à vontade para clonar, adaptar e evoluir este modelo em seu portfólio!