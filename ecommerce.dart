import 'dart:io';

class Login{
  String?username;
  String?password;
  void log(){
    print("Login into your account");
    if(username == "Admin" && password == "123"){
      print("Successfully logged in !");
    }
  }
}

class Model{
  int ?id;
  double?price;
  String?pname;
  Model(this.id,this.price,this.pname);
}

class Ecommerce{
  List<Model> products = [
    Model(1, 200, "Laptop"),
    Model(2, 300, "Phone"),
    Model(3, 400, "Mobile"),
    Model(4, 5000, "Shirt")
  ];
  List<Model> cart = [];
  void showproducts(){
    print("Showing products...");
    for(var product in products){
      print('${product.id}--${product.pname}--${product.price}');
    }
  }
  void addtocart(){
    print("Cart....");
    print("Enter product id to add to cart");
    int? id = int.tryParse(stdin.readLineSync()!);
    Model ? selected = products.firstWhere((p)=>p.id == id , orElse: ()=> Model(0,0,""));
    if(selected.id != 0){
      cart.add(selected);
      print('${selected.pname}--${selected.price}');
    }
    else{
      print("Invalid product id");
    }
  }

  void showcart(){
    print("Showing cart...");
    if(cart.isEmpty){
      print("Nothing in cart ..");
    }
    else{
      double total = 0;
      for(var item in cart){
        print('${item.pname}--${item.price}');
        total += item.price!;
      }
    }
  }
  void checkout(){
    print("Checkng out...");
    showcart();
    print("Thank you !! visiting again");
    cart.clear();
  }

  void start(){
    while(true){
      print("1.Show products 2. add cart 3. show cart  4. checkout 5. Exit");
      int? choice = int.tryParse(stdin.readLineSync()!);
      switch(choice){
        case 1:
          showproducts();
          break;
        case 2:
          addtocart();
          break;
        case 3:
          showcart();
          break;
        case 4:
          checkout();
          break;
        case 5:
          print("Thamk you visit again");
          break;
      }
    }
  }
}

void main(){
  Login l = Login();
  l.log();
  Ecommerce e = Ecommerce();
  e.start();
}
