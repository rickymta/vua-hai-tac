package game.xmlParsers.user
{
   import game.manager.XmlManager;
   
   public class VIPManager
   {
      
      private static var _instance:VIPManager;
      
      private var _xml:XML;
      
      public function VIPManager()
      {
         super();
         this._xml = XmlManager.getXml("vip");
      }
      
      public static function get instance() : VIPManager
      {
         _instance = _instance || new VIPManager();
         return _instance;
      }
      
      public function getVIPDataByVIP(param1:int) : VIPData
      {
         var vip:int = param1;
         return new VIPData(this._xml.children().(@level == vip));
      }
      
      public function getMaxVIPData() : VIPData
      {
         var lv:int = this._xml.children().length() - 1;
         return new VIPData(this._xml.children().(@level == lv));
      }
   }
}

