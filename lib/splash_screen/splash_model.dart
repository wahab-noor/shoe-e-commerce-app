import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class ShoeContainer extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subTitle;
  const ShoeContainer({super.key,
  required this.imagePath,
  required this.title,
  required this.subTitle
  });

  @override
  Widget build(BuildContext context) {
    return  Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(

              children: [
                Padding(
                    padding: EdgeInsets.only(top: 20),
                    child: Image(color: Color(0xff161F28),height: 116,image: AssetImage('images/niketext.png'))),
                Positioned(
                    left: 40,
                    bottom: 25,
                    child: Image(height: 200,image: AssetImage(imagePath))),
                Image(height: 200,image: AssetImage('images/dot.png'))
              ],
            ),
          ],
        ),
        SizedBox(height: 30,),
        Padding(
          padding:  EdgeInsets.only(left: 50.0),
          child: Text(title.toString(),style: GoogleFonts.outfit(fontSize: 40,fontWeight: FontWeight.w500,color: Color(0xffFFFFFF)),),
        ),
        SizedBox(height: 20,),
        Padding(
          padding: const EdgeInsets.only(left: 50.0),
          child: Text(subTitle.toString(),style: GoogleFonts.outfit(fontSize: 20,fontWeight: FontWeight.w500,color: Color((0xff707B81))),),
        ),
      ],
    );
  }
}
