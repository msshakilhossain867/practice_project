import 'package:flutter/material.dart';

class Usercardprofile extends StatelessWidget {
  const Usercardprofile({super.key});

  @override
  Widget build(BuildContext context) {

    final fromKey=GlobalKey<FormState>();
    TextEditingController bioContoroler=TextEditingController();
    TextEditingController userNameController=TextEditingController();

    return Scaffold(

      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(

        children: [
         
          Container(
            height: 150,
            width: 150,
            decoration: BoxDecoration(
                 color: Colors.blue.withValues(alpha: .7),
                 borderRadius: BorderRadius.circular(30),
                 
            ),

            child: Center(

              child: CircleAvatar(
                backgroundImage: AssetImage('asset/custo.jpg'),
                radius: 80,

                  
              ),
             
            ),

          
           
          ),

          SizedBox(height: 20,),

         Form(
            key: fromKey,
          child: Column(
          
            children: [

              TextFormField(
                controller: userNameController,

                validator: (value) {
                  if(value==null||value.isEmpty){
                    return 'please enter your name';
                  }else {
                    return null;
                  }
                },
              decoration: InputDecoration(

                

                hintText: 'userName',
                helperText: 'UserName',
                labelText: 'userName',
                prefixIcon: Icon(Icons.supervised_user_circle),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.green,
                  width: 2
                )
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.blueAccent,
                  width: 4,
                )

              )
                
              ),
              ),

              SizedBox(height: 20,),

              TextFormField(

                  controller: bioContoroler,
                validator: (value) {
                  if(value==null || value.isEmpty){
                    return 'please enter your bio';
                  }return null;
                },
              decoration: InputDecoration(

                hintText: 'Bio',
                helperText: 'Bio',
                labelText: ' bio',
                prefixIcon: Icon(Icons.pedal_bike),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.green,
                  width: 2
                )
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.blueAccent,
                  width: 4,
                )

              )
                
              ),
              ),

              SizedBox(height: 20,),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.white,
                ),
                onPressed: (){
                    if(fromKey.currentState!.validate()){
                      ScaffoldMessenger.of(context).removeCurrentSnackBar();
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text('sucess')));
                    }

                }, 
                child: Text('Update Profile'),
              
              )

              
            ],
          ))
          

        ],
        ),
        
        ),
        

    );
  }
}