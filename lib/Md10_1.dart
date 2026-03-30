import 'package:flutter/material.dart';

class Md101 extends StatelessWidget {
  const Md101({super.key});

  @override
  Widget build(BuildContext context) {

    TextEditingController numberController=TextEditingController();
    return  Scaffold(

      body: SafeArea(child: Padding(padding: EdgeInsets.all(20),


      child: Column(

      children: [

        Center(
          
          child: Text('Hello form'),
        ),

        // TextField(
        //   style: TextStyle(color: Colors.green),
        //   cursorColor: Colors.amber,
        //   maxLength: 11,
        //   keyboardType: TextInputType.number,
        //   decoration: InputDecoration(

        //     enabled: ,
        //     hintText: 'Enter your Number',
        //     labelText: '11',
        //     helperText: 'provide your Number plse',
        //     prefixIcon: Icon(Icons.person_pin_outlined), 
         
    
        //   ),

          
        // ),


        // SizedBox(height: 10,),
        // TextField(

        //   decoration: InputDecoration(


        //     enabledBorder: OutlineInputBorder(),

        //     hintText: 'password',
        //     //labelText: 'must be 8 character',
        //     helperText: 'your password please',
        
        //     suffixIcon: Icon(Icons.lock),
        //     suffixIconColor: Colors.red,
    
        //     hintStyle: TextStyle(
        //       color: Colors.red,

        //     ),

        //     border: OutlineInputBorder(
        //         borderRadius: BorderRadius.circular(50),
        //         borderSide: BorderSide(
        //           color: Colors.pink,
        //           width: 3,
        //         ),

                
        //     ),

            
          

        //   ),

        // obscureText: true,
          
        // )


        TextField(
          controller: numberController,
          decoration: InputDecoration(

            hintText: 'Number',
            labelText: 'Number',
            helperText: 'Enter your number',


            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red,width: 2),
            ),

            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.blue,
                width: 3,
              )
            )
          ),
        ),



        SizedBox(height: 10,),


        SizedBox(height: 60,
        width: 200,
        child: ElevatedButton(onPressed: (){


          if(numberController.text.isEmpty){
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('please enter valid number'),
            )
          );
          }else if(numberController.text!=11){
           ScaffoldMessenger.of(context).removeCurrentSnackBar(); // আগেরটা সরিয়ে ফেলবে

ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: const Text('Please enter valid number'),
    duration: const Duration(milliseconds: 500), // ১ সেকেন্ড সময়
    behavior: SnackBarBehavior.floating,
    backgroundColor: Colors.red, // স্ন্যাকবারের কালার লাল হবে
    action: SnackBarAction(
      label: 'Undo',
      textColor: Colors.white,
      onPressed: () {
        // Undo লজিক
      },
    ), // এখানে SnackBarAction শেষ
  ), // এখানে SnackBar শেষ
);

          }else{

            
          ScaffoldMessenger.of(context).removeCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Row(
                children: const [
                  Icon(Icons.supervisor_account),
                  SizedBox(height: 10,),
                  Text('Undo')
                ],

              ),


              backgroundColor: Colors.green,
              duration: const Duration(seconds: 2),
              behavior:  SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),

              ),


              )
            );


          }

        },
         child: Text('submit')
         
         ),
         
         ),

         SizedBox(height: 20,),


         Container(
          height: 100,
          width: 200,

          decoration: BoxDecoration(
           color: Colors.blue,
           borderRadius: BorderRadius.circular(20),
           border: Border.all(
            color: Colors.green.withValues(alpha: 0.3),
            width: 2,
           ),

           boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 160, 152, 152).withValues(alpha: 0.3),
              spreadRadius: 5,
              offset: const Offset(0, 3)
            )
           ]
          ),
        //  color:  Colors.amber,
          child: Text('Hello class'),
          
         )



      ],

      ),
      
      )
      ),
        );
  }
}