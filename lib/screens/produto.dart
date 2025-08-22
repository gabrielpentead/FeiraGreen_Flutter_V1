import 'package:flutter/material.dart';

class ProductDetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalhes do Produto'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Início / Frutas / Abacaxi'),
              SizedBox(height: 16.0),
              Center(
                child: Image.network('https://images.unsplash.com/photo-1621251918485-802c61301d0a?q=80&w=1974&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', height: 250), // Substitua pela URL da imagem
              ),
              SizedBox(height: 16.0),
              Text('Abacaxi', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              Text('Frutas', style: TextStyle(color: Colors.green[700])),
              SizedBox(height: 16.0),
              Text('Preço:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('R\$ 12,99', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green[700])),
              SizedBox(height: 24.0),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text('Adicionar ao Carrinho', style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green[700]),
                    ),
                  ),
                  SizedBox(width: 16.0),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: Text('Voltar'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.green[700],
                        side: BorderSide(color: Colors.green[700]!),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.0),
              Text('Informações do Produto', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildInfoCard('Categoria', 'Frutas'),
                  _buildInfoCard('Preço', 'R\$ 12,99'),
                  _buildInfoCard('Entrega', 'Disponível na região'),
                  _buildInfoCard('Origem', 'Agricultura Familiar'),
                ],
              ),
              SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                   _buildInfoCard('Qualidade', 'Produto Fresco'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String value) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              SizedBox(height: 4.0),
              Text(value, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}