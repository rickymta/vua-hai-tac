package game.modules.seaSoul.manager
{
   public class PalaceBigInfo
   {
      
      private var _palaceXML:XML;
      
      public function PalaceBigInfo(param1:XML)
      {
         super();
         this._palaceXML = param1;
      }
      
      public function get palaceName() : String
      {
         return this._palaceXML.@palaceName;
      }
      
      public function get palaceIds() : Array
      {
         var _loc3_:String = null;
         var _loc1_:Array = String(this._palaceXML.@seapalaceId).split(",");
         var _loc2_:Array = [];
         for each(_loc3_ in _loc1_)
         {
            _loc2_.push(int(_loc3_));
         }
         return _loc2_;
      }
      
      public function get sonPalacePoint() : Array
      {
         return String(this._palaceXML.@sonPalacePoint).split(",");
      }
      
      public function get palaceImgUrl() : String
      {
         return this._palaceXML.@icon;
      }
      
      public function get nextOpenPalaceId() : int
      {
         return this._palaceXML.@next;
      }
      
      public function get openNeedLevel() : int
      {
         return int(this._palaceXML.@level);
      }
      
      public function get openNeedItem() : Array
      {
         return String(this._palaceXML.@item).split("|");
      }
   }
}

