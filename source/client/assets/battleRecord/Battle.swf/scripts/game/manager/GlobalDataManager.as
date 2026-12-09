package game.manager
{
   import game.model.player.PlayerDetail;
   
   public class GlobalDataManager
   {
      
      private static var _instance:GlobalDataManager;
      
      public var heroInfo:PlayerDetail = new PlayerDetail();
      
      public function GlobalDataManager()
      {
         super();
      }
      
      public static function get instance() : GlobalDataManager
      {
         if(!_instance)
         {
            _instance = new GlobalDataManager();
         }
         return _instance;
      }
   }
}

