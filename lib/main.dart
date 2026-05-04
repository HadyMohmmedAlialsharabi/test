import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());


}





class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(
        name: "Dodege SRT",
         price: 20000,
         description: "Lorem ipsum dolor sit amet consectetur adipisicing elit. Ducimus dolorem impedit adipisci obcaecati illo fugiat nemo nobis, atque, aliquam cum ipsam dolor veniam laborum qui quam doloremque ullam magni soluta",
         imgUrl: "1.jpg",
         ),
    );
  }
}

class Details extends StatelessWidget{
  final String name ;
  final int price;
  final String description;
  final String imgUrl;

  const Details({super.key, required this.name, required this.price, required this.description, required this.imgUrl});
  @override
  Widget build(BuildContext context){
    return Scaffold(

      body: Column(
        children: [
          Image.asset(imgUrl),
          Text(name,style: TextStyle(fontSize: 30),),
          Text("$price""SR",style: TextStyle(fontSize: 30),),
          Text(description,style: TextStyle(fontSize: 20),)
          
        ],
      )
        
      

    );
  }

}















class MyHomePage extends StatelessWidget {
  

final String name ;
  final int price;
  final String description;
  final String imgUrl;

  const MyHomePage({super.key, required this.name, required this.price, required this.description, required this.imgUrl});






 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("flutter homework"),
        backgroundColor: const Color.fromARGB(255, 218, 218, 118),

      ),
      body: Center(
        child: Stack(
          alignment: AlignmentGeometry.center,
          children: [
            Container(
              
              clipBehavior: Clip.hardEdge,
              width: 300,
              height: 350,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 218, 218, 118),
                borderRadius: BorderRadius.circular(12),
                
              ),
              
            ),

            Positioned(
              top: 0,

              child: 
               ClipRRect(
              
                borderRadius: BorderRadiusGeometry.only(topLeft: Radius.circular(12),topRight: Radius.circular(12)),
                child: Image.asset(imgUrl,width: 300,))),

          
            
              Positioned(
              top: 130,
              left: 10,

                child: Text(name,style: TextStyle(
                  fontSize: 25,
                  color: Colors.white

                  ),
                
                ),

          
               ),
               Positioned(
              top: 10,
              right: 10,

                child: Text("$price""SR",style: TextStyle(
                  fontSize: 25,
                  color: const Color.fromARGB(255, 233, 214, 7)

                ),),

          
               ),
                Positioned(
              top: 134,
              left: 250,

              child: Icon((Icons.favorite), color: const Color.fromARGB(255, 177, 164, 60),)
              
              
              
              ),

              Positioned(
                top: 169,
                child: Container(
                  padding: EdgeInsets.all(10),
                
                color: const Color.fromARGB(185, 255, 255, 255),
                width: 300,
                height: 120,
                child: Text(description),
              )),
              Positioned(
                bottom: 20,
                left: 20,
                
                child: ElevatedButton(onPressed: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) =>  Details(name:name ,price: price,description: description,imgUrl: imgUrl,)));
                }, child: Text("view Details")))
             , Positioned(
                bottom: 20,
                right: 20,
                
                child: OutlinedButton(
                  
                
                  onPressed: (){}, child: Text("add to Cart")))
              
          
           
          
          ],
        ),
      ),
    );
  }
}


