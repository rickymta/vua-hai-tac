package strengthen.mvc.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import strengthen.mvc.proxy.StrengthenProxy;
   
   public class TreasureStrengCommand extends SimpleCommand
   {
      
      public function TreasureStrengCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:StrengthenProxy = facade.retrieveProxy(StrengthenProxy.NAME) as StrengthenProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_TREASURE_STRENGTH_INFO:
               _loc3_.getTreasureStrengInfo();
               break;
            case NoticeConst.CS_TREASURE_STRENGTH:
               _loc3_.treasureStrengHandler(_loc2_.itemId,_loc2_.num,_loc2_.needElementNum);
               break;
            case NoticeConst.CS_TREASURE_REBORN:
               _loc3_.treasureBornHandler(_loc2_.itemId);
         }
      }
   }
}

