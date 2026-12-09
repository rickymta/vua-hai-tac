package game.modules.union.proxys
{
   import game.xmlParsers.upgrade.UpgradeManager;
   
   public class GuildScience implements IGuildScience
   {
      
      private var _id:int;
      
      private var _name:String;
      
      private var _desc:String;
      
      private var _icon:String;
      
      private var _level:int;
      
      private var _value:int;
      
      private var _maxValue:int;
      
      public function GuildScience(param1:int, param2:int, param3:XMLList)
      {
         super();
         this._value = param2;
         this._level = param1;
         this._id = param3.@id;
         this._name = param3.@name;
         this._icon = param3.@icon;
         this._desc = param3.@desc;
         this._maxValue = UpgradeManager.instance.getNeedExpBylevel(this.getUpgradeID(this._id),this._level + 1);
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function get desc() : String
      {
         return this._desc;
      }
      
      public function get icon() : String
      {
         return this._icon;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function get value() : int
      {
         return this._value;
      }
      
      public function get maxValue() : int
      {
         return this._maxValue;
      }
      
      private function getUpgradeID(param1:int) : int
      {
         switch(param1)
         {
            case GuildInfoProxy.SCIENCE_GUILDLEVEL:
               return 10001;
            case GuildInfoProxy.SCIENCE_RESOURCE:
               return 10002;
            case GuildInfoProxy.SCIENCE_EXPLEVEL:
               return 10003;
            case GuildInfoProxy.SCIENCE_EXPERIENCE_LEVEL:
               return 10004;
            case GuildInfoProxy.SCIENCE_BANQUET_LEVEL:
               return 10005;
            default:
               throw new Error("不存在该科技" + this._id);
         }
      }
   }
}

