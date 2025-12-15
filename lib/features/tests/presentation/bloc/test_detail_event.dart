part of 'test_detail_bloc.dart';

@immutable
abstract class TestDetailEvent {}

class LoadTestDetail extends TestDetailEvent {
  final int testId;
  LoadTestDetail(this.testId);
}

class DeleteTest extends TestDetailEvent {
  final int testId;
  DeleteTest(this.testId);
}
