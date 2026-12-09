package game.modules.seaSoul.manager
{
   public class StarfishInfo
   {
      
      private var _starInfoXML:XML;
      
      public function StarfishInfo(param1:XML)
      {
         super();
         this._starInfoXML = param1;
      }
      
      public function get seaStarName() : String
      {
         return this._starInfoXML.@name;
      }
      
      public function get seaStarImgUrl() : String
      {
         return this._starInfoXML.@icon;
      }
      
      public function get seaStarPoint() : String
      {
         return this._starInfoXML.@coord;
      }
      
      public function get addPropertyId() : int
      {
         return this._starInfoXML.@affixId;
      }
      
      public function get addPropertyValue() : Number
      {
         return Number(this._starInfoXML.@affixValue);
      }
      
      public function get nextSeafishId() : int
      {
         return int(this._starInfoXML.@next);
      }
      
      public function get deblokingSonPalace() : int
      {
         return int(this._starInfoXML.@unlock);
      }
      
      public function get lightenCost() : int
      {
         return int(this._starInfoXML.@needNum);
      }
   }
}

