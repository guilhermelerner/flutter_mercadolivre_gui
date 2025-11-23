import 'package:flutter/material.dart';
import 'package:translator/translator.dart'; 

class ProductPage extends StatefulWidget {
  final Map productData;

  const ProductPage(this.productData, {super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final GoogleTranslator translator = GoogleTranslator();
  
  String _descricaoTraduzida = "Carregando tradução...";
  String _tituloTraduzido = "";
  double _precoEmReais = 0.0;

  @override
  void initState() {
    super.initState();
    _configurarDadosIniciais();
  }

  void _configurarDadosIniciais() {

    double precoDolar = (widget.productData["price"] is int) 
        ? (widget.productData["price"] as int).toDouble() 
        : widget.productData["price"];
    
    _precoEmReais = precoDolar * 5.80;


    _tituloTraduzido = widget.productData["title"];


    _traduzirTextos();
  }

  Future<void> _traduzirTextos() async {
    try {

      String descOriginal = widget.productData["description"] ?? "Sem descrição.";
      var traducaoDesc = await translator.translate(descOriginal, from: 'en', to: 'pt');
      var traducaoTitulo = await translator.translate(widget.productData["title"], from: 'en', to: 'pt');

      if (mounted) {
        setState(() {
          _descricaoTraduzida = traducaoDesc.text;
          _tituloTraduzido = traducaoTitulo.text;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _descricaoTraduzida = widget.productData["description"] ?? "Não foi possível traduzir.";
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    String valorFormatado = _precoEmReais.toStringAsFixed(2).replaceAll('.', ',');

    String valorParcela = (_precoEmReais / 10).toStringAsFixed(2).replaceAll('.', ',');

    return Scaffold(
      backgroundColor: Colors.white, 
      

      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF159),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Text(
                "Novo  |  +100 vendidos",
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                _tituloTraduzido,
                style: const TextStyle(
                  fontSize: 16, 
                  color: Colors.black,
                  height: 1.3
                ),
              ),
            ),

            const SizedBox(height: 15),


            Center(
              child: Container(
                height: 250,
                width: double.infinity,
                child: Image.network(
                  widget.productData["thumbnail"] ?? "",
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 20),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "R\$ $valorFormatado",
                    style: const TextStyle(
                      fontSize: 34, 
                      fontWeight: FontWeight.w300,
                      color: Colors.black
                    ),
                  ),
                  const SizedBox(height: 5),
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(color: Colors.black, fontSize: 16),
                      children: [
                        const TextSpan(text: "em "),
                        const TextSpan(text: "10x ", style: TextStyle(color: Color(0xFF00A650))), // Verde ML
                        TextSpan(text: "R\$ $valorParcela sem juros", style: const TextStyle(color: Color(0xFF00A650))),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  

                  Row(
                    children: [
                      const Icon(Icons.local_shipping_outlined, color: Color(0xFF00A650)),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Chegará grátis amanhã",
                            style: TextStyle(color: Color(0xFF00A650), fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          Text(
                            "Comprando dentro das próximas 2 h 30 min",
                            style: TextStyle(color: Colors.grey[600], fontSize: 13),
                          ),
                        ],
                      )
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3483FA), 
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    elevation: 0,
                  ),
                  onPressed: () {},
                  child: const Text(
                    "Comprar agora",
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE3EDFB),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    elevation: 0,
                  ),
                  onPressed: () {},
                  child: const Text(
                    "Adicionar ao carrinho",
                    style: TextStyle(color: Color(0xFF3483FA), fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
            const Divider(thickness: 1, color: Color(0xFFEBEBEB)),
            const SizedBox(height: 20),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Descrição",
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    _descricaoTraduzida,
                    style: TextStyle(fontSize: 16, color: Colors.grey[600], height: 1.5),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40), 
          ],
        ),
      ),
    );
  }
}