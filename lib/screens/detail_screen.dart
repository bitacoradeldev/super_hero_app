import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:super_hero_app/data/model/superhero_detail_response.dart';

class SuperheroDetailScreen extends StatelessWidget {
  final SuperheroDetailResponse superheroDetail;
  const SuperheroDetailScreen({super.key, required this.superheroDetail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(superheroDetail.name)),
      body: SafeArea(
        child: Column(
          children: [
            Image.network(
              superheroDetail.url,
              height: 300.h,
              width: double.infinity,
              fit: BoxFit.cover,
              alignment: Alignment(0, -0.6.h),
            ),
            Text(superheroDetail.name, style: TextStyle(fontSize: 28.sp)),
            Text(
              superheroDetail.realName,
              style: TextStyle(fontSize: 18.sp, fontStyle: FontStyle.italic),
            ),

            SizedBox(
              height: 130.h,
              width: double.infinity,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: IntrinsicWidth(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Column(
                        //power stat container:
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: double.parse(
                              superheroDetail.powerStatsResponse.power,
                            ),
                            width: 15.w, // Reducir de 20.w a 15.w
                            color: Colors.red,
                          ),
                          SizedBox(height: 8.h),
                          // Espacio opcional entre el Container y el Text
                          Text('Power'),
                        ],
                      ),

                      //spacing enter container and text:
                      SizedBox(
                        width: 4.w, // Reducir de 8.w a 4.w
                      ),
                      Column(
                        //combat stat container:
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: double.parse(
                              superheroDetail.powerStatsResponse.combat,
                            ),
                            width: 20.w,
                            color: Colors.black,
                          ),
                          SizedBox(height: 8.h),
                          // Espacio opcional entre el Container y el Text
                          Text('Combat'),
                        ],
                      ),

                      //spacing enter container and text:
                      SizedBox(width: 8.w),
                      Column(
                        //durability stat container:
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: double.parse(
                              superheroDetail.powerStatsResponse.durability,
                            ),
                            width: 20.w,
                            color: Colors.deepOrange,
                          ),
                          SizedBox(height: 8.h),
                          // Espacio opcional entre el Container y el Text
                          Text('Durability'),
                        ],
                      ),

                      //spacing enter container and text:
                      SizedBox(width: 8.w),
                      Column(
                        //speed stat container:
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: double.parse(
                              superheroDetail.powerStatsResponse.speed,
                            ),
                            width: 20.w,
                            color: Colors.green,
                          ),
                          SizedBox(height: 8.h),
                          // Espacio opcional entre el Container y el Text
                          Text('Speed'),
                        ],
                      ),

                      //spacing enter container and text:
                      SizedBox(width: 8.w),
                      Column(
                        //strength stat container:
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: double.parse(
                              superheroDetail.powerStatsResponse.strength,
                            ),
                            width: 20.w,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 8.h),
                          // Espacio opcional entre el Container y el Text
                          Text('Strength'),
                        ],
                      ),

                      //spacing enter container and text:
                      SizedBox(width: 8.w),
                      Column(
                        //intelligence stat container:
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: double.parse(
                              superheroDetail.powerStatsResponse.intelligence,
                            ),
                            width: 20.w,
                            color: Colors.blue,
                          ),
                          SizedBox(height: 8.h),
                          // Espacio opcional entre el Container y el Text
                          Text('intelligence'),
                        ],
                      ),
                      SizedBox(width: 8.w),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
