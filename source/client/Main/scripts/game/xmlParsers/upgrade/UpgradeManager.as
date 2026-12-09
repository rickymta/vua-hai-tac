package game.xmlParsers.upgrade
{
   import game.manager.XmlManager;
   
   public class UpgradeManager
   {
      
      private static var _instance:UpgradeManager;
      
      private var xml:XML;
      
      public function UpgradeManager()
      {
         super();
         this.xml = XmlManager.upgradeData;
      }
      
      public static function get instance() : UpgradeManager
      {
         _instance = _instance || new UpgradeManager();
         return _instance;
      }
      
      public function getNeedExpBylevel(param1:int, param2:int) : int
      {
         return int(this.getUpgradeInfoByID(param1).attribute("lv_" + param2));
      }
      
      public function getUpgradeInfoByID(param1:int) : XML
      {
         var id:int = param1;
         return XML(this.xml.children().(@id == id)[0]);
      }
      
      public function getTotalExpBylevel(param1:int, param2:int) : int
      {
         var _loc3_:int = 0;
         var _loc4_:int = 2;
         while(_loc4_ <= param2)
         {
            _loc3_ += this.getNeedExpBylevel(param1,_loc4_);
            _loc4_++;
         }
         return _loc3_;
      }
   }
}

