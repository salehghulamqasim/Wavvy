import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:wavy_app/components/list_tile_component/home_list_tile_component.dart';
import 'package:wavy_app/components/textField_component/search_text_field_component.dart';
import 'package:wavy_app/screens/drawer_screen/drawer_screen.dart';
import 'package:wavy_app/screens/home_screen/bloc/community_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _advancedDrawerController = AdvancedDrawerController();
  bool isSearchActive = false;
  bool _isNewestAscending = true;
  bool _isLikedAscending = true;
  bool _isDropdownVisible = false;
  final List<String> names = [
    'فاطمة سالم',
    'سارة يوسف',
    'نورة عبدالله',
  ];

  final List<String> profile_img = [
    'https://images.unsplash.com/photo-1564485377539-4af72d1f6a2f?q=80&w=3087&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?q=80&w=3087&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=3087&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
  ];
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CommunityBloc()..add(FetchCommentEvent()),
      child: Builder(builder: (context) {
        print(DefaultTextStyle.of(context).style.fontFamily);
        final bloc = context.read<CommunityBloc>();
        return BlocListener<CommunityBloc, CommunityState>(
          listener: (context, state) {
            if (state is LoadingState) {
              showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                        backgroundColor: Colors.transparent,
                        content: Lottie.asset("assets/json/salon_loading.json"),
                      ));
            }
            if (state is SuccessState) {
              Navigator.pop(context);
            }
            if (state is ErrorState) {
              print(state.msg);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100)),
                    backgroundColor: const Color(0xffBF60EE),
                    content: Text(
                      state.msg,
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    )),
              );
            }
          },
          child: AdvancedDrawer(
            backdrop: Container(
                width: double.infinity,
                height: double.infinity,
                color: const Color(0xff897AFB),
                child: const DrawerScreen()),
            controller: _advancedDrawerController,
            animationCurve: Curves.easeInOut,
            animationDuration: const Duration(milliseconds: 300),
            animateChildDecoration: true,
            rtlOpening: true,
            openScale: 0.75,
            openRatio: 0.65,
            disabledGestures: true,
            childDecoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(30)),
            ),
            drawer: const SizedBox.shrink(),
            child: Scaffold(
              backgroundColor: Colors.white,
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              child: isSearchActive
                                  ? Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Search Bar
                                        SizedBox(
                                          height: 40,
                                          child: Material(
                                            color: Colors.white,
                                            shadowColor: const Color.fromARGB(
                                                255, 232, 231, 231),
                                            elevation: 1,
                                            borderRadius:
                                                BorderRadius.circular(50),
                                            child: CustomSearchBar(
                                              controller: bloc.searchController,
                                              onSubmitted: (value) {
                                                if (value.isNotEmpty) {
                                                  bloc.add(SearchCommentEvent(
                                                      term: value));
                                                } else {
                                                  bloc.add(FetchCommentEvent());
                                                }
                                              },
                                              prefixIcon: GestureDetector(
                                                onTap: () {
                                                  setState(() {
                                                    _isDropdownVisible =
                                                        !_isDropdownVisible;
                                                  });
                                                },
                                                child: _isDropdownVisible
                                                    ? const SizedBox.shrink()
                                                    : const Icon(
                                                        Icons
                                                            .keyboard_arrow_down_outlined,
                                                        size: 30,
                                                        color:
                                                            Color(0xffD9D9D9),
                                                      ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        // Dropdown
                                        if (_isDropdownVisible)
                                          Container(
                                            width: 300,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 5),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              border: Border.all(
                                                  color: Colors.grey.shade300),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey.shade200,
                                                  blurRadius: 4,
                                                  spreadRadius: 2,
                                                ),
                                              ],
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                GestureDetector(
                                                  onTap: () {
                                                    setState(() {
                                                      _isNewestAscending =
                                                          !_isNewestAscending;
                                                      if (_isNewestAscending) {
                                                        bloc.add(
                                                            SortByNewestCommentAscEvent());
                                                      } else {
                                                        bloc.add(
                                                            SortByNewestCommentDescEvent());
                                                      }
                                                      _isDropdownVisible =
                                                          false;
                                                    });
                                                  },
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Icon(
                                                        _isNewestAscending
                                                            ? Icons
                                                                .keyboard_arrow_down_rounded
                                                            : Icons
                                                                .keyboard_arrow_up_rounded,
                                                        color: const Color(
                                                            0xff897AFB),
                                                      ),
                                                      InkWell(
                                                        onTap: () {
                                                          bloc.add(
                                                              SortByNewestCommentEvent());
                                                        },
                                                        child: const Text(
                                                          'الأحدث',
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.grey),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                GestureDetector(
                                                  onTap: () {
                                                    setState(() {
                                                      _isLikedAscending =
                                                          !_isLikedAscending;
                                                      if (_isLikedAscending) {
                                                        bloc.add(
                                                            SortByLikedCommentAscEvent());
                                                      } else {
                                                        bloc.add(
                                                            SortByLikedCommentDescEvent());
                                                      }
                                                      _isDropdownVisible =
                                                          false;
                                                    });
                                                  },
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Icon(
                                                        _isLikedAscending
                                                            ? Icons
                                                                .keyboard_arrow_down_rounded
                                                            : Icons
                                                                .keyboard_arrow_up_rounded,
                                                        color: const Color(
                                                            0xff897AFB),
                                                      ),
                                                      InkWell(
                                                        onTap: () {
                                                          bloc.add(
                                                              SortByLikedCommentEvent());
                                                        },
                                                        child: const Text(
                                                          'التقييم',
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.grey),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                      ],
                                    )
                                  : Row(
                                      children: [
                                        // Search Button
                                        IconButton(
                                          onPressed: () {
                                            setState(() {
                                              isSearchActive = !isSearchActive;
                                              if (!isSearchActive) {
                                                bloc.searchController.clear();
                                                bloc.add(FetchCommentEvent());
                                              }
                                            });
                                          },
                                          icon: const Icon(Icons.search,
                                              color: Color(0xffC2C2C2)),
                                        ),
                                        const SizedBox(width: 115),
                                        const Text(
                                          "المجتمع",
                                          style: TextStyle(
                                              fontSize: 20,
                                              fontFamily: 'Roboto',
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: const BoxDecoration(
                                color: Color(0xff897AFB),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    offset: Offset(0, 2),
                                    blurRadius: 1,
                                    color: Color.fromARGB(255, 158, 149, 224),
                                  )
                                ],
                              ),
                              child: IconButton(
                                onPressed: () {
                                  _handleMenuButtonPressed();
                                },
                                icon: const Icon(Icons.grid_view_outlined,
                                    color: Colors.white),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: BlocBuilder<CommunityBloc, CommunityState>(
                          builder: (context, state) {
                            if (state is LoadingState) {
                              return Center(
                                  child: Lottie.asset(
                                      "assets/json/salon_loading.json"));
                            } else if (state is SuccessState) {
                              final comments = context
                                  .read<CommunityBloc>()
                                  .filteredComments;
                              if (comments.isEmpty) {
                                return const Center(
                                    child: Text('No results found.'));
                              }
                              return ListView.builder(
                                itemCount: comments.length,
                                itemBuilder: (context, index) {
                                  final comment = comments[index];
                                  return CustomHomeListTile(
                                    subTitle: () {
                                      DateTime bookingTime =
                                          DateTime.parse(comment.createdAt);
                                      DateTime now = DateTime.now();
                                      Duration difference =
                                          now.difference(bookingTime);

                                      if (difference.inMinutes < 1) {
                                        return 'منذ لحظات';
                                      } else if (difference.inMinutes < 60) {
                                        return 'منذ ${difference.inMinutes} دقائق';
                                      } else if (difference.inHours < 24) {
                                        return 'منذ ${difference.inHours} ساعات';
                                      } else if (difference.inDays < 7) {
                                        return 'منذ ${difference.inDays} أيام';
                                      } else {
                                        return 'منذ ${difference.inDays ~/ 7} أسابيع';
                                      }
                                    }(),
                                    comment: comment.commentContent,
                                    img: comment.commentImageUrl,
                                    likes: comment.likesCount.toString(),
                                    title: names[index],
                                    profile_img: profile_img[index % 3],
                                  );
                                },
                              );
                            } else if (state is ErrorState) {
                              return const SizedBox.shrink();
                            } else {
                              return const Center(
                                  child: Text('No data available'));
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  void _handleMenuButtonPressed() {
    _advancedDrawerController.showDrawer();
  }
}
