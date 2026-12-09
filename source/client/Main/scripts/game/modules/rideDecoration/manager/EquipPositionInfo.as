package game.modules.rideDecoration.manager
{
   public class EquipPositionInfo
   {
      
      private var _positionXML:XML;
      
      public function EquipPositionInfo(param1:XML)
      {
         super();
         this._positionXML = param1;
      }
      
      public function get positionName() : String
      {
         return this._positionXML.@name;
      }
      
      public function get positionIcon() : String
      {
         return this._positionXML.@icon;
      }
      
      public function get levelIds() : Array
      {
         var _loc3_:String = null;
         var _loc1_:Array = String(this._positionXML.@StrLevel).split(",");
         var _loc2_:Array = [];
         for each(_loc3_ in _loc1_)
         {
            _loc2_.push(int(_loc3_));
         }
         return _loc2_;
      }
      
      public function getRatioById(param1:int) : Number
      {
         var _loc3_:int = 0;
         var _loc2_:int = -1;
         for each(_loc3_ in this.levelIds)
         {
            if(_loc3_ == param1)
            {
               _loc2_ = this.levelIds.indexOf(_loc3_);
               break;
            }
         }
         if(_loc2_ == -1)
         {
            return 0;
         }
         var _loc4_:Array = String(this._positionXML.@StrValue).split(",");
         return int(_loc4_[_loc2_]) / 10000;
      }
      
      public function getResourceById(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = -1;
         for each(_loc3_ in this.levelIds)
         {
            if(_loc3_ == param1)
            {
               _loc2_ = this.levelIds.indexOf(_loc3_);
               break;
            }
         }
         if(_loc2_ == -1)
         {
            return 0;
         }
         var _loc4_:Array = String(this._positionXML.@StrCostResources).split(",");
         return int(_loc4_[_loc2_]);
      }
      
      public function isMaxLevel(param1:int) : Boolean
      {
         var _loc2_:int = int(this.levelIds.length);
         return param1 >= this.levelIds[_loc2_ - 1];
      }
      
      public function getGoldById(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = -1;
         for each(_loc3_ in this.levelIds)
         {
            if(_loc3_ == param1)
            {
               _loc2_ = this.levelIds.indexOf(_loc3_);
               break;
            }
         }
         if(_loc2_ == -1)
         {
            return 0;
         }
         var _loc4_:Array = String(this._positionXML.@StrCostGold).split(",");
         return int(_loc4_[_loc2_]);
      }
   }
}

