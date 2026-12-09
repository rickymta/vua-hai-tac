package talks.ui
{
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import util.Globalization;
   
   public class TalksTool
   {
      
      public static var fields:Object = {
         "belly":Globalization.getString("talks.18"),
         "gold":Globalization.getString("talks.14"),
         "fatigue":Globalization.getString("talks.19"),
         "prestige":Globalization.getString("talks.20"),
         "experience":Globalization.getString("talks.21"),
         "success":Globalization.getString("talks.22")
      };
      
      public function TalksTool()
      {
         super();
      }
      
      public static function getAwardText(param1:Object) : String
      {
         if(param1.name == "fatigue")
         {
            return fields[param1.name] + "-" + param1.value;
         }
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.roleModle;
         var _loc3_:int = int(_loc2_.level);
         if(param1.name == "belly")
         {
            return fields[param1.name] + "+" + int(param1.value) * _loc3_;
         }
         if(param1.name == "experience")
         {
            return fields[param1.name] + "+" + int(param1.value) * _loc3_;
         }
         return fields[param1.name] + (param1.value < 0 ? "-" + param1.value : "+" + param1.value);
      }
   }
}

