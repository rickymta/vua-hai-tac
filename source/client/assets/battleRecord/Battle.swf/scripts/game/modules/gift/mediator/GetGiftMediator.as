package game.modules.gift.mediator
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.gift.GiftData;
   import game.manager.XmlManager;
   import game.modules.gift.GetGiftInfoWin;
   import game.modules.gift.command.ReceiveGiftCommand;
   import game.modules.gift.proxy.ReceiveGiftProxy;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class GetGiftMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.gift.mediator.GetGiftMediator";
      
      private var prizeID:int;
      
      private var giftID:int;
      
      public function GetGiftMediator(param1:Object = null)
      {
         super(NAME,param1);
         GetGiftInfoWin(param1).showHander = this.showHandler;
         GetGiftInfoWin(param1).btn_receive.addEventListener(MouseEvent.CLICK,this.receiveGiftHandler);
      }
      
      private function receiveGiftHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = MainData.getInstance().giftData.getGiftByID(this.giftID).step;
         var _loc3_:int = int(XML(XmlManager.gift[this.giftID]).attribute("prize_" + _loc2_));
         var _loc4_:int = OnLineRewardManager.getRewardItemNum(this.prizeID);
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < _loc4_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.14"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_GET_REWARD_GIFT,[this.giftID,_loc2_]);
         GetGiftInfoWin(viewComponent).close();
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GET_REWARD_GIFT,ReceiveGiftCommand);
         facade.registerProxy(new ReceiveGiftProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GET_REWARD_GIFT);
         facade.removeProxy(ReceiveGiftProxy.NAME);
      }
      
      private function showHandler(param1:Object) : void
      {
         var _loc2_:GiftData = MainData.getInstance().giftData.getGiftByID(int(param1));
         var _loc3_:int = MainData.getInstance().giftData.getGiftByID(int(param1)).step;
         var _loc4_:* = _loc2_.accumulate_time * 1000 + TimeManager.getInstance().getTime() - _loc2_.begin_time;
         var _loc5_:Number = Number(XML(XmlManager.gift[int(param1)]).attribute("phase_" + _loc3_)) * 1000;
         this.prizeID = int(XML(XmlManager.gift[int(param1)]).attribute("prize_" + _loc3_));
         this.giftID = _loc2_.id;
         var _loc6_:int = int(XmlManager.giftPrize[this.prizeID].@max_prize);
         GetGiftInfoWin(viewComponent).txt_desc.text = XmlManager.giftPrize[this.prizeID].@desc;
         GetGiftInfoWin(viewComponent).setData(_loc6_,XmlManager.giftPrize[this.prizeID],_loc4_ >= _loc5_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.FRESH_GIFT_PANEL];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.FRESH_GIFT_PANEL:
               _loc2_ = int(param1.getBody());
               if(this.giftID == _loc2_)
               {
                  _loc3_ = MainData.getInstance().giftData.getGiftByID(_loc2_).step;
                  if(int(XmlManager.gift[_loc2_].@max_step) <= _loc3_)
                  {
                     sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_GIFTINFO,ModuleParams.act_Close));
                  }
                  else
                  {
                     this.showHandler(_loc2_);
                  }
               }
               else
               {
                  this.showHandler(_loc2_);
               }
         }
      }
   }
}

