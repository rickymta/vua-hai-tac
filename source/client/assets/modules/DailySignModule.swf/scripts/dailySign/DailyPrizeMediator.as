package dailySign
{
   import dailySign.command.DaySignCommand;
   import dailySign.command.SignCommand;
   import dailySign.proxy.SignProxy;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.events.BaseEvent;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class DailyPrizeMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.dailySign.DailyPrizeMediator";
      
      public function DailyPrizeMediator(param1:Object = null)
      {
         super(NAME,param1);
         DailySignWin(param1).showHander = this.showHandler;
         DailySignWin(param1).addEventListener(DailyPrizeSlot.EVENT_SIGN,this.signHandler);
         DailySignWin(param1).addEventListener(DailySignWin.SIGN_DAY,this.signOnClick);
         DailySignWin(param1).addEventListener(DailySignWin.PLUS_SIGN,this.plusSignOnClick);
         DailySignWin(param1).addEventListener(DailySignWin.PRIZE_BOX_REWARD,this.gainReward);
         DailySignWin(param1).btn_up.addEventListener(MouseEvent.CLICK,this.upgradeHandler);
      }
      
      private function gainReward(param1:BaseEvent) : void
      {
         var _loc2_:int = int(OnLineRewardManager.getRewardItemNum(int(param1.data[2])));
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < _loc2_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.14"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_SIGN_REWARD,[param1.data[0],param1.data[1]]);
      }
      
      private function plusSignOnClick(param1:BaseEvent) : void
      {
         sendNotification(NoticeConst.CS_PLUS_SIGN,param1.data);
      }
      
      private function signOnClick(param1:Event) : void
      {
         sendNotification(NoticeConst.CS_SIGN_DAY);
      }
      
      private function upgradeHandler(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         if(MainData.getInstance().signData.canSign)
         {
            PopUpCenter.alertWin(Globalization.getString("sign.23"),null,null,true);
            return;
         }
         PopUpCenter.confirmWin(Globalization.getString("sign.22"),function confirmHandler():void
         {
            sendNotification(NoticeConst.CS_SIGN_UPGRADE);
         },null,0,true);
      }
      
      private function signHandler(param1:Event) : void
      {
         var _loc2_:int = MainData.getInstance().signData.step + 1;
         var _loc3_:int = MainData.getInstance().signData.id - 1;
         var _loc4_:int = int(XmlManager.signXML.children()[_loc3_].attribute("day_" + _loc2_));
         var _loc5_:int = int(OnLineRewardManager.getRewardItemNum(_loc4_));
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < _loc5_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.14"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.SIGN_DAILY_SIGN,MainData.getInstance().signData.step + 1);
      }
      
      private function showHandler(param1:Object) : void
      {
         DailySignWin(viewComponent).setData(MainData.getInstance().signData,MainData.getInstance().groupData.roleModle.level);
         DailySignWin(viewComponent).setTabVisible(1,MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step39));
         MainData.getInstance().signData.bindSetter("canSign",this.sign_timeChangeHandler);
         sendNotification(NoticeConst.CS_SIGN_PANEL_INIT);
      }
      
      private function sign_timeChangeHandler(param1:Object) : void
      {
         DailySignWin(viewComponent).setData(MainData.getInstance().signData,MainData.getInstance().groupData.roleModle.level);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_SIGN_UPGRADE:
               this.sign_timeChangeHandler(null);
               break;
            case NoticeConst.SC_SIGN_PANEL_INIT:
               DailySignWin(viewComponent).initWindow(_loc2_);
               break;
            case NoticeConst.SC_SIGN_DAY:
               DailySignWin(viewComponent).updateData(_loc2_);
               break;
            case NoticeConst.SC_SIGN_REWARD:
               DailySignWin(viewComponent).updateBox(_loc2_);
               break;
            case NoticeConst.SC_PLUS_SIGN:
               DailySignWin(viewComponent).updateData(_loc2_,true);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SIGN_UPGRADE,NoticeConst.SC_SIGN_PANEL_INIT,NoticeConst.SC_SIGN_DAY,NoticeConst.SC_SIGN_REWARD,NoticeConst.SC_PLUS_SIGN];
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(SignCommand,NoticeConst.SIGN_DAILY_SIGN,NoticeConst.CS_SIGN_UPGRADE);
         AppFacade.instance.registerMultiCommand(DaySignCommand,NoticeConst.CS_SIGN_PANEL_INIT,NoticeConst.CS_SIGN_DAY,NoticeConst.CS_SIGN_REWARD,NoticeConst.CS_PLUS_SIGN);
         facade.registerProxy(new SignProxy());
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.SIGN_DAILY_SIGN,NoticeConst.CS_SIGN_UPGRADE);
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_SIGN_PANEL_INIT,NoticeConst.CS_SIGN_DAY,NoticeConst.CS_PLUS_SIGN,NoticeConst.CS_SIGN_REWARD);
         facade.removeProxy(SignProxy.NAME);
         MainData.getInstance().signData.unBindSetter("canSign",this.sign_timeChangeHandler);
      }
   }
}

