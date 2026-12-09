package union.view
{
   import game.guildScience.GuildScienceManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ContributeInfoManager
   {
      
      public static const BELLY:int = 1;
      
      public static const GOLD:int = 2;
      
      public static const SAIL:int = 3;
      
      public function ContributeInfoManager()
      {
         super();
      }
      
      public static function parseData(param1:Array) : Array
      {
         var _loc4_:Object = null;
         var _loc5_:String = null;
         var _loc6_:Date = null;
         var _loc7_:String = null;
         var _loc2_:Array = param1 as Array;
         var _loc3_:Array = [];
         for each(_loc4_ in _loc2_)
         {
            _loc5_ = "";
            _loc6_ = new Date(_loc4_.contribute_time * 1000);
            TimeManager.setDateTimezoneOffset(_loc6_);
            _loc7_ = "  --" + _loc6_.fullYear + "-" + checkTime(_loc6_.month + 1) + "-" + checkTime(_loc6_.date) + "  " + checkTime(_loc6_.hours) + "：" + checkTime(_loc6_.minutes) + "：" + checkTime(_loc6_.seconds);
            _loc7_ = _loc7_ + "</font>";
            switch(_loc4_["contribute_type"])
            {
               case BELLY:
                  _loc5_ = StringUtil.substitute(Globalization.getString("guildScience.18"),_loc4_["uname"],_loc4_["contribute_data"],GuildScienceManager.instance.getScienceNameByID(_loc4_["contribute_tech"]),_loc7_);
                  break;
               case GOLD:
                  _loc5_ = StringUtil.substitute(Globalization.getString("guildScience.19"),_loc4_["uname"],_loc4_["contribute_data"],getIntegralByGoldNum(_loc4_["contribute_data"]),_loc7_);
                  break;
               case SAIL:
                  _loc5_ = StringUtil.substitute(Globalization.getString("guildScience.20"),_loc4_["uname"],GuildScienceManager.instance.getScienceNameByID(_loc4_["contribute_tech"]),_loc4_["contribute_data"],_loc7_);
            }
            _loc3_.push(_loc5_);
         }
         return _loc3_;
      }
      
      private static function checkTime(param1:int) : String
      {
         if(param1 < 10)
         {
            return "0" + param1;
         }
         return String(param1);
      }
      
      private static function getIntegralByGoldNum(param1:int) : int
      {
         return int(param1 / 20);
      }
   }
}

