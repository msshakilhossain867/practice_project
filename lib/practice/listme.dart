import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Listme extends StatelessWidget {
  const Listme({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text('Listview'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),

//card with image

      body: SizedBox(
        height: 260,
        child: Card(
          
          elevation: 10,
          shadowColor: Colors.red,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            
            
          ),
        
          child: Column(
            children: [
              Image.network("https://images.unsplash.com/photo-1621155346337-1d19476ba7d6?fm=jpg"
              ,height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
              ),
        
              ListTile(
                title: Text('Tamanna'),
                subtitle: Text('Ex'),
                
              ),
              
              ElevatedButton(onPressed: (){}, child: Text("data")),
            
              
            ]
              
              )
        
            
        
          ),
      ),
      



      //gridview.bulider and card property

      // body: GridView.builder(
      //   itemCount: 10,
      //   padding: EdgeInsets.all(20),


      //  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      //   crossAxisCount: 2,
      //   crossAxisSpacing: 10,
      //   mainAxisSpacing: 10,
      //   childAspectRatio: 1
      //   ),

      //   itemBuilder: (context, index) {
      //     return Card(
      //       color: Colors.orange,
      //       elevation: 10,
      //       shadowColor: Colors.red,
      //       margin: EdgeInsets.all(20),
      //       clipBehavior: Clip.antiAlias,
      //       shape: RoundedRectangleBorder(
      //         borderRadius: BorderRadius.circular(20),
      //         side: BorderSide(
      //           color: Colors.blue,
      //           width: 10
      //         )
      //       ),

      //       child: Container(
      //         height: 100,
      //         child: Center(child: Text('Hade you',style: TextStyle(color: Colors.white,),)),

      //         width: 100,
      //        // color: Colors.red,
      //       ),
      //     );
      //   },
      //   ),


//gridview normal

// body: GridView.count(
//   crossAxisCount: 2,
//   crossAxisSpacing: 10,
//   mainAxisSpacing: 10,
//   padding: EdgeInsets.all(10),

//   children: [
//     Container(
//       height: 100,
//       width: 100,
//       color: Colors.green,
//     ),

//     Container(
//       height: 100,
//       width: 100,
//       color: Colors.red
//     ,
//     ),

//     Container(
//       height: 100,
//       width: 100,
//       color: Colors.yellow,
//     ),
//     Container(
//       height: 100,
//       width: 100,
//       color: Colors.purple,
//     ),
    
//   ],
  
//   ),









      //lisview procode=============================


    //listview.bulder main recyclerview with advance
// body: ListView.builder(
//   itemCount: 30,
//   scrollDirection: Axis.vertical,
//   physics: const BouncingScrollPhysics(),
//   shrinkWrap: true,
  
  
//   itemBuilder: (context,index){
//     return Card(
      
//       child: ListTile(
      
        
//         leading: CircleAvatar(backgroundColor: Colors.green,
//         child: Icon(Icons.person,color: Colors.white,),),
//         title: Text('Name'),
//         trailing: Icon(Icons.heart_broken,color: Colors.red,),
//         subtitle: Text('otherName'),


//         onTap: () {
          
//         },

//       ),
//     );
//   }),


//lisviewbulder horzontalview systm


//       body: SizedBox(
//   height: 100,
//   child: ListView.builder(
//     scrollDirection: Axis.horizontal,
//     itemCount: 10,
//     itemBuilder: (context, index) {
//       return Container(
//         width: 100,
//         margin: const EdgeInsets.all(10),
//         decoration: BoxDecoration(
//           color: Colors.blueAccent,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Center(child: Text('Card $index', style: const TextStyle(color: Colors.white))),
//       );
//     },
//   ),
// ),









//horezontal scroll lisview1

//       body: SizedBox(
//   height: 150, // হরাইজন্টাল লিস্টের জন্য একটি নির্দিষ্ট উচ্চতা (Height) দিতেই হবে
//   child: ListView(
//     scrollDirection: Axis.horizontal, // এটাই হলো মেইন ট্রিক!
//     children: [
//       Container(width: 150, color: Colors.red, margin: const EdgeInsets.all(8)),
//       Container(width: 150, color: Colors.blue, margin: const EdgeInsets.all(8)),
//       Container(width: 150, color: Colors.green, margin: const EdgeInsets.all(8)),
//       Container(width: 150, color: Colors.yellow, margin: const EdgeInsets.all(8)),
//     ],
//   ),
// ),

//sparete line with divider in listview

//       body: ListView.separated(

//   itemCount: 10,
//   itemBuilder: (context, index) => ListTile(title: Text("আইটেম $index")),
//   separatorBuilder: (context, index) => const Divider(color: Colors.red,thickness: 6,endIndent: 10,indent: 10,), // প্রতিটির মাঝে ডিভাইডার
// )


//listview.bulder main recyclerview with advance
// body: ListView.builder(
//   itemCount: 5,
  
  
//   itemBuilder: (context,index){
//     return Card(
      
//       child: ListTile(
//         visualDensity: VisualDensity(vertical: 0-4),
        
//         leading: CircleAvatar(backgroundColor: Colors.green,
//         child: Icon(Icons.person,color: Colors.white,),),
//         title: Text('Name'),
//         trailing: Icon(Icons.heart_broken,color: Colors.red,),
//         subtitle: Text('otherName'),


//         onTap: () {
          
//         },

//       ),
//     );
//   }),



//simple listview with listtile

      // body: ListView(
      //   children: [
      //     ListTile(
      //       leading: CircleAvatar(backgroundColor: Colors.green,
      //       child: Icon(Icons.person,color: Colors.white,),
            
      //       ) ,
      //       title: Text('My love',textAlign:TextAlign.center, style:  TextStyle(color: Colors.green,fontSize: 14,fontWeight: FontWeight.bold),),
      //       subtitle: Text('Tamanna',textAlign: TextAlign.center,),
      //       trailing: Icon(Icons.delete),
      //       onTap: () {
              
      //       },
      //       selected: true,
      //       contentPadding: EdgeInsets.all(20),

           
      //     ),

      //     Card(
      //       elevation: 5,
      //       child: ListTile(
      //         leading: CircleAvatar(backgroundColor: Colors.green,
      //         child: Icon(Icons.person,color: Colors.white,),
              
      //         ) ,
      //         title: Text('My heart',textAlign:TextAlign.center, style:  TextStyle(color: Colors.green,fontSize: 14,fontWeight: FontWeight.bold),),
      //         subtitle: Text('Tamanna',textAlign: TextAlign.center,),
      //         trailing: Icon(Icons.heart_broken_sharp,color: Colors.red,),
      //         onTap: () {
                
      //         },
      //         selected: true,
      //         contentPadding: EdgeInsets.all(20),
            
             
      //       ),
      //     )
      //   ],
      // ),


    );
  }
}