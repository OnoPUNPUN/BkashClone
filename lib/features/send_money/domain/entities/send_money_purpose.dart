import 'package:equatable/equatable.dart';

class SendMoneyPurpose extends Equatable {
  const SendMoneyPurpose({
    required this.id,
    required this.title,
    required this.assetPath,
  });

  final String id;
  final String title;
  final String assetPath;

  @override
  List<Object?> get props => [id, title, assetPath];
}
