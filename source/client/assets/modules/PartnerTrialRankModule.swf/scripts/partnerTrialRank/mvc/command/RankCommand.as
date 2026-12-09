package partnerTrialRank.mvc.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import partnerTrialRank.mvc.proxy.NetProxy;
   
   public class RankCommand extends SimpleCommand
   {
      
      public function RankCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_PARTNERTRIAL_GET_RANKINFO:
               this.getPartnerTrialRankInfo();
         }
      }
      
      private function getPartnerTrialRankInfo() : void
      {
         var _loc1_:NetProxy = facade.retrieveProxy(NetProxy.NAME) as NetProxy;
         _loc1_.getPartnerTrialRankInfo();
      }
   }
}

