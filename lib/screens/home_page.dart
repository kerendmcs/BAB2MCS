import 'package:bab23/data/cat_data.dart';
import 'package:bab23/models/cat_model.dart';
import 'package:bab23/screens/detail_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("MCS kerend 2", style: TextStyle(color: Colors.white70),),
        centerTitle: true,
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: ListView(
        children: [
          Center(
            child: Text("Jenis-Jenis Hewan",style: GoogleFonts.robotoSlab(
              fontSize: 16,
              fontWeight: FontWeight.w600
            ),),
          ),
          ListView.builder(
            itemCount: cats.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (_, index){
                CatModel cat = cats[index];
                return Container(
                  margin: EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 18
                  ),
                  child: GestureDetector(
                    child: Row(
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.width / 4,
                          width: MediaQuery.of(context).size.width / 4,
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(18),
                            child: Image.network(cat.urlImage, fit: BoxFit.cover,),
                          ),
                        ),
                        SizedBox(width: 30,),

                        Text(cat.name,style: GoogleFonts.robotoSlab(
                          fontSize: 16,
                          fontWeight: FontWeight.w600
                        ),)
                      ],
                    ),
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(
                              builder: (context){
                                return DetailPage(catModel: cat);
                              }
                          )
                      );
                    },
                  ),

                );
              }
          )
        ],
      ),
    );
  }
}
