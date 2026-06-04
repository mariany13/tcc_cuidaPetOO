import 'dart:io';

class Item {
  String nome;
  int codigo;
  double preco;

  Item(this.codigo, this.nome, this.preco);
}

class Carrinho {
  List<Item> itens = [];

  void adicionarItem(Item item) {
    if (itens.length >= 3) {
      print("\nCarrinho cheio.");
      return;
    }

    itens.add(item);
    print("${item.nome} adicionado ao carrinho.");
  }

  void listarItens() {
    print("\n--- CARRINHO DE COMPRAS ---");

    if (itens.isEmpty) {
      print("Carrinho vazio.");
      return;
    }

    for (var item in itens) {
      print("${item.nome} - R\$ ${item.preco.toStringAsFixed(2)}");
    }
  }

  double calcularTotal() {
    double total = 0;

    for (var item in itens) {
      total += item.preco;
    }

    return total;
  }

  void limpar() {
    itens.clear();
  }
}

class Venda {
  int totalVendas = 0;
  double valorTotalVendas = 0;

  void registrarVenda(double valor) {
    totalVendas++;
    valorTotalVendas += valor;
  }

  void exibirRelatorio() {
    print("\nEncerrando sistema...");
    print("Quantidade de vendas: $totalVendas");
    print(
      "Valor total das vendas: R\$ ${valorTotalVendas.toStringAsFixed(2)}",
    );
  }
}

class Pagamento {
  static double aplicarDesconto(double valor, String formaPagamento) {
    if (formaPagamento.toUpperCase() == "D") {
      return valor * 0.9;
    }

    return valor;
  }
}

class CuidaPet {
  final Venda venda = Venda();

  final List<Item> produtos = [
    Item(101, "Ração Royal Canin", 290.00),
    Item(102, "Ração Royal Canin para Gatos", 492.00),
    Item(103, "Bifinho Keldog", 23.92),
    Item(104, "Fraldas Descartáveis", 38.61),
  ];

  final List<Item> servicos = [
    Item(201, "Banho e Tosa", 55.99),
    Item(202, "Tosa Higiênica", 12.99),
    Item(203, "Hidratação dos Pelos", 20.99),
  ];

  void iniciar() {
    while (true) {
      print("\nBem-vindo ao autoatendimento CuidaPet");
      print("Digite seu nome:");

      String nome = stdin.readLineSync()!;

      if (nome == "cuidapetrestrito") {
        areaRestrita();
        continue;
      }

      Carrinho carrinho = Carrinho();

      while (true) {
        int opcao = menuPrincipal();

        switch (opcao) {
          case 0:
            venda.exibirRelatorio();
            return;

          case 1:
            menuProdutos(carrinho);
            break;

          case 2:
            menuServicos(carrinho);
            break;

          case 3:
            carrinho.listarItens();
            break;

          case 4:
            finalizarCompra(carrinho);
            break;

          default:
            print("Opção inválida.");
        }
      }
    }
  }

  int menuPrincipal() {
    print("\n------- MENU -------");
    print("1 - Ver promoções");
    print("2 - Solicitar serviço");
    print("3 - Listar carrinho");
    print("4 - Finalizar compra");
    print("0 - Sair");

    return int.parse(stdin.readLineSync()!);
  }

  void menuProdutos(Carrinho carrinho) {
    print("\n--- PRODUTOS ---");

    for (var produto in produtos) {
      print(
        "${produto.codigo} - ${produto.nome} - R\$ ${produto.preco.toStringAsFixed(2)}",
      );
    }

    print("Digite o código do produto:");

    int codigo = int.parse(stdin.readLineSync()!);

    try {
      Item produto =
          produtos.firstWhere((produto) => produto.codigo == codigo);

      carrinho.adicionarItem(produto);
    } catch (_) {
      print("Código inválido.");
    }
  }

  void menuServicos(Carrinho carrinho) {
    print("\n--- SERVIÇOS ---");

    for (var servico in servicos) {
      print(
        "${servico.codigo} - ${servico.nome} - R\$ ${servico.preco.toStringAsFixed(2)}",
      );
    }

    print("Digite o código do serviço:");

    int codigo = int.parse(stdin.readLineSync()!);

    try {
      Item servico =
          servicos.firstWhere((servico) => servico.codigo == codigo);

      carrinho.adicionarItem(servico);
    } catch (_) {
      print("Código inválido.");
    }
  }

  void finalizarCompra(Carrinho carrinho) {
    if (carrinho.itens.isEmpty) {
      print("Carrinho vazio.");
      return;
    }

    double total = carrinho.calcularTotal();

    print("Forma de pagamento (D - dinheiro / C - cartão):");
    String forma = stdin.readLineSync()!;

    total = Pagamento.aplicarDesconto(total, forma);

    print("Valor final: R\$ ${total.toStringAsFixed(2)}");

    venda.registrarVenda(total);

    carrinho.limpar();
  }

  void areaRestrita() {
    print("\n--- ÁREA RESTRITA ---");

    print("Digite o nome do cliente:");
    String cliente = stdin.readLineSync()!;

    print("Digite o valor gasto:");
    double valor = double.parse(stdin.readLineSync()!);

    print("Forma de pagamento (D - dinheiro / C - cartão):");
    String forma = stdin.readLineSync()!;

    double valorFinal = Pagamento.aplicarDesconto(valor, forma);

    print("\nCliente: $cliente");
    print("Valor final: R\$ ${valorFinal.toStringAsFixed(2)}");

    venda.registrarVenda(valorFinal);
  }
}

void main() {
  CuidaPet sistema = CuidaPet();
  sistema.iniciar();
}