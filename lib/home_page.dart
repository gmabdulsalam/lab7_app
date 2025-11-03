import 'package:flutter/material.dart';

// public class to display home page
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePage();
}

// private class accessable to its parent ONLY
class _HomePage extends State<HomePage>{

  @override
  Widget build(BuildContext context){
    // return Center(child: Text('Body section will go here'));
    return Scaffold(
      // header
      appBar: AppBar(title: Text('WhatsApp'),),
      // body
      body: ListView(
        children: [
          // child 1
           ListTile(
              leading: Icon(Icons.circle),
              title: Text('Sydney Student Support'),
              subtitle: Text('This is a whatsapp group for helping and sharing among international students who are living and enjoying in Sydney. The group admin has a policy that only support services are to be discussed in the whatsapp group.', 
                         maxLines: 1, overflow: TextOverflow.ellipsis,),
              trailing: Icon(Icons.favorite),
              onTap: (){
                // on click, display pop-up message
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('You have clicked Sydney Group...'), 
                    duration: Duration(seconds: 3),)
                );
              },
           ), 



             // child 2
           ListTile(
              leading: Icon(Icons.circle),
              title: Text('Melbourne Student Support'),
              subtitle: Text('This is a whatsapp group for helping and sharing among international students who are living and enjoying in Sydney. The group admin has a policy that only support services are to be discussed in the whatsapp group.', 
                         maxLines: 1, overflow: TextOverflow.ellipsis,),
              trailing: Icon(Icons.favorite),
              onTap: (){
                // on click, display pop-up message
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('You have clicked Melbourne Group...'), 
                    duration: Duration(seconds: 3),)
                );
              },
           ),  



        ],
      ),
    );
  }
}
