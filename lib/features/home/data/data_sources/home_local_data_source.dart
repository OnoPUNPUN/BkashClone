import '../../../../core/gen/assets.gen.dart';
import '../../domain/entities/home_feed.dart';

abstract interface class HomeLocalDataSource {
  Future<HomeFeed> fetchHomeFeed({
    required String userName,
    required double balance,
  });
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  const HomeLocalDataSourceImpl();

  @override
  Future<HomeFeed> fetchHomeFeed({
    required String userName,
    required double balance,
  }) async {
    return HomeFeed(
      userName: userName,
      userAvatarPath: Assets.images.user.path,
      balance: balance,
      primaryServices: [
        ServiceItem(title: 'Send Money', assetPath: Assets.images.sendMoney.path),
        ServiceItem(
          title: 'Mobile Recharge',
          assetPath: Assets.images.mobileRecharge.path,
        ),
        ServiceItem(title: 'Cash Out', assetPath: Assets.images.cashOut.path),
        ServiceItem(
          title: 'Make Payment',
          assetPath: Assets.images.makePayment.path,
        ),
        ServiceItem(title: 'Add Money', assetPath: Assets.images.addMoney.path),
        ServiceItem(title: 'Pay Bill', assetPath: Assets.images.payBill.path),
        ServiceItem(title: 'Savings', assetPath: Assets.images.savings.path),
        ServiceItem(title: 'Loan', assetPath: Assets.images.loan.path),
        ServiceItem(title: 'bKash to Bank', assetPath: Assets.images.b2b.path),
        ServiceItem(title: 'Remittance', assetPath: Assets.images.remitence.path),
        ServiceItem(
          title: 'Education Fee',
          assetPath: Assets.images.educationfee.path,
        ),
        ServiceItem(title: 'Microfinance', assetPath: Assets.images.mfin.path),
      ],
      extraServices: [
        ServiceItem(title: 'BINIMOY', assetPath: Assets.images.binimoy.path),
        ServiceItem(title: 'Bangla QR', assetPath: Assets.images.banglaQr.path),
      ],
      myBkashItems: [
        ServiceItem(title: 'My Offers', assetPath: Assets.images.myoffer.path),
        ServiceItem(title: 'Save Bills', assetPath: Assets.images.savedbills.path),
        ServiceItem(title: 'Priyo Numbers', assetPath: Assets.images.priyonum.path),
        ServiceItem(title: 'Fahim', assetPath: Assets.images.sendMoney.path),
        ServiceItem(title: 'BPDB(Prepaid)', assetPath: Assets.images.bpdp.path),
        ServiceItem(title: 'Mom', assetPath: Assets.images.mobileRecharge.path),
        ServiceItem(title: 'Adrita', assetPath: Assets.images.sendMoney.path),
        ServiceItem(title: 'Tanvir', assetPath: Assets.images.sendMoney.path),
      ],
      carouselBanners: [
        Assets.images.carousl1.path,
        Assets.images.carousl2.path,
        Assets.images.carousl3.path,
        Assets.images.carousl4.path,
        Assets.images.carousl15.path,
      ],
      suggestions: [
        ServiceItem(title: 'QuizGiri', assetPath: Assets.images.quizeGiri.path),
        ServiceItem(title: 'Daraz', assetPath: Assets.images.daraz2.path),
        ServiceItem(
          title: 'Bangladesh Railway',
          assetPath: Assets.images.bdrail.path,
        ),
        ServiceItem(
          title: 'Shadhin Music',
          assetPath: Assets.images.shadhinMusic.path,
        ),
        ServiceItem(title: 'Surokkha', assetPath: Assets.images.surukka.path),
        ServiceItem(title: 'bdnews24.com', assetPath: Assets.images.bdnews24.path),
        ServiceItem(title: 'Shongjog', assetPath: Assets.images.shongjog.path),
        ServiceItem(title: 'Caretutors', assetPath: Assets.images.caretutors.path),
        ServiceItem(
          title: '10 Minute School',
          assetPath: Assets.images.a10minscl.path,
        ),
        ServiceItem(title: 'Bdjobs', assetPath: Assets.images.bdjobs.path),
        ServiceItem(title: 'Bikroy', assetPath: Assets.images.bikroy.path),
      ],
      offers: [
        OfferItem(
          title: 'Electricity Bill Pay',
          subtitle: 'BDT 200 Gift',
          assetPath: Assets.images.offerbanner1.path,
        ),
        OfferItem(
          title: 'BDT 400 Cashback',
          subtitle: 'Daraz',
          assetPath: Assets.images.offerbanner2.path,
        ),
        OfferItem(
          title: 'BDT 800 Discount',
          subtitle: 'Akash DTH',
          assetPath: Assets.images.offerbanner3.path,
        ),
        OfferItem(
          title: 'Robi',
          subtitle: 'Nonstop Cashback',
          assetPath: Assets.images.offerbanner4.path,
        ),
      ],
      seeAllOffersAssetPath: Assets.images.offerbanner5.path,
      moreServices: [
        ServiceItem(title: 'Tickets', assetPath: Assets.images.tickets.path),
        ServiceItem(title: 'GP Flexiplan', assetPath: Assets.images.ms2.path),
        ServiceItem(title: 'Donation', assetPath: Assets.images.ms3.path),
        ServiceItem(title: 'Insurance', assetPath: Assets.images.ms4.path),
        ServiceItem(title: 'Games', assetPath: Assets.images.ms5.path),
        ServiceItem(title: 'Travel', assetPath: Assets.images.ms6.path),
        ServiceItem(title: 'Shopping', assetPath: Assets.images.ms7.path),
      ],
      promo: PromoCardData(
        bannerAssetPath: Assets.images.banner.path,
        cardAssetPath: Assets.images.banner2.path,
        title: 'Win a World Cup Match Ticket',
        subtitle: 'By recharging and sending a wish',
        ctaLabel: 'Learn More',
      ),
    );
  }
}
