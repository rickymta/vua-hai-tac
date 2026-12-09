package grow.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.modules.mainUI.command.ReceiveBattlePrizeProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import grow.commands.GrowPlaneCommand;
   import grow.commands.GrowPlaneProxy;
   import grow.view.GrowPlaneWin;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class GrowPlaneMediator extends PirateMediator
   {
      
      public static const NAME:String = "grow.mediator.GrowPlaneMediator";
      
      private var isShow:Boolean = false;
      
      public function GrowPlaneMediator(param1:Object = null)
      {
         super(NAME,param1);
         GrowPlaneWin(param1).addEventListener("recieveReward",this.recieveRewardHandler);
         GrowPlaneWin(param1).btn_active.addEventListener(MouseEvent.CLICK,this.activeHandler);
         GrowPlaneWin(param1).btn_charge.addEventListener(MouseEvent.CLICK,this.chargeHandler);
         GrowPlaneWin(param1).showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         this.isShow = true;
      }
      
      private function changeLevelHandler(param1:int) : void
      {
         if(param1 == 0 || !this.isShow)
         {
            return;
         }
         GrowPlaneWin(viewComponent).freshPageInfo();
      }
      
      private function chargeHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHARGEGOLD_QUEST);
      }
      
      private function activeHandler(param1:Event) : void
      {
         var growInfo:XML = null;
         var event:Event = param1;
         growInfo = XmlManager.getXml("growReward").children()[0];
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("growPlane.5"),int(growInfo.@buyNeedGold)),function okHandler():void
         {
            if(MainData.getInstance().userData.gold_num < int(growInfo.@buyNeedGold))
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("growPlane.6"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_GROWPLAN_ACTIVE);
         },null,1,true);
      }
      
      private function recieveRewardHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_GROWPLAN_RECIEVE,param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GROWPLAN_RECIEVE,NoticeConst.SC_GROWPLAN_ACTIVE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ReceiveBattlePrizeProxy = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_GROWPLAN_RECIEVE:
               GrowPlaneWin(viewComponent).freshRecievedInfo(int(param1.getBody()));
               break;
            case NoticeConst.SC_GROWPLAN_ACTIVE:
               _loc2_ = ReceiveBattlePrizeProxy(facade.retrieveProxy(ReceiveBattlePrizeProxy.NAME));
               GrowPlaneWin(viewComponent).freshBuyTime(_loc2_.growInfo.days);
               GrowPlaneWin(viewComponent).freshActiveState(true,_loc2_.growInfo.prized);
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GROWPLAN_RECIEVE,GrowPlaneCommand);
         facade.registerCommand(NoticeConst.CS_GROWPLAN_ACTIVE,GrowPlaneCommand);
         facade.registerProxy(new GrowPlaneProxy());
         MainData.getInstance().groupData.roleModle.bindSetter("level",this.changeLevelHandler);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GROWPLAN_RECIEVE);
         facade.removeProxy(GrowPlaneProxy.NAME);
         MainData.getInstance().groupData.roleModle.unBindSetter("level",this.changeLevelHandler);
      }
   }
}

