
import 'package:booktable/presentation/main/widgets/custom_bottonnavigation_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../history/recent_view.dart';
import '../home/home_view.dart';
import '../notification/notificatin_view.dart';
import '../profile/profile_view.dart';
import '../resources/assets_manager.dart';
import '../resources/color_manager.dart';
import '../resources/strings_manager.dart';
import 'main_view_model.dart';


class MainView extends ConsumerStatefulWidget {
  const MainView({super.key});

  @override
  ConsumerState<MainView> createState() => _MainViewState();
}

class _MainViewState extends ConsumerState<MainView> {
  List<Widget> screens = [
    HomeView(),
    NotificationView(),
    RecentView(),
    ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    final  index=ref.watch(mainProvider).currentIndex;
    return Scaffold(
      bottomNavigationBar: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, -2),
                  blurRadius: 5,
                  color:ColorManager.white.withAlpha(30),
                )
              ],
            ),
            height: 64,
            child: BottomAppBar(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () {
                      ref
                          .read(mainProvider.notifier)
                          .selectBottomNavigationBarIcon(0);
                    },
                    child:
                        index==0
                            ? CustomBottomNavigationContainer(
                              text: AppStrings.bottomAooBarHome,
                              assetIcon: ImageAssets.home,
                            )
                            : Image.asset(ImageAssets.home),
                  ),
                  GestureDetector(
                    onTap: () {
                      ref
                          .read(mainProvider.notifier)
                          .selectBottomNavigationBarIcon(1);
                    },
                    child:
                        index==1
                            ? CustomBottomNavigationContainer(
                              text: AppStrings.notifications,
                          assetIcon: ImageAssets.notification,
                            )
                            : Image.asset(ImageAssets.notification),
                  ),
                  GestureDetector(
                    onTap: () {
                      ref
                          .read(mainProvider.notifier)
                          .selectBottomNavigationBarIcon(2);
                    },
                    child:
                       index==2
                            ? CustomBottomNavigationContainer(
                              text: AppStrings.history,
                              assetIcon: ImageAssets.history,
                            )
                            : Image.asset(ImageAssets.history),
                  ),
                  GestureDetector(
                    onTap: () {
                      ref
                          .read(mainProvider.notifier)
                          .selectBottomNavigationBarIcon(3);
                    },
                    child:
                      index==3
                            ? CustomBottomNavigationContainer(
                              text:AppStrings.more,
                              assetIcon: ImageAssets.more,
                            )
                            : Image.asset(ImageAssets.more),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: screens[index],
    );
  }
}
