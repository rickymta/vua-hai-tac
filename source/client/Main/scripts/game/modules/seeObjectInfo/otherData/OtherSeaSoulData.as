package game.modules.seeObjectInfo.otherData
{
   import flash.utils.Dictionary;
   import game.manager.XmlManager;
   import game.modules.seaSoul.manager.PalaceBigInfo;
   import game.modules.seaSoul.manager.SeaSoulManager;
   
   public class OtherSeaSoulData
   {
      
      private var _openBigPalaceIds:Array;
      
      private var _openPalaceIds:Array;
      
      private var _allOpenPalaceIds:Array = [];
      
      private var _palaceXMLObj:Dictionary = new Dictionary();
      
      public function OtherSeaSoulData()
      {
         super();
         this.initData();
      }
      
      private function initData() : void
      {
         var _loc2_:XML = null;
         var _loc1_:XML = XmlManager.getXml("palace");
         for each(_loc2_ in _loc1_.children())
         {
            this._palaceXMLObj[int(_loc2_.@id)] = [int(_loc2_.@affixId),int(_loc2_.@affixValue)];
         }
      }
      
      public function initSeaSoulData(param1:Array, param2:Array) : void
      {
         if(param1)
         {
            this._openBigPalaceIds = param1;
         }
         else
         {
            this._openBigPalaceIds = [];
         }
         if(param2)
         {
            this._openPalaceIds = param2;
         }
         else
         {
            this._openPalaceIds = [];
         }
      }
      
      public function get curBigPalaceId() : int
      {
         var _loc1_:int = 0;
         var _loc2_:PalaceBigInfo = null;
         var _loc3_:Boolean = false;
         for each(_loc1_ in this._openBigPalaceIds)
         {
            _loc2_ = SeaSoulManager.getBigPalaceInfoById(_loc1_);
            _loc3_ = this._openBigPalaceIds.indexOf(_loc2_.nextOpenPalaceId) != -1 ? true : false;
            if(!_loc3_)
            {
               return _loc1_;
            }
         }
         return 0;
      }
      
      public function getGiftFightValue(param1:int) : Number
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:PalaceBigInfo = null;
         var _loc8_:Array = null;
         var _loc2_:Number = 0;
         var _loc3_:int = int(this._openBigPalaceIds.length);
         this._allOpenPalaceIds.length = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc6_ = int(this._openBigPalaceIds[_loc4_]);
            _loc7_ = SeaSoulManager.getBigPalaceInfoById(_loc6_);
            if(_loc6_ != this.curBigPalaceId)
            {
               this._allOpenPalaceIds = this._allOpenPalaceIds.concat(_loc7_.palaceIds);
            }
            else
            {
               this._allOpenPalaceIds = this._allOpenPalaceIds.concat(this._openPalaceIds);
            }
            _loc4_++;
         }
         for each(_loc5_ in this._allOpenPalaceIds)
         {
            if(this._palaceXMLObj[_loc5_])
            {
               _loc8_ = this._palaceXMLObj[_loc5_];
               if(_loc8_[0] == param1)
               {
                  _loc2_ += _loc8_[1];
               }
            }
         }
         return _loc2_;
      }
   }
}

