package matchBall.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import matchBall.mediator.MathchBallWinMediator;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class MatchBallWin extends PopUpWindow
   {
      
      public var threeBall:MatchThreeComp;
      
      private var groupBg:UISkin;
      
      private var scoreSp1:Sprite;
      
      private var scoreSp2:Sprite;
      
      private var scoreSp3:Sprite;
      
      private var scoreSp4:Sprite;
      
      private var scoreSp5:Sprite;
      
      private var scoreSp6:Sprite;
      
      private var scoreLb1:Label;
      
      private var scoreLb2:Label;
      
      private var scoreLb3:Label;
      
      private var scoreLb4:Label;
      
      private var scoreLb5:Label;
      
      private var scoreLb6:Label;
      
      public var elementScoreNum1:int;
      
      public var elementScoreNum2:int;
      
      public var elementScoreNum3:int;
      
      public var elementScoreNum4:int;
      
      public var elementScoreNum5:int;
      
      public var elementScoreNum6:int;
      
      private var _effectList1:Array = [];
      
      private var _effectList2:Array = [];
      
      private var _effectList3:Array = [];
      
      private var _effectList4:Array = [];
      
      private var _effectList5:Array = [];
      
      private var _effectList6:Array = [];
      
      private var curScoreSp:Sprite;
      
      private var curEffectList:Array = [];
      
      public var exchagneScoreNum:int;
      
      public var playNumLb:Label;
      
      public var stepNumLb:Label;
      
      public var refreshNumLb:Label;
      
      public var totalNumLb:Label;
      
      public var refreshBtn:Button;
      
      public var endBtn:Button;
      
      public var batchBtn:Button;
      
      public var elementLvUpBtn:ImgButton;
      
      public var elementExgBtn:ImgButton;
      
      public var heroBtn:ImgButton;
      
      public var backBtn:ImgButton;
      
      public var buttonContainer:UISprite;
      
      public var element_Score:int;
      
      public var refresh_num:int;
      
      public var goldRefresh_num:int;
      
      private var offSetX:int = 0;
      
      public var totalStepNum:int;
      
      private var _timer:Timer;
      
      private var _guildSp:UISprite;
      
      private var tCount:int;
      
      private var numShowCD:int;
      
      private var endShowCD:int;
      
      private var underLb:Label;
      
      private var upTipsLb:Label;
      
      private var count:int = 0;
      
      public function MatchBallWin()
      {
         super(475,565);
         this.isLive = false;
         this.allowDrag = false;
         setTitleImageData(AssetManager.getImgData("elementModuleTitle"),-25);
         this.groupBg = UIManager.getUISkin("elementlightCompBg");
         this.groupBg.width = 460;
         this.groupBg.height = 95;
         this.groupBg.x = 5 + this.offSetX;
         this.groupBg.y = 33;
         addChild(this.groupBg);
         this.groupBg = UIManager.getUISkin("elementlightCompBg");
         this.groupBg.width = 460;
         this.groupBg.height = 425;
         this.groupBg.x = 5 + this.offSetX;
         this.groupBg.y = 33 + 92;
         addChild(this.groupBg);
         var _loc1_:UISkin = UIManager.getUISkin("elementCompBg");
         _loc1_.setSize(430,365);
         _loc1_.x = this.groupBg.x + 15;
         _loc1_.y = this.groupBg.y + 17;
         this.addChild(_loc1_);
         this.init();
         AppFacade.instance.registerMediator(new MathchBallWinMediator(this));
      }
      
      public function init() : void
      {
         var _loc1_:UISkin = null;
         var _loc6_:UISkin = null;
         var _loc2_:int = 75;
         var _loc3_:int = 45;
         var _loc4_:int = 10;
         this.scoreSp1 = new Sprite();
         this.scoreSp1.x = 7 + this.offSetX;
         this.scoreSp1.y = 135 - 65 + 33;
         addChild(this.scoreSp1);
         this.scoreLb1 = new Label("",TextFormatLib.format_0x00FF00_12px_center,null,false);
         this.scoreLb1.x = this.scoreSp1.x + _loc4_;
         this.scoreLb1.y = this.scoreSp1.y;
         this.scoreLb1.width = 65;
         this.scoreLb1.autoSize = "center";
         addChild(this.scoreLb1);
         _loc1_ = UIManager.getUISkin("elementBall1");
         _loc1_.x = this.scoreSp1.x + 17;
         _loc1_.y = this.scoreSp1.y - _loc3_;
         addChild(_loc1_);
         _loc1_.visible = false;
         this.scoreSp2 = new Sprite();
         this.scoreSp2.x = this.scoreSp1.x + _loc2_;
         this.scoreSp2.y = this.scoreSp1.y;
         addChild(this.scoreSp2);
         this.scoreLb2 = new Label("",TextFormatLib.format_0x00FF00_12px_center,null,false);
         this.scoreLb2.x = this.scoreSp2.x + _loc4_;
         this.scoreLb2.y = this.scoreSp2.y;
         this.scoreLb2.width = 65;
         this.scoreLb2.autoSize = "center";
         addChild(this.scoreLb2);
         _loc1_ = UIManager.getUISkin("elementBall2");
         _loc1_.x = this.scoreSp2.x + 17;
         _loc1_.y = this.scoreSp2.y - _loc3_;
         addChild(_loc1_);
         _loc1_.visible = false;
         this.scoreSp3 = new Sprite();
         this.scoreSp3.x = this.scoreSp2.x + _loc2_;
         this.scoreSp3.y = this.scoreSp1.y;
         addChild(this.scoreSp3);
         this.scoreLb3 = new Label("",TextFormatLib.format_0x00FF00_12px_center,null,false);
         this.scoreLb3.x = this.scoreSp3.x + _loc4_;
         this.scoreLb3.y = this.scoreSp3.y;
         this.scoreLb3.width = 65;
         this.scoreLb3.autoSize = "center";
         addChild(this.scoreLb3);
         _loc1_ = UIManager.getUISkin("elementBall3");
         _loc1_.x = this.scoreSp3.x + 17;
         _loc1_.y = this.scoreSp3.y - _loc3_;
         addChild(_loc1_);
         _loc1_.visible = false;
         this.scoreSp4 = new Sprite();
         this.scoreSp4.x = this.scoreSp3.x + _loc2_;
         this.scoreSp4.y = this.scoreSp1.y;
         this.scoreLb4 = new Label("",TextFormatLib.format_0x00FF00_12px_center,null,false);
         this.scoreLb4.x = this.scoreSp4.x + _loc4_;
         this.scoreLb4.y = this.scoreSp4.y;
         this.scoreLb4.width = 65;
         this.scoreLb4.autoSize = "center";
         addChild(this.scoreLb4);
         addChild(this.scoreSp4);
         _loc1_ = UIManager.getUISkin("elementBall4");
         _loc1_.x = this.scoreSp4.x + 17;
         _loc1_.y = this.scoreSp4.y - _loc3_;
         addChild(_loc1_);
         _loc1_.visible = false;
         this.scoreSp5 = new Sprite();
         this.scoreSp5.x = this.scoreSp4.x + _loc2_;
         this.scoreSp5.y = this.scoreSp1.y;
         addChild(this.scoreSp5);
         this.scoreLb5 = new Label("",TextFormatLib.format_0x00FF00_12px_center,null,false);
         this.scoreLb5.x = this.scoreSp5.x + _loc4_;
         this.scoreLb5.y = this.scoreSp5.y;
         this.scoreLb5.width = 65;
         this.scoreLb5.autoSize = "center";
         addChild(this.scoreLb5);
         _loc1_ = UIManager.getUISkin("elementBall5");
         _loc1_.x = this.scoreSp5.x + 17;
         _loc1_.y = this.scoreSp5.y - _loc3_;
         addChild(_loc1_);
         _loc1_.visible = false;
         this.scoreSp6 = new Sprite();
         this.scoreSp6.x = this.scoreSp5.x + _loc2_;
         this.scoreSp6.y = this.scoreSp1.y;
         addChild(this.scoreSp6);
         this.scoreLb6 = new Label("",TextFormatLib.format_0x00FF00_12px_center,null,false);
         this.scoreLb6.x = this.scoreSp6.x + _loc4_;
         this.scoreLb6.y = this.scoreSp6.y;
         this.scoreLb6.width = 65;
         this.scoreLb6.autoSize = "center";
         addChild(this.scoreLb6);
         _loc1_ = UIManager.getUISkin("elementBall6");
         _loc1_.x = this.scoreSp6.x + 17;
         _loc1_.y = this.scoreSp6.y - _loc3_;
         addChild(_loc1_);
         this.scoreSp1.visible = false;
         this.scoreSp2.visible = false;
         this.scoreSp3.visible = false;
         this.scoreSp4.visible = false;
         this.scoreSp5.visible = false;
         this.scoreSp6.visible = false;
         _loc1_.visible = false;
         this.playNumLb = new Label("",TextFormatLib.format_0xffed89_14px);
         this.playNumLb.x = 15 + this.offSetX;
         this.playNumLb.y = 135 - 90;
         addChild(this.playNumLb);
         this.totalStepNum = int(XmlManager.getXml("element").children().attribute("moveNum"));
         this.stepNumLb = new Label("",TextFormatLib.format_0xffed89_14px);
         this.stepNumLb.x = this.playNumLb.x + 230;
         this.stepNumLb.y = this.playNumLb.y;
         addChild(this.stepNumLb);
         this.refreshNumLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.refreshNumLb.x = this.playNumLb.x;
         this.refreshNumLb.y = this.stepNumLb.y + 40;
         this.totalNumLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.totalNumLb.x = this.playNumLb.x;
         this.totalNumLb.y = this.refreshNumLb.y + 40;
         this.threeBall = new MatchThreeComp();
         this.threeBall.x = -95 + this.offSetX - 20;
         this.threeBall.y = 152 - 79 + 20;
         var _loc5_:UISkin = UIManager.getUISkin("soul_bg_2");
         _loc5_.x = 350;
         _loc5_.y = 525;
         _loc5_.width = 650;
         _loc5_.height = 110;
         this.refreshBtn = new Button(Globalization.getString("Gl.71"),null,70,UIManager.getMultiUISkin("button_big"));
         this.refreshBtn.x = 100 + this.offSetX;
         this.refreshBtn.y = 525 - 40 + 25;
         addChild(this.refreshBtn);
         this.refreshBtn.setToolTip(Globalization.getString("elementSys.20"));
         _loc6_ = UIManager.getUISkin("text_bg_11");
         _loc6_.x = this.refreshBtn.x;
         _loc6_.y = this.refreshBtn.y + 35;
         _loc6_.width = 75;
         _loc6_.height = 25;
         _loc6_ = UIManager.getUISkin("gold");
         _loc6_.x = this.refreshBtn.x + 5;
         _loc6_.y = this.refreshBtn.y + 40;
         this.batchBtn = new Button(Globalization.getString("elementSys.5"),null,80,UIManager.getMultiUISkin("button_big"));
         this.batchBtn.x = this.refreshBtn.x + 100;
         this.batchBtn.y = this.refreshBtn.y;
         addChild(this.batchBtn);
         this.batchBtn.setToolTip(Globalization.getString("elementSys.21"));
         _loc6_ = UIManager.getUISkin("text_bg_11");
         _loc6_.x = this.batchBtn.x;
         _loc6_.y = this.batchBtn.y + 35;
         _loc6_.width = 85;
         _loc6_.height = 25;
         _loc6_ = UIManager.getUISkin("belly");
         _loc6_.x = this.batchBtn.x + 5;
         _loc6_.y = this.batchBtn.y + 40;
         this.endBtn = new Button(Globalization.getString("elementSys.6"),null,80,UIManager.getMultiUISkin("button_big"));
         this.endBtn.x = this.batchBtn.x + 110;
         this.endBtn.y = this.refreshBtn.y;
         addChild(this.endBtn);
         this.endBtn.setToolTip(Globalization.getString("elementSys.17"));
         this.upTipsLb = new Label(Globalization.getString("elementSys.30"),TextFormatLib.format_0x00FF00_12px);
         this.upTipsLb.x = 15;
         this.upTipsLb.y = this.playNumLb.y + 27;
         addChild(this.upTipsLb);
         this.underLb = new Label(Globalization.getString("elementSys.22"),TextFormatLib.format_0x00FF00_12px);
         this.underLb.x = 15;
         this.underLb.y = this.upTipsLb.y + 27;
         addChild(this.underLb);
         addChild(this.threeBall);
         this.spXYinit();
      }
      
      public function buttonEnalbeClick(param1:Boolean) : void
      {
         this.refreshBtn.enabled = param1;
         this.batchBtn.enabled = param1;
         this.endBtn.enabled = param1;
         this.threeBall.ballCanMoveBoolen = param1;
      }
      
      public function resetScoreNumFinal() : void
      {
         this.elementScoreNum1 = 0;
         this.elementScoreNum2 = 0;
         this.elementScoreNum3 = 0;
         this.elementScoreNum4 = 0;
         this.elementScoreNum5 = 0;
         this.elementScoreNum6 = 0;
      }
      
      public function addNewGuildTimer() : void
      {
         if(this._timer == null)
         {
            this._timer = new Timer(1000);
            this._timer.addEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer.start();
            this._timeRun();
         }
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
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         this._timeRun();
      }
      
      private function _timeRun() : void
      {
         var _loc1_:String = "";
         ++this.tCount;
         if(this.tCount == 5)
         {
            this.removeNewGuildIconFun();
            this._killTimer();
         }
         else if(this.tCount > 10)
         {
            this.removeNewGuildIconFun();
            this._killTimer();
         }
      }
      
      private function removeNewGuildIconFun() : void
      {
         if(Boolean(this._guildSp) && Boolean(this._guildSp.parent))
         {
            this._guildSp.parent.removeChild(this._guildSp);
         }
      }
      
      public function addNewGuildIcon(param1:int, param2:int, param3:String) : void
      {
         this._guildSp = new UISprite();
         this._guildSp.x = param1 - 15 + 105;
         this._guildSp.y = param2 - 15;
         addChild(this._guildSp);
         var _loc4_:UISkin = UIManager.getUISkin("elementGuildLeft");
         this._guildSp.addChild(_loc4_);
         var _loc5_:Label = this._guildSp.addChild(new Label("",TextFormatLib.format_0xFFF600_12px)) as Label;
         _loc5_.width = 120;
         _loc5_.wordWrap = true;
         _loc5_.x = 55;
         _loc5_.y = 2;
         _loc5_.text = param3;
      }
      
      public function refreshSixScore(param1:Object, param2:Boolean = false) : void
      {
         var _loc3_:* = undefined;
         for(_loc3_ in param1)
         {
            this.refreshScore(int(param1[_loc3_]),int(_loc3_));
         }
      }
      
      public function refreshPlayNum(param1:Object) : void
      {
         if(param1.playtimes != null)
         {
            this.playNumLb.htmlText = StringUtil.substitute(Globalization.getString("elementSys.7"),int(param1.playtimes));
         }
         this.stepNumLb.htmlText = StringUtil.substitute(Globalization.getString("elementSys.8"),int(param1.movetimes));
         this.totalNumLb.text = Globalization.getString("elementSys.2") + "：" + int(param1.element_score);
         if(param1.element_score != null)
         {
            this.element_Score = int(param1.element_score);
         }
         if(param1.refreshtimes != null)
         {
            this.refreshNumLb.text = Globalization.getString("elementSys.9") + int(param1.refreshtimes);
            this.refresh_num = int(param1.refreshtimes);
         }
      }
      
      public function refreshScore(param1:int, param2:int) : void
      {
         var exchangeRate:int = 0;
         var score:int = param1;
         var scoreType:int = param2;
         exchangeRate = int(XmlManager.elementGameXml.children().(@id == scoreType).attribute("exchangeRate"));
         switch(scoreType)
         {
            case 1:
               this.scoreLb1.text = this.elementScoreNum1 + score + "/" + exchangeRate;
               this.elementScoreNum1 += score;
               break;
            case 2:
               this.scoreLb2.text = this.elementScoreNum2 + score + "/" + exchangeRate;
               this.elementScoreNum2 += score;
               break;
            case 3:
               this.scoreLb3.text = this.elementScoreNum3 + score + "/" + exchangeRate;
               this.elementScoreNum3 += score;
               break;
            case 4:
               this.scoreLb4.text = this.elementScoreNum4 + score + "/" + exchangeRate;
               this.elementScoreNum4 += score;
               break;
            case 5:
               this.scoreLb5.text = this.elementScoreNum5 + score + "/" + exchangeRate;
               this.elementScoreNum5 += score;
               break;
            case 6:
               this.scoreLb6.text = this.elementScoreNum6 + score + "/" + exchangeRate;
               this.elementScoreNum6 += score;
         }
      }
      
      public function spXYinit() : void
      {
         var _loc1_:Array = [];
         _loc1_.push(this.initSpPoint(this.scoreSp1));
         _loc1_.push(this.initSpPoint(this.scoreSp2));
         _loc1_.push(this.initSpPoint(this.scoreSp3));
         _loc1_.push(this.initSpPoint(this.scoreSp4));
         _loc1_.push(this.initSpPoint(this.scoreSp5));
         _loc1_.push(this.initSpPoint(this.scoreSp6));
         this.threeBall.setSpXY(_loc1_);
      }
      
      public function initSpPoint(param1:Sprite) : Point
      {
         var _loc2_:Point = new Point(param1.x,param1.y);
         var _loc3_:Point = this.localToGlobal(_loc2_);
         return param1.parent.localToGlobal(_loc2_);
      }
      
      public function changeScore(param1:String, param2:Boolean = true, param3:int = 0) : void
      {
         var _loc5_:String = null;
         var _loc6_:UISkin = null;
         var _loc7_:MovieClip = null;
         var _loc8_:MovieClip = null;
         switch(param3)
         {
            case 1:
               this._effectList1 = [];
               while(this.scoreSp1.numChildren)
               {
                  this.scoreSp1.removeChildAt(0);
               }
               break;
            case 2:
               this._effectList2 = [];
               while(this.scoreSp2.numChildren)
               {
                  this.scoreSp2.removeChildAt(0);
               }
               break;
            case 3:
               this._effectList3 = [];
               while(this.scoreSp3.numChildren)
               {
                  this.scoreSp3.removeChildAt(0);
               }
               break;
            case 4:
               this._effectList4 = [];
               while(this.scoreSp4.numChildren)
               {
                  this.scoreSp4.removeChildAt(0);
               }
               break;
            case 5:
               this._effectList5 = [];
               while(this.scoreSp5.numChildren)
               {
                  this.scoreSp5.removeChildAt(0);
               }
               break;
            case 6:
               this._effectList6 = [];
               while(this.scoreSp6.numChildren)
               {
                  this.scoreSp6.removeChildAt(0);
               }
         }
         if(!stage)
         {
            param2 = false;
         }
         if(param2)
         {
            if(!this.stage.hasEventListener(Event.ENTER_FRAME))
            {
               this.stage.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
            }
            if(!hasEventListener(Event.REMOVED_FROM_STAGE))
            {
               addEventListener(Event.REMOVED_FROM_STAGE,this.removedHandler);
            }
         }
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = param1.charAt(_loc4_);
            _loc6_ = UIManager.getUISkin("num_" + _loc5_);
            _loc7_ = AssetManager.getMc("BattleValue");
            if(param2)
            {
               _loc8_ = AssetManager.getMc("MC_BattleValue");
               _loc8_.x = 15 + _loc4_ * 13;
               _loc8_.y = 4;
               _loc8_.gotoAndPlay(Math.random() * _loc8_.totalFrames >> 0);
               switch(param3)
               {
                  case 1:
                     this.scoreSp1.addChild(_loc8_);
                     break;
                  case 2:
                     this.scoreSp2.addChild(_loc8_);
                     break;
                  case 3:
                     this.scoreSp3.addChild(_loc8_);
                     break;
                  case 4:
                     this.scoreSp4.addChild(_loc8_);
                     break;
                  case 5:
                     this.scoreSp5.addChild(_loc8_);
                     break;
                  case 6:
                     this.scoreSp6.addChild(_loc8_);
               }
            }
            _loc7_.x = 8 + _loc4_ * 13;
            _loc7_.y = -4;
            _loc7_.visible = !param2;
            _loc7_.num.addChild(_loc6_);
            switch(param3)
            {
               case 1:
                  this.scoreSp1.addChild(_loc7_);
                  this._effectList1.push([_loc8_,_loc7_]);
                  break;
               case 2:
                  this.scoreSp2.addChild(_loc7_);
                  this._effectList2.push([_loc8_,_loc7_]);
                  break;
               case 3:
                  this.scoreSp3.addChild(_loc7_);
                  this._effectList3.push([_loc8_,_loc7_]);
                  break;
               case 4:
                  this.scoreSp4.addChild(_loc7_);
                  this._effectList4.push([_loc8_,_loc7_]);
                  break;
               case 5:
                  this.scoreSp5.addChild(_loc7_);
                  this._effectList5.push([_loc8_,_loc7_]);
                  break;
               case 6:
                  this.scoreSp6.addChild(_loc7_);
                  this._effectList6.push([_loc8_,_loc7_]);
            }
            _loc4_++;
         }
      }
      
      private function removedHandler(param1:Event) : void
      {
         this.stage.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.removedHandler);
         this.count = 0;
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var _loc2_:Array = null;
         this.count += 1;
         if(this.count >= 4)
         {
            _loc2_ = [];
            if(this._effectList1)
            {
               _loc2_ = this._effectList1.shift();
               if(_loc2_)
               {
                  if(Boolean(_loc2_[0]) && Boolean(_loc2_[0].parent))
                  {
                     _loc2_[0].parent.removeChild(_loc2_[0]);
                  }
                  _loc2_[1].visible = true;
                  _loc2_[1].play();
                  if(this._effectList1.length == 0)
                  {
                     this.delScoreMc(1);
                  }
                  this.count = 0;
               }
            }
            if(this._effectList2)
            {
               _loc2_ = this._effectList2.shift();
               if(_loc2_)
               {
                  if(Boolean(_loc2_[0]) && Boolean(_loc2_[0].parent))
                  {
                     _loc2_[0].parent.removeChild(_loc2_[0]);
                  }
                  _loc2_[1].visible = true;
                  _loc2_[1].play();
                  if(this._effectList2.length == 0)
                  {
                     this.delScoreMc(2);
                  }
                  this.count = 0;
               }
            }
            if(this._effectList3)
            {
               _loc2_ = this._effectList3.shift();
               if(_loc2_)
               {
                  if(Boolean(_loc2_[0]) && Boolean(_loc2_[0].parent))
                  {
                     _loc2_[0].parent.removeChild(_loc2_[0]);
                  }
                  _loc2_[1].visible = true;
                  _loc2_[1].play();
                  if(this._effectList3.length == 0)
                  {
                     this.delScoreMc(3);
                  }
                  this.count = 0;
               }
            }
            if(this._effectList4)
            {
               _loc2_ = this._effectList4.shift();
               if(_loc2_)
               {
                  if(Boolean(_loc2_[0]) && Boolean(_loc2_[0].parent))
                  {
                     _loc2_[0].parent.removeChild(_loc2_[0]);
                  }
                  _loc2_[1].visible = true;
                  _loc2_[1].play();
                  if(this._effectList4.length == 0)
                  {
                     this.delScoreMc(4);
                  }
                  this.count = 0;
               }
            }
            if(this._effectList5)
            {
               _loc2_ = this._effectList5.shift();
               if(_loc2_)
               {
                  if(Boolean(_loc2_[0]) && Boolean(_loc2_[0].parent))
                  {
                     _loc2_[0].parent.removeChild(_loc2_[0]);
                  }
                  _loc2_[1].visible = true;
                  _loc2_[1].play();
                  if(this._effectList5.length == 0)
                  {
                     this.delScoreMc(5);
                  }
                  this.count = 0;
               }
            }
            if(this._effectList6)
            {
               _loc2_ = this._effectList6.shift();
               if(_loc2_)
               {
                  if(Boolean(_loc2_[0]) && Boolean(_loc2_[0].parent))
                  {
                     _loc2_[0].parent.removeChild(_loc2_[0]);
                  }
                  _loc2_[1].visible = true;
                  _loc2_[1].play();
                  if(this._effectList6.length == 0)
                  {
                     this.delScoreMc(6);
                  }
                  this.count = 0;
               }
            }
         }
      }
      
      private function delScoreMc(param1:int) : void
      {
         var _loc2_:Array = [];
         switch(param1)
         {
            case 1:
               if(this._effectList1)
               {
                  while(this._effectList1.length > 0)
                  {
                     _loc2_ = this._effectList1.shift();
                     _loc2_[0].parent && _loc2_[0].parent.removeChild(_loc2_[0]);
                     _loc2_[0].stop();
                     _loc2_[0] = null;
                     _loc2_[1].visible = true;
                     _loc2_[1].play();
                  }
               }
               break;
            case 2:
               if(this._effectList2)
               {
                  while(this._effectList2.length > 0)
                  {
                     _loc2_ = this._effectList2.shift();
                     _loc2_[0].parent && _loc2_[0].parent.removeChild(_loc2_[0]);
                     _loc2_[0].stop();
                     _loc2_[0] = null;
                     _loc2_[1].visible = true;
                     _loc2_[1].play();
                  }
               }
               break;
            case 3:
               if(this._effectList3)
               {
                  while(this._effectList3.length > 0)
                  {
                     _loc2_ = this._effectList3.shift();
                     _loc2_[0].parent && _loc2_[0].parent.removeChild(_loc2_[0]);
                     _loc2_[0].stop();
                     _loc2_[0] = null;
                     _loc2_[1].visible = true;
                     _loc2_[1].play();
                  }
               }
               break;
            case 4:
               if(this._effectList4)
               {
                  while(this._effectList4.length > 0)
                  {
                     _loc2_ = this._effectList4.shift();
                     _loc2_[0].parent && _loc2_[0].parent.removeChild(_loc2_[0]);
                     _loc2_[0].stop();
                     _loc2_[0] = null;
                     _loc2_[1].visible = true;
                     _loc2_[1].play();
                  }
               }
               break;
            case 5:
               if(this._effectList5)
               {
                  while(this._effectList5.length > 0)
                  {
                     _loc2_ = this._effectList5.shift();
                     _loc2_[0].parent && _loc2_[0].parent.removeChild(_loc2_[0]);
                     _loc2_[0].stop();
                     _loc2_[0] = null;
                     _loc2_[1].visible = true;
                     _loc2_[1].play();
                  }
               }
               break;
            case 6:
               if(this._effectList6)
               {
                  while(this._effectList6.length > 0)
                  {
                     _loc2_ = this._effectList6.shift();
                     _loc2_[0].parent && _loc2_[0].parent.removeChild(_loc2_[0]);
                     _loc2_[0].stop();
                     _loc2_[0] = null;
                     _loc2_[1].visible = true;
                     _loc2_[1].play();
                  }
               }
         }
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         this.threeBall.cleanUp();
         AppFacade.instance.removeMediator(MathchBallWinMediator.NAME);
         removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.removedHandler);
         super.dispose();
      }
      
      public function stageResize() : void
      {
         this.buttonContainer.x = Core.stgW - this.buttonContainer.width;
      }
   }
}

