package mergeservereventsmodule.mvc.view.components
{
   import flash.events.Event;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mergeservereventsmodule.mvc.controller.DataCommonReadyCommand;
   import mergeservereventsmodule.mvc.controller.StartupCommand;
   import mergeservereventsmodule.mvc.model.DataProxy;
   import mergeservereventsmodule.mvc.model.ServiceProxy;
   import mergeservereventsmodule.mvc.view.MergeServerEventsWindowMediator;
   import mergeservereventsmodule.mvc.view.utils.TextureName;
   import mmo.ui.control.window.PopUpWindow;
   
   public class MergeServerEventsWindowComp extends PopUpWindow
   {
      
      public const EVENT_CLOSE:String = "eventClose";
      
      private var _facade:AppFacade;
      
      private var _menu:MenuComp;
      
      private var _content:ContentComp;
      
      public function MergeServerEventsWindowComp()
      {
         super(655,480);
         isLive = false;
         this._setup();
      }
      
      private function _setup() : void
      {
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _initMVC() : void
      {
         this._facade = AppFacade.instance;
         this._initController();
         this._startup();
      }
      
      private function _initController() : void
      {
         this._facade.registerCommand(NoticeConst.MERGE_SERVER_EVENTS_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.MERGE_SERVER_EVENTS_DATA_COMMON_READY,DataCommonReadyCommand);
      }
      
      private function _startup() : void
      {
         this._facade.sendNotification(NoticeConst.MERGE_SERVER_EVENTS_STARTUP,this);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         setTitleImageData(UIManager.getUISkin(TextureName.TITLE).bitmapData,-16);
         this._menu = pane.addChild(new MenuComp()) as MenuComp;
         this._menu.x = 5;
         this._content = pane.addChild(new ContentComp()) as ContentComp;
         this._content.x = 154;
         this._initMVC();
      }
      
      public function kill() : void
      {
         dispatchEvent(new Event(this.EVENT_CLOSE));
         this._facade.removeMultiCommand(NoticeConst.MERGE_SERVER_EVENTS_STARTUP,NoticeConst.MERGE_SERVER_EVENTS_DATA_COMMON_READY);
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(MergeServerEventsWindowMediator.NAME);
         pane.removeChild(this._menu);
         this._menu.dispose();
         this._menu = null;
         pane.removeChild(this._content);
         this._content.dispose();
         this._content = null;
      }
      
      override public function dispose() : void
      {
         this.kill();
         super.dispose();
      }
      
      override public function get height() : Number
      {
         return 480;
      }
      
      public function get menu() : MenuComp
      {
         return this._menu;
      }
      
      public function get content() : ContentComp
      {
         return this._content;
      }
   }
}

