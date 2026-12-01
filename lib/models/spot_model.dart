class SpotModel {
  final String id;
  final String title;
  final String city;
  final String type;
  final String photoUrl;
  final double score;
  final int ticketPrice;
  final String timeEstimate;
  final String note;
  bool isSaved;

  SpotModel({
    required this.id,
    required this.title,
    required this.city,
    required this.type,
    required this.photoUrl,
    required this.score,
    required this.ticketPrice,
    required this.timeEstimate,
    required this.note,
    this.isSaved = false,
  });
}