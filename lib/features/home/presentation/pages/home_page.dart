import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/common/widgets/app_drawer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_bottom_navbar.dart';
import '../../../inbox/presentation/bloc/inbox_bloc.dart';
import '../../../inbox/presentation/bloc/inbox_events.dart';
import '../../../inbox/presentation/pages/inbox_page.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_events.dart';
import '../bloc/home_state.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/home_carousel_section.dart';
import '../widgets/horizontal_items_section.dart';
import '../widgets/more_services_section.dart';
import '../widgets/offers_section.dart';
import '../widgets/promo_banner_section.dart';
import '../widgets/services_grid_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(const HomeStarted());
  }

  void _showActionMessage(BuildContext context, String label) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('$label selected')));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return switch (state) {
          HomeInitial() || HomeLoading() => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
          HomeError(:final message) => Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () =>
                          context.read<HomeBloc>().add(const HomeStarted()),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          HomeLoaded() => _HomeLoadedScaffold(
            state: state,
            onAction: (label) => _showActionMessage(context, label),
          ),
        };
      },
    );
  }
}

class _HomeLoadedScaffold extends StatefulWidget {
  const _HomeLoadedScaffold({
    required this.state,
    required this.onAction,
  });

  final HomeLoaded state;
  final ValueChanged<String> onAction;

  @override
  State<_HomeLoadedScaffold> createState() => _HomeLoadedScaffoldState();
}

class _HomeLoadedScaffoldState extends State<_HomeLoadedScaffold> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final onAction = widget.onAction;
    final feed = state.feed;
    final bloc = context.read<HomeBloc>();
    final isInbox = state.navIndex == 3;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      extendBody: true,
      endDrawer: AppDrawer(onItemTap: onAction),
      appBar: isInbox
          ? InboxAppBar(
              onMenuTap: () => _scaffoldKey.currentState?.openEndDrawer(),
            )
          : HomeAppBar(
              userName: feed.userName,
              avatarPath: feed.userAvatarPath,
              balance: feed.balance,
              onRewardTap: () => onAction('Rewards'),
              onLogoTap: () => _scaffoldKey.currentState?.openEndDrawer(),
            ),
      body: isInbox
          ? InboxBody(
              onBackToHome: () => bloc.add(const HomeNavTabChanged(0)),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  ServicesGridSection(
                    primaryServices: feed.primaryServices,
                    extraServices: feed.extraServices,
                    isExpanded: state.isServicesExpanded,
                    onToggleExpand: () =>
                        bloc.add(const HomeServicesExpandToggled()),
                    onServiceTap: (item) {
                      if (item.title == 'Send Money') {
                        context.push('/send-money');
                      } else {
                        onAction(item.title);
                      }
                    },
                  ),
                  const SizedBox(height: 14),
                  HorizontalItemsSection(
                    title: 'My bKash',
                    items: feed.myBkashItems,
                    onItemTap: (item) => onAction(item.title),
                  ),
                  HomeCarouselSection(
                    banners: feed.carouselBanners,
                    currentIndex: state.carouselIndex,
                    onPageChanged: (index) =>
                        bloc.add(HomeCarouselPageChanged(index)),
                  ),
                  HorizontalItemsSection(
                    title: 'Suggestions',
                    items: feed.suggestions,
                    onItemTap: (item) => onAction(item.title),
                  ),
                  const SizedBox(height: 10),
                  OffersSection(
                    offers: feed.offers,
                    seeAllAssetPath: feed.seeAllOffersAssetPath,
                    onSeeAllTap: () => onAction('All Offers'),
                    onOfferTap: (offer) => onAction(offer.title),
                  ),
                  const SizedBox(height: 10),
                  MoreServicesSection(
                    services: feed.moreServices,
                    onServiceTap: (item) => onAction(item.title),
                  ),
                  PromoBannerSection(
                    promo: feed.promo,
                    onBannerTap: () => onAction('Campaign Banner'),
                    onLearnMoreTap: () => onAction(feed.promo.ctaLabel),
                  ),
                  const SizedBox(height: 96),
                ],
              ),
            ),
      bottomNavigationBar: AppBottomNavbar(
        currentIndex: state.navIndex,
        onTap: (index) {
          if (index == 3) {
            context.read<InboxBloc>().add(const InboxStarted());
          }
          bloc.add(HomeNavTabChanged(index));
        },
      ),
    );
  }
}
