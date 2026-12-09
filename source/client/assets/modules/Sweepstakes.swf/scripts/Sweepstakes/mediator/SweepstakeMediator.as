package Sweepstakes.mediator
{
   import Sweepstakes.command.SweepstakeCommand;
   import Sweepstakes.proxy.SweepstakeProxy;
   import Sweepstakes.view.GameOneItem;
   import Sweepstakes.view.GameTwoItem;
   import Sweepstakes.view.SweepGameOne;
   import Sweepstakes.view.SweepStakesBatchWindow;
   import Sweepstakes.view.SweepstakesPanel;
   import flash.display.DisplayObject;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.Environment;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.XmlManager;
   import game.modules.pointExchange.exchangeManager.ExchangeConfig;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.ModelUtilities;
   import util.TextStyle;
   import util.openModule;
   import util.time.TimeManager;
   
   public class SweepstakeMediator extends PirateMediator
   {
      
      public static const NAME:String = "SweepstakeMediator";
      
      private var clickCardName:String;
      
      private var clickCardLittleName:String;
      
      private var card_remainB:Boolean;
      
      private var isAlertRemWarning:Boolean = true;
      
      public function SweepstakeMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.showHandler;
         this.getView().gameOne.addEventListener(SweepGameOne.SWEEPGAMEHANDLER,this.gameOneHandler);
         this.getView().exchangeBtn.addEventListener(MouseEvent.CLICK,this.exchangeHandler);
         this.getView().another.addEventListener(MouseEvent.CLICK,this.warningHandler);
         this.getView().batchBtn.addEventListener(MouseEvent.CLICK,this.batchHandler);
         this.getView().allBlow.addEventListener(MouseEvent.CLICK,this.allBlowHandler);
         this.getView().gameTwo.addEventListener(GameTwoItem.GAMETWOITEMNO,this.gameTwoHandler);
      }
      
      private function gameTwoHandler(param1:DataEvent) : void
      {
         var _loc2_:Array = null;
         if(this.powerballShow())
         {
            if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
            {
               _loc2_ = String(param1.data).split("_");
               sendNotification(NoticeConst.CS_WRAP_SWEEPSTAKE,_loc2_);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AttackTeamGroupUpMoudle.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("teamModule.32"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function gameOneHandler(param1:DataEvent) : void
      {
         var _loc2_:Array = null;
         if(this.powerballShow())
         {
            if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
            {
               _loc2_ = String(param1.data).split("_");
               sendNotification(NoticeConst.CS_WRAP_SWEEPSTAKE,_loc2_);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AttackTeamGroupUpMoudle.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("teamModule.32"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function showHandler(param1:Object) : void
      {
         this.isAlertRemWarning = true;
         sendNotification(NoticeConst.CS_SWEEPSTAKESGETINFO);
      }
      
      private function allBlowHandler(param1:MouseEvent) : void
      {
         if(this.powerballShow())
         {
            if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
            {
               sendNotification(NoticeConst.CS_WRAP_ALLSWEEPSTAKE);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AttackTeamGroupUpMoudle.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("teamModule.32"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function batchHandler(param1:MouseEvent) : void
      {
         var _loc2_:SweepStakesBatchWindow = null;
         if(this.powerballShow())
         {
            _loc2_ = new SweepStakesBatchWindow(this.okFun,this.getView().index,this.getView().goldTimes,this.getView().freeTimes);
            PopUpCenter.addPopUp(SweepStakesBatchWindow.NAME,_loc2_,true,true);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("teamModule.32"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function okFun(param1:Object) : void
      {
         var group:int = 0;
         var xml:XML = null;
         var obj:Object = param1;
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
         {
            group = this.getView().index;
            xml = XmlManager.getXml("guaguale").elements().(@id == group)[0];
            if(MainData.getInstance().userData.gold_num < int(xml.@card_cost) * (obj.num - this.getView().freeTimes))
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.4"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            else if(obj.num == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("sweepStakes.22"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            else
            {
               sendNotification(NoticeConst.CS_WRAP_SWEEPSTAKEBENCH,[obj,int(xml.@card_cost) * (obj.num - this.getView().freeTimes)]);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackTeamGroupUpMoudle.5"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function warningHandler(param1:MouseEvent) : void
      {
         var _confirmPOP:Function;
         var event:MouseEvent = param1;
         if(this.card_remainB)
         {
            if(this.isAlertRemWarning)
            {
               _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
               {
                  var pop:ConfirmSwitchShowWindow = null;
                  var _check:Function = null;
                  var _confirmCallback:Function = null;
                  var popTXT:String = param1;
                  var note:String = param2;
                  var node:int = param3;
                  var onlyName:String = param4;
                  _check = function():void
                  {
                     isAlertRemWarning = !(pop.cbAlertAgain as SwitchButton).isCheck;
                  };
                  _confirmCallback = function():void
                  {
                     anotherHandler();
                  };
                  pop = PopUpCenter.confirmSwitchShowWin(getViewComponent() as UISprite,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
                  (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
               };
               _confirmPOP(Globalization.getString("sweepStakes.24"),"",0);
            }
            else
            {
               this.anotherHandler();
            }
         }
         else
         {
            this.anotherHandler();
         }
      }
      
      private function anotherHandler() : void
      {
         var _confirmPOP:Function;
         var group:int = 0;
         var xml:XML = null;
         if(this.powerballShow())
         {
            group = this.getView().index;
            xml = XmlManager.getXml("guaguale").elements().(@id == group)[0];
            if(this.getView().freeTimes > 0)
            {
               sendNotification(NoticeConst.CS_WRAP_SWEEPSTAKEANOTHER,0);
               return;
            }
            if(this.getView().goldTimes > 0)
            {
               if(MainData.getInstance().userData.gold_num >= int(xml.@card_cost))
               {
                  if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_SCRATCH_CARD_COSTGOLD))
                  {
                     sendNotification(NoticeConst.CS_WRAP_SWEEPSTAKEANOTHER,int(xml.@card_cost));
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
                           sendNotification(NoticeConst.CS_WRAP_SWEEPSTAKEANOTHER,int(xml.@card_cost));
                        };
                        pop = PopUpCenter.confirmSwitchShowWin(Core.topView,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true,null,true);
                        (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
                     };
                     _confirmPOP(StringUtil.substitute(Globalization.getString("sweepStakes.20"),int(xml.@card_cost)),NoticeConst.CS_WRAP_SWEEPSTAKEANOTHER,CloseNoticeFuncNode.NODE_SCRATCH_CARD_COSTGOLD);
                  }
                  return;
               }
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.4"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sweepStakes.22"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("teamModule.32"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      public function powerballShow() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc2_:int = this.getAciTimeId(XmlManager.powerballXml);
         var _loc3_:XML = XmlManager.powerballXml.guaguale[_loc2_];
         var _loc4_:int = int(_loc3_.@levelLimit);
         if(Boolean(MainData.getInstance().groupData.available) && MainData.getInstance().groupData.roleModle.level >= _loc4_)
         {
            _loc6_ = Number(ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN)));
            _loc7_ = Number(ModelUtilities.timeStringToNumber(String(_loc3_.@showtime)));
            if(_loc6_ <= _loc7_)
            {
               _loc5_ = true;
            }
            if(_loc5_)
            {
               _loc8_ = Number(ModelUtilities.timeStringToNumber(String(_loc3_.@opentime)));
               _loc9_ = Number(ModelUtilities.timeStringToNumber(String(_loc3_.@endtime)));
               _loc10_ = Number(TimeManager.getInstance().getTime());
               if(_loc10_ > _loc8_ && _loc10_ < _loc9_)
               {
                  _loc1_ = true;
               }
            }
         }
         else
         {
            _loc1_ = false;
         }
         return _loc1_;
      }
      
      public function getAciTimeId(param1:XML) : int
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc2_:int = param1.children().length();
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = Number(ModelUtilities.timeStringToNumber(String(param1.children()[_loc4_].@opentime)));
            _loc6_ = Number(ModelUtilities.timeStringToNumber(String(param1.children()[_loc4_].@endtime)));
            _loc7_ = Number(TimeManager.getInstance().getTime());
            if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
            {
               _loc3_ = _loc4_;
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function exchangeHandler(param1:MouseEvent) : void
      {
         if(this.powerballShow())
         {
            openModule(ModuleName.SHOP_EXCHANGE_MODULE,true,ExchangeConfig.SWEEPSTAKE_SHOP,true,true);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("teamModule.32"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(SweepstakeCommand,NoticeConst.CS_SWEEPSTAKESGETINFO,NoticeConst.CS_WRAP_SWEEPSTAKE,NoticeConst.CS_WRAP_ALLSWEEPSTAKE,NoticeConst.CS_WRAP_SWEEPSTAKEANOTHER,NoticeConst.CS_WRAP_SWEEPSTAKEBENCH);
         facade.registerProxy(new SweepstakeProxy());
      }
      
      override public function onRemove() : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SWEEPSTAKESGETINFO,NoticeConst.SC_WRAP_SWEEPSTAKE,NoticeConst.SC_WRAP_SWEEPSTAKEBENCH,NoticeConst.REMEMBER_CLICK_CARD_NAME,NoticeConst.GAME_ONE_LITTLE_CLICK_NAME,NoticeConst.CS_UIDATEDATAPANEL];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var curGameOneItem:GameOneItem = null;
         var curGameOneLittleItem:* = undefined;
         var buringLittleItem:* = undefined;
         var curTwoItem:GameTwoItem = null;
         var notification:INotification = param1;
         var data:Object = notification.getBody();
         switch(notification.getName())
         {
            case NoticeConst.SC_SWEEPSTAKESGETINFO:
               this.getView().setData(data);
               if(data.gameType == 1)
               {
                  this.jugeAlertWin(data.gameInfo);
               }
               else
               {
                  this.jugeRemainCard(data.gameInfo.card);
               }
               break;
            case NoticeConst.SC_WRAP_SWEEPSTAKE:
               if(data.cur.gameType == 1)
               {
                  this.jugeAlertWin(data.cur.gameInfo);
                  this.getView().updateData(data.cur,this.clickCardName,this.clickCardLittleName);
                  if(this.clickCardName != "")
                  {
                     curGameOneItem = this.getView().gameOne.sp.getChildByName(this.clickCardName) as GameOneItem;
                     curGameOneLittleItem = curGameOneItem.getChildByName(this.clickCardLittleName) as DisplayObject;
                     if(curGameOneLittleItem.clickId != 2)
                     {
                        curGameOneLittleItem.bigBg.visible = false;
                        curGameOneLittleItem.isOpenMC.visible = true;
                        curGameOneLittleItem.isOpenMC.gotoAndPlay(1);
                        curGameOneLittleItem.isOpenMC.addEventListener("over",function overHandler(param1:Event):void
                        {
                           curGameOneLittleItem.isOpenMC.stop();
                        });
                     }
                     else
                     {
                        curGameOneLittleItem.redAwardIcon.visible = false;
                        curGameOneLittleItem.redOpenMC.visible = true;
                        curGameOneLittleItem.redOpenMC.gotoAndPlay(1);
                        curGameOneLittleItem.redOpenMC.addEventListener("over",function overHandler(param1:Event):void
                        {
                           curGameOneLittleItem.redOpenMC.stop();
                           curGameOneLittleItem.redOpenMC.parent && curGameOneLittleItem.redOpenMC.parent.removeChild(curGameOneLittleItem.redOpenMC);
                        });
                     }
                     if(data.pMc)
                     {
                        buringLittleItem = curGameOneItem.getChildByName("num3") as DisplayObject;
                        buringLittleItem.buringMC.visible = true;
                        buringLittleItem.buringMC.gotoAndPlay(1);
                        buringLittleItem.buringMC.addEventListener("over",function overHandler(param1:Event):void
                        {
                           buringLittleItem.buringMC.stop();
                           buringLittleItem.buringMC.parent && buringLittleItem.buringMC.parent.removeChild(buringLittleItem.buringMC);
                        });
                     }
                  }
               }
               else if(data.cur.gameType == 2)
               {
                  this.jugeRemainCard(data.cur.gameInfo.card);
                  this.getView().updateData(data.cur,this.clickCardName,this.clickCardLittleName);
                  if(this.clickCardName != "")
                  {
                     curTwoItem = this.getView().gameTwo.box.getChildByName(this.clickCardName) as GameTwoItem;
                     if(this.clickCardLittleName == "group_0")
                     {
                        curTwoItem.resetMCXY(40);
                        curTwoItem.isOpenMC.visible = true;
                        curTwoItem.isOpenMC.gotoAndPlay(1);
                        curTwoItem.isOpenMC.addEventListener("over",function overHandler(param1:Event):void
                        {
                           curTwoItem.isOpenMC.stop();
                        });
                     }
                     else
                     {
                        curTwoItem.resetMCXY(100,false,true);
                        curTwoItem.redOpenMC.visible = true;
                        curTwoItem.redOpenMC.gotoAndPlay(1);
                        curTwoItem.redOpenMC.addEventListener("over",function overHandler(param1:Event):void
                        {
                           curTwoItem.redOpenMC.stop();
                           curTwoItem.redOpenMC.parent && curTwoItem.redOpenMC.parent.removeChild(curTwoItem.redOpenMC);
                        });
                     }
                     if(data.pMc)
                     {
                        curTwoItem.resetMCXY(100,true);
                        curTwoItem.buringMC.visible = true;
                        curTwoItem.buringMC.gotoAndPlay(1);
                        curTwoItem.buringMC.addEventListener("over",function overHandler(param1:Event):void
                        {
                           curTwoItem.buringMC.stop();
                           curTwoItem.buringMC.parent && curTwoItem.buringMC.parent.removeChild(curTwoItem.buringMC);
                        });
                     }
                  }
               }
               break;
            case NoticeConst.SC_WRAP_SWEEPSTAKEBENCH:
               this.getView().updateTimesData(data);
               break;
            case NoticeConst.REMEMBER_CLICK_CARD_NAME:
               this.clickCardName = String(data);
               break;
            case NoticeConst.GAME_ONE_LITTLE_CLICK_NAME:
               this.clickCardLittleName = String(data);
               break;
            case NoticeConst.CS_UIDATEDATAPANEL:
               this.getView().myGains.text = String(notification.getBody());
         }
      }
      
      private function jugeRemainCard(param1:Object) : void
      {
         var _loc2_:Object = null;
         for(_loc2_ in param1)
         {
            if(param1[_loc2_].num1 == -1 || param1[_loc2_].num2.length == 0)
            {
               this.card_remainB = true;
               return;
            }
            this.card_remainB = false;
         }
      }
      
      private function jugeAlertWin(param1:Array) : void
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            for(_loc3_ in param1[_loc2_])
            {
               if(param1[_loc2_].num1 == -1 || param1[_loc2_].num2 == -1 || param1[_loc2_].num3.length == 0)
               {
                  this.card_remainB = true;
                  return;
               }
               this.card_remainB = false;
            }
            _loc2_++;
         }
      }
      
      public function getView() : SweepstakesPanel
      {
         return this.viewComponent as SweepstakesPanel;
      }
   }
}

