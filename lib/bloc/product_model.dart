import 'dart:convert';

class ProductModel{
    final String name;
    final String price;

    ProductModel({
      required this.name,
      required this.price
    });

    


        // From Json data
        Map<String, dynamic> toJson(){
            return {
              'name' : name,
              'price' : price,
            };
        }

        // return all From Json news initialize
        factory ProductModel.fromJson(Map<String, dynamic> json){
            return ProductModel(
              name: json['name'],
               price: json['price']
               );

        }


        // Used Encode for data
      static String encode(List<ProductModel> products) => jsonEncode(products.map((e)=> e.toJson()).toList());


        /// used Decode for data
      static List<ProductModel> decode(String products) => (jsonDecode(products) as List).map((e)=> ProductModel.fromJson(e)).toList();

      
      
}