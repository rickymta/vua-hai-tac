package game.modules.seeObjectInfo.command
{
   import game.manager.XmlManager;
   import game.modules.rideDecoration.manager.DecorationManager;
   import game.modules.rideDecoration.manager.DecorationSuitInfo;
   
   public class OtherDecorationData
   {
      
      private var _suitInfo:Object = {};
      
      private var _equipSmithInfo:Object = {};
      
      public function OtherDecorationData()
      {
         super();
      }
      
      public function initData(param1:Object, param2:Object) : void
      {
         this._suitInfo = param1;
         this._equipSmithInfo = param2;
      }
      
      public function updateIllusFight(param1:int) : Number
      {
         var _loc3_:* = undefined;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:DecorationSuitInfo = null;
         var _loc7_:Array = null;
         var _loc8_:Array = null;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc2_:Number = 0;
         for(_loc3_ in this._suitInfo)
         {
            _loc4_ = this._suitInfo[_loc3_];
            _loc5_ = int(_loc4_.length);
            _loc6_ = DecorationManager.getDecorationSuitInfoById(_loc3_);
            _loc7_ = _loc6_.illusNum;
            _loc8_ = _loc6_.illusSort;
            _loc9_ = _loc6_.illusSortValue;
            _loc10_ = int(_loc7_.length);
            _loc11_ = 0;
            while(_loc11_ < _loc10_)
            {
               _loc12_ = int(_loc7_[_loc11_]);
               _loc13_ = int(_loc8_[_loc11_]);
               if(_loc5_ >= _loc12_ && _loc13_ == param1)
               {
                  _loc2_ += int(_loc9_[_loc11_]);
               }
               _loc11_++;
            }
         }
         return _loc2_;
      }
      
      public function updateAddDeftFighting(param1:int) : Number
      {
         var suitId:* = undefined;
         var suitInfo:Object = null;
         var itemId:* = undefined;
         var smithArr:Array = null;
         var len:int = 0;
         var i:int = 0;
         var xml:XML = null;
         var attr:int = 0;
         var str:String = null;
         var strArr:Array = null;
         var propertyId:int = param1;
         var result:Number = 0;
         for(suitId in this._equipSmithInfo)
         {
            suitInfo = this._equipSmithInfo[suitId];
            for(itemId in suitInfo)
            {
               smithArr = suitInfo[itemId];
               len = int(smithArr.length);
               i = 0;
               while(i < len)
               {
                  xml = XmlManager.getXml("HorseDecorationStar").elements().(@id == smithArr[i].id)[0];
                  attr = int(xml.@affixid);
                  if(propertyId == attr)
                  {
                     str = "value" + smithArr[i].star;
                     strArr = String(xml.attribute(str)).split("|");
                     result += int(strArr[0]);
                  }
                  i++;
               }
            }
         }
         return result;
      }
   }
}

