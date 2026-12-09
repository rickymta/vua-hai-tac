package game.modules.rideDecoration.manager
{
   public class DecorationInfo
   {
      
      private var _decorationXML:XML;
      
      public function DecorationInfo(param1:XML)
      {
         super();
         this._decorationXML = param1;
      }
      
      public function get decorationName() : String
      {
         return this._decorationXML.@name;
      }
      
      public function get equipPosition() : int
      {
         return int(this._decorationXML.@position);
      }
      
      public function get decorationIcon() : String
      {
         return this._decorationXML.@icon;
      }
      
      public function get decorationQuality() : int
      {
         return int(this._decorationXML.@quality);
      }
      
      public function get decomposition() : Array
      {
         return String(this._decorationXML.@decomposition).split("|");
      }
      
      public function get baseProperty() : Array
      {
         return String(this._decorationXML.@property).split(",");
      }
      
      public function get type() : String
      {
         return this._decorationXML.@type;
      }
      
      public function get description() : String
      {
         return this._decorationXML.@description;
      }
      
      public function get suitId() : int
      {
         return int(this._decorationXML.@suitid);
      }
      
      public function get deftNum() : int
      {
         return int(this._decorationXML.@number);
      }
      
      public function get deftType() : Array
      {
         return String(this._decorationXML.@typecontent).split(",");
      }
      
      public function get expend() : int
      {
         return int(this._decorationXML.@expend);
      }
      
      public function get numberlimit() : int
      {
         return int(this._decorationXML.@numberlimit);
      }
   }
}

