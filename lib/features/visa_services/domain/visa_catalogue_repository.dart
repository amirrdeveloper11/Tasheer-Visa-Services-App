import 'visa_category.dart';

abstract interface class VisaCatalogueRepository {
  List<VisaCategoryGroup> getGroups();
}
