// A brand new way for make a screen using get state management

import 'package:flutter/material.dart';
// import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:theindtimes_app/controllers/news_controller.dart';
import 'package:theindtimes_app/routes/app_pages.dart';
import 'package:theindtimes_app/utils/app_colors.dart';
import 'package:theindtimes_app/widgets/category_tab.dart';
import 'package:theindtimes_app/widgets/loading_shimmer.dart';
import 'package:theindtimes_app/widgets/news_card.dart';

class HomeScreen extends GetView<NewsController>{
  @override
  Widget build(BuildContext context) {
   return Scaffold(
      appBar: AppBar(
        title: Text('The Indonesia Times',
        style: Theme.of(context).textTheme.headlineSmall?. copyWith(
          color: Colors.white,
        ),
        ),
        centerTitle: true,
        
        actions: [
          IconButton(
            icon: Icon(Icons.search),
              onPressed: () => showSearchDialog(context),
          )
        ],
      ),
      body: Column(
        children: [
          // categories
          Container(
            height: 50,
            color: AppColors.primary,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              controller: controller.scrollController,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.categories.length,
              itemBuilder: (context, index) {
                final category = controller.categories[index];

                return Obx(() {
                  return CategoryTab( // obx itu observable
                    label: category.capitalize ?? category, // ?? -> default value
                    isSelected: controller.selectedCategory == category,
                    onTap: () => controller.selectCategory(category, index),
                  );
                });
              },
            ),
          ),
          
          // news list
          Expanded( // gabakal biarin ada runag kososng yang tersisa
            child: Obx(() { // obx buat ngasi tau ui kalo ada perubahan
            if (controller.isLoading) {
              return LoadingShimmer();
            }
            if (controller.error.isNotEmpty) {
              return _buildErrorWidget();
            }

            if (controller.articles.isEmpty) {
              return _buildEmptyWidget();
            }

            return RefreshIndicator(
              onRefresh: controller.refreshNews,
              child: ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: controller.articles.length,
                itemBuilder: (context, index) {
                  final article = controller.articles[index];
                  return NewsCard(
                    articles: article,
                    onTap: () => Get.toNamed(
                      Routes.NEWS_DETAIL,
                      // argument berfungsi untuk bernavigasi ke halaman lain dengan membawa data
                      arguments: article,
                    ),
                  );
                },
              ),
            );

            }) 
          )
        ],
      ),
   );
  }

  Widget _buildEmptyWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.newspaper,
            size: 64,
            color: AppColors.textHint,
          ),
          SizedBox(height: 16),
          Text(
            'no news available',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary
            ),
          ),
          SizedBox(height: 8),
          Text(
            'please try again later',
            style: TextStyle(
              color: AppColors.textSecondary,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: AppColors.error,
          ),
          SizedBox(height: 16),
          Text(
            'Something went wrong',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Please check your internet connection',
            style: TextStyle(
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 24),
          ElevatedButton(
            onPressed: controller.refreshNews,
            child: Text('Retry'),
          )
        ],
      ),
    );
  }



 void showSearchDialog(BuildContext context) {
    final TextEditingController searchController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Search News'),
        content: TextField(
          controller: searchController,
          decoration: InputDecoration(
            hintText: 'Please type a news..',
            border: OutlineInputBorder()
          ),
          onSubmitted: (value){
            if (value.isNotEmpty) {
              controller.searchNews(value);
              Navigator.of(context).pop();
            }
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (searchController.text.isNotEmpty) {
                controller.searchNews(searchController.text);
                Navigator.of(context).pop();
              }
            },
            child: Text('Search'),
          )
        ],
      ),
    );
  }
}