package game.modules.ship
{
   import game.manager.XmlManager;
   
   public class TemplateBoat
   {
      
      private static var _instance:TemplateBoat;
      
      private var _xml:XML;
      
      public function TemplateBoat()
      {
         super();
         this._xml = XmlManager.getXml("boat");
      }
      
      public static function get instance() : TemplateBoat
      {
         _instance = _instance || new TemplateBoat();
         return _instance;
      }
      
      public function getboatNameByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@boatName;
      }
      
      public function taskID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@open_taskID;
      }
      
      public function getboatDescByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@boatDesc;
      }
      
      public function getboatModelIDByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@boatModelID;
      }
      
      public function getboatHeadIconByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@boatHeadIcon;
      }
      
      public function getboatIconByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@boatIcon;
      }
      
      public function getboatAngerIconByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@boatAngerIcon;
      }
      
      public function getbuyBoatGoldByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@buyBoatGold;
      }
      
      public function getbuyBoatBellyByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@buyBoatBelly;
      }
      
      public function getbuyBoatItem1ByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@buyBoatItem1;
      }
      
      public function getbuyBoatNum1ByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@buyBoatNum1;
      }
      
      public function getbuyBoatItem2ByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@buyBoatItem2;
      }
      
      public function getbuyBoatNum2ByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@buyBoatNum2;
      }
      
      public function getboatBaseLifeByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@boatBaseLife;
      }
      
      public function getbasePhyAttByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@basePhyAtt;
      }
      
      public function getbasePhyDefByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@basePhyDef;
      }
      
      public function getbaseFTByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@baseFT;
      }
      
      public function getbaseHRByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@baseHR;
      }
      
      public function getbaseDodByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@baseDod;
      }
      
      public function getphyAttRateByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@phyAttRate;
      }
      
      public function getphyDefRateByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@phyDefRate;
      }
      
      public function getphyHarmRateByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@phyHarmRate;
      }
      
      public function getphyFreeHarmRateByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@phyFreeHarmRate;
      }
      
      public function getFTPLByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@FTPL;
      }
      
      public function getHRPLByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@HRPL;
      }
      
      public function getDodPLByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@DodPL;
      }
      
      public function getphyAttPLByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@phyAttPL;
      }
      
      public function getphyDefPLByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@phyDefPL;
      }
      
      public function getlifePLByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@lifePL;
      }
      
      public function getphyAttRatePLByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@phyAttRatePL;
      }
      
      public function getphyDefRatePLByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@phyDefRatePL;
      }
      
      public function getphyHarmRatePLByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@phyHarmRatePL;
      }
      
      public function getphyFreeHarmRatePLByID(param1:int) : String
      {
         var id:int = param1;
         return this._xml.children().(@id == id).@phyFreeHarmRatePL;
      }
   }
}

