package ChallengeGuild.command
{
   import ChallengeGuild.proxy.ChallengeGuildGainsProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ChallengeGuildGainsCommand extends SimpleCommand
   {
      
      public function ChallengeGuildGainsCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ChallengeGuildGainsProxy = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         _loc2_ = facade.retrieveProxy(ChallengeGuildGainsProxy.NAME) as ChallengeGuildGainsProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_CHALLENGEWORSHIPMYGAINS:
               _loc2_.getGainsInfo();
               break;
            case NoticeConst.CS_GET_GUILDSERVICEWAR_GETRECORD:
               _loc3_ = param1.getBody();
               _loc4_ = _loc2_.getRecordByID(_loc3_.replay,_loc3_.type);
               if(_loc4_)
               {
                  sendNotification(NoticeConst.SC_GET_GUILDSERVICEWAR_GETRECORD,_loc4_);
               }
               else
               {
                  _loc2_.getRecord(_loc3_.replay,_loc3_.type);
               }
         }
      }
   }
}

