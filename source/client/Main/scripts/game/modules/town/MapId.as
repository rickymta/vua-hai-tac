package game.modules.town
{
   import game.manager.XmlManager;
   import game.modules.mainUI.view.CountList;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import util.Globalization;
   
   public class MapId
   {
      
      private static var _curMapId:int;
      
      public static var isAutoAttackBoss:Boolean;
      
      private static var bossMapids:Array = [15,16];
      
      private static var _showHero:Boolean = true;
      
      private static var _showHeroForServer:Boolean = true;
      
      private static var _showHeroCount:int = -100;
      
      public static const pirateArenaMapId:int = 18;
      
      public static const clubMapId:int = 20;
      
      public static const hilarityMapId:int = 19;
      
      public static var loadingTips:String = Globalization.getString("Gl.88");
      
      public function MapId()
      {
         super();
      }
      
      public static function isBossMap(param1:int) : Boolean
      {
         return bossMapids.indexOf(param1) != -1;
      }
      
      public static function set showHero(param1:Boolean) : void
      {
         if(_showHero == param1)
         {
            return;
         }
         _showHero = param1;
         AppFacade.instance.sendNotification(NoticeConst.TOWN_SHOWHEROUPDATE);
      }
      
      public static function get showHeroCount() : int
      {
         return _showHeroCount;
      }
      
      public static function set showHeroCount(param1:int) : void
      {
         CountList.ins.hide();
         _showHeroCount = param1;
         _showHeroForServer = false;
         AppFacade.instance.sendNotification(NoticeConst.TOWN_SHOWHEROUPDATE);
      }
      
      public static function set showHeroForServer(param1:Boolean) : void
      {
         _showHeroForServer = param1;
         AppFacade.instance.sendNotification(NoticeConst.TOWN_SHOWHEROUPDATE);
      }
      
      public static function set curMapId(param1:int) : void
      {
         _curMapId = param1;
         AppFacade.instance.sendNotification(NoticeConst.TOWN_CHANGE);
      }
      
      public static function get curMapId() : int
      {
         return _curMapId;
      }
      
      public static function getTownMapNameForId(param1:int) : String
      {
         return XmlManager.townConf[param1].@townName;
      }
      
      public static function get showHeroForServer() : Boolean
      {
         return _showHeroForServer;
      }
      
      public static function get showHero() : Boolean
      {
         return _showHero;
      }
   }
}

