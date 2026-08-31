class OrderCard {
  final List<String> imageUrls;
  const OrderCard({required this.imageUrls});
}
void main() {
  const children = const [
    OrderCard(imageUrls: ['url1']),
  ];
  print(children);
}
