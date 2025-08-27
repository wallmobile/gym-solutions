class LocalMealData {
  final String mealId;
  final String itemId;
  final String recordId;
  final String image;
  final String quantity;
  final String quantityUnits;
  final String protiensInGms;
  final String fatsInGms;
  final String carbsInGms;
  final String fibersInGms;
  final String calories;
  final String masterItemId;
  final String primarySource;
  final String isVeg;
  final String isVerified;
  bool isFavorite;
  final String quantityInMl;
  final String quantityInGms;
  final String catergoryId;
  final String foodSubType;
  final String isAddedByTrainer;
  final String challenged;
  final String taskId;
  final String itemName;
  final String isLogged;
  final String catergoryName;
  final String isSelfAdded;
  final String isRecipe;
  String prepTime;
  String pdfLink;
  String videoLink;
  String date;
  String notes;

  LocalMealData({
    required this.mealId,
    required this.itemId,
    required this.recordId,
    required this.image,
    required this.quantity,
    required this.quantityUnits,
    required this.protiensInGms,
    required this.fatsInGms,
    required this.carbsInGms,
    required this.fibersInGms,
    required this.calories,
    required this.masterItemId,
    required this.primarySource,
    required this.isVeg,
    required this.isVerified,
    required this.isFavorite,
    required this.quantityInMl,
    required this.quantityInGms,
    required this.catergoryId,
    required this.foodSubType,
    required this.isAddedByTrainer,
    required this.challenged,
    required this.taskId,
    required this.itemName,
    required this.isLogged,
    required this.catergoryName,
    required this.isSelfAdded,
    required this.isRecipe,
    this.date = '',
    this.notes = '',
    this.pdfLink = '',
    this.prepTime = '',
    this.videoLink = '',
  });

  Map<String, dynamic> toJson() => {
        'mealId': mealId,
        'itemId': itemId,
        'recordId': recordId,
        'image': image,
        'quantity': quantity,
        'quantityUnits': quantityUnits,
        'protiensInGms': protiensInGms,
        'fatsInGms': fatsInGms,
        'carbsInGms': carbsInGms,
        'fibersInGms': fibersInGms,
        'calories': calories,
        'masterItemId': masterItemId,
        'primarySource': primarySource,
        'IsVeg': isVeg,
        'IsVerified': isVerified,
        'IsFavorite': isFavorite ? "1" : "0",
        'quantityInMl': quantityInMl,
        'quantityInGms': quantityInGms,
        'catergoryId': catergoryId,
        'foodSubType': foodSubType,
        'IsAddedByTrainer': isAddedByTrainer,
        'challenged': challenged,
        'taskId': taskId,
        'itemName': itemName,
        'isLogged': isLogged,
        'catergoryName': catergoryName,
        'isSelfAdded': isSelfAdded
      };

  factory LocalMealData.fromJson(Map<String, dynamic> json) {
    return LocalMealData(
      mealId: json['mealId'],
      itemId: json['itemId'],
      recordId: json['recordId'],
      image: json['image'],
      quantity: json['quantity'],
      quantityUnits: json['quantityUnits'],
      protiensInGms: json['protiensInGms'],
      fatsInGms: json['fatsInGms'],
      carbsInGms: json['carbsInGms'],
      fibersInGms: json['fibersInGms'],
      calories: json['calories'],
      masterItemId: json['masterItemId'],
      primarySource: json['primarySource'],
      isVeg: json['IsVeg'],
      isVerified: json['IsVerified'],
      isFavorite: json['IsFavorite'] == '1',
      quantityInMl: json['quantityInMl'],
      quantityInGms: json['quantityInGms'],
      catergoryId: json['catergoryId'],
      foodSubType: json['foodSubType'],
      isAddedByTrainer: json['IsAddedByTrainer'],
      challenged: json['challenged'],
      taskId: json['taskId'],
      itemName: json['itemName'],
      isLogged: json['isLogged'],
      catergoryName: json['catergoryName'],
      isSelfAdded: json['isSelfAdded'],
      isRecipe: json["IsRecipe"] ?? "0",
      date: json["Date"] ?? "",
      notes: json["Notes"] ?? "",
      videoLink: json["VideoLink"] ?? "",
      prepTime: json["PrepTime"] ?? "",
      pdfLink: json["PdfLink"] ?? "",
    );
  }
}
