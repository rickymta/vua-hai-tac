package luckylotterymodule.mvc.view.components
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.text.TextFieldAutoSize;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import luckylotterymodule.mvc.controller.DataCommonReadyCommand;
   import luckylotterymodule.mvc.controller.StartupCommand;
   import luckylotterymodule.mvc.model.vo.GridVO;
   import luckylotterymodule.mvc.model.vo.RewardVO;
   import luckylotterymodule.mvc.view.LuckyLotteryMediator;
   import luckylotterymodule.mvc.view.utils.GL;
   import luckylotterymodule.mvc.view.utils.Texture;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.PrizeSlot;
   import mmo.ui.control.window.PopUpWindow;
   
   public class LuckyLotteryComp extends PopUpWindow
   {
      
      public static const NAME:String = "luckylotterymodule.mvc.view.components.LuckyLotteryComp";
      
      public static const BTN_LUCKY:String = "btnLucky";
      
      public static const BTN_LUCKY_BATCH:String = "btnLuckyBatch";
      
      private var _facade:AppFacade;
      
      private var _batchComp:BatchComp;
      
      private var _freeRemainingTimes:Label;
      
      private var _goldRemainingTimes:Label;
      
      private var _highlight:Vector.<UISkin>;
      
      private var _highlightEnd:MovieClip;
      
      private var _highlightLoop:MovieClip;
      
      private var _btnBox:UISprite;
      
      private var _question:UISkin;
      
      private var _rewardSlot:PrizeSlot;
      
      public function LuckyLotteryComp()
      {
         super(840,573);
         isLive = false;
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
         setTitleImageData(UIManager.getUISkin(Texture.TITLE).bitmapData);
         var _loc2_:UISkin = addChild(UIManager.getUISkin(Texture.GROUP_BG)) as UISkin;
         _loc2_.x = 9;
         _loc2_.y = 38;
         _loc2_.setSize(822,515);
         var _loc3_:UISkin = addChild(UIManager.getUISkin(Texture.PANE_BG_BLACK)) as UISkin;
         _loc3_.x = 14;
         _loc3_.y = 43;
         _loc3_.setSize(617,447);
         var _loc4_:UISkin = addChild(UIManager.getUISkin(Texture.GRIDS_BG)) as UISkin;
         _loc4_.x = 31;
         _loc4_.y = 59;
         var _loc5_:UISkin = addChild(UIManager.getUISkin(Texture.TRAIN_BG)) as UISkin;
         _loc5_.x = 634;
         _loc5_.y = 47;
         _loc5_.setSize(188,439);
         var _loc6_:Label = addChild(new Label(GL.INFO_TITLE,TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc6_.x = 634;
         _loc6_.y = 58;
         _loc6_.autoSize = TextFieldAutoSize.CENTER;
         _loc6_.width = 188;
         var _loc7_:UISkin = addChild(UIManager.getUISkin(Texture.LINE2)) as UISkin;
         _loc7_.x = 656;
         _loc7_.y = 83;
         _loc7_.setSize(128,2);
         this._btnBox = addChild(new UISprite()) as UISprite;
         var _loc8_:ImgButton = this._btnBox.addChild(new ImgButton(UIManager.getMultiUISkin(Texture.LUCKY_BTN))) as ImgButton;
         _loc8_.x = 147;
         _loc8_.y = 494;
         _loc8_.name = BTN_LUCKY;
         var _loc9_:ImgButton = this._btnBox.addChild(new ImgButton(UIManager.getMultiUISkin(Texture.LUCKY_BATCH_BTN))) as ImgButton;
         _loc9_.x = 345;
         _loc9_.y = 494;
         _loc9_.name = BTN_LUCKY_BATCH;
         var _loc10_:UISkin = addChild(UIManager.getUISkin(Texture.FREE_REMAINING_TIMES)) as UISkin;
         _loc10_.x = 607;
         _loc10_.y = 493;
         this._freeRemainingTimes = addChild(new Label("",TextFormatLib.format_Verdana_0x00FF00_18px)) as Label;
         this._freeRemainingTimes.x = 764;
         this._freeRemainingTimes.y = 491;
         var _loc11_:UISkin = addChild(UIManager.getUISkin(Texture.GOLD_REMAINING_TIMES)) as UISkin;
         _loc11_.x = 607;
         _loc11_.y = 520;
         this._goldRemainingTimes = addChild(new Label("",TextFormatLib.format_Verdana_0x00FF00_18px)) as Label;
         this._goldRemainingTimes.x = 764;
         this._goldRemainingTimes.y = 518;
         this._initMVC();
      }
      
      public function initGrids(param1:Vector.<GridVO>, param2:Vector.<GridVO>, param3:Boolean) : void
      {
         var _loc4_:* = 0;
         var _loc5_:GridVO = null;
         _loc4_ = int(param1.length - 1);
         while(_loc4_ > -1)
         {
            _loc5_ = param1[_loc4_];
            this._setGrid(Texture.OUT_GRID_BG,_loc5_.reward.quality,_loc5_.reward.num,_loc5_.reward.icon,_loc5_.reward.tip,_loc5_.coordinate);
            _loc4_--;
         }
         _loc4_ = int(param2.length - 1);
         while(_loc4_ > -1)
         {
            _loc5_ = param2[_loc4_];
            this._setGrid(Texture.INNER_GRID_BG,_loc5_.reward.quality,_loc5_.reward.num,_loc5_.reward.icon,_loc5_.reward.tip,_loc5_.coordinate);
            _loc4_--;
         }
         this._highlight = new Vector.<UISkin>(2,true);
         this._highlight[0] = addChild(UIManager.getUISkin(Texture.OUT_GRID_HIGHLIGHT)) as UISkin;
         this._highlight[1] = addChild(UIManager.getUISkin(Texture.INNER_GRID_HIGHLIGHT)) as UISkin;
         this.setHighlight(param1[0].coordinate,param2[0].coordinate,param3);
         var _loc6_:UISprite = addChild(new UISprite()) as UISprite;
         _loc6_.x = 290;
         _loc6_.y = 230;
         _loc6_.addChild(UIManager.getUISkin(Texture.GRID_CENTRE_BG)) as UISkin;
         this._question = _loc6_.addChild(UIManager.getUISkin(Texture.GRID_CENTRE_QUESTION)) as UISkin;
         this._question.x = 15;
         this._question.y = 8;
         this._rewardSlot = _loc6_.addChild(new PrizeSlot()) as PrizeSlot;
         this._rewardSlot.x = 9;
         this._rewardSlot.y = 9;
         this.setSingleReward();
      }
      
      public function setSingleReward(param1:RewardVO = null) : void
      {
         if(param1)
         {
            this._question.visible = false;
            this._rewardSlot.visible = true;
            this._rewardSlot.setDataLuckyLottery(param1.quality,param1.num,param1.icon,param1.tip);
         }
         else
         {
            this._question.visible = true;
            this._rewardSlot.visible = false;
         }
      }
      
      public function setHighlight(param1:Point, param2:Point, param3:Boolean) : void
      {
         this._highlight[0].x = param1.x;
         this._highlight[0].y = param1.y;
         this._highlight[1].x = param2.x;
         this._highlight[1].y = param2.y;
         if(param3)
         {
            this._highlight[0].visible = false;
            this._highlight[1].visible = true;
         }
         else
         {
            this._highlight[0].visible = true;
            this._highlight[1].visible = false;
         }
      }
      
      public function addHighlightEnd(param1:Number, param2:Number) : void
      {
         if(this._highlightEnd == null)
         {
            this._highlightEnd = AssetManager.getMc(Texture.PLAY_HIGHLIGHT_END);
         }
         this._highlightEnd.x = param1;
         this._highlightEnd.y = param2;
         this._highlightEnd.gotoAndStop(1);
         addChild(this._highlightEnd);
      }
      
      public function addHighlightLoop() : void
      {
         if(this._highlightLoop == null)
         {
            this._highlightLoop = AssetManager.getMc(Texture.PLAY_HIGHLIGHT_LOOP);
            this._highlightLoop.x = this._rewardSlot.parent.x + 34;
            this._highlightLoop.y = this._rewardSlot.parent.y + 32;
            this._highlightLoop.mouseEnabled = false;
            this._highlightLoop.mouseChildren = false;
         }
         this._highlightLoop.play();
         addChild(this._highlightLoop);
      }
      
      private function _setGrid(param1:String, param2:int, param3:String, param4:String, param5:Object, param6:Point) : void
      {
         var _loc7_:GridComp = addChild(new GridComp(param1,param2,param3,param4,param5)) as GridComp;
         _loc7_.x = param6.x;
         _loc7_.y = param6.y;
      }
      
      public function info(param1:String, param2:String) : void
      {
         var _loc3_:Number = 640;
         var _loc4_:Number = 176;
         var _loc5_:Label = addChild(new Label(GL.INFO_TITLE_TIME,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc5_.x = _loc3_;
         _loc5_.y = 88;
         var _loc6_:Label = addChild(new Label(param1,TextFormatLib.format_verdana_0xFFF5CE_12px)) as Label;
         _loc6_.x = _loc3_;
         _loc6_.y = _loc5_.y + _loc5_.textHeight + 4;
         _loc6_.wordWrap = true;
         _loc6_.width = _loc4_;
         var _loc7_:Label = addChild(new Label(GL.INFO_TITLE_1,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc7_.x = _loc3_;
         _loc7_.y = _loc6_.y + _loc6_.textHeight + 8;
         var _loc8_:Label = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc8_.x = _loc3_;
         _loc8_.y = _loc7_.y + _loc7_.textHeight + 4;
         _loc8_.wordWrap = true;
         _loc8_.width = _loc4_;
         _loc8_.htmlText = param2;
         var _loc9_:Label = addChild(new Label(GL.INFO_TITLE_2,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc9_.x = _loc3_;
         _loc9_.y = _loc8_.y + _loc8_.textHeight + 8;
         var _loc10_:Label = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc10_.x = _loc3_;
         _loc10_.y = _loc9_.y + _loc9_.textHeight + 4;
         _loc10_.wordWrap = true;
         _loc10_.width = _loc4_;
         _loc10_.htmlText = GL.INFO_2;
      }
      
      public function setTimes(param1:String, param2:String) : void
      {
         this._freeRemainingTimes.text = param1;
         this._goldRemainingTimes.text = param2;
      }
      
      public function openBatchComp(param1:Vector.<int>, param2:int, param3:int, param4:int) : void
      {
         if(this._batchComp == null)
         {
            this._batchComp = new BatchComp(param1,param2,param3,param4);
         }
         this._batchComp.freeRemainingTimes = param3;
         this._batchComp.goldRemainingTimes = param4;
         PopUpCenter.addPopUp(BatchComp.NAME,this._batchComp,true,true);
      }
      
      public function resetLucky(param1:Point, param2:Point, param3:Boolean) : void
      {
         this.setSingleReward();
         if(this._highlightLoop)
         {
            if(this._highlightLoop.parent)
            {
               removeChild(this._highlightLoop);
            }
            this._highlightLoop.stop();
         }
         this.setHighlight(param1,param2,param3);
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
      
      public function kill() : void
      {
         this._facade.removeMultiCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
         this._facade.removeMediator(LuckyLotteryMediator.NAME);
         if(this._highlightEnd)
         {
            if(this._highlightEnd.parent)
            {
               removeChild(this._highlightEnd);
            }
            this._highlightEnd.stop();
            this._highlightEnd = null;
         }
         if(this._highlightLoop)
         {
            if(this._highlightLoop.parent)
            {
               removeChild(this._highlightLoop);
            }
            this._highlightLoop.stop();
            this._highlightLoop = null;
         }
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
      
      public function get batchComp() : BatchComp
      {
         return this._batchComp;
      }
      
      public function get highlight() : Vector.<UISkin>
      {
         return this._highlight;
      }
      
      public function get btnBox() : UISprite
      {
         return this._btnBox;
      }
      
      public function get highlightEnd() : MovieClip
      {
         return this._highlightEnd;
      }
      
      public function get rewardSlot() : PrizeSlot
      {
         return this._rewardSlot;
      }
   }
}

