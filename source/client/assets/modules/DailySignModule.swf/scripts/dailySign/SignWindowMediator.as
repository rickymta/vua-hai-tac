package dailySign
{
   import dailySign.command.SignCommand;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class SignWindowMediator extends PirateMediator
   {
      
      public static const NAME:String = "SignWindowMediator";
      
      public function SignWindowMediator(param1:Object = null)
      {
         super(NAME,param1);
         SignWindow(param1).btn_up.addEventListener(MouseEvent.CLICK,this.upgradeHandler);
         SignWindow(param1).addEventListener(DailyPrizeSlot.EVENT_SIGN,this.signHandler);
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
      
      private function sign_timeChangeHandler(param1:Object) : void
      {
         SignWindow(viewComponent).setData(MainData.getInstance().signData,MainData.getInstance().groupData.roleModle.level);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_SIGN_UPGRADE:
               this.sign_timeChangeHandler(null);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SIGN_UPGRADE];
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(SignCommand,NoticeConst.SIGN_DAILY_SIGN,NoticeConst.CS_SIGN_UPGRADE);
      }
   }
}

