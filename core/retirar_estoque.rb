require 'terminal-table'

def retirar_estoque(produtos)
  mensagem_amarela('===== Escolha um dos produtos abaixo =====', false, false)

  table = Terminal::Table.new do |t|
    t.headings = %w[ID Nome Quantidade]
    produtos.each do |produto|
      t.add_row [produto[:id], produto[:nome], produto[:descricao], produto[:preco], produto[:quantidade]]
    end
  end

  puts table

  mensagem_azul('Digite o ID do produto: ', false, false)
  id = gets.to_i

  produto = produtos.find { |p| p[:id] == id }
  unless produto
    mensagem_vermelha("Produto do ID (#{id}) não encontrado\n", false, false)
    mensagem_amarela('Deseja digitar o número novamente? (S/N)', false, false)
    resposta = gets.chomp.upcase
    return unless resposta == 'S'

    limpar_tela
    retirar_estoque(produtos)
  end

  limpar_tela
  mensagem_azul("Digite a quantidade a ser retirada do produto #{verde(produto[:nome])}: ", false, false)
  mensagem_amarela("Quantidade atual #{amarelo(produto[:quantidade])}", false, false)
  quantidade_retirada = gets.to_i
  produto[:quantidade] -= quantidade_retirada
  mensagem_verde("Retirada realizada com sucesso!")
  listar_produtos(produtos)
end
