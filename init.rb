require_relative 'display/operacoes_de_tela'
require_relative 'display/menu'
require_relative 'core/cadastrar_produto'
require_relative 'core/listar_produtos'
require_relative 'core/retirar_estoque'

produtos = [
    {
      id: Time.now.to_i,
      nome: "Maçã",
      descricao: "maçã fuji",
      preco: 2.5,
      quantidade: 20
  },
  {
      id: Time.now.to_i,
      nome: "Banana",
      descricao: "banana prata",
      preco: 1.8,
      quantidade: 30
  }
]
iniciar_menu(produtos)
