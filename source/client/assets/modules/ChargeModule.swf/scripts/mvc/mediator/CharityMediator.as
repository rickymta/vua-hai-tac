package mvc.mediator
{
   import flash.events.DataEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.modules.mainUI.mediator.BottomCapabilityMediator;
   import game.mvc.NoticeConst;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.font.TextFormatLib;
   import mvc.command.ReceivePayRewardCommand;
   import mvc.proxy.PayRewardProxy;
   import mvc.view.ChargeCharityWin;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class CharityMediator extends PirateMediator
   {
      
      public static const NAME:String = "mvc.mediator.CharityMediator";
      
      public function CharityMediator(param1:Object = null)
      {
         super(NAME,param1);
         ChargeCharityWin(param1).showHander = this.showHandler;
         ChargeCharityWin(param1).addEventListener(DataEvent.DATA,this.recievePackHandler);
      }
      
      private function recievePackHandler(param1:DataEvent) : void
      {
         var _loc2_:int = int(param1.data);
         var _loc3_:XML = XmlManager.getXml("charging_reward").children()[0];
         var _loc4_:int = int(_loc3_.attribute("prize_" + _loc2_));
         var _loc5_:int = int(OnLineRewardManager.getRewardItemNum(_loc4_));
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < _loc5_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.14"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_GIFT_RECEIVEVIPPRIZE,param1.data);
      }
      
      private function showHandler(param1:Object) : void
      {
         MainData.getInstance().userData.bindSetter("charge_gold",this.checkOver);
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver(param1:Object = null) : void
      {
         MainData.getInstance().charityData.gold_record = MainData.getInstance().userData.charge_gold;
         ChargeCharityWin(viewComponent).setData(MainData.getInstance().charityData);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:BottomCapabilityMediator = null;
         var _loc8_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.SC_GIFT_RECEIVEVIPPRIZE:
               _loc2_ = param1.getBody() as Array;
               ChargeCharityWin(viewComponent).updateGiftPackState(int(_loc2_[0]));
               ChargeCharityWin(viewComponent).recievedAllPack(MainData.getInstance().charityData.prize_id);
               _loc3_ = ChargeCharityWin(viewComponent).prizeBox.x + 72;
               _loc4_ = ChargeCharityWin(viewComponent).prizeBox.y + 87;
               _loc5_ = _loc2_[1];
               _loc6_ = int(_loc5_.length);
               _loc8_ = 0;
               while(_loc8_ < _loc6_)
               {
                  _loc5_[_loc8_].point = ChargeCharityWin(viewComponent).localToGlobal(new Point(_loc3_ + 70 * _loc8_,_loc4_));
                  _loc8_++;
               }
               _loc7_ = BottomCapabilityMediator(facade.retrieveMediator(BottomCapabilityMediator.NAME));
               sendNotification(NoticeConst.ITEM_EFFECT_CHIP,{
                  "bagPoint":_loc7_.getBagPoint(),
                  "itemInfo":_loc5_
               });
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GIFT_RECEIVEVIPPRIZE];
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().charityData];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GIFT_RECEIVEVIPPRIZE,ReceivePayRewardCommand);
         facade.registerProxy(new PayRewardProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GIFT_RECEIVEVIPPRIZE);
         facade.retrieveProxy(PayRewardProxy.NAME);
         MainData.getInstance().userData.unBindSetter("charge_gold",this.checkOver);
      }
   }
}

