package scratch.mediator
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.grainEffect.GrainMove;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import scratch.command.ScratchCardCommand;
   import scratch.proxy.ScratchCardProxy;
   import scratch.util.ScratchSlot;
   import scratch.view.ScratchCardActWindow;
   import scratch.view.ScratchLookRewardWin;
   import util.Globalization;
   import util.ModelUtilities;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class ScratchCardWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "scratch.mediator.ScratchCardWinMediator";
      
      private var _timer:Timer;
      
      private var allCardTimer:Timer;
      
      private var borderIcon:UISkin;
      
      private var playCountNum:int;
      
      private var curtenPositionArr:Array = [];
      
      private var curfifPositionArr:Array = [];
      
      private var curhundredPositionArr:Array = [];
      
      private var curPrizeTenArr:Array = [];
      
      private var curPrizefifArr:Array = [];
      
      private var curPrizehundredArr:Array = [];
      
      private var kId:int;
      
      private var cId:int;
      
      private var selectId:int;
      
      private var curPlayArr:Array = [];
      
      private var playIdIndex:int;
      
      private var alertTxt:String;
      
      private var costNumArr:Array = [];
      
      private var isRun:Boolean;
      
      private var rTimer:Timer;
      
      private var needCostCardNum:int;
      
      private var tenNumIdArr:Array;
      
      private var fifNumIdArr:Array;
      
      private var hunNumIdArr:Array;
      
      private var ringGrainL:GrainMove;
      
      private var allRereshNum:int;
      
      private var allRereshArr:Array = [];
      
      private var countingTimer:Timer;
      
      private var actEndTime:Number;
      
      public function ScratchCardWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.scratchWin().showHander = this.showHandler;
         this.scratchWin().lookRewardBtn.addEventListener(MouseEvent.CLICK,this.lookReawardHandler);
      }
      
      private function showHandler(param1:Object = null) : void
      {
         sendNotification(NoticeConst.CS_SCRATCH_GET_INFO);
      }
      
      private function lookReawardHandler(param1:MouseEvent) : void
      {
         PopUpCenter.removePopUp(ScratchLookRewardWin.NAME);
         var _loc2_:ScratchLookRewardWin = new ScratchLookRewardWin();
         PopUpCenter.addPopUp(ScratchLookRewardWin.NAME,_loc2_,true,true);
      }
      
      public function scratchWin() : ScratchCardActWindow
      {
         return this.viewComponent as ScratchCardActWindow;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _confirmPOP:Function;
         var obj:Object = null;
         var ktype:int = 0;
         var ctype:int = 0;
         var needCostGold:int = 0;
         var bagNum:int = 0;
         var dObj:Object = null;
         var awardId:int = 0;
         var allCountNum:int = 0;
         var leftNum:int = 0;
         var notification:INotification = param1;
         obj = notification.getBody();
         switch(notification.getName())
         {
            case NoticeConst.SC_WANTED_ACHIVMENT:
               break;
            case NoticeConst.SC_SCRATCH_GET_INFO:
               this.scratchWin().leftScratchNum = int(obj.refreash_times);
               this.scratchWin().initXmlInfo();
               this.initPrizeArr(obj.va_rewardlist);
               this.scratchWin().updateScratchNum();
               this.costNumArrInit();
               this.checkScratch(0);
               this.checkScratch(1);
               this.checkScratch(2);
               this.coutTimer();
               break;
            case NoticeConst.SCRATCH_CLICK_SCRATCHBTN:
               ktype = int(obj.kindType);
               ctype = int(obj.cType);
               if(TimeManager.getInstance().getTime() >= this.actEndTime)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("cardLucky.13"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               this.checkScratch(ktype,ctype);
               needCostGold = 0;
               bagNum = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
               if(ctype == 1)
               {
                  if(bagNum < 1)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("split.1"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                     return;
                  }
               }
               else if(ktype == 0)
               {
                  if(bagNum < int(this.curtenPositionArr.length))
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("split.1"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                     return;
                  }
               }
               else if(ktype == 1)
               {
                  if(bagNum < int(this.curfifPositionArr.length))
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("split.1"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                     return;
                  }
               }
               else if(bagNum < int(this.curhundredPositionArr.length))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("split.1"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               if(this.scratchWin().leftScratchNum <= 0)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("scratchModule.6"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               if(this.needCostCardNum <= this.scratchWin().scratchItemNum)
               {
                  sendNotification(NoticeConst.CS_TO_SCRATCH_CARD,{
                     "kt":ktype,
                     "ct":ctype,
                     "gold":needCostGold
                  });
                  this.changeBtnEnable(false);
               }
               else
               {
                  leftNum = this.needCostCardNum - this.scratchWin().scratchItemNum;
                  needCostGold = (this.needCostCardNum - this.scratchWin().scratchItemNum) * this.scratchWin().addCardCostGoldNum;
                  if(MainData.getInstance().userData.gold_num < needCostGold)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("Gl.25"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                     return;
                  }
                  if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_SCRATCH_CARD_COSTGOLD))
                  {
                     sendNotification(NoticeConst.CS_TO_SCRATCH_CARD,{
                        "kt":ktype,
                        "ct":ctype,
                        "gold":needCostGold
                     });
                     this.changeBtnEnable(false);
                  }
                  else
                  {
                     _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
                     {
                        var pop:ConfirmSwitchShowWindow = null;
                        var dt:Array = null;
                        var _check:Function = null;
                        var _confirmCallback:Function = null;
                        var popTXT:String = param1;
                        var note:String = param2;
                        var node:int = param3;
                        var onlyName:String = param4;
                        _check = function():void
                        {
                           dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                           sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
                        };
                        _confirmCallback = function():void
                        {
                           sendNotification(note,{
                              "kt":ktype,
                              "ct":ctype,
                              "gold":needCostGold
                           });
                           changeBtnEnable(false);
                        };
                        pop = PopUpCenter.confirmSwitchShowWin(getViewComponent() as UISprite,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
                        (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
                     };
                     _confirmPOP(StringUtil.substitute(Globalization.getString("scratchModule.4"),needCostGold,leftNum),NoticeConst.CS_TO_SCRATCH_CARD,CloseNoticeFuncNode.NODE_SCRATCH_CARD_COSTGOLD);
                  }
               }
               break;
            case NoticeConst.SC_TO_SCRATCH_CARD:
               this.kId = obj.kId;
               dObj = obj.data;
               awardId = int(obj.curId);
               this.cId = obj.cId;
               this.alertTxt = obj.atxt;
               this.scratchWin().leftScratchNum = obj.leftNum;
               this.scratchWin().updateScratchNum();
               allCountNum = 0;
               if(this.cId == 1)
               {
                  if(this.kId == 0)
                  {
                     if(dObj.refresh.va_rewardlist)
                     {
                        allCountNum = int(this.scratchWin().tenSlotArr.length);
                        this.allRereshArr = [];
                        this.allRereshArr = dObj.refresh.va_rewardlist;
                        this.allCardPlay(allCountNum);
                     }
                     else
                     {
                        this.playCountNum = this.countNum(this.curPrizeTenArr,awardId);
                        this._playHighlight();
                     }
                  }
                  else if(this.kId == 1)
                  {
                     if(dObj.refresh.va_rewardlist)
                     {
                        allCountNum = int(this.scratchWin().fifSlotArr.length);
                        this.allRereshArr = [];
                        this.allRereshArr = dObj.refresh.va_rewardlist;
                        this.allCardPlay(allCountNum);
                     }
                     else
                     {
                        this.playCountNum = this.countNum(this.curPrizefifArr,awardId);
                        this._playHighlight();
                     }
                  }
                  else if(this.kId == 2)
                  {
                     if(dObj.refresh.va_rewardlist)
                     {
                        allCountNum = int(this.scratchWin().hundredSlotArr.length);
                        this.allRereshArr = [];
                        this.allRereshArr = dObj.refresh.va_rewardlist;
                        this.allCardPlay(allCountNum);
                     }
                     else
                     {
                        this.playCountNum = this.countNum(this.curPrizehundredArr,awardId);
                        this._playHighlight();
                     }
                  }
               }
               else if(dObj.refresh.va_rewardlist)
               {
                  if(this.kId == 0)
                  {
                     allCountNum = int(this.scratchWin().tenSlotArr.length);
                  }
                  else if(this.kId == 1)
                  {
                     allCountNum = int(this.scratchWin().fifSlotArr.length);
                  }
                  else if(this.kId == 2)
                  {
                     allCountNum = int(this.scratchWin().hundredSlotArr.length);
                  }
                  this.allRereshArr = [];
                  this.allRereshArr = dObj.refresh.va_rewardlist;
                  this.allCardPlay(allCountNum);
               }
         }
      }
      
      private function coutTimer() : void
      {
         if(this.countingTimer == null)
         {
            this.countingTimer = new Timer(1000);
            this.countingTimer.addEventListener(TimerEvent.TIMER,this.countingTimeHandler);
            this.countingTimer.start();
            this.countingTimerRun();
         }
      }
      
      private function countingTimeHandler(param1:TimerEvent) : void
      {
         this.countingTimerRun();
      }
      
      private function countingTimerRun() : void
      {
         var _loc1_:Number = this.getNextTime();
         var _loc2_:Number = Number(_loc1_ - TimeManager.getInstance().getTime());
         if(_loc2_ <= 1000)
         {
            sendNotification(NoticeConst.CS_SCRATCH_GET_INFO);
         }
         this.scratchWin().coutTimeLb.text = TextStyle.formatTime(TimeManager.getInstance().getTime(),0,_loc1_,false);
      }
      
      private function allCardPlay(param1:int) : void
      {
         this.allRereshNum = param1;
         this.allCardTimer = new Timer(0,this.allRereshNum);
         this.allCardTimer.addEventListener(TimerEvent.TIMER,this.allTimerHandler);
         this.allCardTimer.start();
      }
      
      private function allTimerHandler(param1:TimerEvent) : void
      {
         var _loc2_:Timer = param1.target as Timer;
         _loc2_.delay = 500;
         var _loc3_:int = int(_loc2_.currentCount - 1);
         if(_loc2_.currentCount >= this.allRereshNum)
         {
            _loc2_.reset();
            _loc2_.removeEventListener(TimerEvent.TIMER,this.allTimerHandler);
            if(this.kId == 0)
            {
               this.hasMcPlay(this.scratchWin().tenSlotArr[_loc3_] as ScratchSlot);
               this.ringMove(this.scratchWin().tenSlotArr[_loc3_] as ScratchSlot);
               this.refreshMCPlay(this.kId,this.allRereshArr);
            }
            else if(this.kId == 1)
            {
               this.hasMcPlay(this.scratchWin().fifSlotArr[_loc3_] as ScratchSlot);
               this.ringMove(this.scratchWin().fifSlotArr[_loc3_] as ScratchSlot);
               this.refreshMCPlay(this.kId,this.allRereshArr);
            }
            else
            {
               this.hasMcPlay(this.scratchWin().hundredSlotArr[_loc3_] as ScratchSlot);
               this.ringMove(this.scratchWin().hundredSlotArr[_loc3_] as ScratchSlot);
               this.refreshMCPlay(this.kId,this.allRereshArr);
            }
            this.changeBtnEnable(true);
         }
         else if(this.kId == 0)
         {
            this.hasMcPlay(this.scratchWin().tenSlotArr[_loc3_] as ScratchSlot);
            this.ringMove(this.scratchWin().tenSlotArr[_loc3_] as ScratchSlot);
         }
         else if(this.kId == 1)
         {
            this.hasMcPlay(this.scratchWin().fifSlotArr[_loc3_] as ScratchSlot);
            this.ringMove(this.scratchWin().fifSlotArr[_loc3_] as ScratchSlot);
         }
         else
         {
            this.hasMcPlay(this.scratchWin().hundredSlotArr[_loc3_] as ScratchSlot);
            this.ringMove(this.scratchWin().hundredSlotArr[_loc3_] as ScratchSlot);
         }
      }
      
      private function costNumArrInit() : void
      {
         var _loc1_:int = this.scratchWin().getAciTimeId(XmlManager.ScratchXml);
         var _loc2_:XML = XmlManager.ScratchXml.Scratch[_loc1_];
         var _loc3_:String = _loc2_.@item_num;
         this.costNumArr = _loc3_.split(",");
      }
      
      private function checkScratch(param1:int, param2:int = 0) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:int = 0;
         var _loc3_:Array = [];
         var _loc4_:Array = [];
         var _loc5_:Array = [];
         var _loc10_:int = 0;
         while(_loc10_ < this.costNumArr.length)
         {
            if(_loc10_ == 0)
            {
               _loc3_ = this.costNumArr[0].split("|");
            }
            else if(_loc10_ == 1)
            {
               _loc4_ = this.costNumArr[1].split("|");
            }
            else if(_loc10_ == 2)
            {
               _loc5_ = this.costNumArr[2].split("|");
            }
            _loc10_++;
         }
         if(param1 == 0)
         {
            _loc6_ = int(this.curtenPositionArr.length);
            _loc7_ = _loc3_.length - _loc6_;
            _loc8_ = int(_loc3_[_loc7_]);
            _loc11_ = _loc7_;
            while(_loc11_ < _loc3_.length)
            {
               _loc9_ += int(_loc3_[_loc11_]);
               _loc11_++;
            }
            this.scratchWin().comBtnComp.singleBtn.setToolTip(StringUtil.substitute(Globalization.getString("scratchModule.8"),_loc8_));
            this.scratchWin().comBtnComp.allBtn.setToolTip(StringUtil.substitute(Globalization.getString("scratchModule.9"),_loc9_));
         }
         else if(param1 == 1)
         {
            _loc6_ = int(this.curfifPositionArr.length);
            _loc7_ = _loc4_.length - _loc6_;
            _loc8_ = int(_loc4_[_loc7_]);
            _loc11_ = _loc7_;
            while(_loc11_ < _loc4_.length)
            {
               _loc9_ += int(_loc4_[_loc11_]);
               _loc11_++;
            }
            this.scratchWin().higtBtnComp.singleBtn.setToolTip(StringUtil.substitute(Globalization.getString("scratchModule.8"),_loc8_));
            this.scratchWin().higtBtnComp.allBtn.setToolTip(StringUtil.substitute(Globalization.getString("scratchModule.9"),_loc9_));
         }
         else
         {
            _loc6_ = int(this.curhundredPositionArr.length);
            _loc7_ = _loc5_.length - _loc6_;
            _loc8_ = int(_loc5_[_loc7_]);
            _loc11_ = _loc7_;
            while(_loc11_ < _loc5_.length)
            {
               _loc9_ += int(_loc5_[_loc11_]);
               _loc11_++;
            }
            this.scratchWin().extreBtnComp.singleBtn.setToolTip(StringUtil.substitute(Globalization.getString("scratchModule.8"),_loc8_));
            this.scratchWin().extreBtnComp.allBtn.setToolTip(StringUtil.substitute(Globalization.getString("scratchModule.9"),_loc9_));
         }
         if(param2 == 1)
         {
            this.needCostCardNum = _loc8_;
         }
         else if(param2 == 2)
         {
            this.needCostCardNum = _loc9_;
         }
      }
      
      private function changeBtnEnable(param1:Boolean) : void
      {
         this.scratchWin().comBtnComp.singleBtn.mouseEnabled = param1;
         this.scratchWin().comBtnComp.allBtn.mouseEnabled = param1;
         this.scratchWin().higtBtnComp.singleBtn.mouseEnabled = param1;
         this.scratchWin().higtBtnComp.allBtn.mouseEnabled = param1;
         this.scratchWin().extreBtnComp.singleBtn.mouseEnabled = param1;
         this.scratchWin().extreBtnComp.allBtn.mouseEnabled = param1;
         if(param1)
         {
            this.checkScratch(this.kId);
         }
      }
      
      private function sendAwardTip() : void
      {
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("scratchModule.7") + this.alertTxt,
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      private function refreshMCPlay(param1:int, param2:Array) : void
      {
         var refreshMc:MovieClip = null;
         var palyId:int = param1;
         var refreshArr:Array = param2;
         this.playIdIndex = 0;
         refreshMc = AssetManager.getMc("ScratchCardMc");
         refreshMc.x = 255;
         if(palyId == 0)
         {
            refreshMc.y = 254 + 22;
         }
         else if(palyId == 1)
         {
            refreshMc.y = 310 + 22;
         }
         else
         {
            refreshMc.y = 366 + 22;
         }
         this.scratchWin().addChild(refreshMc);
         refreshMc.addEventListener("over",function overHandler(param1:Event):void
         {
            refreshMc.stop();
            refreshMc.parent && refreshMc.parent.removeChild(refreshMc);
            initPrizeArr(refreshArr,true);
            sendAwardTip();
            changeBtnEnable(true);
         });
      }
      
      private function countNum(param1:Array, param2:int) : int
      {
         var _loc3_:int = 0;
         if(param1.length >= 2)
         {
            this.selectId = param1.indexOf(param2);
            _loc3_ = param1.length * 2 + this.selectId + 1;
         }
         return _loc3_;
      }
      
      private function cloneArr(param1:Object) : *
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeObject(param1);
         _loc2_.position = 0;
         return _loc2_.readObject();
      }
      
      private function _playHighlight() : void
      {
         this._timer = new Timer(0,this.playCountNum);
         this._timer.addEventListener(TimerEvent.TIMER,this._timerHandler);
         this._timer.start();
      }
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         var _loc2_:Timer = param1.target as Timer;
         var _loc3_:int = int(this.playCountNum / 4);
         var _loc4_:int = _loc3_ * 3;
         var _loc5_:int = 30;
         var _loc6_:int = 200;
         if(_loc2_.currentCount < _loc4_)
         {
            _loc2_.delay = _loc6_;
         }
         else if(_loc2_.currentCount > _loc4_)
         {
            _loc2_.delay = 360;
         }
         else
         {
            _loc2_.delay = _loc6_;
         }
         if(this.kId == 0)
         {
            this.curPlayArr = this.curtenPositionArr;
         }
         else if(this.kId == 1)
         {
            this.curPlayArr = this.curfifPositionArr;
         }
         else
         {
            this.curPlayArr = this.curhundredPositionArr;
         }
         if(this.curPlayArr[this.playIdIndex])
         {
            this.addHighlightLoop();
         }
         else
         {
            this.playIdIndex = 0;
            this.addHighlightLoop();
         }
         if(_loc2_.currentCount >= this.playCountNum)
         {
            _loc2_.reset();
            _loc2_.removeEventListener(TimerEvent.TIMER,this._timerHandler);
            this.playIdIndex = 0;
            this.removeHighlightLoop();
            this.sendAwardTip();
            if(this.kId == 0)
            {
               this.hasMcPlay(this.scratchWin().tenSlotArr[this.selectId] as ScratchSlot);
               this.ringMove(this.scratchWin().tenSlotArr[this.selectId] as ScratchSlot);
               this.curtenPositionArr.splice(this.selectId,1);
               this.curPrizeTenArr.splice(this.selectId,1);
               this.scratchWin().tenSlotArr.splice(this.selectId,1);
            }
            else if(this.kId == 1)
            {
               this.hasMcPlay(this.scratchWin().fifSlotArr[this.selectId] as ScratchSlot);
               this.ringMove(this.scratchWin().fifSlotArr[this.selectId] as ScratchSlot);
               this.curfifPositionArr.splice(this.selectId,1);
               this.curPrizefifArr.splice(this.selectId,1);
               this.scratchWin().fifSlotArr.splice(this.selectId,1);
            }
            else
            {
               this.hasMcPlay(this.scratchWin().hundredSlotArr[this.selectId] as ScratchSlot);
               this.ringMove(this.scratchWin().hundredSlotArr[this.selectId] as ScratchSlot);
               this.curhundredPositionArr.splice(this.selectId,1);
               this.curPrizehundredArr.splice(this.selectId,1);
               this.scratchWin().hundredSlotArr.splice(this.selectId,1);
            }
            this.changeBtnEnable(true);
         }
      }
      
      private function ringMove(param1:ScratchSlot) : void
      {
         var startNp:Point;
         var endNp:Point;
         var ringGrainLMoveComplete:Function = null;
         var ringSlot:ScratchSlot = param1;
         ringGrainLMoveComplete = function(param1:Event):void
         {
            if(ringGrainL != null)
            {
               ringGrainL.removeEventListener(GrainMove.PLAY_COMPLETE,ringGrainLMoveComplete);
               ringGrainL = null;
            }
         };
         this.ringGrainL = new GrainMove(1);
         this.ringGrainL.addEventListener(GrainMove.PLAY_COMPLETE,ringGrainLMoveComplete);
         startNp = this.scratchWin().localToGlobal(new Point(ringSlot.x,ringSlot.y));
         endNp = new Point(800,595);
         this.ringGrainL.setGrain(startNp,endNp,12,10,2,0,0,10);
      }
      
      private function hasMcPlay(param1:ScratchSlot) : void
      {
         var playEnd:Function = null;
         var curSlot:ScratchSlot = param1;
         playEnd = function():void
         {
            curSlot.hasMC.stop();
         };
         curSlot.hasMC.visible = true;
         Core.frameAdv.delayedCall(curSlot.hasMC.totalFrames - 1,playEnd);
         curSlot.hasMC.gotoAndPlay(1);
      }
      
      public function addHighlightLoop() : void
      {
         if(this.borderIcon == null)
         {
            this.borderIcon = UIManager.getUISkin("scratchCardBord");
            this.borderIcon.width = 50;
            this.borderIcon.height = 50;
         }
         this.borderIcon.x = this.curPlayArr[this.playIdIndex][0] - 1;
         this.borderIcon.y = this.curPlayArr[this.playIdIndex][1] - 1;
         this.scratchWin().addChild(this.borderIcon);
         ++this.playIdIndex;
      }
      
      public function removeHighlightLoop() : void
      {
         if(this.borderIcon)
         {
            if(this.borderIcon.parent)
            {
               this.borderIcon.parent.removeChild(this.borderIcon);
            }
            this.borderIcon = null;
         }
      }
      
      private function initUI() : void
      {
      }
      
      private function initPrizeArr(param1:Array, param2:Boolean = false) : void
      {
         var _loc3_:int = 0;
         if(param2)
         {
            if(this.kId == 0)
            {
               this.curtenPositionArr = [];
               this.curPrizeTenArr = [];
               this.curtenPositionArr = this.cloneArr(this.scratchWin().tenPositionArr);
               this.scratchWin().initSlotArr(1);
               this.scratchWin().tenPrizeArr = this.prizeCompArr(param1[this.kId],this.kId);
               this.scratchWin().addScratchSlotItem(this.scratchWin().tenSlotArr,this.scratchWin().tenPositionArr,0,this.scratchWin().tenPrizeArr);
               this.deleSlotNum(this.tenNumIdArr,this.scratchWin().tenSlotArr);
            }
            else if(this.kId == 1)
            {
               this.curfifPositionArr = [];
               this.curPrizefifArr = [];
               this.curfifPositionArr = this.cloneArr(this.scratchWin().fifPositionArr);
               this.scratchWin().initSlotArr(2);
               this.scratchWin().fifPrizeArr = this.prizeCompArr(param1[this.kId],this.kId);
               this.scratchWin().addScratchSlotItem(this.scratchWin().fifSlotArr,this.scratchWin().fifPositionArr,1,this.scratchWin().fifPrizeArr);
               this.deleSlotNum(this.fifNumIdArr,this.scratchWin().fifSlotArr);
            }
            else
            {
               this.curhundredPositionArr = [];
               this.curPrizehundredArr = [];
               this.curhundredPositionArr = this.cloneArr(this.scratchWin().hundredPositionArr);
               this.scratchWin().initSlotArr(3);
               this.scratchWin().hundredPrizeArr = this.prizeCompArr(param1[this.kId],this.kId);
               this.scratchWin().addScratchSlotItem(this.scratchWin().hundredSlotArr,this.scratchWin().hundredPositionArr,2,this.scratchWin().hundredPrizeArr);
               this.deleSlotNum(this.hunNumIdArr,this.scratchWin().hundredSlotArr);
            }
         }
         else
         {
            this.initAllArr();
            this.scratchWin().initSlotArr(1);
            this.scratchWin().initSlotArr(2);
            this.scratchWin().initSlotArr(3);
            this.curtenPositionArr = this.cloneArr(this.scratchWin().tenPositionArr);
            this.curfifPositionArr = this.cloneArr(this.scratchWin().fifPositionArr);
            this.curhundredPositionArr = this.cloneArr(this.scratchWin().hundredPositionArr);
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               if(_loc3_ == 0)
               {
                  this.scratchWin().tenPrizeArr = this.prizeCompArr(param1[_loc3_],_loc3_);
               }
               else if(_loc3_ == 1)
               {
                  this.scratchWin().fifPrizeArr = this.prizeCompArr(param1[_loc3_],_loc3_);
               }
               else if(_loc3_ == 2)
               {
                  this.scratchWin().hundredPrizeArr = this.prizeCompArr(param1[_loc3_],_loc3_);
               }
               _loc3_++;
            }
            this.scratchWin().addScratchSlotItem(this.scratchWin().tenSlotArr,this.scratchWin().tenPositionArr,0,this.scratchWin().tenPrizeArr);
            this.scratchWin().addScratchSlotItem(this.scratchWin().fifSlotArr,this.scratchWin().fifPositionArr,1,this.scratchWin().fifPrizeArr);
            this.scratchWin().addScratchSlotItem(this.scratchWin().hundredSlotArr,this.scratchWin().hundredPositionArr,2,this.scratchWin().hundredPrizeArr);
            this.deleSlotNum(this.tenNumIdArr,this.scratchWin().tenSlotArr);
            this.deleSlotNum(this.fifNumIdArr,this.scratchWin().fifSlotArr);
            this.deleSlotNum(this.hunNumIdArr,this.scratchWin().hundredSlotArr);
         }
      }
      
      private function initAllArr() : void
      {
         this.curtenPositionArr = [];
         this.curPrizeTenArr = [];
         this.curfifPositionArr = [];
         this.curPrizefifArr = [];
         this.curhundredPositionArr = [];
         this.curPrizehundredArr = [];
         this.curPlayArr = [];
      }
      
      private function prizeCompArr(param1:Array, param2:int) : Array
      {
         var t:int;
         var obj:Object = null;
         var curId:int = 0;
         var rewardStr:String = null;
         var rewardArr:Array = null;
         var currentArr:Array = param1;
         var curi:int = param2;
         var reArr:Array = [];
         if(curi == 0)
         {
            this.tenNumIdArr = [];
         }
         else if(curi == 1)
         {
            this.fifNumIdArr = [];
         }
         else
         {
            this.hunNumIdArr = [];
         }
         t = 0;
         while(t < currentArr.length)
         {
            obj = new Object();
            curId = int(currentArr[t].rewardId);
            obj.status = int(currentArr[t].status);
            rewardStr = XmlManager.ScratchRewardXml.children().(@id == curId).attribute("rewardid");
            rewardArr = rewardStr.split("|");
            obj.itemId = rewardArr[0];
            obj.itemNum = rewardArr[1];
            reArr.push(obj);
            if(curi == 0)
            {
               if(obj.status != 0)
               {
                  this.tenNumIdArr.push(t);
               }
               else
               {
                  this.curPrizeTenArr.push(int(obj.itemId));
               }
            }
            else if(curi == 1)
            {
               if(obj.status != 0)
               {
                  this.fifNumIdArr.push(t);
               }
               else
               {
                  this.curPrizefifArr.push(int(obj.itemId));
               }
            }
            else if(obj.status != 0)
            {
               this.hunNumIdArr.push(t);
            }
            else
            {
               this.curPrizehundredArr.push(int(obj.itemId));
            }
            t++;
         }
         if(curi == 0)
         {
            this.delePositionNum(this.tenNumIdArr,this.curtenPositionArr);
         }
         else if(curi == 1)
         {
            this.delePositionNum(this.fifNumIdArr,this.curfifPositionArr);
         }
         else
         {
            this.delePositionNum(this.hunNumIdArr,this.curhundredPositionArr);
         }
         return reArr;
      }
      
      private function delePositionNum(param1:Array, param2:Array) : void
      {
         var _loc3_:Array = param1.reverse();
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            param2.splice(int(_loc3_[_loc4_]),1);
            _loc4_++;
         }
      }
      
      private function deleSlotNum(param1:Array, param2:Array) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            param2.splice(int(param1[_loc3_]),1);
            _loc3_++;
         }
      }
      
      public function getNextTime() : Number
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc2_:int = this.scratchWin().getAciTimeId(XmlManager.ScratchXml);
         var _loc3_:XML = XmlManager.ScratchXml.Scratch[_loc2_];
         var _loc4_:Array = _loc3_.@refresh_time.split("|");
         this.actEndTime = ModelUtilities.timeStringToNumber(String(_loc3_.@endtime));
         if(_loc4_[0])
         {
            _loc1_.hours = parseInt(_loc4_[0].slice(0,2));
            _loc1_.minutes = parseInt(_loc4_[0].slice(2,4));
            _loc1_.seconds = parseInt(_loc4_[0].slice(4));
            _loc8_ = _loc1_.getTime();
            _loc5_ = _loc8_ = _loc8_ + 1000;
         }
         if(_loc4_[1])
         {
            _loc1_.hours = parseInt(_loc4_[1].slice(0,2));
            _loc1_.minutes = parseInt(_loc4_[1].slice(2,4));
            _loc1_.seconds = parseInt(_loc4_[1].slice(4));
            _loc9_ = _loc1_.getTime();
            _loc6_ = _loc9_ = _loc9_ + 1000;
         }
         if(_loc5_ > TimeManager.getInstance().getTime())
         {
            _loc7_ = _loc5_;
         }
         else if(_loc6_ > TimeManager.getInstance().getTime())
         {
            _loc7_ = _loc6_;
         }
         else
         {
            _loc7_ = _loc5_ + 24 * 60 * 60 * 1000;
         }
         return _loc7_;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SCRATCH_CLICK_SCRATCHBTN,NoticeConst.SC_SCRATCH_GET_INFO,NoticeConst.SC_TO_SCRATCH_CARD,NoticeConst.SC_EXCHANGE_WANTED];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_WANTED_ACHIVMENT,ScratchCardCommand);
         facade.registerCommand(NoticeConst.CS_SCRATCH_GET_INFO,ScratchCardCommand);
         facade.registerCommand(NoticeConst.CS_TO_SCRATCH_CARD,ScratchCardCommand);
         facade.registerCommand(NoticeConst.CS_EXCHANGE_WANTED,ScratchCardCommand);
         facade.registerProxy(new ScratchCardProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(ScratchCardProxy.NAME);
         facade.removeCommand(NoticeConst.CS_STRENGTHEN_WORLDBOAT);
         facade.removeCommand(NoticeConst.CS_SCRATCH_GET_INFO);
         facade.removeCommand(NoticeConst.CS_TO_SCRATCH_CARD);
         facade.removeCommand(NoticeConst.CS_EXCHANGE_WANTED);
         if(this._timer)
         {
            if(this._timer.running)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":this.alertTxt,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               this.alertTxt = "";
            }
            this._timer.reset();
            this._timer.removeEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer = null;
         }
         if(this.allCardTimer)
         {
            if(this.allCardTimer.running)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":this.alertTxt,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               this.alertTxt = "";
            }
            this.allCardTimer.reset();
            this.allCardTimer.removeEventListener(TimerEvent.TIMER,this.allTimerHandler);
            this.allCardTimer = null;
         }
         if(this.countingTimer)
         {
            this.countingTimer.reset();
            this.countingTimer.removeEventListener(TimerEvent.TIMER,this.countingTimeHandler);
            this.countingTimer = null;
         }
         this.initAllArr();
         super.onRemove();
      }
   }
}

