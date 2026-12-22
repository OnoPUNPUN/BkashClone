import 'package:equatable/equatable.dart';

enum ContactGroup { myAccount, recents, allContacts }

class SendMoneyContact extends Equatable {
  const SendMoneyContact({
    required this.id,
    required this.name,
    required this.phone,
    required this.avatarPath,
    required this.group,
  });

  final String id;
  final String name;
  final String phone;
  final String avatarPath;
  final ContactGroup group;

  @override
  List<Object?> get props => [id, name, phone, avatarPath, group];
}
