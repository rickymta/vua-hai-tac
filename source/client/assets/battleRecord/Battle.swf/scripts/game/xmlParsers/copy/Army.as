package game.xmlParsers.copy
{
   import flash.utils.Dictionary;
   import util.Globalization;
   
   public class Army
   {
      
      private static var _xml:Dictionary;
      
      private static var objectMap:Object = {};
      
      public var borned:Boolean;
      
      public var visited:Boolean;
      
      public var defeated:Boolean;
      
      private var _protoData:XML;
      
      public var currentNum:int;
      
      public function Army(param1:Singlton)
      {
         super();
         if(!param1)
         {
            throw new Error("只能通过getArmy方法得到该类实例.");
         }
      }
      
      internal static function init(param1:Dictionary) : void
      {
         _xml = param1;
      }
      
      internal static function getArmy(param1:int) : Army
      {
         var _loc2_:XML = _xml[param1];
         if(!_loc2_)
         {
            throw new Error("错误的部队id：" + param1);
         }
         if(!objectMap[param1])
         {
            objectMap[param1] = new Army(new Singlton());
            objectMap[param1]._protoData = _loc2_;
         }
         return objectMap[param1];
      }
      
      public function get id() : int
      {
         return this._protoData.@id;
      }
      
      public function get name() : String
      {
         return this._protoData.@name;
      }
      
      public function get copyID() : int
      {
         return this._protoData.@copyID;
      }
      
      public function get info() : String
      {
         return this._protoData.@info;
      }
      
      public function get level() : int
      {
         return this._protoData.@level;
      }
      
      public function get vitorCondition() : String
      {
         return this._protoData.@vitorCondition;
      }
      
      public function get awardInfo() : String
      {
         return this._protoData.@awardInfo;
      }
      
      public function get model() : int
      {
         return this._protoData.@model;
      }
      
      public function get icon() : String
      {
         return this._protoData.@iconBig;
      }
      
      public function get iconSmall() : String
      {
         return this._protoData.@iconSmall;
      }
      
      public function get cdAddition() : int
      {
         return this._protoData.@cdAddition;
      }
      
      public function get battleBG() : String
      {
         return this._protoData.@battleBG;
      }
      
      public function get useful() : int
      {
         return this._protoData.@useful;
      }
      
      public function get type() : int
      {
         return this._protoData.@type;
      }
      
      public function get monstersquadID() : int
      {
         return this._protoData.@monstersquadID;
      }
      
      public function get npcFormID() : Array
      {
         if(this._protoData.@npcFormID == "")
         {
            return [];
         }
         return this._protoData.@npcFormID.split(",");
      }
      
      public function get rounds() : int
      {
         return this._protoData.@rounds;
      }
      
      public function get npcID() : int
      {
         return this._protoData.@npcID;
      }
      
      public function get itemDrop() : int
      {
         return this._protoData.@itemDrop;
      }
      
      public function get heroDrop() : int
      {
         return this._protoData.@heroDrop;
      }
      
      public function get mobilityCost() : int
      {
         return this._protoData.@mobilityCost;
      }
      
      public function get maxNum() : int
      {
         return this._protoData.@maxNum;
      }
      
      public function get disappearedAfterDefeat() : Boolean
      {
         return this._protoData.@disappearedAfterDefeat == 1;
      }
      
      public function get multiAttackable() : Boolean
      {
         return this._protoData.@multiAttckable != 0;
      }
      
      public function get cannotAttackTwice() : Boolean
      {
         return this._protoData.@cannotAttackTwice != "";
      }
      
      public function get taskNeed() : int
      {
         return this._protoData.@taskNeed;
      }
      
      public function get taskID() : Array
      {
         if(this._protoData.@taskID == "")
         {
            return [];
         }
         return this._protoData.@taskID.toString().split("|");
      }
      
      public function get armiesBefore() : Array
      {
         if(this._protoData.@armiesBefore == "")
         {
            return [];
         }
         return this._protoData.@armiesBefore.split(",");
      }
      
      public function get armiesNeedToSee() : Array
      {
         if(this._protoData.@armiesNeedToSee == "")
         {
            return [];
         }
         return this._protoData.@armiesNeedToSee.split(",");
      }
      
      public function get armiesBehinde() : Array
      {
         if(this._protoData.@armiesBehinde == "")
         {
            return [];
         }
         return this._protoData.@armiesBehinde.split(",");
      }
      
      public function get corpsBehinde() : Array
      {
         if(this._protoData.@corpsBehinde == "")
         {
            return [];
         }
         return this._protoData.@corpsBehinde.split(",");
      }
      
      public function get transform() : int
      {
         return this._protoData.@transform;
      }
      
      public function get nextViewArmies() : Array
      {
         if(this._protoData.@nextViewArmies == "")
         {
            return [];
         }
         return this._protoData.@nextViewArmies.split(",");
      }
      
      public function get nextViewCorps() : Array
      {
         if(this._protoData.@nextViewCorps == "")
         {
            return [];
         }
         return this._protoData.@nextViewCorps.split(",");
      }
      
      public function get battleRoundsTalkID() : Array
      {
         if(this._protoData.@battleRoundsTalkID == "")
         {
            return [];
         }
         var _loc1_:Array = this._protoData.@battleRoundsTalkID.split(",");
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_[_loc3_] = _loc1_[_loc3_].split("|");
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function get battelEndTalkID() : int
      {
         return this._protoData.@battelEndTalkID;
      }
      
      public function get clickTalkID() : int
      {
         return this._protoData.@clickTalkID;
      }
      
      public function get victoryTalkID() : int
      {
         return this._protoData.@victoryTalkID;
      }
      
      public function get loseTalkID() : int
      {
         return this._protoData.@loseTalkID;
      }
      
      public function get broadcastInfo() : String
      {
         return this._protoData.@broadcastInfo;
      }
      
      public function get isEffect() : Boolean
      {
         return Boolean(int(this._protoData.@iseffect) == 1);
      }
      
      public function isKeyArmy() : Boolean
      {
         return Copy.getKeyArmies().indexOf(this.id) != -1;
      }
      
      public function heroType() : String
      {
         var _loc1_:int = int(this._protoData.@hero_recruit);
         if(_loc1_ == 1)
         {
            return Globalization.getString("copyArmy.1");
         }
         if(_loc1_ == 2)
         {
            return Globalization.getString("copyArmy.2");
         }
         return "";
      }
      
      public function getEXPPrize() : int
      {
         return this._protoData.@exp;
      }
      
      public function getExperencePrize() : int
      {
         return this._protoData.@experence;
      }
      
      public function getDropItems() : Array
      {
         return String(this._protoData.@itemDrop).split(",");
      }
   }
}

class Singlton
{
   
   public function Singlton()
   {
      super();
   }
}
