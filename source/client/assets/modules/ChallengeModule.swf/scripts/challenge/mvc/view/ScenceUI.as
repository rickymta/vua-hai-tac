package challenge.mvc.view
{
   import challenge.mvc.utils.VectorUtilities;
   import challenge.mvc.view.utils.GL;
   import challenge.mvc.view.utils.TextStyle;
   import challenge.mvc.view.utils.TextureName;
   import challenge.mvc.view.utils.ViewUtilities;
   import challenge.xmlParser.ChallengeXMLManager;
   import com.greensock.TweenLite;
   import com.greensock.plugins.FramePlugin;
   import com.greensock.plugins.TweenPlugin;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.utils.Timer;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.tab.TabPane;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ScenceUI extends UISprite
   {
      
      public const EVENT_STAGE_INIT:String = "eventStageInit";
      
      public const EVENT_START:String = "eventStart";
      
      public const PLAYBACK:String = "playback";
      
      public const UID:String = "uid";
      
      public const BTN_ENTRY_INFO:String = "btnEntryInfo";
      
      public const BTN_TOP:String = "btnTop";
      
      private var _matchTimeBox:Vector.<Sprite>;
      
      private var _matchTimer:Timer;
      
      private var _startMatchTime:Vector.<Number>;
      
      private var _cdTime:Vector.<Number>;
      
      private var _startTime:Number;
      
      private var _stateTitle:Vector.<String>;
      
      private var _beatDrum:MovieClip;
      
      private var _goldAnimationB:MovieClip;
      
      private var _prizePoolTitle:UISkin;
      
      private var _tabMenu:TabPane;
      
      private var _situation:Vector.<Sprite>;
      
      private var _situationSC:ScrollPane;
      
      private var _state:int;
      
      private var _challengeSituation:Array;
      
      private var _prizePoolNum:Label;
      
      private var _pointsCurrent:Label;
      
      private var _pointsTop:Label;
      
      private var _pointsCountdown:Label;
      
      private var _pointsTime:Vector.<Number>;
      
      public function ScenceUI()
      {
         super();
         TweenPlugin.activate([FramePlugin]);
         var _loc1_:Sprite = addChild(ViewUtilities.getSpriteBTN()) as Sprite;
         _loc1_.x = 755;
         _loc1_.y = 375;
         var _loc2_:TextFormat = TextFormatLib.format_0xFFB932_14px_songti;
         _loc2_.underline = true;
         _loc1_.addChild(new Label(Globalization.getString(GL.ENTRY_INFO),_loc2_));
         _loc1_.name = this.BTN_ENTRY_INFO;
         var _loc3_:UISkin = addChild(UIManager.getUISkin(TextureName.ARENA_TITLE)) as UISkin;
         _loc3_.x = 654;
         _loc3_.y = 3;
         this._initPrizePoolAndMatchTime();
         this._initSituation();
         this._initPoints();
         if(stage)
         {
            this._stageInit();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._stageInit);
         }
      }
      
      private function _stageInit(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._stageInit);
         }
         dispatchEvent(new Event(this.EVENT_STAGE_INIT));
      }
      
      private function _initPrizePoolAndMatchTime() : void
      {
         var _loc1_:UISkin = addChild(UIManager.getUISkin(TextureName.ARENA_TIME_BG)) as UISkin;
         _loc1_.x = 646;
         _loc1_.y = 58;
         _loc1_.setSize(280,90);
         this._initPrizePool();
         this._initMatchTimeBox();
      }
      
      private function _initPrizePool() : void
      {
         var _loc1_:UISkin = addChild(UIManager.getUISkin(TextureName.ARENA_PRIZE_POOL)) as UISkin;
         _loc1_.x = 672;
         _loc1_.y = 72;
         this._prizePoolTitle = addChild(UIManager.getUISkin(TextureName.ARENA_TITLE_PRIZE_POOL)) as UISkin;
         this._prizePoolTitle.x = 660;
         this._prizePoolTitle.y = 106;
         this._prizePoolNum = addChild(new Label("",TextFormatLib.format_0xFDFF32_12px)) as Label;
         this._prizePoolNum.x = 664;
         this._prizePoolNum.y = 126;
         this._prizePoolNum.width = 100;
         this._prizePoolNum.autoSize = TextFieldAutoSize.CENTER;
      }
      
      public function setGoldAnimation() : void
      {
         var _removeTC:Function;
         var goldA:MovieClip = null;
         if(this._goldAnimationB == null)
         {
            _removeTC = function():void
            {
               _goldAnimationB = addChild(AssetManager.getMc(TextureName.MC_GOLD_B)) as MovieClip;
               _goldAnimationB.x = 710;
               _goldAnimationB.y = 114;
               _goldAnimationB.gotoAndPlay(1);
               removeChild(goldA);
               addChild(_prizePoolTitle);
            };
            goldA = addChild(AssetManager.getMc(TextureName.MC_GOLD_A)) as MovieClip;
            goldA.x = 710;
            goldA.y = 63;
            goldA.gotoAndPlay(1);
            addChild(this._prizePoolTitle);
            TweenLite.to(goldA,goldA.totalFrames / stage.frameRate,{
               "frame":goldA.totalFrames,
               "onComplete":_removeTC
            });
         }
      }
      
      public function setPrizePool(param1:String) : void
      {
         this._prizePoolNum.text = param1 + Globalization.getString(GL.BELLY);
      }
      
      private function _initPoints() : void
      {
         var _loc1_:Sprite = addChild(new Sprite()) as Sprite;
         _loc1_.x = 24;
         _loc1_.y = 178;
         var _loc2_:UISkin = _loc1_.addChild(UIManager.getUISkin(TextureName.ARENA_TOP_BG)) as UISkin;
         _loc2_.setSize(208,94);
         var _loc3_:UISkin = _loc1_.addChild(UIManager.getUISkin(TextureName.ARENA_TOP)) as UISkin;
         _loc3_.x = 18;
         _loc3_.y = 6;
         var _loc4_:Button = _loc1_.addChild(new Button(Globalization.getString(GL.TOP),null,58,UIManager.getMultiUISkin(TextureName.BTN_BG))) as Button;
         _loc4_.x = 12;
         _loc4_.y = 56;
         _loc4_.name = this.BTN_TOP;
         var _loc5_:Label = _loc1_.addChild(new Label(Globalization.getString(GL.POINTS_CURRENT),TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc5_.x = 86;
         _loc5_.y = 9;
         this._pointsCurrent = _loc1_.addChild(new Label("",TextFormatLib.format_0x00FF00_12px_verdana)) as Label;
         this._pointsCurrent.x = 154;
         this._pointsCurrent.y = 9;
         var _loc6_:Label = _loc1_.addChild(new Label(Globalization.getString(GL.POINTS_TOP),TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc6_.x = 86;
         _loc6_.y = 30;
         this._pointsTop = _loc1_.addChild(new Label("",TextFormatLib.format_0x00FF00_12px_verdana)) as Label;
         this._pointsTop.x = 154;
         this._pointsTop.y = 30;
         var _loc7_:Label = _loc1_.addChild(new Label(Globalization.getString(GL.POINTS_COUNTDOWN),TextFormatLib.format_0xFFFFFF_12px_songti)) as Label;
         _loc7_.x = 86;
         _loc7_.y = 50;
         this._pointsCountdown = _loc1_.addChild(new Label("",TextFormatLib.format_verdana_0x00a8ff_12px)) as Label;
         this._pointsCountdown.x = 98;
         this._pointsCountdown.y = 68;
         this._pointsTime = new Vector.<Number>(3,true);
      }
      
      public function setPointsCurrent(param1:int) : void
      {
         this._pointsCurrent.text = String(param1);
      }
      
      public function setPointsTop(param1:String) : void
      {
         this._pointsTop.text = param1;
      }
      
      public function setPointsCountdown(param1:Number) : void
      {
         this._pointsTime[0] = TimeManager.getInstance().getTime();
         this._pointsTime[1] = param1;
         this._setTimer();
      }
      
      private function _initSituation() : void
      {
         this._tabMenu = addChild(new TabPane([Globalization.getString(GL.WHOLE_SITUATION),Globalization.getString(GL.PERSONAL_SITUATION)],0,74)) as TabPane;
         this._tabMenu.x = 709;
         this._tabMenu.y = 423;
         var _loc1_:UISkin = addChild(UIManager.getUISkin(TextureName.ARENA_TAB_BG)) as UISkin;
         _loc1_.setSize(314,173);
         _loc1_.x = 627;
         _loc1_.y = 418;
         this._situation = VectorUtilities.getFixedSprite([new Sprite(),new Sprite()]);
         this._situationSC = addChild(new ScrollPane(296,147)) as ScrollPane;
         this._situationSC.addToPane(this._situation[0]);
         this._situationSC.x = 637;
         this._situationSC.y = 428;
         this._situationSC.addEventListener(MouseEvent.MOUSE_DOWN,this._scHanlder);
      }
      
      private function _scHanlder(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      public function setOldALLSituation(param1:Object, param2:int) : void
      {
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:* = 0;
         var _loc3_:Array = [];
         for each(_loc4_ in param1)
         {
            _loc3_[_loc3_.length] = _loc4_;
         }
         if(_loc3_.length)
         {
            this.killSituation();
            _loc3_.reverse();
            if(this._challengeSituation)
            {
               _loc6_ = _loc5_ = this._challengeSituation.length - 1;
               while(_loc6_ > -1)
               {
                  _loc3_[_loc3_.length] = this._challengeSituation[_loc6_];
                  _loc6_--;
               }
            }
            _loc6_ = _loc5_ = _loc3_.length - 1;
            while(_loc6_ > -1)
            {
               this.setSituation(_loc3_[_loc6_],param2,false);
               _loc6_--;
            }
         }
      }
      
      public function setSituation(param1:Object, param2:int, param3:Boolean = true) : void
      {
         var _loc5_:int = 0;
         if(param3 && param1.final_rank == 32)
         {
            if(this._challengeSituation == null)
            {
               this._challengeSituation = [];
            }
            this._challengeSituation[this._challengeSituation.length] = param1;
         }
         var _loc4_:int = 0;
         if(param1.winer.uid == param2 || Boolean(param1.loser) && Boolean(param1.loser.uid == param2))
         {
            _loc4_ = 1;
         }
         var _loc6_:* = _loc4_;
         while(_loc6_ > -1)
         {
            _loc5_ = this._addSituation(_loc6_,param1,param2);
            if(_loc5_ > 1)
            {
               this._freshenSituation(_loc6_,_loc5_);
            }
            _loc6_--;
         }
      }
      
      private function _freshenSituation(param1:int, param2:int) : void
      {
         var _loc4_:Sprite = null;
         var _loc7_:Sprite = null;
         var _loc3_:int = ChallengeXMLManager.instance.getInfoLen();
         if(param2 == 3)
         {
            _loc4_ = this._situation[param1].getChildAt(0) as Sprite;
         }
         else if(param2 == 2)
         {
            _loc4_ = this._situation[param1].addChildAt(new Sprite(),0) as Sprite;
         }
         _loc4_.y += this._situation[param1].getChildAt(2).height;
         _loc4_.addChild(this._situation[param1].getChildAt(1));
         var _loc5_:int = _loc4_.numChildren;
         var _loc6_:Sprite = _loc4_.getChildAt(_loc5_ - 1) as Sprite;
         if(_loc5_ > 1)
         {
            _loc7_ = _loc4_.getChildAt(_loc5_ - 2) as Sprite;
            _loc6_.y = _loc7_.y - _loc6_.height;
         }
         if(_loc5_ == _loc3_)
         {
            _loc4_.removeChildAt(0);
         }
      }
      
      private function _addSituation(param1:int, param2:Object, param3:int) : int
      {
         var _loc12_:int = 0;
         var _loc13_:String = null;
         var _loc14_:String = null;
         var _loc16_:Boolean = false;
         var _loc18_:String = null;
         var _loc23_:String = null;
         var _loc4_:Sprite = this._situation[param1].addChild(new Sprite()) as Sprite;
         var _loc5_:String = "FFFFFF";
         var _loc6_:int = int(param2.winer.uid);
         var _loc7_:String = param2.winer.uname;
         var _loc8_:String;
         var _loc9_:String = _loc8_ = TextStyle.LINK_NAME_U.replace(TextStyle.R_DATA,this.UID + TextStyle.CHAR_UNDERLINE + _loc6_ + TextStyle.CHAR_UNDERLINE + _loc7_).replace(TextStyle.R_COLOR,_loc5_).replace(TextStyle.R_NAME,_loc7_);
         var _loc10_:Boolean = _loc6_ == param3;
         var _loc11_:Boolean = _loc6_ == param2.offensive;
         var _loc15_:String = "";
         if(param2.loser)
         {
            _loc12_ = int(param2.loser.uid);
            _loc13_ = param2.loser.uname;
            _loc15_ = _loc14_ = TextStyle.LINK_NAME_U.replace(TextStyle.R_DATA,this.UID + TextStyle.CHAR_UNDERLINE + _loc12_ + TextStyle.CHAR_UNDERLINE + _loc13_).replace(TextStyle.R_COLOR,_loc5_).replace(TextStyle.R_NAME,_loc13_);
            _loc16_ = _loc12_ == param3;
         }
         if(param1 == 0)
         {
            if(_loc10_)
            {
               _loc9_ = TextStyle.FONT_RED_START + _loc7_ + TextStyle.FONT_END;
            }
            if(_loc16_)
            {
               _loc15_ = TextStyle.FONT_RED_START + _loc13_ + TextStyle.FONT_END;
            }
         }
         else if(param1 == 1)
         {
            if(_loc10_)
            {
               _loc9_ = Globalization.getString(GL.YOU);
            }
            if(_loc16_)
            {
               _loc15_ = Globalization.getString(GL.YOU);
            }
         }
         var _loc17_:int = int(param2.final_rank);
         switch(_loc17_)
         {
            case 16:
               _loc18_ = Globalization.getString(GL.MATCH_16);
               break;
            case 8:
               _loc18_ = Globalization.getString(GL.MATCH_8);
               break;
            case 4:
               _loc18_ = Globalization.getString(GL.MATCH_4);
               break;
            case 2:
               _loc18_ = Globalization.getString(GL.MATCH_1);
         }
         var _loc19_:String = _loc9_;
         var _loc20_:String = _loc15_;
         if(_loc17_ == 32 && !_loc11_)
         {
            _loc19_ = _loc15_;
            _loc20_ = _loc9_;
         }
         var _loc21_:String = "";
         var _loc22_:String = "";
         if(_loc17_ == 32)
         {
            _loc21_ = StringUtil.substitute(Globalization.getString(GL.START_ENTRY_CHALLENGE),_loc19_,_loc20_);
            if(_loc12_ == param2.offensive)
            {
               _loc22_ = Globalization.getString(GL.END_ENTRY_CHALLENGE_LOSE);
            }
            else
            {
               _loc22_ = Globalization.getString(GL.END_ENTRY_CHALLENGE_WIN);
            }
         }
         else
         {
            if(_loc15_)
            {
               _loc21_ = StringUtil.substitute(Globalization.getString(GL.START_MATCH),_loc19_,_loc20_);
            }
            else
            {
               _loc21_ = StringUtil.substitute(Globalization.getString(GL.START_MATCH_EMPTY),_loc19_);
            }
            if(param1 == 1 && _loc16_)
            {
               if(_loc17_ == 1)
               {
                  _loc22_ = Globalization.getString(GL.END_MATCH_RUNNER_UP);
               }
               else
               {
                  _loc22_ = StringUtil.substitute(Globalization.getString(GL.END_MATCH_LOSE_PERSONAL),_loc18_);
               }
            }
            else if(_loc17_ == 1)
            {
               _loc22_ = Globalization.getString(GL.END_MATCH_CHAMPION);
            }
            else
            {
               _loc22_ = StringUtil.substitute(Globalization.getString(GL.END_MATCH_WIN),_loc18_);
            }
         }
         _loc4_.addChild(TextStyle.createFieldHTMLText(new <String>[TextStyle.P_START + _loc21_ + _loc22_ + TextStyle.P_END,TextStyle.LINK_CSS],238,0,0,0,TextStyle.INIT_CSS));
         if(param2.replay)
         {
            _loc23_ = TextStyle.LINK_NAME.replace(TextStyle.R_DATA,this.PLAYBACK + TextStyle.CHAR_UNDERLINE + param2.replay).replace(TextStyle.R_COLOR,"00FF00").replace(TextStyle.R_NAME,Globalization.getString(GL.PLAYBACK));
            _loc4_.addChild(TextStyle.createFieldHTMLText(new <String>[_loc23_,TextStyle.LINK_CSS],40,20,242));
         }
         return this._situation[param1].numChildren;
      }
      
      public function switchSituation(param1:int) : void
      {
         if(param1 == 0)
         {
            if(this._situation[1].parent)
            {
               this._situation[1].parent.removeChild(this._situation[1]);
            }
            this._situationSC.addToPane(this._situation[0]);
         }
         else if(param1 == 1)
         {
            if(this._situation[0].parent)
            {
               this._situation[0].parent.removeChild(this._situation[0]);
            }
            this._situationSC.addToPane(this._situation[1]);
         }
      }
      
      private function _initMatchTimeBox() : void
      {
         var _loc1_:Label = null;
         var _loc2_:Label = null;
         var _loc4_:ImgButton = null;
         var _loc3_:Number = 24;
         this._matchTimeBox = new Vector.<Sprite>(3,true);
         this._startMatchTime = new Vector.<Number>(3,true);
         this._cdTime = new Vector.<Number>(3,true);
         var _loc5_:int = 0;
         while(_loc5_ < 3)
         {
            this._matchTimeBox[_loc5_] = addChild(new Sprite()) as Sprite;
            _loc1_ = this._matchTimeBox[_loc5_].addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
            _loc2_ = this._matchTimeBox[_loc5_].addChild(new Label("",TextFormatLib.format_0x00FF00_12px_verdana)) as Label;
            _loc1_.height = _loc2_.height = _loc3_;
            if(_loc5_ == 2)
            {
               _loc4_ = this._matchTimeBox[_loc5_].addChild(new ImgButton(UIManager.getMultiUISkin(TextureName.BTN_CD))) as ImgButton;
               _loc4_.y = 2;
               _loc4_.name = TextureName.BTN_CD;
               this._matchTimeBox[_loc5_].visible = false;
            }
            this._matchTimeBox[_loc5_].x = 724;
            this._matchTimeBox[_loc5_].y = 74 + _loc5_ * _loc3_;
            _loc5_++;
         }
      }
      
      public function setTime(param1:int = 1, param2:int = -1) : void
      {
         var _loc5_:* = 0;
         this._setTimer();
         var _loc3_:Label = this._matchTimeBox[param1].getChildAt(0) as Label;
         var _loc4_:Label = this._matchTimeBox[param1].getChildAt(1) as Label;
         switch(param1)
         {
            case 0:
               if(this._stateTitle == null)
               {
                  this._stateTitle = VectorUtilities.getFixedString([Globalization.getString(GL.MATCH_32),Globalization.getString(GL.MATCH_16),Globalization.getString(GL.MATCH_8),Globalization.getString(GL.MATCH_4),Globalization.getString(GL.MATCH_2),Globalization.getString(GL.MATCH_1)]);
                  this._startTime = ChallengeXMLManager.instance.getGameStartTime();
               }
               this._state = param2;
               if(param2 == -1)
               {
                  _loc3_.text = Globalization.getString(GL.MATCH_0) + Globalization.getString(GL.COUNTDOWN);
                  this._startMatchTime[0] = TimeManager.getInstance().getTime();
                  if(this._startMatchTime[0] > this._startTime)
                  {
                     this._startMatchTime[1] = this._startTime + 24 * 3600000;
                  }
                  else
                  {
                     this._startMatchTime[1] = this._startTime;
                  }
               }
               else
               {
                  if(param2 > 5)
                  {
                     param2 = 5;
                  }
                  _loc3_.text = this._stateTitle[param2] + Globalization.getString(GL.COUNTDOWN);
                  this._startMatchTime[0] = this._startTime;
                  _loc5_ = int(param2 - 1);
                  while(_loc5_ > -1)
                  {
                     this._startMatchTime[0] += ChallengeXMLManager.instance.getLastTimeByState(_loc5_);
                     _loc5_--;
                  }
                  this._startMatchTime[1] = this._startMatchTime[0] + ChallengeXMLManager.instance.getLastTimeByState(param2);
               }
               break;
            case 1:
               _loc3_.text = Globalization.getString(GL.SYSTEM_TIME);
               break;
            case 2:
               _loc3_.text = Globalization.getString(GL.CHALLENGE_CD);
               this._matchTimeBox[param1].visible = true;
         }
         _loc3_.x = 100 - _loc3_.textWidth;
         _loc4_.x = _loc3_.x + _loc3_.textWidth;
         if(param1 == 2)
         {
            this._matchTimeBox[param1].getChildAt(2).x = 178;
         }
      }
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         this._freshenTime(1,TimeManager.getInstance().getTime());
         if(this._startMatchTime[1])
         {
            this._startMatchTimer();
         }
         if(this._cdTime[1])
         {
            this._cdTimer();
         }
         if(this._pointsTime[1])
         {
            this._pointsCountdownTimer();
         }
      }
      
      private function _pointsCountdownTimer() : void
      {
         this._pointsTime[2] = TimeManager.getInstance().getTime();
         this._pointsCountdown.text = TextStyle.formatTime(this._pointsTime[2],this._pointsTime[1],this._pointsTime[0]);
      }
      
      private function _startMatchTimer() : void
      {
         this._startMatchTime[2] = TimeManager.getInstance().getTime();
         this._freshenTime(0,this._startMatchTime[2],this._startMatchTime[1],this._startMatchTime[0],false,Globalization.getString(GL.WAIT));
         if(this._state == -1 && this._startMatchTime[1] < this._startMatchTime[2])
         {
            dispatchEvent(new Event(this.EVENT_START));
            this.killSituation();
         }
         else if(this._state == 5 && this._startMatchTime[1] < this._startMatchTime[2])
         {
            this.setTime(0,-1);
         }
      }
      
      private function _cdTimer() : void
      {
         this._cdTime[2] = TimeManager.getInstance().getTime();
         this._freshenTime(2,this._cdTime[2],this._cdTime[1],this._cdTime[0]);
         if(this._cdTime[1] < this._cdTime[2])
         {
            this.removeCD();
         }
      }
      
      private function _freshenTime(param1:int, param2:Number, param3:Number = NaN, param4:Number = NaN, param5:Boolean = false, param6:String = "") : void
      {
         var _loc7_:Label = this._matchTimeBox[param1].getChildAt(1) as Label;
         _loc7_.text = TextStyle.formatTime(param2,param3,param4,param5,param6);
      }
      
      public function removeCD() : void
      {
         this._cdTime[1] = 0;
         (this._matchTimeBox[2].getChildAt(1) as Label).text = "";
         this._matchTimeBox[2].visible = false;
      }
      
      public function setBeatDrum() : void
      {
         if(this._beatDrum == null)
         {
            this._beatDrum = addChild(AssetManager.getMc(TextureName.MC_BEAT_DRUM)) as MovieClip;
            this._beatDrum.x = 834;
            this._beatDrum.y = -10;
            this._beatDrum.play();
         }
      }
      
      public function kill() : void
      {
         this.killTimer();
         if(this._beatDrum)
         {
            this._beatDrum.stop();
            removeChild(this._beatDrum);
            this._beatDrum = null;
         }
         if(this._goldAnimationB)
         {
            this._goldAnimationB.stop();
            removeChild(this._goldAnimationB);
            this._goldAnimationB = null;
         }
      }
      
      public function killSituation() : void
      {
         var _loc1_:* = 1;
         while(_loc1_ > -1)
         {
            while(this._situation[_loc1_].numChildren > 0)
            {
               this._situation[_loc1_].removeChildAt(this._situation[_loc1_].numChildren - 1);
            }
            _loc1_--;
         }
      }
      
      private function _setTimer() : void
      {
         if(this._matchTimer == null)
         {
            this._matchTimer = new Timer(1000);
            this._matchTimer.addEventListener(TimerEvent.TIMER,this._timerHandler);
            this._matchTimer.start();
         }
      }
      
      public function killTimer() : void
      {
         if(this._matchTimer)
         {
            this._matchTimer.stop();
            this._matchTimer.removeEventListener(TimerEvent.TIMER,this._timerHandler);
            this._matchTimer = null;
         }
      }
      
      public function get tabMenu() : TabPane
      {
         return this._tabMenu;
      }
      
      public function get situationSC() : ScrollPane
      {
         return this._situationSC;
      }
      
      public function get cdTime() : Vector.<Number>
      {
         return this._cdTime;
      }
      
      override public function get height() : Number
      {
         return 660;
      }
   }
}

