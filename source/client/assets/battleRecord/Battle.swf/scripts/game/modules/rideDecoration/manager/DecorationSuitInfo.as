package game.modules.rideDecoration.manager
{
   public class DecorationSuitInfo
   {
      
      private var _suitXML:XML;
      
      public function DecorationSuitInfo(param1:XML)
      {
         super();
         this._suitXML = param1;
      }
      
      public function get suitName() : String
      {
         return this._suitXML.@name;
      }
      
      public function get maxNum() : int
      {
         return int(this._suitXML.@maxnum);
      }
      
      public function get quality() : int
      {
         return int(this._suitXML.@quality);
      }
      
      public function get decorationIds() : Array
      {
         var _loc3_:String = null;
         var _loc1_:Array = String(this._suitXML.@item).split(",");
         var _loc2_:Array = [];
         for each(_loc3_ in _loc1_)
         {
            _loc2_.push(int(_loc3_));
         }
         return _loc2_;
      }
      
      public function get illusNum() : Array
      {
         return String(this._suitXML.@illusNum).split(",");
      }
      
      public function get illusSort() : Array
      {
         return String(this._suitXML.@illusSort).split(",");
      }
      
      public function get illusSortValue() : Array
      {
         return String(this._suitXML.@illusSortValue).split(",");
      }
      
      public function get showOrder() : int
      {
         return int(this._suitXML.@showOrder);
      }
   }
}

