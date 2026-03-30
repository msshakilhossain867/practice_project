
import 'package:flutter/material.dart';

class Textfiledfile extends StatelessWidget {
  const Textfiledfile({super.key});

  @override
  Widget build(BuildContext context) {

    final _forKey=GlobalKey<FormState>();

    String images="https://png.pngtree.com/background/20230606/original/pngtree-two-girls-hugging-together-with-the-text-picture-image_2880609.jpg";
    return Scaffold(




      body: Column(

        children: [

          TextField(
            decoration: InputDecoration(
              hintText: 'my Text',
              hintStyle: TextStyle(
                color: Colors.green,
                
            

              ),
              contentPadding: EdgeInsets.only(left: 20,top: 10,bottom: 10),

              labelText: "My Love",
              labelStyle: TextStyle(
                color: Colors.amber,

              ),

              helperText: 'Soniya hate you',
              helperStyle: TextStyle(
                color: Colors.red,
                height: 2.6,
                fontSize: 16
                
              ),

              suffix: Text("যাচাই করুন", style: TextStyle(color: Colors.blue)),

              suffixIcon: Icon(Icons.verified_user),
              suffixIconColor: Colors.green,
              prefixIcon: Icon(Icons.delete),
              prefixIconColor: Colors.amber,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                
              )

              
            ),


          ),

          ElevatedButton(onPressed: (){

              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Row(
                  children: [
                    Icon(Icons.delete,color: Colors.white,),
                    SizedBox(width: 10,),
                    Text('Remove the data'),
                  ],

                ),
                action: SnackBarAction(label: 'Undo', onPressed: (){}),
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 2),
                behavior: SnackBarBehavior.floating,

                

                )
                );

          }, child: Text('data')),

          SizedBox(height: 20,),

          Container(
            width: 150,
            height: 150,
            
            decoration: BoxDecoration(
              color: Colors.greenAccent,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(
                color: Colors.black.withAlpha(900),
                spreadRadius: 7,
                blurRadius: 5,
                offset: Offset(20, 20)

              )],
              border: Border.all(
                color: Colors.green,
                width: 10,
                strokeAlign: BorderSide.strokeAlignCenter

              )
            ),
          
        
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite,color: Colors.red,size: 50,),
                  Icon(Icons.heart_broken,color: Colors.red,size: 50,),

                  
                ],
              ),
            ),
          ),
          

          SizedBox(height: 20,),

          Image.asset('asset/custo.jpg',width: 50,height: 50,fit: BoxFit.cover,),
          SizedBox(height: 20,),
          CircleAvatar(
            radius: 50,
            
            backgroundImage: NetworkImage(images),

          ),

          ClipRRect(

            borderRadius: BorderRadius.circular(20),
            child: Image.network(images,width: 50, height: 50,),
            
           
          ),

          FadeInImage.assetNetwork(
            placeholder: 'asset/custo.jpg', image:images ,height: 20,),

           Form(
  key: _forKey, // ফর্ম কি সেট করা হলো
  child: Column(
    children: [
      TextFormField(
        validator: (value) => value!.isEmpty ? 'খালি রাখা যাবে না' : null,
      ),
      ElevatedButton(
        onPressed: () {
          // বাটন ক্লিক করলে ভ্যালিডেশন চেক হবে
          if (_forKey.currentState!.validate()) {
            // যদি সব ঠিক থাকে তবে এখানে পরবর্তী কাজ করবেন
            print("সব ঠিক আছে!");
          }
        },
        child: Text('Submit'),
      ),
    ],
  ),
)
          

    
   


        ],

        
      ),


    );
  }
}