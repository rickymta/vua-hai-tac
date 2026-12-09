package blacksmith.xmlParser
{
   import game.manager.XmlManager;
   
   public class EquipUpgradeManager
   {
      
      private static var _instance:EquipUpgradeManager;
      
      public function EquipUpgradeManager()
      {
         super();
      }
      
      public static function get instance() : EquipUpgradeManager
      {
         _instance = _instance || new EquipUpgradeManager();
         return _instance;
      }
      
      public function getUpNeedBelly(param1:int) : int
      {
         var upID:int = param1;
         var xml:XML = XmlManager.getXml("equipment_up");
         return int(xml.children().(@id == upID).@costBelly);
      }
      
      public function getUpNeedExperience(param1:int) : int
      {
         var upID:int = param1;
         var xml:XML = XmlManager.getXml("equipment_up");
         return int(xml.children().(@id == upID).@costExperience);
      }
      
      public function getUpNeedSoul(param1:int) : int
      {
         var upID:int = param1;
         var xml:XML = XmlManager.getXml("equipment_up");
         return int(xml.children().(@id == upID).@costSoul);
      }
      
      public function getAimItem(param1:int) : int
      {
         var upID:int = param1;
         var xml:XML = XmlManager.getXml("equipment_up");
         return int(xml.children().(@id == upID).@aimItem);
      }
      
      public function getNeedItems(param1:int) : Array
      {
         var xml:XML = null;
         var items:Array = null;
         var upID:int = param1;
         xml = XmlManager.getXml("equipment_up");
         items = String(xml.children().(@id == upID).@needItems).split(",");
         return items;
      }
      
      public function getTreeGps() : Array
      {
         var _loc5_:String = null;
         var _loc1_:Array = [];
         var _loc2_:XML = XmlManager.getXml("equipment_up");
         var _loc3_:int = _loc2_.children().length();
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_.children()[_loc4_].@type;
            if(_loc1_.indexOf(_loc5_) == -1)
            {
               _loc1_.push(_loc5_);
            }
            _loc4_++;
         }
         return _loc1_;
      }
      
      public function getTreeGoldGps() : Array
      {
         var _loc5_:String = null;
         var _loc1_:Array = [];
         var _loc2_:XML = XmlManager.getXml("equipment_up");
         var _loc3_:int = _loc2_.children().length();
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_.children()[_loc4_].@type;
            if(_loc5_.split("|")[0] >= 120)
            {
               if(_loc1_.indexOf(_loc5_) == -1)
               {
                  _loc1_.push(_loc5_);
               }
            }
            _loc4_++;
         }
         return _loc1_;
      }
   }
}

