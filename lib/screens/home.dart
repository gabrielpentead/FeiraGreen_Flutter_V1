import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('FeiraGreen'),
        actions: [
          IconButton(icon: Icon(Icons.search), onPressed: () {}),
          IconButton(
            icon: Icon(Icons.person),
            onPressed: () {
              // Redireciona para perfil
              Navigator.pushNamed(context, '/profile');
            },
          ),
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.pushNamed(context, '/cart');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Banner de Horta
            Image.asset('assets/banner_hortifruti.png'), // Substitua por sua imagem
            
            // Destaques de Produtos
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text('Produtos em Destaque', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('Conheça alguns dos nossos produtos mais populares, cultivados com carinho por famílias agricultoras.'),
                  SizedBox(height: 16.0),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 16.0,
                      mainAxisSpacing: 16.0,
                    ),
                    itemCount: 8,
                    itemBuilder: (context, index) {
                      return _buildProductCard(
                        'Abacaxi', 'Frutas', 'R\$ 12,99', 'https://images.unsplash.com/photo-1621251918485-802c61301d0a?q=80&w=1974&auto=format&fit=crop'
                      );
                    },
                  ),
                ],
              ),
            ),
            
            // Banner de Agricultura Familiar
            Image.asset('assets/banner_familia.png'),
            
            // Por Que Escolher a Agricultura Familiar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Por Que Escolher a Agricultura Familiar?', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  _buildBenefitRow('Sustentabilidade', 'Práticas agrícolas que respeitam o meio ambiente e preservam recursos naturais.'),
                  _buildBenefitRow('Economia Local', 'Ao comprar diretamente dos produtores, você fortalece a economia da sua região.'),
                  _buildBenefitRow('Qualidade Superior', 'Alimentos mais frescos, saborosos e nutritivos, colhidos no ponto certo.'),
                ],
              ),
            ),
            
            // Descubra Mais Produtos
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text('Descubra Mais Produtos Frescos', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('Conheça a variedade de legumes frescos e saudáveis, colhidos diretamente para você.'),
                  SizedBox(height: 16.0),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 16.0,
                      mainAxisSpacing: 16.0,
                    ),
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return _buildProductCard(
                        'Batata', 'Legumes', 'R\$ 4,00', 'https://images.unsplash.com/photo-1518977676601-5272b5c54e3d?q=80&w=2070&auto=format&fit=crop'
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(String name, String category, String price, String imageUrl) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Image.network(imageUrl, fit: BoxFit.cover)),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(category, style: TextStyle(color: Colors.grey[600])),
                SizedBox(height: 8.0),
                Text(price, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green[700])),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: TextButton(
              onPressed: () {},
              child: Text('Adicionar', style: TextStyle(color: Colors.green[700])),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitRow(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: Colors.green[700]),
          SizedBox(width: 8.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(subtitle),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
