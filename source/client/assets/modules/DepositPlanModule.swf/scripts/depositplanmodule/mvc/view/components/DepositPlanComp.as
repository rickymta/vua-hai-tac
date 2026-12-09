package depositplanmodule.mvc.view.components
{
   import depositplanmodule.mvc.controller.DataCommonReadyCommand;
   import depositplanmodule.mvc.controller.StartupCommand;
   import depositplanmodule.mvc.model.DataProxy;
   import depositplanmodule.mvc.model.ServiceProxy;
   import depositplanmodule.mvc.view.DepositPlanMediator;
   import depositplanmodule.mvc.view.utils.GL;
   import depositplanmodule.mvc.view.utils.Texture;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   
   public class DepositPlanComp extends PopUpWindow
   {
      
      public static const NAME:String = "depositplanmodule.mvc.view.components.DepositPlanComp";
      
      public static const BTN_RECHARGE:String = "btnRecharge";
      
      public static const BTN_MY_FUND:String = "btnMyFund";
      
      public static const BTN_BUY:String = "btnBuy";
      
      public static const BTN_DETAIL:String = "btnDetail";
      
      private var _facade:AppFacade;
      
      private var _purchased:Label;
      
      private var _eventTime:Label;
      
      private var _funds:UISprite;
      
      public function DepositPlanComp()
      {
         super(592,567);
         isLive = false;
      }
      
      override public function show(param1:Object) : void
      {
         this._setup();
      }
      
      override public function dispose() : void
      {
         this.kill();
         super.dispose();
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
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY,DataCommonReadyCommand);
      }
      
      private function _startup() : void
      {
         this._facade.sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,this);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         setTitleImageData(UIManager.getUISkin(Texture.TITLE).bitmapData,-20);
         var _loc2_:UISkin = addChild(UIManager.getUISkin(Texture.PANE_BG_LIGHT)) as UISkin;
         _loc2_.x = 7;
         _loc2_.y = 30;
         _loc2_.setSize(579,209);
         var _loc3_:UISkin = addChild(UIManager.getUISkin(Texture.INFO)) as UISkin;
         _loc3_.x = 27;
         _loc3_.y = 47;
         var _loc4_:Label = addChild(new Label(GL.BUY_INFO_TITLE + ":",TextFormatLib.format_0xffed89_12px)) as Label;
         _loc4_.x = 30;
         _loc4_.y = 132;
         var _loc5_:Label = addChild(new Label(GL.INFO,TextFormatLib.format_verdana_0xffed89_12px)) as Label;
         _loc5_.x = 97;
         _loc5_.y = 132;
         _loc5_.width = 320;
         _loc5_.wordWrap = true;
         var _loc6_:ImgButton = addChild(new ImgButton(UIManager.getMultiUISkin(Texture.RECHARGE_BTN))) as ImgButton;
         _loc6_.x = 473;
         _loc6_.y = 74;
         _loc6_.name = BTN_RECHARGE;
         var _loc7_:ImgButton = addChild(new ImgButton(UIManager.getMultiUISkin(Texture.MY_BTN))) as ImgButton;
         _loc7_.x = 490;
         _loc7_.y = 134;
         _loc7_.name = BTN_MY_FUND;
         this._purchased = addChild(new Label("",TextFormatLib.format_0x00FF00_12px)) as Label;
         this._purchased.x = 484;
         this._purchased.y = 204;
         var _loc8_:UISkin = addChild(UIManager.getUISkin(Texture.PANE_BG_LIGHT)) as UISkin;
         _loc8_.x = 7;
         _loc8_.y = 244;
         _loc8_.setSize(579,300);
         this._initMVC();
      }
      
      public function eventTime(param1:String) : void
      {
         var _loc2_:Label = null;
         if(this._eventTime == null)
         {
            _loc2_ = addChild(new Label(GL.EVENT_TIME_TITLE + ":",TextFormatLib.format_0x00A8FF_12px)) as Label;
            this._eventTime = addChild(new Label("",TextFormatLib.format_0x00A8FF_12px)) as Label;
            _loc2_.x = 30;
            this._eventTime.x = 97;
            _loc2_.y = this._eventTime.y = 204;
         }
         this._eventTime.text = param1;
      }
      
      public function updatePurchased(param1:String) : void
      {
         this._purchased.htmlText = param1;
      }
      
      public function funds(param1:Vector.<String>, param2:Dictionary, param3:Boolean) : void
      {
         var _loc5_:FundComp = null;
         if(this._funds)
         {
            this._funds.dispose();
         }
         else
         {
            this._funds = addChild(new UISprite()) as UISprite;
         }
         var _loc4_:int = int(param1.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = this._funds.addChild(new FundComp(param2[param1[_loc6_]],param3)) as FundComp;
            _loc5_.x = 18 + _loc6_ * (_loc5_.width + 10);
            _loc5_.y = 252;
            _loc6_++;
         }
      }
      
      public function kill() : void
      {
         this._facade.removeMultiCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
         this._facade.removeMediator(DepositPlanMediator.NAME);
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
      }
   }
}

