package wanted.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import wanted.proxy.WantedActProxy;
   
   public class WantedActCommand extends SimpleCommand
   {
      
      public function WantedActCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:WantedActProxy = facade.retrieveProxy(WantedActProxy.NAME) as WantedActProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_WANTED_ACHIVMENT:
               _loc2_.getAchivPoints();
               break;
            case NoticeConst.CS_GET_WANTED_INFO:
               _loc2_.getInfo();
               break;
            case NoticeConst.CS_WANTED_DETAIL_EXPLAIN:
               _loc2_.detailExplainInfo();
               break;
            case NoticeConst.CS_EXCHANGE_WANTED:
               _loc2_.exchangeInfo();
         }
      }
   }
}

