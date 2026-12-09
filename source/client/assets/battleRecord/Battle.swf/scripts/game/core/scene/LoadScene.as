package game.core.scene
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import mmo.Core;
   import util.Globalization;
   
   public class LoadScene
   {
      
      private static var _loadScene:LoadScene;
      
      private static var _autoRemove:Boolean;
      
      private var _loadedFun:Function;
      
      private var _loadingFun:Function;
      
      public function LoadScene(param1:PrivateClass)
      {
         super();
      }
      
      public static function getInstance() : LoadScene
      {
         if(_loadScene == null)
         {
            _loadScene = new LoadScene(new PrivateClass());
         }
         return _loadScene;
      }
      
      public function loadScene(param1:int, param2:Array, param3:Function) : void
      {
         this._loadedFun = param3;
         _autoRemove = false;
         switch(param1)
         {
            case GameScene.BATTLE:
            case GameScene.BATTLEFILED:
            case GameScene.CLUB:
            case GameScene.COPY:
            case GameScene.GAMEARENA:
               break;
            case GameScene.MAKEEQUIPMENT:
               _autoRemove = true;
               this._loadingFun = this.loading;
               AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_START);
               break;
            case GameScene.PORT:
               _autoRemove = true;
               this._loadingFun = this.loading;
               AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_START);
               break;
            case GameScene.RESAREA:
               _autoRemove = true;
               this._loadingFun = this.loading;
               AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_START);
               break;
            case GameScene.SAILBOAT:
            case GameScene.TOWN:
            case GameScene.TREASURE:
            case GameScene.WORLDBOSS:
               break;
            case GameScene.WORLDMAP:
               _autoRemove = true;
               this._loadingFun = this.loading;
               AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_START);
               break;
            default:
               _autoRemove = true;
               this._loadingFun = this.loading;
               AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_START);
         }
         ModuleManager.instance.loadModuleHandler(param2,this.loadComplete,this._loadingFun);
      }
      
      private function loadComplete() : void
      {
         if(_autoRemove)
         {
            AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_END);
         }
         this._loadedFun();
      }
      
      private function loading() : void
      {
         if(_autoRemove)
         {
            AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_CONTEXT,[Core.dataLib.proPercent,Globalization.getString("loading.2")]);
         }
      }
   }
}

class PrivateClass
{
   
   public function PrivateClass()
   {
      super();
   }
}
