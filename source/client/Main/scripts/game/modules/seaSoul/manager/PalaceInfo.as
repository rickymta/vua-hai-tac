package game.modules.seaSoul.manager
{
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   
   public class PalaceInfo
   {
      
      private var _sonPalaceXML:XML;
      
      public function PalaceInfo(param1:XML)
      {
         super();
         this._sonPalaceXML = param1;
      }
      
      public function get palaceName() : String
      {
         return this._sonPalaceXML.@name;
      }
      
      public function get sonPalaceImgUrl() : String
      {
         return this._sonPalaceXML.@icon;
      }
      
      public function get sonPalaceEffect() : int
      {
         return int(this._sonPalaceXML.@type);
      }
      
      public function get addPropertyId() : int
      {
         return int(this._sonPalaceXML.@affixId);
      }
      
      public function get addPropertyValue() : Number
      {
         return Number(this._sonPalaceXML.@affixValue);
      }
      
      public function get sonPalaceNormalSkillId() : int
      {
         var _loc2_:String = null;
         var _loc3_:HeroDetailData = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc1_:Array = String(this._sonPalaceXML.@normalSkill).split(",");
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = MainData.getInstance().groupData.roleModle;
            _loc4_ = _loc3_.htid;
            _loc5_ = _loc2_.split("|");
            if(int(_loc5_[0]) == _loc4_)
            {
               return int(_loc5_[1]);
            }
         }
         return 0;
      }
      
      public function get sonPalaceRageSkillId() : int
      {
         var _loc2_:String = null;
         var _loc3_:HeroDetailData = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc1_:Array = String(this._sonPalaceXML.@angerSkill).split(",");
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = MainData.getInstance().groupData.roleModle;
            _loc4_ = _loc3_.htid;
            _loc5_ = _loc2_.split("|");
            if(int(_loc5_[0]) == _loc4_)
            {
               return int(_loc5_[1]);
            }
         }
         return 0;
      }
      
      public function get starfishIds() : Array
      {
         var _loc3_:String = null;
         var _loc1_:Array = String(this._sonPalaceXML.@starfishId).split(",");
         var _loc2_:Array = [];
         for each(_loc3_ in _loc1_)
         {
            _loc2_.push(int(_loc3_));
         }
         return _loc2_;
      }
      
      public function get nextPalaceId() : int
      {
         return int(this._sonPalaceXML.@next);
      }
      
      public function getOpenSeafishCost(param1:Array = null) : Number
      {
         var _loc5_:int = 0;
         var _loc6_:StarfishInfo = null;
         var _loc2_:int = 0;
         param1 = !param1 ? this.starfishIds : param1;
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = int(param1[_loc4_]);
            _loc6_ = SeaSoulManager.getStarfishInfoById(_loc5_);
            _loc2_ += _loc6_.lightenCost;
            _loc4_++;
         }
         return _loc2_;
      }
   }
}

