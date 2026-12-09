package cruise.mediator
{
   import cruise.command.CruiseCommand;
   import cruise.manager.CruiseManager;
   import cruise.manager.QuestionData;
   import cruise.proxy.CruiseProxy;
   import cruise.view.CruiseScene;
   import cruise.view.mc.FortuitousWin;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.modules.CommonProxy;
   import game.mvc.NoticeConst;
   import game.mvc.module.events.ModuleEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class CruiseMediator extends PirateMediator
   {
      
      public static const NAME:String = "cruise.proxy.CruiseMediator";
      
      private var _cruiseScene:CruiseScene;
      
      private var _isSelSave:Boolean;
      
      private var _isSave:Boolean;
      
      public function CruiseMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._cruiseScene = param1 as CruiseScene;
         this._cruiseScene.addEventListener(ModuleEvent.modulePart_Show,this.onModuleShowHandler);
         this._cruiseScene.cruiseUI.addEventListener(CruiseManager.THROW_EVENT,this.onThrowHandler);
         this._cruiseScene.cruiseUI.addEventListener(CruiseManager.SELECT_POINT,this.onSelectPointHandler);
      }
      
      private function onModuleShowHandler(param1:ModuleEvent) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         sendNotification(NoticeConst.HIDE_CHAT_PANEL);
         sendNotification(NoticeConst.CS_GET_CRUISEINFO);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData,MainData.getInstance().groupData];
      }
      
      private function onSelectPointHandler(param1:DataEvent) : void
      {
         var clickCheckHandler:Function;
         var costGold:int = 0;
         var userGold:Number = 0;
         var check:Function = null;
         var totalGoldTimes:int = 0;
         var curGoldTimes:int = 0;
         var confirmWin:ConfirmSwitchShowWindow = null;
         var event:DataEvent = param1;
         check = function():void
         {
            if(userGold < costGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("mystreySail.15"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_SELECT_POINT_CRUISE,int(event.data));
         };
         costGold = CruiseManager.getChoosePointGold();
         userGold = Number(MainData.getInstance().userData.gold_num);
         var proxy:CruiseProxy = facade.retrieveProxy(CruiseProxy.NAME) as CruiseProxy;
         if(proxy.surFreeTimes <= 0)
         {
            if(proxy.surGoldTimes <= 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("mystreySail.8"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            totalGoldTimes = CruiseManager.getGoldTotalTimes();
            curGoldTimes = totalGoldTimes - proxy.surGoldTimes;
            costGold += CruiseManager.getCostGoldByTimes(curGoldTimes);
         }
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.SELECT_NODE_CRUISE))
         {
            check();
         }
         else
         {
            clickCheckHandler = function(param1:Event = null):void
            {
               var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.SELECT_NODE_CRUISE,confirmWin.cbAlertAgain.isCheck);
               sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
            };
            confirmWin = PopUpCenter.getWinByName(this._cruiseScene.name + "confirmSwitchShowWindowCruisePoint") as ConfirmSwitchShowWindow;
            confirmWin && (confirmWin.cbAlertAgain.isCheck = false);
            confirmWin = PopUpCenter.confirmSwitchShowWin(this._cruiseScene,"CruisePoint",StringUtil.substitute(Globalization.getString("mystreySail.14"),costGold),check,clickCheckHandler,0,true);
            confirmWin.cbAlertAgain.addEventListener(MouseEvent.CLICK,clickCheckHandler);
         }
      }
      
      private function onThrowHandler(param1:Event) : void
      {
         var clickCheckHandler:Function;
         var costGold:int = 0;
         var userGold:Number = 0;
         var check:Function = null;
         var xml:XML = null;
         var win:FortuitousWin = null;
         var data:QuestionData = null;
         var totalGoldTimes:int = 0;
         var curGoldTimes:int = 0;
         var confirmWin:ConfirmSwitchShowWindow = null;
         var event:Event = param1;
         check = function():void
         {
            if(userGold < costGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("mystreySail.7"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_THROW_DICE_CRUISE);
         };
         var proxy:CruiseProxy = facade.retrieveProxy(CruiseProxy.NAME) as CruiseProxy;
         if(proxy.curFortuitousType > 0)
         {
            xml = CruiseManager.getFortuitousXML(proxy.curFortuitousType,proxy.curFortuitousId);
            if(!xml)
            {
               return;
            }
            win = new FortuitousWin();
            if(PopUpCenter.containsWin(FortuitousWin.WIN_NAME))
            {
               PopUpCenter.removePopUp(FortuitousWin.WIN_NAME);
            }
            else
            {
               data = CruiseManager.getQuestionDataById(proxy.curFortuitousId);
               PopUpCenter.addPopUp(FortuitousWin.WIN_NAME,win,true,true,data);
            }
            return;
         }
         costGold = 0;
         userGold = Number(MainData.getInstance().userData.gold_num);
         if(proxy.surFreeTimes <= 0)
         {
            if(proxy.surGoldTimes <= 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("mystreySail.8"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            totalGoldTimes = CruiseManager.getGoldTotalTimes();
            curGoldTimes = totalGoldTimes - proxy.surGoldTimes;
            costGold = CruiseManager.getCostGoldByTimes(curGoldTimes);
         }
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_CRUISE))
         {
            check();
         }
         else if(costGold > 0)
         {
            clickCheckHandler = function(param1:Event = null):void
            {
               var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_CRUISE,confirmWin.cbAlertAgain.isCheck);
               sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
            };
            confirmWin = PopUpCenter.getWinByName(this._cruiseScene.name + "confirmSwitchShowWindowCruise") as ConfirmSwitchShowWindow;
            confirmWin && (confirmWin.cbAlertAgain.isCheck = false);
            confirmWin = PopUpCenter.confirmSwitchShowWin(this._cruiseScene,"Cruise",StringUtil.substitute(Globalization.getString("gemSignature.10"),costGold),check,clickCheckHandler,0,true);
            confirmWin.cbAlertAgain.addEventListener(MouseEvent.CLICK,clickCheckHandler);
         }
         else
         {
            check();
         }
      }
      
      private function saveHandler(param1:int, param2:int) : void
      {
         var _loc3_:Array = null;
         var _loc4_:CommonProxy = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(this._isSave && this._isSelSave)
         {
            _loc3_ = CruiseManager.ramifyIsland();
            _loc4_ = facade.retrieveProxy(CommonProxy.NAME) as CommonProxy;
            _loc5_ = _loc4_.userConfigDic[CruiseManager.CHOOSE_DIRECTION_CONFIG];
            if(_loc5_ == null || _loc5_.length == 0)
            {
               _loc5_ = [];
               for each(_loc8_ in _loc3_)
               {
                  _loc5_.push("0,-1");
               }
            }
            _loc6_ = _loc3_.indexOf(param1);
            _loc7_ = this._isSelSave ? 1 : 0;
            _loc5_[_loc6_] = _loc7_ + "," + param2;
            sendNotification(NoticeConst.SAVE_USER_CONFIG,{
               "key":CruiseManager.CHOOSE_DIRECTION_CONFIG,
               "value":_loc5_,
               "flag":null,
               "isSave":true
            });
            this._isSelSave = false;
            this._isSave = false;
         }
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(CruiseProxy.NAME))
         {
            facade.registerProxy(new CruiseProxy());
         }
         facade.registerCommand(NoticeConst.CS_GET_CRUISEINFO,CruiseCommand);
         facade.registerCommand(NoticeConst.CS_ARRIVE_NODE_CRUISE,CruiseCommand);
         facade.registerCommand(NoticeConst.CS_CHOOSE_DIRECTION_CRUISE,CruiseCommand);
         facade.registerCommand(NoticeConst.CS_THROW_DICE_CRUISE,CruiseCommand);
         facade.registerCommand(NoticeConst.CS_ANSWER_CRUISE,CruiseCommand);
         facade.registerCommand(NoticeConst.CS_SELECT_POINT_CRUISE,CruiseCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GET_CRUISEINFO);
         facade.removeCommand(NoticeConst.CS_ARRIVE_NODE_CRUISE);
         facade.removeCommand(NoticeConst.CS_CHOOSE_DIRECTION_CRUISE);
         facade.removeCommand(NoticeConst.CS_THROW_DICE_CRUISE);
         facade.removeCommand(NoticeConst.CS_ANSWER_CRUISE);
         facade.removeCommand(NoticeConst.CS_SELECT_POINT_CRUISE);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:CruiseProxy = facade.retrieveProxy(CruiseProxy.NAME) as CruiseProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_GET_CRUISEINFO:
               this._cruiseScene.cruiseUI.setSceneData(_loc2_.curMapNode,_loc2_.surStep,_loc2_.curFortuitousType,_loc2_.curFortuitousId,_loc2_.totalStep);
               this._cruiseScene.cruiseUI.updateResouceItem(_loc2_.signStone,_loc2_.recoverStone);
               this._cruiseScene.cruiseUI.updateThrowUI(_loc2_.surFreeTimes,_loc2_.surGoldTimes);
               break;
            case NoticeConst.SC_CHOOSE_DIRECTION_CRUISE:
               this._cruiseScene.cruiseUI.playWheel(_loc3_.preNode,_loc3_.moveNode,_loc3_.chooseNode);
               this._cruiseScene.cruiseUI.updateResouceItem(_loc2_.signStone,_loc2_.recoverStone);
               this.saveHandler(_loc3_.preNode,_loc3_.chooseNode);
               break;
            case NoticeConst.SC_THROW_DICE_CRUISE:
               this._cruiseScene.cruiseUI.updateThrow(_loc2_.signStone,_loc2_.recoverStone,_loc3_.diceNum,_loc2_.surFreeTimes,_loc2_.surGoldTimes,_loc3_.moveNodeArr,_loc3_.isPlay);
               break;
            case NoticeConst.SC_ANSWER_CRUISE:
               this._cruiseScene.cruiseUI.updateResouceItem(_loc2_.signStone,_loc2_.recoverStone);
               this._cruiseScene.cruiseUI.answerQuestion(_loc3_ as Array);
               break;
            case NoticeConst.STAGE_RESIZE:
               this._cruiseScene.cruiseUI.stageResize();
               break;
            case NoticeConst.SC_GEM_PRINT:
               _loc2_.signStone = int(_loc3_);
               this._cruiseScene.cruiseUI.updateResouceItem(_loc3_ as int);
               break;
            case CruiseManager.IS_SEL_SAVE:
               this._isSave = true;
               this._isSelSave = _loc3_ as Boolean;
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_CRUISEINFO,NoticeConst.SC_CHOOSE_DIRECTION_CRUISE,NoticeConst.SC_ARRIVE_NODE_CRUISE,NoticeConst.SC_THROW_DICE_CRUISE,NoticeConst.SC_ANSWER_CRUISE,NoticeConst.STAGE_RESIZE,NoticeConst.SC_GEM_PRINT,CruiseManager.IS_SEL_SAVE];
      }
   }
}

