import 'package:plantika/features/sample/domain/entities/sample_data.dart';

abstract class SampleDataRepository {
  Future<SampleData> getSampleData();
}
