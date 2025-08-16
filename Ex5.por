programa {

  cadeia lista[100]
  inteiro quantidade = 0

  funcao inicio() {
    
    inteiro opcao

    faca{
      escreva("MENU LISTA DE COMPRAS\n")
      escreva("Escolha uma opção:\n")
      escreva("1 - inserir item na lista\n")
      escreva("2 - Ver lista completa\n")
      escreva("3 - Sair\n")
      leia(opcao)
      limpa()

      escolha(opcao){
        caso 1: 
        inserirItem()
        pare
        caso 2: 
        escreva("\n") mostrarLista()
        pare
        caso 3:
        escreva("Lista fechada!\n")
        pare
        caso contrario:
        escreva("Opção inválida!\n")
        limpa()
      }
    } enquanto(opcao != 3)
  }

  funcao inserirItem(){
    se(quantidade < 100){
      escreva("Digite o item: ")
      leia(lista[quantidade])
      quantidade++
      limpa()
      escreva("Item adicionado com sucesso!!\n\n")
    } senao{
      escreva("A lista está cheia\n")
    }
  }
  funcao mostrarLista(){
    escreva("Itens da lista de compras: \n")
    se(quantidade == 0){
      escreva("Você não tem nada na sua lista de compras\n")
    } senao{
      para(inteiro i = 0; i < quantidade; i++){
        escreva((i+1), " - ", lista[i], "\n\n")
      }
    }
  }
}
