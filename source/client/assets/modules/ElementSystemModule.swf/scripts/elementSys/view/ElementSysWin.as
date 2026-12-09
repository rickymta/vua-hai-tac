package elementSys.view
{
   import com.greensock.TweenLite;
   import elementSys.mediator.ElementSysMediator;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   import util.openModule;
   
   public class ElementSysWin extends UISprite implements IModulePart
   {
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public var elementLvUpBtn:ImgButton;
      
      public var elementExgBtn:ImgButton;
      
      public var heroBtn:ImgButton;
      
      public var backBtn:ImgButton;
      
      public var elementsBtn:ImgButton;
      
      public var helpBtn:ImgButton;
      
      public var bagBtn:ImgButton;
      
      public var buttonContainer:UISprite;
      
      public var playNumLb:Label;
      
      public var stepNumLb:Label;
      
      public var refreshNumLb:Label;
      
      public var totalNumLb:Label;
      
      private var btnChangeSkinIndex:int;
      
      private var thunderlightMC:MovieClip;
      
      public var eleScoreNum:int;
      
      public var totalBallIcon:UISkin;
      
      public var totalBallSp:UISprite;
      
      private var _timer:Timer;
      
      private var tipsShowCD:int;
      
      private var tipsShowTime:int;
      
      private var tCount:int;
      
      private var tCDCount:int;
      
      public var _tipsSp:UISprite;
      
      private var _tipsBg:UISkin;
      
      private var _tipsLb:Label;
      
      public var blackBigBg:UISkin;
      
      public function ElementSysWin()
      {
         super();
         this.isLive = false;
         var _loc1_:UISkin = UIManager.getUISkin("elementBigBg");
         this.addChild(_loc1_);
         this.thunderlightMC = AssetManager.getMc("thunderLightMC");
         this.thunderlightMC.x = 370;
         this.thunderlightMC.y = 360;
         this.thunderlightMC.play();
         this.init();
         AppFacade.instance.registerMediator(new ElementSysMediator(this));
         this.tipsShowCD = XmlManager.worldBoatWar.children()[0].attribute("popointerval");
         this.tipsShowTime = XmlManager.worldBoatWar.children()[0].attribute("popotimes");
         this.blackBigBg = UIManager.getUISkin("elementBlackBigBg");
         this.blackBigBg.visible = false;
         this.addChild(this._tipsSp);
         this._tipsSp.visible = false;
      }
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         this._timeRun();
      }
      
      private function _timeRun() : void
      {
         var _loc1_:String = "";
         ++this.tCount;
         ++this.tCDCount;
         if(this.tCount == this.tipsShowTime && this.tCDCount != this.tipsShowCD)
         {
            this._tipsSp.visible = false;
            this.tCount = 0;
         }
         else if(this.tCDCount == this.tipsShowCD)
         {
            _loc1_ = Globalization.getString("elementSys.25");
            this._tipsLb.text = _loc1_;
            this._tipsSp.visible = true;
            this.tCDCount = 0;
            this.tCount = 0;
         }
      }
      
      public function removeTipSp() : void
      {
         if(Boolean(this._tipsSp) && Boolean(this._tipsSp.parent))
         {
            this._tipsSp.parent.removeChild(this._tipsSp);
         }
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler(param1);
      }
      
      private function init() : void
      {
         var _loc1_:UISkin = null;
         this.totalBallSp = new UISprite();
         addChild(this.totalBallSp);
         _loc1_ = this.totalBallSp.addChild(UIManager.getUISkin("text_bg_3")) as UISkin;
         _loc1_.x = 0;
         _loc1_.y = 48;
         _loc1_.setSize(180,28);
         var _loc2_:UISkin = UIManager.getUISkin("elementPlayIcon");
         _loc2_.x = 0;
         _loc2_.y = 50;
         this.totalBallSp.addChild(_loc2_);
         this.playNumLb = new Label("",TextFormatLib.format_0xFFF000_18px);
         this.playNumLb.x = _loc2_.x + 135;
         this.playNumLb.y = _loc2_.y;
         this.totalBallSp.addChild(this.playNumLb);
         _loc1_ = this.totalBallSp.addChild(UIManager.getUISkin("text_bg_3")) as UISkin;
         _loc1_.x = 0;
         _loc1_.y = _loc2_.y + 58;
         _loc1_.setSize(180,28);
         var _loc3_:UISkin = UIManager.getUISkin("elementMoveIcon");
         _loc3_.x = 0;
         _loc3_.y = _loc2_.y + 60;
         this.totalBallSp.addChild(_loc3_);
         this.stepNumLb = new Label("",TextFormatLib.format_0xFFF000_18px);
         this.stepNumLb.x = _loc3_.x + 135;
         this.stepNumLb.y = _loc3_.y;
         this.totalBallSp.addChild(this.stepNumLb);
         _loc1_ = this.totalBallSp.addChild(UIManager.getUISkin("text_bg_3")) as UISkin;
         _loc1_.x = 0;
         _loc1_.y = _loc3_.y + 58;
         _loc1_.setSize(180,28);
         var _loc4_:UISkin = UIManager.getUISkin("elementRefreshIcon");
         _loc4_.x = 0;
         _loc4_.y = _loc3_.y + 58;
         this.totalBallSp.addChild(_loc4_);
         this.refreshNumLb = new Label("",TextFormatLib.format_0xFFF000_18px);
         this.refreshNumLb.x = _loc4_.x + 135;
         this.refreshNumLb.y = _loc4_.y + 1;
         this.totalBallSp.addChild(this.refreshNumLb);
         _loc1_ = this.totalBallSp.addChild(UIManager.getUISkin("text_bg_3")) as UISkin;
         _loc1_.x = 0;
         _loc1_.y = _loc4_.y + 58;
         _loc1_.setSize(180,28);
         this.totalBallIcon = UIManager.getUISkin("elementBallIcon");
         this.totalBallIcon.x = 13;
         this.totalBallIcon.y = _loc4_.y + 50;
         this.totalBallSp.addChild(this.totalBallIcon);
         this.totalNumLb = new Label("",TextFormatLib.format_0xFFF000_18px);
         this.totalNumLb.x = this.totalBallIcon.x + 90;
         this.totalNumLb.y = this.totalBallIcon.y + 10;
         this.totalBallSp.addChild(this.totalNumLb);
         this.totalBallSp.x = 0;
         this.totalBallSp.y = 0;
         this.buttonContainer = new UISprite();
         this.buttonContainer.y = 4;
         addChild(this.buttonContainer);
         this.elementExgBtn = new ImgButton(UIManager.getMultiUISkin("elementExchangeBtn"));
         this.buttonContainer.addChild(this.elementExgBtn);
         this.elementLvUpBtn = new ImgButton(UIManager.getMultiUISkin("elementLvUpBtn"));
         this.elementLvUpBtn.x = this.elementExgBtn.x + 90;
         this.elementLvUpBtn.y = this.elementExgBtn.y;
         this.buttonContainer.addChild(this.elementLvUpBtn);
         this.heroBtn = new ImgButton(UIManager.getMultiUISkin("partner2"));
         this.heroBtn.x = this.elementLvUpBtn.x + 90;
         this.heroBtn.y = this.elementLvUpBtn.y + 14;
         this.buttonContainer.addChild(this.heroBtn);
         this.bagBtn = new ImgButton(UIManager.getMultiUISkin("bag"));
         this.bagBtn.x = this.heroBtn.x + 75;
         this.bagBtn.y = this.heroBtn.y - 9;
         this.buttonContainer.addChild(this.bagBtn);
         this.helpBtn = new ImgButton(UIManager.getMultiUISkin("soul_Help_button"));
         this.helpBtn.x = this.bagBtn.x + 63;
         this.helpBtn.y = this.heroBtn.y - 3;
         this.buttonContainer.addChild(this.helpBtn);
         this.backBtn = new ImgButton(UIManager.getMultiUISkin("btn_back"));
         this.backBtn.x = this.helpBtn.x + 75;
         this.backBtn.y = this.heroBtn.y - 3;
         this.buttonContainer.addChild(this.backBtn);
         this.elementsBtn = new ImgButton(UIManager.getMultiUISkin("elementThunderBtn"));
         this.elementsBtn.x = 480;
         this.elementsBtn.y = 400;
         addChild(this.elementsBtn);
         addChild(this.thunderlightMC);
         this.thunderlightMC.mouseChildren = false;
         this.thunderlightMC.mouseEnabled = false;
         this.elementsBtn.addEventListener(MouseEvent.CLICK,this.openMatchBallHandler);
         this.buttonContainer.x = Core.stgW - this.buttonContainer.width;
         this.btnChangeSkinIndex = 0;
         this.upComp();
         this._tipsSp = new UISprite();
         this._tipsSp.x = this.elementsBtn.x;
         this._tipsSp.y = this.elementsBtn.y - 75;
         this._tipsBg = UIManager.getUISkin("elementGuildDown");
         this._tipsSp.addChild(this._tipsBg);
         this._tipsLb = this._tipsSp.addChild(new Label("",TextFormatLib.format_0xFFF600_12px)) as Label;
         this._tipsLb.width = 120;
         this._tipsLb.wordWrap = true;
         this._tipsLb.x = 9;
         this._tipsLb.y = 12;
         this._tipsLb.text = Globalization.getString("elementSys.25");
      }
      
      private function upComp() : void
      {
         TweenLite.to(this.elementsBtn,1,{
            "y":this.elementsBtn.y - 10,
            "onComplete":this.onComp
         });
      }
      
      private function onComp() : void
      {
         TweenLite.to(this.elementsBtn,1,{
            "y":400,
            "onComplete":this.upComp
         });
      }
      
      public function getBigBallPoint() : Point
      {
         var _loc1_:Point = new Point(this.totalBallIcon.x,this.totalBallIcon.y);
         return this.totalBallIcon.parent.parent.localToGlobal(_loc1_);
      }
      
      private function openMatchBallHandler(param1:MouseEvent) : void
      {
         this.removeTipSp();
         var _loc2_:Point = this.getBigBallPoint();
         openModule(ModuleName.MATCHBALLGAMEMODULE,true,_loc2_,true,true);
      }
      
      public function refreshPlayNum(param1:Object) : void
      {
         if(param1.playtimes != null)
         {
            this.playNumLb.text = String(param1.playtimes);
         }
         if(param1.movetimes != null)
         {
            if(int(param1.playtimes) == 0)
            {
               this.stepNumLb.text = String(0);
            }
            else
            {
               this.stepNumLb.text = String(param1.movetimes);
            }
         }
         if(param1.element_score != null)
         {
            this.totalNumLb.text = String(param1.element_score);
            this.eleScoreNum = int(param1.element_score);
         }
         if(param1.refreshtimes != null)
         {
            this.refreshNumLb.text = String(param1.refreshtimes);
         }
      }
      
      public function refreshElementENumRefresh() : void
      {
         this.totalNumLb.text = String(this.eleScoreNum);
      }
      
      private function _killTimer() : void
      {
         if(this._timer)
         {
            this._timer.reset();
            this._timer.removeEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer = null;
         }
      }
      
      public function close() : void
      {
         this._killTimer();
         TweenLite.killTweensOf(this.elementsBtn);
         this.dispose();
         super.clearAllChild(this);
         this.closeHandler && this.closeHandler();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(ElementSysMediator.NAME);
         super.dispose();
      }
      
      public function stageResize() : void
      {
         this.buttonContainer.x = Core.stgW - this.buttonContainer.width;
      }
   }
}

