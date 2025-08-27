

class Filter{
  String name;
  String value;
  bool isSelected;
  bool isSpecial;

  Filter({required this.name,this.isSelected = false, this.value = '',this.isSpecial = false});
}
