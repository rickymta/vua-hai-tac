package ordeal.mvc.data
{
   import game.data.MainData;
   import game.data.formation.FormationsOwnData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDevilFruit;
   import game.manager.XmlManager;
   
   public class PertnerOrdealGiftInfoADT
   {
      
      private var _valueOfAtt:Number;
      
      private var _valueOfAttDef:Number;
      
      private var _valueOfMgi:Number;
      
      private var _valueOfMgiDef:Number;
      
      private var _valueOfKill:Number;
      
      private var _valueOfKillDef:Number;
      
      private var _stringOfAtt:String;
      
      private var _stringOfAttDef:String;
      
      private var _stringOfMgi:String;
      
      private var _stringOfMgiDef:String;
      
      private var _stringOfKill:String;
      
      private var _stringOfKillDef:String;
      
      private var _htid:uint;
      
      private var _level:int;
      
      private var isRole:Boolean;
      
      private var _dressList:Array;
      
      private var _treasureList:Array;
      
      private var _equipList:Array;
      
      private var _fruits:HeroDevilFruit;
      
      public var heroTransNum:int = 0;
      
      public var checkRole:Boolean = false;
      
      private const BASE:uint = 10000;
      
      private var _hid:int;
      
      private var _formationAddonUseable:Boolean;
      
      public function PertnerOrdealGiftInfoADT()
      {
         super();
         this._dressList = [];
         this._treasureList = [];
         this._equipList = [];
      }
      
      public function get htid() : uint
      {
         return this._htid;
      }
      
      public function ini(param1:uint, param2:uint, param3:Array = null, param4:Array = null, param5:HeroDevilFruit = null, param6:int = 0, param7:Boolean = true, param8:Array = null) : void
      {
         this._htid = param1;
         this._hid = param6;
         this._level = param2;
         this._dressList = param3 ? param3 : [];
         this._treasureList = param4 ? param4 : [];
         this._equipList = param8 ? param8 : [];
         this._fruits = param5;
         this._formationAddonUseable = param7;
         this.refesh();
      }
      
      public function refesh() : void
      {
         this.isRole = HeroDataUtil.isRoleHero(this._htid);
         var _loc1_:FormationsOwnData = MainData.getInstance().ownFormationsData;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:Number = 0;
         var _loc7_:Number = 0;
         this._valueOfAtt = (HeroDataUtil.getHeroAttGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfPhyDmgRatioIcs(this._htid) + _loc2_) / this.BASE;
         this._valueOfAttDef = (HeroDataUtil.getHeroAttDefGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfPhyEptRatioIcs(this._htid) + _loc3_) / this.BASE;
         this._valueOfKill = (HeroDataUtil.getHeroKillGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfKillDmgRatioIcs(this._htid) + _loc4_) / this.BASE;
         this._valueOfKillDef = (HeroDataUtil.getHeroKillDefGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfKillEptRatioIcs(this._htid) + _loc5_) / this.BASE;
         this._valueOfMgi = (HeroDataUtil.getHeroMgiGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfMgcDmgRatioIcs(this._htid) + _loc6_) / this.BASE;
         this._valueOfMgiDef = (HeroDataUtil.getHeroMgiDefGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfMgcEptRatioIcs(this._htid) + _loc7_) / this.BASE;
         this._stringOfAtt = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfAtt);
         this._stringOfAttDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfAttDef);
         this._stringOfKill = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfKill);
         this._stringOfKillDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfKillDef);
         this._stringOfMgi = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfMgi);
         this._stringOfMgiDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfMgiDef);
      }
      
      private function getRidePetGift(param1:int) : Number
      {
         var _loc7_:Array = null;
         var _loc2_:int = int(MainData.getInstance().userData.rideId);
         if(_loc2_ == 0)
         {
            return 0;
         }
         var _loc3_:XML = XmlManager.mountsRidingHash[_loc2_];
         var _loc4_:Array = String(_loc3_.@property).split(",");
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = _loc4_[_loc6_].split("|");
            if(_loc7_[0] == param1)
            {
               return _loc7_[1];
            }
            _loc6_++;
         }
         return 0;
      }
      
      public function get valueOfAtt() : Number
      {
         return this._valueOfAtt;
      }
      
      public function get valueOfAttDef() : Number
      {
         return this._valueOfAttDef;
      }
      
      public function get valueOfMgi() : Number
      {
         return this._valueOfMgi;
      }
      
      public function get valueOfMgiDef() : Number
      {
         return this._valueOfMgiDef;
      }
      
      public function get valueOfKill() : Number
      {
         return this._valueOfKill;
      }
      
      public function get valueOfKillDef() : Number
      {
         return this._valueOfKillDef;
      }
      
      public function get stringOfAtt() : String
      {
         return this._stringOfAtt;
      }
      
      public function get stringOfAttDef() : String
      {
         return this._stringOfAttDef;
      }
      
      public function get stringOfMgi() : String
      {
         return this._stringOfMgi;
      }
      
      public function get stringOfMgiDef() : String
      {
         return this._stringOfMgiDef;
      }
      
      public function get stringOfKill() : String
      {
         return this._stringOfKill;
      }
      
      public function get stringOfKillDef() : String
      {
         return this._stringOfKillDef;
      }
      
      public function get level() : int
      {
         return this._level;
      }
   }
}

