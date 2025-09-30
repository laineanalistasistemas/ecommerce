


<p align="center">
		<img src=".github/banner_ecommerce.svg" alt="Banner E-commerce" width="600"/>
</p>

# 🛒 Projeto Lógico de E-commerce

Bem-vindo ao desafio de modelagem de banco de dados para um sistema de e-commerce! Este projeto foi desenvolvido por **Regilaine Souza da Silva** para demonstrar boas práticas de modelagem lógica, contemplando cenários reais do mercado digital.

---

## ✨ Cenário e Refinamentos

🔹 **Cliente PJ e PF:** Uma conta pode ser Pessoa Jurídica (PJ) ou Pessoa Física (PF), mas nunca ambos ao mesmo tempo.

🔹 **Pagamento:** O cliente pode cadastrar múltiplos métodos de pagamento.

🔹 **Entrega:** Cada pedido possui status (Pendente, Enviado, Entregue) e código de rastreio para acompanhamento.

🔹 **Fornecedores e Produtos:** Relação clara entre fornecedores, produtos e estoques, permitindo rastreabilidade da origem dos itens.

---

## 📊 Perguntas de Negócio & SQL

Exemplos de perguntas que podem ser respondidas com este modelo:

• **Quantos pedidos foram feitos por cada cliente?**
• **Algum vendedor também é fornecedor?**
• **Relação de produtos, fornecedores e estoques?**
• **Relação de nomes dos fornecedores e nomes dos produtos?**

---


## 🗂️ Esquema Lógico

<p align="center">
		<img src=".github/der_ecommerce.svg" alt="Diagrama Entidade-Relacionamento E-commerce" width="700"/>
</p>

<details>

<details>
	<summary><strong>Entidades Principais</strong></summary>
  
	• <strong>Cliente</strong> (PJ ou PF)
	• <strong>Pedido</strong>
	• <strong>Produto</strong>
	• <strong>Fornecedor</strong>
	• <strong>Pagamento</strong>
	• <strong>Entrega</strong>
	• <strong>Estoque</strong>
</details>

<details>
	<summary><strong>Relacionamentos</strong></summary>
  
	• 1:N (Cliente para Pedido)
	• 1:N (Cliente para Pagamento)
	• 1:1 (Pedido para Entrega)
	• N:M (Produto para Fornecedor - via Estoque)
</details>

---

## 📝 Exemplo de Estrutura das Entidades

```sql
-- Cliente
id_cliente (PK)
nome
email
tipo_cliente (PF ou PJ)
cpf (se PF)
cnpj (se PJ)
data_cadastro

-- Pedido
id_pedido (PK)
id_cliente (FK)
data_pedido
status_pedido
valor_total

-- Produto
id_produto (PK)
nome_produto
descricao
preco
categoria

-- Fornecedor
id_fornecedor (PK)
nome_fornecedor
contato

-- Pagamento
id_pagamento (PK)
id_cliente (FK)
tipo_pagamento (cartão, boleto, pix, etc)
dados_pagamento
ativo (booleano)

-- Entrega
id_entrega (PK)
id_pedido (FK)
status_entrega (Pendente, Enviado, Entregue)
codigo_rastreio
data_envio
data_entrega

-- Estoque
id_estoque (PK)
id_produto (FK)
id_fornecedor (FK)
quantidade
```

---


---

## �️ Como visualizar e editar o diagrama

O diagrama acima foi gerado com a ferramenta gratuita [dbdiagram.io](https://dbdiagram.io). Você pode editar, exportar ou criar novos diagramas facilmente!

Se quiser gerar seu próprio DER, copie o modelo abaixo para o dbdiagram.io:

```dbml
Table Cliente {
	id_cliente int [pk]
	nome varchar
	email varchar
	tipo_cliente varchar
	cpf varchar
	cnpj varchar
	data_cadastro date
}

Table Pedido {
	id_pedido int [pk]
	id_cliente int [ref: > Cliente.id_cliente]
	data_pedido date
	status_pedido varchar
	valor_total numeric
}

Table Produto {
	id_produto int [pk]
	nome_produto varchar
	descricao text
	preco numeric
	categoria varchar
}

Table Fornecedor {
	id_fornecedor int [pk]
	nome_fornecedor varchar
	contato varchar
}

Table Estoque {
	id_estoque int [pk]
	id_produto int [ref: > Produto.id_produto]
	id_fornecedor int [ref: > Fornecedor.id_fornecedor]
	quantidade int
}

Table Pagamento {
	id_pagamento int [pk]
	id_cliente int [ref: > Cliente.id_cliente]
	tipo_pagamento varchar
	dados_pagamento varchar
	ativo boolean
}

Table Entrega {
	id_entrega int [pk]
	id_pedido int [ref: > Pedido.id_pedido]
	status_entrega varchar
	codigo_rastreio varchar
	data_envio date
	data_entrega date
}
```

---

1. Clone o repositório:
	 ```bash
	 git clone https://github.com/laineanalistasistemas/ecommerce.git
	 ```
2. Utilize o arquivo `esquema_logico.sql` para criar as tabelas em seu banco de dados favorito (PostgreSQL recomendado).
3. Adapte, evolua e compartilhe este modelo em seu portfólio!

---


<p align="center">
	<b>Desenvolvido para o desafio de modelagem de banco de dados de e-commerce</b><br>
	<em>Por: Regilaine Souza da Silva</em>
</p>