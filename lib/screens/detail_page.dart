import 'package:bab23/models/cat_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailPage extends StatefulWidget {
  CatModel catModel;
  DetailPage({super.key, required this.catModel});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold( appBar: AppBar(
      title: Text("Kerend MCS Bab2", style: TextStyle(color: Colors.deepOrangeAccent),),
      centerTitle: true,
      backgroundColor: Colors.white,
    ),
      body: ListView(
        children: [
          Image.network(widget.catModel.urlImage),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              widget.catModel.desc,
                  style: GoogleFonts.robotoSlab(
                    fontSize: 16,
                  ),
              textAlign: TextAlign.justify,
            ),
          )
        ],
      ),
    );
  }
}
