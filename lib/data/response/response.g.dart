// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************



RestaurantDataResponse _$RestaurantDataResponseFromJson(
  Map<String, dynamic> json,
) => RestaurantDataResponse(
  json['title'] as String?,
  json['address'] as String?,
  json['available'] as String?,
  (json['dates'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$RestaurantDataResponseToJson(
  RestaurantDataResponse instance,
) => <String, dynamic>{
  'title': instance.title,
  'address': instance.address,
  'available': instance.available,
  'dates': instance.dates,
};

HomeDataResponse _$HomeDataResponseFromJson(Map<String, dynamic> json) =>
    HomeDataResponse(
        (json['data'] as List<dynamic>?)
            ?.map(
              (e) => RestaurantDataResponse.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      )
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$HomeDataResponseToJson(HomeDataResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
