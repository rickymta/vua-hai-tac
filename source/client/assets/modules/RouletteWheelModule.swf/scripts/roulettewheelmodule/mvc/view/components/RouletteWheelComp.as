package roulettewheelmodule.mvc.view.components
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.text.TextFieldAutoSize;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import roulettewheelmodule.mvc.controller.DataCommonReadyCommand;
   import roulettewheelmodule.mvc.controller.StartupCommand;
   import roulettewheelmodule.mvc.model.DataProxy;
   import roulettewheelmodule.mvc.model.ServiceProxy;
   import roulettewheelmodule.mvc.model.vo.RewardVO;
   import roulettewheelmodule.mvc.view.RouletteWheelMediator;
   import roulettewheelmodule.mvc.view.utils.GL;
   
   public class RouletteWheelComp extends PopUpWindow
   {
      
      public static const NAME:String = "roulettewheelmodule.mvc.view.components.RouletteWheelComp";
      
      public static const BTN_LUCKY:String = "btnLucky";
      
      public static const BTN_LUCKY_BATCH:String = "btnLuckyBatch";
      
      public static const BTN_LUCKY_LOG:String = "btnLuckyLog";
      
      private var _facade:AppFacade;
      
      private var _pan:MovieClip;
      
      private var _panReward:MovieClip;
      
      private var _batchComp:BatchComp;
      
      private var _goodsNum:Label;
      
      private var _freeTimesLast:Label;
      
      private var _goldTimesLast:Label;
      
      private var _btnLucky:ImgButton;
      
      private var _btnLuckyBatch:ImgButton;
      
      private var _multipleBox:UISprite;
      
      private var _tip:TipComp;
      
      public function RouletteWheelComp()
      {
         super(810,570);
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
         this._removeMVC();
         this._disposeDisplayObject();
         super.dispose();
      }
      
      private function _disposeDisplayObject() : void
      {
         this.updateTip();
         if(this._batchComp)
         {
            this._batchComp.isLive = false;
            if(this._batchComp.isShow)
            {
               this._batchComp.close();
            }
            else
            {
               this._batchComp.dispose();
            }
         }
      }
      
      private function _removeMVC() : void
      {
         this._facade.removeMediator(RouletteWheelMediator.NAME);
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         setTitleImageData(UIManager.getUISkin("RouletteWheelModuleTitle").bitmapData,-16);
         var _loc2_:UISkin = addChild(UIManager.getUISkin("text_bg_2")) as UISkin;
         _loc2_.x = 16;
         _loc2_.y = 36;
         _loc2_.setSize(514,30);
         var _loc3_:UISkin = addChild(UIManager.getUISkin("RouletteWheelModuleMainBG")) as UISkin;
         _loc3_.x = 11;
         _loc3_.y = 65;
         var _loc4_:MovieClip = addChild(AssetManager.getMc("roulettewheelmodule.MainUI")) as MovieClip;
         _loc4_.x = 272;
         _loc4_.y = 304;
         _loc4_.rotation = -6.43;
         this._pan = _loc4_.getChildAt(0) as MovieClip;
         this._panReward = this._pan.getChildAt(1) as MovieClip;
         this._btnLucky = addChild(new ImgButton(UIManager.getMultiUISkin("RouletteWheelModuleBTN"))) as ImgButton;
         this._btnLucky.x = 226;
         this._btnLucky.y = 260;
         this._btnLucky.name = BTN_LUCKY;
         this._btnLuckyBatch = addChild(new ImgButton(UIManager.getMultiUISkin("RouletteWheelModuleBatchBTN"))) as ImgButton;
         this._btnLuckyBatch.x = 384;
         this._btnLuckyBatch.y = 456;
         this._btnLuckyBatch.name = BTN_LUCKY_BATCH;
         var _loc5_:Button = addChild(new Button(GL.ROULETTEWHEEL_28,null,60,UIManager.getMultiUISkin("btn_topMenu"))) as Button;
         _loc5_.x = 438;
         _loc5_.y = 85;
         _loc5_.name = BTN_LUCKY_LOG;
         _loc5_.setTextOffset(0,-2);
         var _loc6_:UISkin = addChild(UIManager.getUISkin("text_bg_10")) as UISkin;
         _loc6_.x = 22;
         _loc6_.y = 514;
         _loc6_.setSize(506,30);
         this._goodsNum = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         this._goodsNum.x = 30;
         this._freeTimesLast = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         this._freeTimesLast.x = 200;
         this._goldTimesLast = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         this._goldTimesLast.x = 350;
         this._goodsNum.y = this._freeTimesLast.y = this._goldTimesLast.y = 522;
         var _loc7_:UISkin = addChild(UIManager.getUISkin("pane_bg")) as UISkin;
         _loc7_.x = 540;
         _loc7_.y = 36;
         _loc7_.setSize(254,250);
         var _loc8_:Label = addChild(new Label(GL.LUCKYLOTTERY14,TextFormatLib.format_0xebce82_12px)) as Label;
         _loc8_.x = 540;
         _loc8_.y = 36;
         _loc8_.autoSize = TextFieldAutoSize.CENTER;
         _loc8_.width = 254;
         var _loc9_:UISkin = addChild(UIManager.getUISkin("pane_bg")) as UISkin;
         _loc9_.x = 540;
         _loc9_.y = 290;
         _loc9_.setSize(254,260);
         var _loc10_:Label = addChild(new Label(GL.ROULETTEWHEEL_12,TextFormatLib.format_0xebce82_12px)) as Label;
         _loc10_.x = 540;
         _loc10_.y = 290;
         _loc10_.autoSize = TextFieldAutoSize.CENTER;
         _loc10_.width = 254;
         var _loc11_:UISkin = addChild(UIManager.getUISkin("RouletteWheelModuleOtherTitle1")) as UISkin;
         var _loc12_:UISkin = addChild(UIManager.getUISkin("RouletteWheelModuleOtherTitle2")) as UISkin;
         _loc11_.x = 56;
         _loc12_.x = 228;
         _loc11_.y = _loc12_.y = 73;
         this._multipleBox = addChild(new UISprite()) as UISprite;
         this._multipleBox.x = 222;
         this._multipleBox.y = 358;
         this._batchComp = new BatchComp();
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
      
      public function initCompData(param1:String, param2:String, param3:int, param4:Vector.<RewardVO>, param5:String, param6:Vector.<int>, param7:Number) : void
      {
         var _loc13_:Slot = null;
         var _loc14_:SlotTemplete = null;
         var _loc18_:MovieClip = null;
         var _loc19_:RewardVO = null;
         var _loc20_:UISkin = null;
         var _loc21_:UISprite = null;
         var _loc22_:UISprite = null;
         var _loc8_:Label = addChild(new Label("",TextFormatLib.format_verdana_0xffed89_14px)) as Label;
         _loc8_.htmlText = param1;
         _loc8_.x = 16;
         _loc8_.y = 38;
         _loc8_.autoSize = TextFieldAutoSize.CENTER;
         _loc8_.width = 514;
         var _loc9_:Label = addChild(new Label("",TextFormatLib.RED_22)) as Label;
         _loc9_.x = 110;
         _loc9_.y = 79;
         _loc9_.htmlText = param2.replace("</font>","*" + param3 + "</font>");
         var _loc10_:* = int(this._panReward.numChildren - 1);
         while(_loc10_ > -1)
         {
            _loc18_ = this._panReward.getChildAt(_loc10_) as MovieClip;
            _loc18_.mouseChildren = false;
            _loc19_ = param4[_loc10_];
            if(_loc19_)
            {
               if(_loc19_.type == 1)
               {
                  _loc20_ = _loc18_.addChild(UIManager.getUISkin(_loc19_.skinName)) as UISkin;
                  _loc20_.x = -2;
                  _loc20_.y = -8;
                  _loc20_.rotation = 5;
               }
               else
               {
                  _loc21_ = _loc18_.addChild(new UISprite()) as UISprite;
                  _loc21_.x = 1;
                  _loc21_.y = -6;
                  _loc21_.rotation = 6;
                  _loc21_.addChild(UIManager.getUISkin(_loc19_.skinName));
                  _loc22_ = _loc21_.addChild(new UISprite()) as UISprite;
                  _loc22_.x = 12;
                  _loc22_.y = 30;
                  this._imgNum(String(_loc19_.multi),_loc22_,"RouletteWheelModuleGNum",2);
               }
            }
            _loc10_--;
         }
         if(param7)
         {
            this._pan.rotation = param7;
         }
         var _loc11_:Label = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc11_.x = 554;
         _loc11_.y = 65;
         _loc11_.wordWrap = true;
         _loc11_.htmlText = param5;
         _loc11_.width = 228;
         var _loc12_:UIBox = new UIBox();
         _loc12_.lineMaxChildrenNumber = 4;
         _loc12_.rowSpace = 5;
         var _loc15_:int = int(param6.length);
         var _loc16_:int = 0;
         while(_loc16_ < _loc15_)
         {
            _loc13_ = new Slot();
            _loc14_ = new SlotTemplete();
            _loc14_.tempID = param6[_loc16_];
            _loc13_.setItem(_loc14_,false,false,false,false);
            _loc12_.addChild(_loc13_);
            _loc16_++;
         }
         var _loc17_:ScrollPane = addChild(new ScrollPane(225,210)) as ScrollPane;
         _loc17_.x = 556;
         _loc17_.y = 325;
         _loc17_.addToPane(_loc12_);
      }
      
      public function updateTimes(param1:String, param2:String, param3:String) : void
      {
         this._goodsNum.htmlText = param1;
         this._freeTimesLast.htmlText = param2;
         this._goldTimesLast.htmlText = param3;
      }
      
      public function updateNext(param1:int) : void
      {
         var _loc2_:UISkin = null;
         var _loc3_:UISprite = null;
         this._multipleBox.dispose();
         if(param1 > 1)
         {
            _loc2_ = this._multipleBox.addChild(UIManager.getUISkin("RouletteWheelModuleOtherTitle3")) as UISkin;
            _loc3_ = this._multipleBox.addChild(new UISprite()) as UISprite;
            _loc3_.x = _loc2_.width;
            this._imgNum(String(param1),_loc3_,"RouletteWheelModuleRNum",1);
         }
      }
      
      public function luckBTNS(param1:Boolean) : void
      {
         this._btnLucky.enabled = param1;
         this._btnLuckyBatch.enabled = param1;
      }
      
      private function _imgNum(param1:String, param2:Sprite, param3:String, param4:int) : void
      {
         var _loc5_:UISkin = null;
         var _loc6_:UISkin = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:int = 0;
         var _loc10_:int = param1.length;
         _loc9_ = 0;
         while(_loc9_ < _loc10_)
         {
            _loc8_ = param1.charAt(_loc9_);
            _loc7_ = param3 + _loc8_;
            _loc5_ = param2.addChild(UIManager.getUISkin(_loc7_)) as UISkin;
            if(_loc9_)
            {
               _loc6_ = param2.getChildAt(_loc9_ - 1) as UISkin;
               if(param4 == 1)
               {
                  _loc5_.x = _loc6_.x + _loc6_.width;
               }
               else
               {
                  _loc5_.y = _loc6_.y + _loc6_.height;
               }
            }
            _loc9_++;
         }
      }
      
      public function updateTip(param1:String = null, param2:String = null, param3:Number = 0, param4:Number = 0) : void
      {
         if(this._tip)
         {
            if(this._tip.parent)
            {
               this._tip.parent.removeChild(this._tip);
            }
            this._tip.dispose();
            this._tip = null;
         }
         if(param1)
         {
            this._tip = addChild(new TipComp(param1,param2)) as TipComp;
            this._tip.x = param3;
            this._tip.y = param4;
         }
      }
      
      public function get pan() : MovieClip
      {
         return this._pan;
      }
      
      public function get panReward() : MovieClip
      {
         return this._panReward;
      }
      
      public function get batchComp() : BatchComp
      {
         return this._batchComp;
      }
   }
}

