import 'package:flutter/foundation.dart';
import'package:flutter/material.dart';

class Practice_here extends StatefulWidget{
  @override
  State createState()=> _Practice_hereState();
  }
  class _Practice_hereState extends State<Practice_here>{
  final TextEditingController _controller=TextEditingController();
  double _result=0;

  final  Border= OutlineInputBorder(
  borderSide:const BorderSide(color:Colors.grey,width:2),
  borderRadius:BorderRadius.circular(10)
  );
  void _convert(){
    final input=double.tryParse(_controller.text);

    if(input!=null){
      setState((){
        _result=input * 0.012;
      });
    }
  }

  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context){
    return  Scaffold(
      backgroundColor:Colors.teal,
      body:Center(
        child:Column(
            mainAxisAlignment:MainAxisAlignment.center,
          children:[
            Container(
              margin:const EdgeInsets.all(8.0),
              color:Colors.white24,
              padding: const EdgeInsets.all(8.0),
              child: Text('\$ ${_result.toStringAsFixed(2)}',
                style:TextStyle(fontSize:50
                    ,fontWeight:FontWeight.bold,
                    color:Colors.white),

              ),
            ),
            Container(
              color:Colors.black38,
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller:_controller,
                style:TextStyle(fontSize:34,color:Colors.grey,
                ),
                decoration:InputDecoration(
                  prefixIcon:Icon(Icons.currency_rupee_outlined,color:Colors.grey[653],size:30),
                  labelText:'Enter the amount in rupee',
                  labelStyle:TextStyle(color:Colors.black38,fontWeight:FontWeight.bold,fontSize:25,fontFamily:'San Francisc'),
                  filled:true,
                  // prefix:Icon(Icons.currency_rupee_outlined,color:Colors.grey[653],size:30),
                  enabledBorder: Border,
                  focusedBorder:Border,
                  fillColor:Colors.grey[600],
              ),
                keyboardType:TextInputType.numberWithOptions(decimal:true)
              ),


            ),



            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                  onPressed:_convert,
                  style:
                  ButtonStyle(backgroundColor:WidgetStateProperty.all(Colors.grey),
                    elevation:WidgetStatePropertyAll(15),
                    // shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(10)),
                    minimumSize:WidgetStateProperty.all(Size(double.infinity,50)),
                  ),

                  child:Text('Convert',style:TextStyle(fontSize:25,fontWeight:FontWeight.bold,color:Colors.white))
              ),
            )

          ],


        ),

      )

    );
  }
}