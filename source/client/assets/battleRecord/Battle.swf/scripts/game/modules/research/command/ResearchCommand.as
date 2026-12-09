package game.modules.research.command
{
   import game.modules.research.proxy.ResearchProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ResearchCommand extends SimpleCommand
   {
      
      public function ResearchCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Array = null;
         var _loc2_:ResearchProxy = this.facade.retrieveProxy(ResearchProxy.NAME) as ResearchProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_SCITECH_CLEARCDTIMEBYGOLD:
               _loc2_.clearCdTime();
               break;
            case NoticeConst.CS_SCITECH_GETALLSCITECHLV:
               _loc2_.getAllSciTech();
               break;
            case NoticeConst.CS_SCITECH_GETCDENDTIME:
               _loc2_.getCdEndTime();
               break;
            case NoticeConst.CS_SCITECH_PLUSSCITECHLV:
               _loc3_ = param1.getBody() as Array;
               _loc2_.plusSciTechLv(_loc3_[0],_loc3_[1]);
               break;
            case NoticeConst.CS_SCITECH_OPENCREDITMODE:
               _loc2_.openCreditMode();
         }
      }
   }
}

