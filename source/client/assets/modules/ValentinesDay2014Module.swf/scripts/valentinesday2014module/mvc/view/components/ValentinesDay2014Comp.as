package valentinesday2014module.mvc.view.components
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import valentinesday2014module.mvc.controller.DataCommonReadyCommand;
   import valentinesday2014module.mvc.controller.StartupCommand;
   import valentinesday2014module.mvc.model.DataProxy;
   import valentinesday2014module.mvc.model.ServiceProxy;
   import valentinesday2014module.mvc.view.ValentinesDay2014Mediator;
   import valentinesday2014module.mvc.view.utils.GL;
   
   public class ValentinesDay2014Comp extends PopUpWindow
   {
      
      public static const NAME:String = "valentinesday2014module.mvc.view.components.ValentinesDay2014Comp";
      
      private var _facade:AppFacade;
      
      private var _eventTimeLabel:Label;
      
      private var _giftLabel:Label;
      
      private var _btns:MovieClip;
      
      public function ValentinesDay2014Comp()
      {
         super(490,453);
         this._setup();
      }
      
      override public function get width() : Number
      {
         return 490;
      }
      
      override public function get height() : Number
      {
         return 453;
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
      
      override public function close() : void
      {
         if(!isLive)
         {
            this._removeMVC();
         }
         super.close();
      }
      
      override public function dispose() : void
      {
         this._disposeDisplayObject();
         super.dispose();
      }
      
      private function _disposeDisplayObject() : void
      {
      }
      
      private function _removeMVC() : void
      {
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(ValentinesDay2014Mediator.NAME);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         var btnBox:MovieClip;
         var eventTimeTitle:UISkin;
         var btn:ImgButton;
         var btn1:Button;
         var event:Event = param1;
         if(event)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         setTitleImageData(UIManager.getUISkin("ValentinesDay2014ModuleTitle11").bitmapData,-30);
         btnBox = addChild(AssetManager.getMc("valentinesday2014module.BTNS") as MovieClip) as MovieClip;
         btnBox.x = 6;
         btnBox.y = 30;
         this._btns = btnBox.getChildAt(1) as MovieClip;
         eventTimeTitle = addChild(UIManager.getUISkin("ValentinesDay2014ModuleTitle2")) as UISkin;
         eventTimeTitle.x = this.width - eventTimeTitle.width >> 1;
         eventTimeTitle.y = 44;
         this._eventTimeLabel = addChild(new Label("",TextFormatLib.format_0xFFF600_14px)) as Label;
         this._eventTimeLabel.x = 0;
         this._eventTimeLabel.y = 68;
         this._eventTimeLabel.width = this.width;
         this._eventTimeLabel.autoSize = TextFieldAutoSize.CENTER;
         this._giftLabel = addChild(new Label("",TextFormatLib.format_0xFFF600_12px)) as Label;
         this._giftLabel.x = 100;
         this._giftLabel.y = 410;
         btn = new ImgButton(UIManager.getMultiUISkin("rewardBtn"));
         btn.x = 400;
         btn.y = 35;
         btn.addEventListener(MouseEvent.CLICK,function onClick(param1:MouseEvent):void
         {
            PopUpCenter.removePopUp(RewardsPop.NAME);
            var _loc2_:RewardsPop = new RewardsPop();
            PopUpCenter.addPopUp(RewardsPop.NAME,_loc2_,true,true);
         });
         addChild(btn);
         btn1 = new Button(Globalization.getString("ValentinesDay2014Module.8"));
         btn1.width = 80;
         btn1.height = 30;
         btn1.x = (this.width - btn1.width) / 2;
         btn1.y = 372;
         btn1.addEventListener(MouseEvent.CLICK,function onClick(param1:MouseEvent):void
         {
            PopUpCenter.removePopUp(RewardsPop.NAME);
            var _loc2_:BatchGiftPop = new BatchGiftPop();
            PopUpCenter.addPopUp(BatchGiftPop.NAME,_loc2_,true,true);
         });
         addChild(btn1);
         this._initMVC();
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
         this._facade.removeCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP);
      }
      
      public function initComp(param1:String) : void
      {
         var _loc2_:Label = addChild(new Label("",TextFormatLib.format_0xffed89_12px)) as Label;
         _loc2_.x = 280;
         _loc2_.y = 410;
         _loc2_.htmlText = StringUtil.substitute(GL.VALENTINESDAY2014MODULE4,param1);
      }
      
      public function get eventTimeLabel() : Label
      {
         return this._eventTimeLabel;
      }
      
      public function get giftLabel() : Label
      {
         return this._giftLabel;
      }
      
      public function get btns() : MovieClip
      {
         return this._btns;
      }
   }
}

