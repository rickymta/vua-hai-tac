package warena
{
   import flash.events.Event;
   import game.core.scene.GameScene;
   import game.mvc.AppFacade;
   import game.mvc.module.IModule;
   import game.mvc.module.IModulePart;
   import game.net.BabelTimeSocket;
   import game.net.SocketDataEvent;
   import mmo.Config;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.utils.DataLoader;
   import warena.MVC.control.RequestArenaServerDataCommand;
   import warena.MVC.control.ShowHeroClickMenu;
   import warena.MVC.view.GameArenaMainMediator;
   import warena.MVC.view.GameArenaSourceManagerMediator;
   import warena.arenaConst.ArenaConst;
   
   public class GameArena extends UISprite implements IModulePart, IModule
   {
      
      public var debug:Boolean = false;
      
      private var hasIni:Boolean = false;
      
      private var selfClose:Boolean = false;
      
      public function GameArena()
      {
         super();
         AppFacade.instance;
         if(this.stage != null)
         {
            this.ini();
         }
         else
         {
            this.addEventListener(Event.ADDED_TO_STAGE,this.onStageIni);
         }
      }
      
      protected function onStageIni(param1:Event) : void
      {
         this.addEventListener(Event.REMOVED_FROM_STAGE,this.onRemove);
         this.removeEventListener(Event.ADDED_TO_STAGE,this.onStageIni);
         if(!this.hasIni)
         {
            this.ini();
         }
      }
      
      protected function onRemove(param1:Event) : void
      {
      }
      
      public function init() : void
      {
      }
      
      private function ini() : void
      {
         this.selfClose = false;
         this.hasIni = true;
         if(this.debug)
         {
            BabelTimeSocket.getInstance().amfType = 3;
            BabelTimeSocket.getInstance().useEncrypt = true;
            Config.mainAssetsPath = "D:/sun/workSpace/assets/";
            DataLoader.BASEURL = Config.mainAssetsPath;
            PopUpCenter.init(this);
            Core.stg = this.stage;
            Config.sessionId = 25;
         }
         this.addCommand();
         var _loc1_:GameArenaMainMediator = new GameArenaMainMediator();
         AppFacade.instance.registerMediator(_loc1_);
         _loc1_.callBack = this.onQuit;
         var _loc2_:GameArenaSourceManagerMediator = new GameArenaSourceManagerMediator();
         _loc2_.mainLayer = this;
         AppFacade.instance.registerMediator(_loc2_);
         AppFacade.instance.sendNotification(ArenaConst.ARENA_PRELOAD_START);
      }
      
      private function addCommand() : void
      {
         AppFacade.instance.registerMultiCommand(RequestArenaServerDataCommand,ArenaConst.ARENA_REQUEST_MORE_BATTLE_TIME,ArenaConst.ARENA_REQUEST_BATTLE_START,ArenaConst.ARENA_REQUEST_REFRESH_CD_TIME,ArenaConst.ARENA_REQUEST_QUIT,ArenaConst.ARENA_REQUEST_BATTLE);
         AppFacade.instance.registerCommand(ArenaConst.ARENA_SHOW_PLAYER_MENU,ShowHeroClickMenu);
      }
      
      private function removeCommand() : void
      {
         AppFacade.instance.removeMultiCommand(ArenaConst.ARENA_REQUEST_MORE_BATTLE_TIME,ArenaConst.ARENA_REQUEST_BATTLE_START,ArenaConst.ARENA_REQUEST_REFRESH_CD_TIME,ArenaConst.ARENA_REQUEST_QUIT,ArenaConst.ARENA_REQUEST_BATTLE);
         AppFacade.instance.removeCommand(ArenaConst.ARENA_SHOW_PLAYER_MENU);
      }
      
      private function onQuit() : void
      {
         this.selfClose = true;
         GameScene.leaveSceneCheck(this.onCallBack);
      }
      
      private function onCallBack(param1:Object, param2:SocketDataEvent) : void
      {
         GameScene.closeScene(GameScene.GAMEARENA);
         this.dispose();
      }
      
      public function show(param1:Object) : void
      {
         if(this.stage != null && !this.hasIni)
         {
            this.ini();
         }
         else if(!this.hasEventListener(Event.ADDED_TO_STAGE))
         {
            this.addEventListener(Event.ADDED_TO_STAGE,this.onStageIni);
         }
      }
      
      public function close() : void
      {
         if(this.selfClose)
         {
         }
         AppFacade.instance.removeMediator(GameArenaMainMediator.NAME);
         AppFacade.instance.removeMediator(GameArenaSourceManagerMediator.NAME);
         this.dispose();
         this.hasIni = false;
      }
      
      override public function dispose() : void
      {
         this.removeCommand();
         AppFacade.instance.removeMediator(GameArenaMainMediator.NAME);
         AppFacade.instance.removeMediator(GameArenaSourceManagerMediator.NAME);
         super.dispose();
         this.hasIni = false;
      }
      
      override public function get isLive() : Boolean
      {
         return false;
      }
      
      override public function set isLive(param1:Boolean) : void
      {
         super.isLive = param1;
      }
   }
}

