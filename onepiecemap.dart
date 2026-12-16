void main()
{
  Map<String, String> newworld=
  {
      'Entrance Portal':'Fish-Man Island', 
      'first':'Punk Hazard',
      'second':'Dressrosa',
      'third':'Zou',
      'fourth':'Whole Cake Island',
      'fifth':'Wano',
      'sixth':'Egghead',
      'seventh':'Elbaf'
  };

  newworld['eighth']='\nLodestar Island';
  
  for  (var entry in newWorld.entries) 
  {
    print('${entry.key}: ${entry.value}');
  }
}