import 'dart:math';
void main()
{
  var name1=Profile('Vinsmoke Sanji','black leg sanji','3/2',21,'one piece',1032000000,'Ifrit Jambe');
  var name2=Profile('Sano Manjiro', '	Invincible Mikey', '8/20',28 , 'Tokyo Revengers',0,'Fighting');
  var name3=Profile('Katsuki Bakugo', 'Dynamight', '4/20', 23, 'My Hero Academy',0,'Explosion');

  print(name1.format());
  print('-------------------');
  print(name2.format());
  print('-------------------');
  print(name3.format());
  print('-------------------');
  
  var list = Collection<Profile>('Character list', [name1,name2,name3]);
  var random = list.randomItem();
  print(random.format());
}

class Profile 
{ 
  String name;
  String birthday; 
  String animename;
  String nickname;
  int age;
  int reward;
  String power;

  Profile(this.name,this.nickname,this.birthday,this.age,this.animename,this.reward,this.power);

  String format()
  {
    return 'Name:$name\nNickname:$nickname\nBirthday:$birthday\nAge:$age\nAnime:$animename\nReward:$reward\nPower:$power';
  }
  

}
class Collection<T> {
  String name;
  List<T> data;
  Collection(this.name, this.data);
  T randomItem() {
   if(data.isEmpty)
   {
    throw Exception('Collection is empty');
   }
   return data[Random().nextInt(data.length)];
  }
}