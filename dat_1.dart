void main ()
{
 Map<int, String> Animes = 
 {
     1:"One Peice",
     2:"Tokyo Revengers",
     3:"Boku no Hero Academy",
     4:"Jujutsu Kaisen"
 };
  Animes[5] = "Fool Nitgh"; 
 print(Animes.containsValue("Fool Nitgh"));
 
 print(Animes.values); 
}