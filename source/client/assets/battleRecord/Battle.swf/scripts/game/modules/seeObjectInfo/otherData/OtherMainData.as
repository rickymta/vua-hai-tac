package game.modules.seeObjectInfo.otherData
{
   import game.modules.seeObjectInfo.command.OtherDecorationData;
   
   public class OtherMainData
   {
      
      private static var _instance:OtherMainData;
      
      private var _seaSoulData:OtherSeaSoulData;
      
      private var _rideDecorationData:OtherDecorationData;
      
      private var _formationData:OtherFormationData;
      
      private var _manlyData:OtherManlyData;
      
      public function OtherMainData(param1:Singleton)
      {
         super();
         if(!param1)
         {
            throw new Error("Singleton Error.");
         }
      }
      
      public static function getInstance() : OtherMainData
      {
         return _instance = _instance || new OtherMainData(new Singleton());
      }
      
      public function set otherSeaSoulData(param1:OtherSeaSoulData) : void
      {
         this._seaSoulData = param1;
      }
      
      public function get otherSeaSoulData() : OtherSeaSoulData
      {
         return this._seaSoulData;
      }
      
      public function set otherDecorationData(param1:OtherDecorationData) : void
      {
         this._rideDecorationData = param1;
      }
      
      public function get otherDecorationData() : OtherDecorationData
      {
         return this._rideDecorationData;
      }
      
      public function set otherFormationData(param1:OtherFormationData) : void
      {
         this._formationData = param1;
      }
      
      public function get otherFormationData() : OtherFormationData
      {
         return this._formationData;
      }
      
      public function get otherManlyData() : OtherManlyData
      {
         return this._manlyData;
      }
      
      public function set otherManlyData(param1:OtherManlyData) : void
      {
         this._manlyData = param1;
      }
   }
}

class Singleton
{
   
   public function Singleton()
   {
      super();
   }
}
