import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../dto/entities/landing_entity.dart';

abstract interface class LandingRepository {
  /// Returns the bundled [LandingEntity], ready even when GitHub is out of reach.
  Future<Result<LandingEntity>> getBundledLanding(String languageCode);

  /// Returns the [LandingEntity] in the GitHub repository now.
  Future<Result<LandingEntity>> getLatestLanding(String languageCode);
}
