import 'package:get_it/get_it.dart';

import '../network/dio_client.dart';
import '../../features/auth/data/datasources/auth_local_data_source.dart';
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/get_session.dart';
import '../../features/auth/domain/usecases/login.dart';
import '../../features/auth/domain/usecases/logout.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/touring/data/datasources/touring_local_data_source.dart';
import '../../features/touring/data/datasources/touring_location_data_source.dart';
import '../../features/touring/data/repositories/touring_repository_impl.dart';
import '../../features/touring/data/services/touring_tracking_service.dart';
import '../../features/touring/domain/repositories/touring_repository.dart';
import '../../features/touring/domain/usecases/delete_tour.dart';
import '../../features/touring/domain/usecases/export_tour.dart';
import '../../features/touring/domain/usecases/finish_tour.dart';
import '../../features/touring/domain/usecases/get_active_tour.dart';
import '../../features/touring/domain/usecases/get_tour_detail.dart';
import '../../features/touring/domain/usecases/get_tour_history.dart';
import '../../features/touring/domain/usecases/start_tour.dart';
import '../../features/touring/domain/usecases/watch_tracking.dart';
import '../../features/touring/domain/usecases/get_tour_stats.dart';
import '../../features/touring/presentation/bloc/touring_bloc.dart';
import '../../features/touring/presentation/bloc/touring_history_bloc.dart';
import '../../features/touring/presentation/bloc/touring_detail_bloc.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Core
  getIt.registerLazySingleton<DioClient>(() => DioClient());

  // Register data sources, repositories, use cases, and blocs here
  _registerDataSources();
  _registerRepositories();
  _registerUseCases();
  _registerBlocs();
}

void _registerDataSources() {
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    AuthRemoteDataSourceDummy.new,
  );
  getIt.registerLazySingleton<AuthLocalDataSource>(
    AuthLocalDataSourceImpl.new,
  );
  getIt.registerLazySingleton<TouringLocationDataSource>(
    TouringLocationDataSourceImpl.new,
  );
  getIt.registerLazySingleton<TouringLocalDataSource>(
    TouringLocalDataSourceImpl.new,
  );
  getIt.registerLazySingleton<TouringTrackingService>(
    () => TouringTrackingService(
      localDataSource: getIt<TouringLocalDataSource>(),
      locationDataSource: getIt<TouringLocationDataSource>(),
    ),
  );
}

void _registerRepositories() {
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: getIt<AuthRemoteDataSource>(),
      localDataSource: getIt<AuthLocalDataSource>(),
    ),
  );
  getIt.registerLazySingleton<TouringRepository>(
    () => TouringRepositoryImpl(
      localDataSource: getIt<TouringLocalDataSource>(),
      trackingService: getIt<TouringTrackingService>(),
    ),
  );
}

void _registerUseCases() {
  getIt.registerLazySingleton(() => Login(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => Logout(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => GetSession(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => StartTour(getIt<TouringRepository>()));
  getIt.registerLazySingleton(() => FinishTour(getIt<TouringRepository>()));
  getIt.registerLazySingleton(() => WatchTracking(getIt<TouringRepository>()));
  getIt.registerLazySingleton(() => GetActiveTour(getIt<TouringRepository>()));
  getIt.registerLazySingleton(() => GetTourHistory(getIt<TouringRepository>()));
  getIt.registerLazySingleton(() => GetTourDetail(getIt<TouringRepository>()));
  getIt.registerLazySingleton(() => DeleteTour(getIt<TouringRepository>()));
  getIt.registerLazySingleton(() => ExportTour(getIt<TouringRepository>()));
  getIt.registerLazySingleton(() => GetTourStats(getIt<TouringRepository>()));
}

void _registerBlocs() {
  getIt.registerFactory(
    () => AuthBloc(
      login: getIt<Login>(),
      logout: getIt<Logout>(),
      getSession: getIt<GetSession>(),
    ),
  );
  getIt.registerFactory(
    () => TouringBloc(
      startTour: getIt<StartTour>(),
      finishTour: getIt<FinishTour>(),
      watchTracking: getIt<WatchTracking>(),
      getActiveTour: getIt<GetActiveTour>(),
      exportTour: getIt<ExportTour>(),
    ),
  );
  getIt.registerFactory(
    () => TouringHistoryBloc(
      getTourHistory: getIt<GetTourHistory>(),
      deleteTour: getIt<DeleteTour>(),
      getTourStats: getIt<GetTourStats>(),
    ),
  );
  getIt.registerFactory(
    () => TouringDetailBloc(
      getTourDetail: getIt<GetTourDetail>(),
      getTourStats: getIt<GetTourStats>(),
      exportTour: getIt<ExportTour>(),
    ),
  );
}
