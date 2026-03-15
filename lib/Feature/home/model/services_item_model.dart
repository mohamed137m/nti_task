import 'package:project/constants/assets.dart';

class ServicesItemModel {
  final String image;
  final String title;

  ServicesItemModel({required this.image, required this.title});
}

List<ServicesItemModel> listModelServices = [
  ServicesItemModel(image: Assets.assetsImageOdontology, title: 'Odontology'),
  ServicesItemModel(image: Assets.assetsImageBrain, title: 'Neurology'),
  ServicesItemModel(image: Assets.assetsImageHeart, title: 'Cardiology'),
];
