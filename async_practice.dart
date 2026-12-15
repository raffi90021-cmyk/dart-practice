 Future<String> animearchive() async {

 await Future.delayed(Duration(seconds:3));

 return 'One Piece has 1181+episod.'; 
 }
void main() async {
  print('loading...');

  String result = await animearchive();
  print(result); 
}