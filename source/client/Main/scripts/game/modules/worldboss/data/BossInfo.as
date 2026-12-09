package game.modules.worldboss.data
{
   import game.manager.XmlManager;
   import mmo.utils.CountTimer;
   import util.time.TimeManager;
   
   public class BossInfo
   {
      
      private static var _ins:BossInfo;
      
      public var bossName:String;
      
      private var _bossId:int;
      
      public var level:int;
      
      public var max_hp:int;
      
      public var hp:int;
      
      public var inspire:int;
      
      public var user_count:int;
      
      public var revive:int;
      
      private var _last_attack_time:Number;
      
      public var flags:Boolean;
      
      public var attack_list:Array;
      
      public var attack_group:Object;
      
      public var myAttackHp:int;
      
      public var savedFormation:Boolean;
      
      public var isUseFormation:Boolean;
      
      private var cdTimer:CountTimer;
      
      public function BossInfo()
      {
         super();
      }
      
      public static function ins() : BossInfo
      {
         !_ins && (_ins = new BossInfo());
         return _ins;
      }
      
      public static function getBossXml(param1:int) : XML
      {
         var bossid:int = param1;
         return XmlManager.worldBossConf.elements().(@id == bossid)[0];
      }
      
      public static function getInspireXml() : XML
      {
         return XmlManager.worldBossInspireConf.elements()[0] as XML;
      }
      
      public static function getReviveGold() : int
      {
         return int(BossInfo.getInspireXml().@vipGoldStart) + int(BossInfo.getInspireXml().@vipGoldAdd) * BossInfo.ins().revive;
      }
      
      public function set bossId(param1:int) : void
      {
         var value:int = param1;
         this._bossId = value;
         this.bossName = XmlManager.worldBossConf.elements().(@id == value)[0].@name;
      }
      
      public function get bossId() : int
      {
         return this._bossId;
      }
      
      public function getproportion(param1:int) : String
      {
         var _loc2_:Number = param1 / this.max_hp * 1000 >> 0;
         _loc2_ /= 10;
         return _loc2_.toFixed(1);
      }
      
      public function clearCd() : void
      {
         this.flags = true;
      }
      
      public function hasCd() : Boolean
      {
         var _loc1_:XML = getInspireXml();
         var _loc2_:int = int(_loc1_.@fightCdTime);
         var _loc3_:int = int(_loc1_.@clearCDTime);
         var _loc4_:Number = this.flags ? this.last_attack_time - _loc3_ : this.last_attack_time;
         if(_loc4_ + _loc2_ > TimeManager.getInstance().getTime() / 1000)
         {
            return true;
         }
         return false;
      }
      
      public function cdTime() : Number
      {
         var _loc1_:XML = getInspireXml();
         var _loc2_:int = int(_loc1_.@fightCdTime);
         var _loc3_:int = int(_loc1_.@clearCDTime);
         var _loc4_:Number = this.flags ? this.last_attack_time - _loc3_ : this.last_attack_time;
         return _loc4_ + _loc2_ - TimeManager.getInstance().getTime() / 1000;
      }
      
      public function read(param1:Object) : void
      {
         var _loc2_:Object = null;
         this.attack_list = [];
         for each(_loc2_ in param1["attack_list"])
         {
            this.attack_list.push(_loc2_);
         }
         this.attack_group = param1["attack_group"];
         this.hp = param1.hp;
         this.max_hp = param1.max_hp;
         this.level = param1.level;
         this.user_count = param1.user_count;
         this.inspire = param1.inspire;
         this.revive = param1.revive;
         this.last_attack_time = param1.last_attack_time;
         this.flags = param1.flags;
         this.myAttackHp = param1.attack_hp;
         this.savedFormation = param1.savedFormation;
         this.isUseFormation = param1.isUseFormation;
      }
      
      public function set last_attack_time(param1:Number) : void
      {
         this._last_attack_time = TimeManager.setTimezoneOffset(param1 * 1000).time / 1000;
      }
      
      public function get last_attack_time() : Number
      {
         return this._last_attack_time;
      }
   }
}

