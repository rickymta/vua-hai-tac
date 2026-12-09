package treasure.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import treasure.proxy.TreasureProxy;
   
   public class TreasureShipCommand extends SimpleCommand
   {
      
      public function TreasureShipCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc2_:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_TREASURESHIP:
               _loc2_.findGem(param1.getBody());
               break;
            case NoticeConst.CS_TREASURESTOPSHIP:
               _loc2_.stopGem();
               break;
            case NoticeConst.CS_TREASURE_SHIP_INFO:
               _loc2_.getShipInfo();
               break;
            case NoticeConst.BUY_BLACKBOAT:
               _loc3_ = param1.getBody();
               _loc2_.buyBlackBoat(int(_loc3_));
         }
      }
   }
}

