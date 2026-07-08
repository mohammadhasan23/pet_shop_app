import 'package:dio/dio.dart';

import '../../features/user/cart/data/datasources/cart_remote_data_source.dart';
import '../../features/user/cart/data/repositories/cart_repository_impl.dart';
import '../../features/user/cart/presentation/bloc/cart_bloc.dart';
import '../../features/user/home/data/datasource/home_remote_datasource.dart';
import '../../features/user/home/data/datasource/sub_category_remote_datasource.dart';
import '../../features/user/home/data/datasource/product_remote_datasource.dart';

import '../../features/user/home/data/repositories/home_repository.dart';
import '../../features/user/home/data/repositories/sub_category_repository.dart';
import '../../features/user/home/data/repositories/product_repository.dart';

import '../../features/user/home/presentation/bloc/home_bloc.dart';
import '../../features/user/home/presentation/bloc/search_product_bloc.dart';
import '../../features/user/home/presentation/bloc/sub_category_bloc.dart';
import '../../features/user/home/presentation/bloc/product_bloc.dart';

import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repo.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';

import '../../features/user/order_tracking/data/datasources/order_tracking_remote_data_source.dart';
import '../../features/user/order_tracking/data/repositories/order_tracking_repository_impl.dart';
import '../../features/user/order_tracking/presentation/bloc/order_tracking_bloc.dart';
import '../network/dio_client.dart';

class Injection {
  static Dio get dio => DioClient.dio;

  //================ AUTH =================//

  static AuthRemoteDataSource get authRemoteDataSource =>
      AuthRemoteDataSource(dio);

  static AuthRepo get authRepo =>
      AuthRepo(authRemoteDataSource);

  static AuthBloc get authBloc =>
      AuthBloc(authRepo);

  //================ HOME =================//

  static HomeRemoteDataSource get homeRemoteDataSource =>
      HomeRemoteDataSource(dio);

  static HomeRepository get homeRepository =>
      HomeRepository(homeRemoteDataSource);

  static HomeBloc get homeBloc =>
      HomeBloc(homeRepository);

  //================ SUB CATEGORY =================//

  static SubCategoryRemoteDataSource get subCategoryRemoteDataSource =>
      SubCategoryRemoteDataSource(dio);

  static SubCategoryRepository get subCategoryRepository =>
      SubCategoryRepository(subCategoryRemoteDataSource);

  static SubCategoryBloc get subCategoryBloc =>
      SubCategoryBloc(subCategoryRepository);

  //================ PRODUCT =================//
  static ProductRemoteDataSource get productRemoteDataSource =>
      ProductRemoteDataSource(dio);

  static ProductRepository get productRepository =>
      ProductRepository(productRemoteDataSource);

  static ProductBloc get productBloc =>
      ProductBloc(productRepository);

  //================ SEARCH PRODUCT =================//

  static SearchProductBloc get searchProductBloc =>
      SearchProductBloc(productRepository);

//================ CART =================//

  static ICartRemoteDataSource get cartRemoteDataSource =>
      CartRemoteDataSourceImpl(dio);

  static CartRepositoryImpl get cartRepository =>
      CartRepositoryImpl(remoteDataSource: cartRemoteDataSource);

  static CartBloc get cartBloc =>
      CartBloc(cartRepository);

  //================ ORDER TRACKING =================//

  static IOrderTrackingRemoteDataSource get orderTrackingRemoteDataSource =>
      OrderTrackingRemoteDataSourceImpl();

  static OrderTrackingRepositoryImpl get orderTrackingRepository =>
      OrderTrackingRepositoryImpl(remoteDataSource: orderTrackingRemoteDataSource);

  static OrderTrackingBloc get orderTrackingBloc =>
      OrderTrackingBloc(orderTrackingRepository);
}