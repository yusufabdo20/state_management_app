import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management_app/features/auth/presentation/views/login_view.dart';
import 'package:state_management_app/features/home/data/cubit/home_cubit.dart';
import 'package:state_management_app/features/home/data/models/get_categories_response_model/datum.dart';

import '../../../../core/cache/cache_heloper.dart' show CacheHelper;

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getAllCategories(),
      child: Scaffold(
        appBar: AppBar(),
        body: Center(
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is GetCatoriesSuccessState) {
                List<Category> categories = state.catories;
                return Column(
                  children: [
                    Text("Categories"),
                    SizedBox(height: 16),
                    ElevatedButton(onPressed: ()async{
                    await  CacheHelper.removeAllData();
                    await  Navigator.push(context, MaterialPageRoute(builder: (_) => LoginView())); 
                    }, child: Text("LOGOUT")) , 

                    SizedBox(height: 16),

                    Expanded(
                      child: GridView.builder(
                        itemCount: categories.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                        ),
                        itemBuilder: (context, index) {
                          return Container(
                            padding: EdgeInsets.all(8),
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 50,
                                  width: 50,
                                  child: CachedNetworkImage(
                                    imageUrl: categories[index].image ?? "",

                                    fit: BoxFit.cover,
                                    placeholder: (context, url) =>
                                        LinearProgressIndicator(),
                                    errorWidget: (context, url, error) =>
                                        Icon(Icons.error),
                                  ),
                                ),
                                Text(
                                  categories[index].name ?? "",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              } else if (state is GetCatoriesLoadingState) {
                return CircularProgressIndicator();
              } else {
                return Text("Error");
              }
            },
          ),
        ),
      ),
    );
  }
}
