package underGround.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import underGround.proxy.UndergroundAuctionProxy;
   
   public class UndergroundAuctionCommand extends SimpleCommand
   {
      
      public function UndergroundAuctionCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         _loc2_ = param1.getBody();
         var _loc3_:UndergroundAuctionProxy = this.facade.retrieveProxy(UndergroundAuctionProxy.NAME) as UndergroundAuctionProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_UNDER_GROUND_AUCTION_GETINFO:
               _loc4_ = Boolean(param1.getBody());
               _loc3_.getUnderGroundInfo(_loc4_);
               break;
            case NoticeConst.CS_UNDER_GROUND_ADD_PRICE:
               _loc5_ = int(_loc2_.id);
               _loc6_ = int(_loc2_.index_id);
               _loc7_ = int(_loc2_.addGold);
               _loc3_.underGroudnAddPrice(_loc5_,_loc6_,_loc7_);
               break;
            case NoticeConst.CS_UNDER_GROUND_HISTORY_BID:
               _loc3_.getUnderGroundHistoryInfo();
               break;
            case NoticeConst.CS_UNDERGROUND_FIRSTPRICE:
               _loc8_ = int(_loc2_.id);
               _loc9_ = int(_loc2_.index_id);
               _loc10_ = int(_loc2_.addGold);
               _loc3_.startSendPrice(_loc8_,_loc9_,_loc10_);
         }
      }
   }
}

