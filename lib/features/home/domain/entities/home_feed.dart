import 'package:equatable/equatable.dart';

class ServiceItem extends Equatable {
  const ServiceItem({
    required this.title,
    required this.assetPath,
  });

  final String title;
  final String assetPath;

  @override
  List<Object?> get props => [title, assetPath];
}

class OfferItem extends Equatable {
  const OfferItem({
    required this.title,
    required this.subtitle,
    required this.assetPath,
  });

  final String title;
  final String subtitle;
  final String assetPath;

  @override
  List<Object?> get props => [title, subtitle, assetPath];
}

class PromoCardData extends Equatable {
  const PromoCardData({
    required this.bannerAssetPath,
    required this.cardAssetPath,
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
  });

  final String bannerAssetPath;
  final String cardAssetPath;
  final String title;
  final String subtitle;
  final String ctaLabel;

  @override
  List<Object?> get props => [
    bannerAssetPath,
    cardAssetPath,
    title,
    subtitle,
    ctaLabel,
  ];
}

class HomeFeed extends Equatable {
  const HomeFeed({
    required this.userName,
    required this.userAvatarPath,
    required this.balance,
    required this.primaryServices,
    required this.extraServices,
    required this.myBkashItems,
    required this.carouselBanners,
    required this.suggestions,
    required this.offers,
    required this.seeAllOffersAssetPath,
    required this.moreServices,
    required this.promo,
  });

  final String userName;
  final String userAvatarPath;
  final double balance;
  final List<ServiceItem> primaryServices;
  final List<ServiceItem> extraServices;
  final List<ServiceItem> myBkashItems;
  final List<String> carouselBanners;
  final List<ServiceItem> suggestions;
  final List<OfferItem> offers;
  final String seeAllOffersAssetPath;
  final List<ServiceItem> moreServices;
  final PromoCardData promo;

  @override
  List<Object?> get props => [
    userName,
    userAvatarPath,
    balance,
    primaryServices,
    extraServices,
    myBkashItems,
    carouselBanners,
    suggestions,
    offers,
    seeAllOffersAssetPath,
    moreServices,
    promo,
  ];
}
