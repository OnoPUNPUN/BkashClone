import '../../../../core/gen/assets.gen.dart';
import '../../domain/entities/send_money_contact.dart';
import '../../domain/entities/send_money_purpose.dart';

abstract interface class SendMoneyLocalDataSource {
  List<SendMoneyContact> fetchContacts({
    required String myName,
    required String myPhone,
  });

  List<SendMoneyPurpose> fetchPurposes();
}

class SendMoneyLocalDataSourceImpl implements SendMoneyLocalDataSource {
  const SendMoneyLocalDataSourceImpl();

  @override
  List<SendMoneyContact> fetchContacts({
    required String myName,
    required String myPhone,
  }) {
    final avatar = Assets.images.user.path;
    return [
      if (myName.isNotEmpty)
        SendMoneyContact(
          id: 'self_1',
          name: myName,
          phone: myPhone,
          avatarPath: avatar,
          group: ContactGroup.myAccount,
        ),
      SendMoneyContact(
        id: 'rec_1',
        name: 'Ryan Reynolds',
        phone: '01712345678',
        avatarPath: avatar,
        group: ContactGroup.recents,
      ),
      SendMoneyContact(
        id: 'rec_2',
        name: 'Tony Stark',
        phone: '01812345678',
        avatarPath: avatar,
        group: ContactGroup.recents,
      ),
      SendMoneyContact(
        id: 'rec_3',
        name: 'Elon Musk',
        phone: '01912345678',
        avatarPath: avatar,
        group: ContactGroup.recents,
      ),
      SendMoneyContact(
        id: 'con_1',
        name: 'Anik',
        phone: '01612345671',
        avatarPath: avatar,
        group: ContactGroup.allContacts,
      ),
      SendMoneyContact(
        id: 'con_2',
        name: 'Amar',
        phone: '01612345672',
        avatarPath: avatar,
        group: ContactGroup.allContacts,
      ),
      SendMoneyContact(
        id: 'con_3',
        name: 'Akbar',
        phone: '01612345673',
        avatarPath: avatar,
        group: ContactGroup.allContacts,
      ),
      SendMoneyContact(
        id: 'con_4',
        name: 'Anthony',
        phone: '01612345674',
        avatarPath: avatar,
        group: ContactGroup.allContacts,
      ),
      SendMoneyContact(
        id: 'con_5',
        name: 'Fahim',
        phone: '01512345675',
        avatarPath: avatar,
        group: ContactGroup.allContacts,
      ),
      SendMoneyContact(
        id: 'con_6',
        name: 'Adrita',
        phone: '01312345676',
        avatarPath: avatar,
        group: ContactGroup.allContacts,
      ),
    ];
  }

  @override
  List<SendMoneyPurpose> fetchPurposes() {
    return [
      SendMoneyPurpose(
        id: 'send_money',
        title: 'Send Money',
        assetPath: Assets.images.sendMoney.path,
      ),
      SendMoneyPurpose(
        id: 'gift',
        title: 'Gift',
        assetPath: Assets.images.gift.path,
      ),
      SendMoneyPurpose(
        id: 'birthday',
        title: 'Birthday',
        assetPath: Assets.images.birthday.path,
      ),
      SendMoneyPurpose(
        id: 'wedding',
        title: 'Wedding',
        assetPath: Assets.images.wedding.path,
      ),
      SendMoneyPurpose(
        id: 'thanks',
        title: 'Thank you',
        assetPath: Assets.images.thanks.path,
      ),
    ];
  }
}
