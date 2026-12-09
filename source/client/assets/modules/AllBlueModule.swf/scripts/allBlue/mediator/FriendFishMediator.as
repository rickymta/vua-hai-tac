package allBlue.mediator
{
   import allBlue.command.FriendListCommand;
   import allBlue.dataVo.OrderData;
   import allBlue.event.FishOrderEvent;
   import allBlue.proxy.FriendListProxy;
   import allBlue.view.mainUI.FriendFishMainUI;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class FriendFishMediator extends PirateMediator
   {
      
      public static const NAME:String = "AllBlueFriendListMediator";
      
      private var _friendMainUI:FriendFishMainUI;
      
      public function FriendFishMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._friendMainUI = param1 as FriendFishMainUI;
         this._friendMainUI.addEventListener(FishOrderEvent.ENTER_FRIEND_STEAL,this.onEnterFriendSteal);
         this._friendMainUI.addEventListener(FishOrderEvent.ENTER_FRIEND_WILL,this.onEnterFriendWill);
      }
      
      private function onEnterFriendSteal(param1:FishOrderEvent) : void
      {
         var _loc2_:int = param1.orderId;
         var _loc3_:int = param1.fishId;
         var _loc4_:FriendListProxy = facade.retrieveProxy(FriendListProxy.NAME) as FriendListProxy;
         var _loc5_:int = _loc4_.surStealTimes;
         var _loc6_:OrderData = _loc4_.friendOrderData[_loc2_];
         var _loc7_:int = _loc6_.surStealedTimes;
         var _loc8_:Boolean = _loc6_.isProtected;
         if(_loc5_ <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.10"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
            return;
         }
         if(_loc7_ <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.11"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
            return;
         }
         if(_loc8_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.12"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_ENTER_FRIEND_STEAL,{
            "fId":_loc3_,
            "orderId":_loc2_
         });
      }
      
      private function onEnterFriendWill(param1:FishOrderEvent) : void
      {
         var _loc2_:int = param1.orderId;
         var _loc3_:int = param1.fishId;
         var _loc4_:FriendListProxy = facade.retrieveProxy(FriendListProxy.NAME) as FriendListProxy;
         var _loc5_:int = _loc4_.surWillTimes;
         var _loc6_:OrderData = _loc4_.friendOrderData[_loc2_];
         var _loc7_:int = _loc6_.surWishedTimes;
         if(_loc5_ <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.13"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
            return;
         }
         if(_loc7_ <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.14"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_ENTER_FRIEND_WILL,{
            "fId":_loc3_,
            "orderId":_loc2_
         });
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new FriendListProxy());
         facade.registerCommand(NoticeConst.CS_ENTER_FRIEND_STEAL,FriendListCommand);
         facade.registerCommand(NoticeConst.CS_ENTER_FRIEND_WILL,FriendListCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(FriendListProxy.NAME);
         facade.removeCommand(NoticeConst.CS_ENTER_FRIEND_STEAL);
         facade.removeCommand(NoticeConst.CS_ENTER_FRIEND_WILL);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:int = 0;
         var _loc2_:FriendListProxy = facade.retrieveProxy(FriendListProxy.NAME) as FriendListProxy;
         var _loc3_:Array = param1.getBody() as Array;
         switch(param1.getName())
         {
            case NoticeConst.SC_ENTER_FRIEND_FISH:
               _loc4_ = int(param1.getBody());
               this._friendMainUI.setFriendOrderData(_loc4_,_loc2_.surStealTimes,_loc2_.surWillTimes,_loc2_.willedTimes,_loc2_.friendOrderData,_loc2_.isSubord);
               this._friendMainUI.setFriendFish(_loc2_.friendOrderFishIds);
               break;
            case NoticeConst.SC_ENTER_FRIEND_STEAL:
               this._friendMainUI.setFriendOrderData(int(_loc3_[1]),_loc2_.surStealTimes,_loc2_.surWillTimes,_loc2_.willedTimes,_loc2_.friendOrderData,_loc2_.isSubord);
               this._friendMainUI.stealItemToBag(int(_loc3_[0]),_loc3_[2]);
               break;
            case NoticeConst.SC_ENTER_FRIEND_WILL:
               this._friendMainUI.setFriendOrderData(int(_loc3_[1]),_loc2_.surStealTimes,_loc2_.surWillTimes,_loc2_.willedTimes,_loc2_.friendOrderData,_loc2_.isSubord);
               this._friendMainUI.setFriendFish(_loc2_.friendOrderFishIds);
               if(_loc3_[2])
               {
                  this._friendMainUI.willTips(int(_loc3_[0]));
               }
               break;
            case NoticeConst.SC_GET_STEAL_FISH:
               this._friendMainUI.setFriendOrderData(int(_loc3_[1]),_loc2_.surStealTimes,_loc2_.surWillTimes,_loc2_.willedTimes,_loc2_.friendOrderData,_loc2_.isSubord);
               this._friendMainUI.setFriendFish(_loc2_.friendOrderFishIds);
               if(_loc3_[2])
               {
                  this._friendMainUI.stealItemToBag(int(_loc3_[0]),_loc3_[3]);
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ENTER_FRIEND_FISH,NoticeConst.SC_ENTER_FRIEND_STEAL,NoticeConst.SC_ENTER_FRIEND_WILL,NoticeConst.SC_GET_STEAL_FISH];
      }
   }
}

