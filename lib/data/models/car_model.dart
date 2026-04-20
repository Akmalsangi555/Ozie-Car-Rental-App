class CarModel {
  final String id;
  final String name;
  final String brand;
  final String type;
  final double pricePerDay;
  final double rating;
  final String imageUrl;
  final String range;
  final String topSpeed;
  final String zeroToSixty;
  final String transmission;
  final String fuelType;
  final int fuelLevel;
  final bool isNew;

  CarModel({
    required this.id,
    required this.name,
    required this.brand,
    required this.type,
    required this.pricePerDay,
    required this.rating,
    required this.imageUrl,
    required this.range,
    required this.topSpeed,
    required this.zeroToSixty,
    required this.transmission,
    required this.fuelType,
    required this.fuelLevel,
    required this.isNew,
  });
}

class MockCars {
  static const String _bmwImg =
      'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=600&h=300&fit=crop';
  static const String _bmwImg2 =
      'https://images.unsplash.com/photo-1617469767053-d3b523a0b982?w=600&h=300&fit=crop';

  static List<CarModel> get all => [
    CarModel(id:'1', name:'BMW X5', brand:'BMW', type:'Sedan', pricePerDay:45,
      rating:4.5, imageUrl:_bmwImg, range:'BMW X5', topSpeed:'130 mph',
      zeroToSixty:'5.3 sec', transmission:'Automatic', fuelType:'Premium Petrol',
      fuelLevel:68, isNew:true),
    CarModel(id:'2', name:'BMW X5', brand:'BMW', type:'Sedan', pricePerDay:45,
      rating:4.5, imageUrl:_bmwImg2, range:'BMW X5', topSpeed:'130 mph',
      zeroToSixty:'5.3 sec', transmission:'Automatic', fuelType:'Premium Petrol',
      fuelLevel:75, isNew:false),
    CarModel(id:'3', name:'BMW X5', brand:'BMW', type:'Sedan', pricePerDay:45,
      rating:4.5, imageUrl:_bmwImg, range:'BMW X5', topSpeed:'130 mph',
      zeroToSixty:'5.3 sec', transmission:'Automatic', fuelType:'Premium Petrol',
      fuelLevel:80, isNew:true),
    CarModel(id:'4', name:'BMW X5', brand:'Honda', type:'SUV', pricePerDay:45,
      rating:4.5, imageUrl:_bmwImg2, range:'BMW X5', topSpeed:'130 mph',
      zeroToSixty:'5.3 sec', transmission:'Automatic', fuelType:'Premium Petrol',
      fuelLevel:60, isNew:false),
    CarModel(id:'5', name:'BMW X5', brand:'Suzuki', type:'Sedan', pricePerDay:45,
      rating:4.5, imageUrl:_bmwImg, range:'BMW X5', topSpeed:'130 mph',
      zeroToSixty:'5.3 sec', transmission:'Automatic', fuelType:'Premium Petrol',
      fuelLevel:90, isNew:true),
  ];
}
