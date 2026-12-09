package modules.activeStatistics.command
{
   import game.mvc.NoticeConst;
   import modules.activeStatistics.proxy.ActiveStatisticsProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ActiveStatisticsCommand extends SimpleCommand
   {
      
      public function ActiveStatisticsCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ActiveStatisticsProxy = this.facade.retrieveProxy(ActiveStatisticsProxy.NAME) as ActiveStatisticsProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_ACTIVE_FETCHPRIZE:
               _loc2_.fetchPrize();
               break;
            case NoticeConst.CS_ACTIVE_GETACTIVEINFO:
               _loc2_.getActiveInfo();
         }
      }
   }
}

