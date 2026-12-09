package consumptiontotalmodule.mvc.view.components
{
   import consumptiontotalmodule.mvc.controller.StartupCommand;
   import consumptiontotalmodule.mvc.controller.VOGetInfoCommand;
   import consumptiontotalmodule.mvc.controller.VOXMLGetCommand;
   import consumptiontotalmodule.mvc.model.DataProxy;
   import consumptiontotalmodule.mvc.model.ServiceProxy;
   import consumptiontotalmodule.mvc.view.ConsumptionTotalWindowMediator;
   import consumptiontotalmodule.mvc.view.InfoCompMediator;
   import consumptiontotalmodule.mvc.view.RewardCompMediator;
   import consumptiontotalmodule.mvc.view.utils.TextureName;
   import flash.display.Sprite;
   import flash.events.Event;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.window.PopUpWindow;
   
   public class ConsumptionTotalWindow extends PopUpWindow
   {
      
      private var _facade:AppFacade;
      
      private var _shield:Sprite;
      
      private var _info:InfoComp;
      
      private var _reward:RewardComp;
      
      public const EVENT_CLOSE:String = "eventClose";
      
      public function ConsumptionTotalWindow()
      {
         super(554,490);
         isLive = false;
      }
      
      private function _init() : void
      {
         this._facade = AppFacade.instance;
         this._initializeController();
         this._startup();
         this._initComp();
      }
      
      private function _initializeController() : void
      {
         this._facade.registerCommand(NoticeConst.CONSUMPTION_TOTAL_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.CONSUMPTION_TOTAL_VO_XML_GET,VOXMLGetCommand);
         this._facade.registerCommand(NoticeConst.CONSUMPTION_TOTAL_VO_INFO_GET,VOGetInfoCommand);
      }
      
      private function _startup() : void
      {
         this._facade.sendNotification(NoticeConst.CONSUMPTION_TOTAL_STARTUP,this);
      }
      
      private function _initComp() : void
      {
         setTitleImageData(UIManager.getUISkin(TextureName.TITLE).bitmapData,-27);
      }
      
      private function _createWaitData() : void
      {
         this._shield = new Sprite();
         this._shield.graphics.beginFill(0,0.2);
         this._shield.graphics.drawRect(0,0,554,466);
         this._shield.y = 23;
         addChild(this._shield);
      }
      
      public function showWaitData() : void
      {
         this._reward.mouseChildren = false;
         if(this._shield == null)
         {
            this._createWaitData();
         }
         addChild(this._shield);
         this._shield.visible = true;
      }
      
      public function hideWaitData() : void
      {
         this._reward.mouseChildren = true;
         this._shield.visible = false;
      }
      
      public function set info(param1:InfoComp) : void
      {
         this._info = addChild(param1) as InfoComp;
      }
      
      public function set reward(param1:RewardComp) : void
      {
         this._reward = addChild(param1) as RewardComp;
      }
      
      override public function get height() : Number
      {
         return 490;
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this._init();
      }
      
      override public function dispose() : void
      {
         dispatchEvent(new Event(this.EVENT_CLOSE));
         this._facade.removeMultiCommand(NoticeConst.CONSUMPTION_TOTAL_STARTUP,NoticeConst.CONSUMPTION_TOTAL_VO_XML_GET,NoticeConst.CONSUMPTION_TOTAL_VO_INFO_GET);
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(InfoCompMediator.NAME);
         this._facade.removeMediator(RewardCompMediator.NAME);
         this._facade.removeMediator(ConsumptionTotalWindowMediator.NAME);
         this._info.dispose();
         this._reward.dispose();
         super.close();
      }
   }
}

