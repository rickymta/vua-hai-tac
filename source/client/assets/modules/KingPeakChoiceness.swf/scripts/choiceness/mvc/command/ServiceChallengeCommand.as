package choiceness.mvc.command
{
   import choiceness.mvc.proxy.ServiceChallengeProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServiceChallengeCommand extends SimpleCommand
   {
      
      public function ServiceChallengeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         _loc3_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_KINGPEAK_CHOICENESS_CHEER:
               _loc2_.cheer(_loc3_.curArea,_loc3_.uid,_loc3_.rank,_loc3_.round,_loc3_.server_id,_loc3_.selectID,_loc3_.battleID);
               break;
            case NoticeConst.CS_KINGPEAK_CHOICENESS_LEAVE:
               _loc2_.leaveChallenge();
               break;
            case NoticeConst.CS_KINGPEAK_CHOICENESS_GETFIGHTRSULT:
               _loc2_.getFightResult(_loc3_.curArea);
               if(_loc3_.curArea >= 5)
               {
                  _loc2_.getMyCheerData();
               }
               break;
            case NoticeConst.CS_KINGPEAK_CHOICENESS_ENTER:
               _loc2_.getUserInfo();
               sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_ENTER);
               break;
            case NoticeConst.CS_KINGPEAK_CHOICENESS_GET_MYCHEERS:
               _loc2_.getMyCheersInfo();
               break;
            case NoticeConst.CS_KINGPEAK_CHOICENESS_MYFIGHTINFO:
               _loc2_.getMyFightInfo();
               _loc2_.getselectInfo();
               break;
            case NoticeConst.CS_KINGPEAK_CHOICENESS_CLEARCD:
               _loc2_.clearCD();
               break;
            case NoticeConst.CS_KINGPEAK_CHOICENESS_UPDATEUSERFIGHTINFO:
               _loc2_.updateInfo();
               break;
            case NoticeConst.CS_KINGPEAK_CHOICENESS_GETGIFT:
               _loc4_ = _loc3_[0];
               _loc5_ = int(_loc3_[1]);
               _loc6_ = int(_loc3_[2]);
               _loc7_ = int(_loc3_[3]);
               _loc8_ = int(_loc3_[4]);
               _loc2_.sendPopularGift(_loc4_,_loc5_,_loc6_,_loc7_,_loc8_);
               break;
            case NoticeConst.CS_KINGPEAK_CHOICENESS_SEEGIFT:
               _loc2_.seeGift(_loc3_.Pid,_loc3_.Sid);
         }
      }
   }
}

