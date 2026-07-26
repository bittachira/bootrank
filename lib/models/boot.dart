class Boot {
  final String brand;
  final String model;
  final String tier;
  final String surface;

  final double bootRankScore;
  final double communityScore;

  final int weight;

  final String image;

  final String description;

  final List<String> technologies;
  final List<String> pros;
  final List<String> cons;

  final String fit;
  final String upper;
  final String soleplate;

  final bool wideFeetFriendly;

  final int speed;
  final int touch;
  final int comfort;
  final int traction;
  final int stability;
  final int durability;
  final int weightScore;

  const Boot({
    required this.brand,
    required this.model,
    required this.tier,
    required this.surface,
    required this.bootRankScore,
    required this.communityScore,
    required this.weight,
    required this.image,
    required this.description,
    required this.technologies,
    required this.pros,
    required this.cons,
    required this.fit,
    required this.upper,
    required this.soleplate,
    required this.wideFeetFriendly,
    required this.speed,
    required this.touch,
    required this.comfort,
    required this.traction,
    required this.stability,
    required this.durability,
    required this.weightScore,
  });

  factory Boot.fromJson(Map<String, dynamic> json) {
    return Boot(
      brand: json['brand'],
      model: json['model'],
      tier: json['tier'],
      surface: json['surface'],

      bootRankScore: (json['bootRankScore'] as num).toDouble(),
      communityScore: (json['communityScore'] as num).toDouble(),

      weight: json['weight'],

      image: json['image'],

      description: json['description'],

      technologies: List<String>.from(json['technologies']),
      pros: List<String>.from(json['pros']),
      cons: List<String>.from(json['cons']),

      fit: json['fit'],
      upper: json['upper'],
      soleplate: json['soleplate'],

      wideFeetFriendly: json['wideFeetFriendly'],

      speed: json['speed'],
      touch: json['touch'],
      comfort: json['comfort'],
      traction: json['traction'],
      stability: json['stability'],
      durability: json['durability'],
      weightScore: json['weightScore'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'brand': brand,
      'model': model,
      'tier': tier,
      'surface': surface,
      'bootRankScore': bootRankScore,
      'communityScore': communityScore,
      'weight': weight,
      'image': image,
      'description': description,
      'technologies': technologies,
      'pros': pros,
      'cons': cons,
      'fit': fit,
      'upper': upper,
      'soleplate': soleplate,
      'wideFeetFriendly': wideFeetFriendly,
      'speed': speed,
      'touch': touch,
      'comfort': comfort,
      'traction': traction,
      'stability': stability,
      'durability': durability,
      'weightScore': weightScore,
    };
  }
}