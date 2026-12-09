package depositplanmodule.mvc.view.components
{
   import depositplanmodule.mvc.controller.DataCommonReadyCommand;
   import depositplanmodule.mvc.controller.StartupCommand;
   import depositplanmodule.mvc.model.DataProxy;
   import depositplanmodule.mvc.model.ServiceProxy;
   import depositplanmodule.mvc.model.vo.HadFundVO;
   import depositplanmodule.mvc.view.DepositPlanMediator;
   import depositplanmodule.mvc.view.DepositPlanReturnMediator;
   import depositplanmodule.mvc.view.utils.GL;
   import depositplanmodule.mvc.view.utils.Texture;
   import flash.events.Event;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   
   public class DepositPlanReturnComp extends PopUpWindow
   {
      
      public static const NAME:String = "depositplanmodule.mvc.view.components.DepositPlanReturnComp";
      
      public static const BTN_RECEIVE:String = "btnReceive";
      
      public static const BTN_DETAIL:String = "btnDetail";
      
      public static const BTN_VIEW:String = "btnView";
      
      private var _facade:AppFacade;
      
      private var _sc:ScrollPane;
      
      private var _scContent:UISprite;
      
      public function DepositPlanReturnComp()
      {
         super(668,328);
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
         if(!this._facade.retrieveMediator(DepositPlanMediator.NAME))
         {
            this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,StartupCommand);
            this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY,DataCommonReadyCommand);
         }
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
         setTitleImageData(UIManager.getUISkin(Texture.TITLE_MY).bitmapData,-20);
         var _loc2_:UISkin = addChild(UIManager.getUISkin(Texture.INTRO_SMALL_BG)) as UISkin;
         _loc2_.x = 8;
         _loc2_.y = 37;
         _loc2_.setSize(646,259);
         var _loc3_:UISkin = addChild(UIManager.getUISkin(Texture.TITLE_LINE)) as UISkin;
         _loc3_.x = 13;
         _loc3_.y = 43;
         var _loc4_:UISprite = addChild(new UISprite()) as UISprite;
         _loc4_.x = 13;
         _loc4_.y = 44;
         var _loc5_:Label = _loc4_.addChild(new Label(GL.FUND_TYPE,TextFormatLib.format_0xebce82_12px)) as Label;
         _loc5_.x = 0;
         _loc5_.y = 0;
         _loc5_.width = 82;
         _loc5_.autoSize = TextFieldAutoSize.CENTER;
         var _loc6_:Label = _loc4_.addChild(new Label(GL.FUND_BUY_NUM,TextFormatLib.format_0xebce82_12px)) as Label;
         _loc6_.x = 85;
         _loc6_.y = 0;
         _loc6_.width = 70;
         _loc6_.autoSize = TextFieldAutoSize.CENTER;
         var _loc7_:Label = _loc4_.addChild(new Label(GL.FUND_RETURN_TOTAL,TextFormatLib.format_0xebce82_12px)) as Label;
         _loc7_.x = 158;
         _loc7_.y = 0;
         _loc7_.width = 75;
         _loc7_.autoSize = TextFieldAutoSize.CENTER;
         var _loc8_:Label = _loc4_.addChild(new Label(GL.FUND_RETURNED,TextFormatLib.format_0xebce82_12px)) as Label;
         _loc8_.x = 236;
         _loc8_.y = 0;
         _loc8_.width = 71;
         _loc8_.autoSize = TextFieldAutoSize.CENTER;
         var _loc9_:Label = _loc4_.addChild(new Label(GL.FUND_NEXT_RETURN,TextFormatLib.format_0xebce82_12px)) as Label;
         _loc9_.x = 310;
         _loc9_.y = 0;
         _loc9_.width = 113;
         _loc9_.autoSize = TextFieldAutoSize.CENTER;
         var _loc10_:Label = _loc4_.addChild(new Label(GL.FUND_NOW_RETURN,TextFormatLib.format_0xebce82_12px)) as Label;
         _loc10_.x = 426;
         _loc10_.y = 0;
         _loc10_.width = 74;
         _loc10_.autoSize = TextFieldAutoSize.CENTER;
         var _loc11_:Label = _loc4_.addChild(new Label(GL.FUND_ACTION,TextFormatLib.format_0xebce82_12px)) as Label;
         _loc11_.x = 504;
         _loc11_.y = 0;
         _loc11_.width = 112;
         _loc11_.autoSize = TextFieldAutoSize.CENTER;
         this._sc = addChild(new ScrollPane(632,224)) as ScrollPane;
         this._sc.x = 13;
         this._sc.y = 67;
         var _loc12_:Button = addChild(new Button(GL.BTN_VIEW,null)) as Button;
         _loc12_.x = width - _loc12_.width >> 1;
         _loc12_.y = 294;
         _loc12_.name = BTN_VIEW;
         this._initMVC();
      }
      
      public function updateContent(param1:Vector.<HadFundVO>) : void
      {
         var _loc2_:HadFundComp = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(this._scContent)
         {
            this._sc.delFromPane(this._scContent);
            this._scContent.dispose();
            this._scContent = null;
         }
         if(param1)
         {
            this._scContent = new UISprite();
            _loc3_ = int(param1.length);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc2_ = new HadFundComp(param1[_loc4_]);
               _loc2_.y = _loc4_ * _loc2_.height;
               this._scContent.addChild(_loc2_);
               _loc4_++;
            }
            this._sc.addToPane(this._scContent);
         }
      }
      
      public function kill() : void
      {
         if(!PopUpCenter.containsWin(ModuleName.DEPOSIT_PLAN_MODULE))
         {
            this._facade.removeMultiCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
            this._facade.removeProxy(ServiceProxy.NAME);
            this._facade.removeProxy(DataProxy.NAME);
         }
         this._facade.removeMediator(DepositPlanReturnMediator.NAME);
      }
   }
}

