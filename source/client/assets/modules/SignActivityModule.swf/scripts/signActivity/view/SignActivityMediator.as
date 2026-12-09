package signActivity.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import signActivity.commands.SignActivityCommand;
   import signActivity.control.SignActivityDataProxy;
   import util.Globalization;
   
   public class SignActivityMediator extends PirateMediator
   {
      
      public static const NAME:String = "signActivity.view.SignActivityMediator";
      
      public function SignActivityMediator(param1:Object = null)
      {
         super(NAME,param1);
         SignActivityWin(param1).btn_receive.addEventListener(MouseEvent.CLICK,this.recievePrizeHandler);
         SignActivityWin(param1).showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_SIGNACTIVITY_GETSIGNDATA);
      }
      
      private function recievePrizeHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = SignActivityWin(viewComponent).selectIndex;
         var _loc3_:XML = XmlManager.getXml("festival_reward").children()[0];
         var _loc4_:int = int(_loc3_.attribute("prize_" + _loc2_));
         var _loc5_:int = int(OnLineRewardManager.getRewardItemNum(_loc4_));
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < _loc5_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.14"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_RECEIVE_SIGNACTIVITY_GIFT,_loc2_);
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new SignActivityDataProxy());
         AppFacade.instance.registerMultiCommand(SignActivityCommand,NoticeConst.CS_SIGNACTIVITY_GETSIGNDATA,NoticeConst.CS_RECEIVE_SIGNACTIVITY_GIFT);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(SignActivityDataProxy.NAME);
         AppFacade(facade).removeMultiCommand(NoticeConst.CS_SIGNACTIVITY_GETSIGNDATA,NoticeConst.CS_RECEIVE_SIGNACTIVITY_GIFT);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:SignActivityDataProxy = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_SIGNACTIVITY_GETSIGNDATA:
               _loc2_ = facade.retrieveProxy(SignActivityDataProxy.NAME) as SignActivityDataProxy;
               SignActivityWin(viewComponent).setData(_loc2_.getRecieveInfo(),_loc2_.getLoginDay());
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SIGNACTIVITY_GETSIGNDATA];
      }
   }
}

