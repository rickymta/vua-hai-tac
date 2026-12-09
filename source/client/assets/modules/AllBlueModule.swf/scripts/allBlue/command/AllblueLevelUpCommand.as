package allBlue.command
{
   import allBlue.proxy.AllblueLevelUpProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class AllblueLevelUpCommand extends SimpleCommand
   {
      
      public function AllblueLevelUpCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:AllblueLevelUpProxy = facade.retrieveProxy(AllblueLevelUpProxy.NAME) as AllblueLevelUpProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_GET_ALLBLUE_LEVELINFO:
               _loc2_.getLevelInfo();
               break;
            case NoticeConst.CS_ALLBLUE_DONATE_GOLD:
               _loc2_.donateByGold(int(_loc3_));
               break;
            case NoticeConst.CS_ALLBLUE_DONATE_ITEM:
               _loc2_.donateByItem(_loc3_ as Array);
               break;
            case NoticeConst.CS_ALLBLUE_FISHING_GAME:
               _loc2_.upgradeCatchFish(int(_loc3_));
               break;
            case NoticeConst.CS_ALLBLUE_DONATE_ITEM_BUY:
               _loc2_.donateBuyItemTimes(int(_loc3_));
         }
      }
   }
}

