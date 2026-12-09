package copyHookOn.mediator
{
   import copyHookOn.command.CopyOnHookCommand;
   import copyHookOn.event.SettlementEvent;
   import copyHookOn.view.AttackingWindow;
   import flash.events.Event;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.modules.onhook.proxy.CopyOnHookProxy;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.event.WindowEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class AttackMediator extends PirateMediator
   {
      
      public static const NAME:String = "AttackMediator";
      
      private var _attackingWindow:AttackingWindow;
      
      private var _enterType:Boolean = false;
      
      private var _selAttackNum:int;
      
      private var _selArmyId:int;
      
      private var _selCopyId:int;
      
      private var _offLineTimes:int = 0;
      
      public function AttackMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._attackingWindow = param1 as AttackingWindow;
         this._attackingWindow.showHander = this.showHandler;
         this._attackingWindow.addEventListener(SettlementEvent.SETTLEMENT_ATTACK,this.attackingHandler);
         this._attackingWindow.addEventListener(SettlementEvent.IMMEDIATELY_DONE,this.immediatelyHandler);
         this._attackingWindow.addEventListener(SettlementEvent.ONCE_DONE,this.onceDoneHandler);
         this._attackingWindow.addEventListener(SettlementEvent.CANCEL_HOOKON,this.cancelHookOnHandler);
         this._attackingWindow.addEventListener(SettlementEvent.DONE_AUTO,this.doneAutoHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         this._selArmyId = int(param1[0]);
         this._selAttackNum = int(param1[1]);
         this._enterType = Boolean(param1[2]);
         this._selCopyId = int(param1[3]);
         this._offLineTimes = int(param1[4]);
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         this.setAttackInfo();
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData,MainData.getInstance().groupData,MainData.getInstance().ownFormationsData,MainData.getInstance().closeGoldNoticeData];
      }
      
      private function setAttackInfo() : void
      {
         var _loc1_:CopyOnHookProxy = facade.retrieveProxy(CopyOnHookProxy.NAME) as CopyOnHookProxy;
         this._attackingWindow.setArmyInfo(_loc1_.setAttackAimData(this._selArmyId));
         this._attackingWindow.setAttackStatus(_loc1_.setAttackData(this._selAttackNum,this._enterType),this._enterType);
      }
      
      private function attackingHandler(param1:SettlementEvent) : void
      {
         sendNotification(NoticeConst.CS_UPDATE_ATTACK_INFO);
      }
      
      private function immediatelyHandler(param1:SettlementEvent) : void
      {
         var needGold:Number = 0;
         var userGold:Number = 0;
         var check:Function = null;
         var event:SettlementEvent = param1;
         check = function():void
         {
            if(userGold >= needGold)
            {
               sendNotification(NoticeConst.CS_END_ATTACK_BYGOLD);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("copyOnHook.41"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         };
         var proxy:CopyOnHookProxy = facade.retrieveProxy(CopyOnHookProxy.NAME) as CopyOnHookProxy;
         needGold = int(proxy.immeDoneNeedGold());
         userGold = Number(MainData.getInstance().userData.gold_num);
         var tipsText:String = proxy.isableNumFull ? StringUtil.substitute(Globalization.getString("copyOnHook.40"),needGold) : StringUtil.substitute(Globalization.getString("copyOnHook.42"),needGold);
         if(proxy.isableNumFull)
         {
            if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_HookOn_FinishNow))
            {
               check();
            }
            else
            {
               PopUpCenter.confirmWin(tipsText,check,null,0,true);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copyOnHook.45"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function onceDoneHandler(param1:SettlementEvent) : void
      {
         var needGold:Number = 0;
         var userGold:Number = 0;
         var check:Function = null;
         var event:SettlementEvent = param1;
         check = function():void
         {
            if(userGold >= needGold)
            {
               sendNotification(NoticeConst.CS_ONCE_ATTACK_BYGOLD);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("copyOnHook.44"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         };
         var proxy:CopyOnHookProxy = facade.retrieveProxy(CopyOnHookProxy.NAME) as CopyOnHookProxy;
         needGold = int(CopyOnHookProxy.PER_GOLD_IMMEDIATELY);
         userGold = Number(MainData.getInstance().userData.gold_num);
         if(proxy.isableNumPer)
         {
            if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_HookOn_Once))
            {
               check();
            }
            else
            {
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("copyOnHook.43"),needGold),check,null,0,true);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copyOnHook.45"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function cancelHookOnHandler(param1:SettlementEvent) : void
      {
         var event:SettlementEvent = param1;
         PopUpCenter.confirmWin(Globalization.getString("copyOnHook.46"),function():void
         {
            sendNotification(NoticeConst.CS_CANCEL_ATTACK);
         },null,0,true);
      }
      
      private function doneAutoHandler(param1:SettlementEvent) : void
      {
         var _loc2_:CopyOnHookProxy = facade.retrieveProxy(CopyOnHookProxy.NAME) as CopyOnHookProxy;
      }
      
      private function updateAttackRewardInfo() : void
      {
         var _loc1_:CopyOnHookProxy = facade.retrieveProxy(CopyOnHookProxy.NAME) as CopyOnHookProxy;
         this._attackingWindow.setAttackStatus(_loc1_.setAttackData(this._selAttackNum,false),false);
      }
      
      private function doneOnHook() : void
      {
         // VHT patch: close the attacking window first. Opening the settle window used to come first, and
         // an error there (null defeatPlan) left this window open with the auto attack already over on
         // the server, so its buttons only got "fake" back and nothing could close it.
         this.closeAttackingWindow();
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.COPY_HOOKON_OVER,ModuleParams.act_Open,[1,0,this._selAttackNum]));
         if(GameScene.isOpenFullScreenScene && PopUpCenter.containsWin(ModuleName.COPY_HOOKON_OVER))
         {
            PopUpCenter.getWinByName(ModuleName.COPY_HOOKON_OVER).visible = false;
         }
      }
      
      private function closeAttackingWindow() : void
      {
         this._attackingWindow.stopTimer();
         if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
         {
            this._attackingWindow.dispatchEvent(new Event(WindowEvent.Window_Close));
         }
      }
      
      private function cancelOnHook() : void
      {
         var _loc1_:CopyOnHookProxy = facade.retrieveProxy(CopyOnHookProxy.NAME) as CopyOnHookProxy;
         this.closeAttackingWindow();
         if(_loc1_.alreadyAttackTimes > 0)
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.COPY_HOOKON_OVER,ModuleParams.act_Open,[1,0,_loc1_.alreadyAttackTimes]));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.COPY_HOOKON,ModuleParams.act_Open,{"copyId":this._selCopyId}));
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_UPDATE_ATTACK_INFO,CopyOnHookCommand);
         facade.registerCommand(NoticeConst.CS_END_ATTACK_BYGOLD,CopyOnHookCommand);
         facade.registerCommand(NoticeConst.CS_ONCE_ATTACK_BYGOLD,CopyOnHookCommand);
         facade.registerCommand(NoticeConst.CS_CANCEL_ATTACK,CopyOnHookCommand);
         facade.registerCommand(NoticeConst.CS_OFF_LINE_HOOKON,CopyOnHookCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_UPDATE_ATTACK_INFO);
         facade.removeCommand(NoticeConst.CS_END_ATTACK_BYGOLD);
         facade.removeCommand(NoticeConst.CS_ONCE_ATTACK_BYGOLD);
         facade.removeCommand(NoticeConst.CS_CANCEL_ATTACK);
         facade.removeCommand(NoticeConst.CS_OFF_LINE_HOOKON);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_SELARMY_REWARD_INFO:
               this.updateAttackRewardInfo();
               break;
            case NoticeConst.SC_END_ATTACK_BYGOLD:
               this.doneOnHook();
               break;
            case NoticeConst.SC_CANCEL_ATTACK:
               this.cancelOnHook();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SELARMY_REWARD_INFO,NoticeConst.SC_END_ATTACK_BYGOLD,NoticeConst.SC_CANCEL_ATTACK];
      }
   }
}

