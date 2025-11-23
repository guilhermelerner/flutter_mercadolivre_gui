import 'package:flutter/material.dart';
import 'package:flutter_mercadolivre_gui/service/mercado_livre_service.dart'; 
import 'package:flutter_mercadolivre_gui/view/product_page.dart'; 

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _search = "";
  List _products = [];
  bool _isLoading = false;
  
  bool _isShowingOffers = true; 
  
  final MercadoLivreService _service = MercadoLivreService();

  @override
  void initState() {
    super.initState();

    _loadFeaturedProducts();
  }


  void _loadFeaturedProducts() async {
    setState(() => _isLoading = true);
    try {
      Map<String, dynamic> result = await _service.getFeaturedProducts();
      setState(() {
        _products = result["products"];
        _isLoading = false;
        _isShowingOffers = true; 
      });
    } catch (e) {
      setState(() => _isLoading = false);
      print("Erro: $e");
    }
  }

  void _doSearch(String value) async {
    if (value.isEmpty) {
      _loadFeaturedProducts(); 
      return;
    }

    setState(() {
      _isLoading = true;
      _search = value;
      _products.clear();
    });

    try {
      Map<String, dynamic> result = await _service.searchProducts(_search);
      setState(() {
        _products = result["products"]; 
        _isLoading = false;
        _isShowingOffers = false; 
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], 
      
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF159),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Mercado Livre", 
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)
        ),
        centerTitle: true,
      ),
      
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          
          Container(
            color: const Color(0xFFFFF159),
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 15),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Buscar no Mercado Livre",
                hintStyle: TextStyle(color: Colors.grey[400]),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true, 
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
              style: const TextStyle(color: Colors.black, fontSize: 16),
              textInputAction: TextInputAction.search,
              onSubmitted: (text) => _doSearch(text),
            ),
          ),

          
          if (!_isLoading) 
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 15, 15, 5),
              child: Text(
                _isShowingOffers ? "Ofertas do dia" : "Resultados para '$_search'",
                style: const TextStyle(
                  fontSize: 18, 
                  fontWeight: FontWeight.w600, 
                  color: Colors.black87
                ),
              ),
            ),

          
          Expanded(
            child: _isLoading 
              ? const Center(child: CircularProgressIndicator(color: Color(0xFF2D3277)))
              : ListView.builder(
                  padding: const EdgeInsets.all(10.0),
                  itemCount: _products.length,
                  itemBuilder: (context, index) {
                    var product = _products[index];
                    
                   
                    double priceDolar = (product["price"] is int) 
                        ? (product["price"] as int).toDouble() 
                        : product["price"];
                    double priceReal = priceDolar * 5.80;
                    String precoFormatado = priceReal.toStringAsFixed(2).replaceAll('.', ',');

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ProductPage(product)));
                      },
                      child: Card(
                        color: Colors.white,
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: Image.network(
                                  product["thumbnail"] ?? "",
                                  width: 90, 
                                  height: 90, 
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stack) => const Icon(Icons.image_not_supported, color: Colors.grey),
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product["title"],
                                      style: const TextStyle(color: Colors.black87, fontSize: 14),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      "R\$ $precoFormatado",
                                      style: const TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w400),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "em 10x R\$ ${(priceReal/10).toStringAsFixed(2).replaceAll('.', ',')}",
                                      style: const TextStyle(color: Color(0xFF00A650), fontSize: 12),
                                    ),
                                    if(_isShowingOffers) 
                                      Container(
                                        margin: const EdgeInsets.only(top: 5),
                                        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF00A650),
                                          borderRadius: BorderRadius.circular(3)
                                        ),
                                        child: const Text(
                                          "OFERTA DO DIA",
                                          style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                                        ),
                                      )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  },
              ),
          )
        ],
      ),
    );
  }
}