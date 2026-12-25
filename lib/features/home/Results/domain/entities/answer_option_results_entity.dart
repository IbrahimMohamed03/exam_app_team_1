import 'package:equatable/equatable.dart';

class AnswerOptionDetailEntity extends Equatable {
  final String key;
  final String text;

  @override
  List<Object?> get props => [key, text];

  const AnswerOptionDetailEntity({required this.key, required this.text});
}
