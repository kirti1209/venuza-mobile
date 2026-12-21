/// A manually selectable city shown on the location permission screen.
final class VenueCity {
  const VenueCity({required this.id, required this.venueCount});

  final String id;
  final int venueCount;

  static const String bengaluru = 'bengaluru';
  static const String mumbai = 'mumbai';
  static const String delhiNcr = 'delhiNcr';

  static const List<VenueCity> catalog = [
    VenueCity(id: bengaluru, venueCount: 42),
    VenueCity(id: mumbai, venueCount: 58),
    VenueCity(id: delhiNcr, venueCount: 49),
  ];

  @override
  bool operator ==(Object other) {
    return other is VenueCity &&
        other.id == id &&
        other.venueCount == venueCount;
  }

  @override
  int get hashCode => Object.hash(id, venueCount);
}
