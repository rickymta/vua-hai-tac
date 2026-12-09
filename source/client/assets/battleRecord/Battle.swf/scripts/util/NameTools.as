package util
{
   import game.data.MainData;
   
   public class NameTools
   {
      
      public function NameTools()
      {
         super();
      }
      
      public static function filterName(param1:String) : String
      {
         if(!param1)
         {
            param1 = "";
         }
         return param1.replace(/\.s[0-9]+$/,"");
      }
      
      public static function filterMyName(param1:String, param2:int) : String
      {
         if(!param1)
         {
            param1 = "";
         }
         if(MainData.getInstance().userData.uid == param2)
         {
            return filterName(param1);
         }
         return param1;
      }
      
      public static function filterGuildName(param1:String, param2:int) : String
      {
         if(!param1)
         {
            param1 = "";
         }
         if(MainData.getInstance().userData.guild_id == param2)
         {
            return param1.replace(/\.c[0-9]+$/,"");
         }
         return param1;
      }
   }
}

