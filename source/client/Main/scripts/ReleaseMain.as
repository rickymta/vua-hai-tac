package
{
   import game.manager.LoggerManager;
   import game.manager.XmlManager;
   import mmo.Config;
   
   public class ReleaseMain extends PirateMain
   {
      
      public function ReleaseMain()
      {
         super();
         Config.noToken = true;
         Config.noTrace = true;
         Config.clientDebug = false;
         Config.serverDebug = false;
         Config.battelDebug = false;
         LoggerManager.isRun = false;
         XmlManager.isRelease = true;
         skipLoading = false;
         LoggerManager.isRun = false;
      }
      
      override protected function getMainAssetsPath() : String
      {
         return "./assets/";
      }
      
      override protected function get useUncaughtError() : Boolean
      {
         return false;
      }
   }
}

