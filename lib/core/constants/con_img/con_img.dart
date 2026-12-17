const Map<String, String> taskImages = {
  'poem': 'https://picsum.photos/id/24/300/200',
  'movie': 'https://picsum.photos/id/180/300/200',
  'documentary': 'https://picsum.photos/id/180/300/200',
  'code': 'https://picsum.photos/id/0/300/200',
  'learn': 'https://picsum.photos/id/20/300/200',
  'bake': 'https://picsum.photos/id/292/300/200',
  'pie': 'https://picsum.photos/id/292/300/200',
  'cookbook': 'https://picsum.photos/id/225/300/200',
  'friend': 'https://picsum.photos/id/338/300/200',
  'game': 'https://picsum.photos/id/96/300/200',
  'football': 'https://picsum.photos/id/73/300/200',
  'trip': 'https://picsum.photos/id/1036/300/200',
  'vacation': 'https://picsum.photos/id/1036/300/200',
  'hike': 'https://picsum.photos/id/1018/300/200',
  'park': 'https://picsum.photos/id/1018/300/200',
  'gym': 'https://picsum.photos/id/416/300/200',
  'car': 'https://picsum.photos/id/111/300/200',
  'house': 'https://picsum.photos/id/164/300/200',
  'photo': 'https://picsum.photos/id/250/300/200',
  'draw': 'https://picsum.photos/id/1080/300/200',
};

const String defaultImage = 'https://picsum.photos/id/10/300/200';

String imageForTask(String title) {
  final lower = title.toLowerCase();
  for (final entry in taskImages.entries) {
    if (lower.contains(entry.key)) return entry.value;
  }
  return defaultImage;
}
