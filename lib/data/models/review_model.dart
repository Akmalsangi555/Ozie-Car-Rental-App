class ReviewModel {
  final String authorName;
  final double rating;
  final String comment;
  final String date;

  ReviewModel({required this.authorName, required this.rating, required this.comment, required this.date});
}

class MockReviews {
  static List<ReviewModel> get all => [
    ReviewModel(authorName: 'Ali Ross', rating: 5.0,
      comment: 'Car was exactly as shown in the photos. Minor delay at pickup, but overall a great experience.',
      date: '2 days ago'),
    ReviewModel(authorName: 'Sara M.', rating: 5.0,
      comment: 'Non-smoking and super clean as promised. The ride was smooth even on long drives. Highly recommended.',
      date: '1 week ago'),
    ReviewModel(authorName: 'Ali Ross', rating: 5.0,
      comment: 'Car was exactly as shown in the photos. Minor delay at pickup, but overall a great experience.',
      date: '2 weeks ago'),
    ReviewModel(authorName: 'Sara M.', rating: 4.0,
      comment: 'Non-smoking and super clean as promised. The ride was smooth even on long drives. Highly recommended.',
      date: '3 weeks ago'),
    ReviewModel(authorName: 'Ali Ross', rating: 5.0,
      comment: 'Car was exactly as shown in the photos. Minor delay at pickup, but overall a great experience.',
      date: '1 month ago'),
  ];
}
