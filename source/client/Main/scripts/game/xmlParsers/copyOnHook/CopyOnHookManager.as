package game.xmlParsers.copyOnHook
{
   import game.manager.XmlManager;
   
   public class CopyOnHookManager
   {
      
      private static var _instance:CopyOnHookManager;
      
      private var _xml:XML;
      
      public var autoCopyArr:Array = [];
      
      public function CopyOnHookManager()
      {
         var _loc1_:XML = null;
         super();
         this._xml = XmlManager.copyHookOnConf;
         for each(_loc1_ in this._xml.children())
         {
            this.autoCopyArr.push(int(_loc1_.@copyId));
         }
      }
      
      public static function get instance() : CopyOnHookManager
      {
         _instance = _instance || new CopyOnHookManager();
         return _instance;
      }
      
      public function isCongigOnHook(param1:int) : Boolean
      {
         var list:XMLList = null;
         var copyId:int = param1;
         list = this._xml.auto_atk.(@copyId == copyId);
         return Boolean(list.length());
      }
   }
}

