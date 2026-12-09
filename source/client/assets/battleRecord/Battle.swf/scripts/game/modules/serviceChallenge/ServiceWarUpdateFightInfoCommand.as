package game.modules.serviceChallenge
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class ServiceWarUpdateFightInfoCommand extends SimpleCommand
   {
      
      public function ServiceWarUpdateFightInfoCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ServiceWarUpdateFightInfoProxy = null;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         _loc2_ = facade.retrieveProxy(ServiceWarUpdateFightInfoProxy.NAME) as ServiceWarUpdateFightInfoProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_GUILDSERVICEWAR_UPDATEUSERFIGHTINFO:
               if(!MainData.getInstance().guildChallengeData.isSigned)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ServiceChallenge.26"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               _loc3_ = int(_loc2_.guildWarDistanceFromStartTime()[1]);
               _loc4_ = _loc2_.guildWarCurTimeCanUpdateFightInfo(_loc3_);
               if(_loc4_[0] == 0)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("ServiceChallenge.27"),_loc3_ / 60),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(_loc4_[0] == -1)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("guildService.37"),_loc4_[1] / 60),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               _loc2_.guildWarUpdateUserInfo();
               break;
            case NoticeConst.CS_SERVICECHALLENGE_UPDATEUSERFIGHTINFO:
               _loc5_ = _loc2_.leftTime();
               if(_loc5_ > 0)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("ServiceChallenge.28"),_loc5_),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(!MainData.getInstance().serviceChallengeData.isSigned)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ServiceChallenge.26"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               _loc3_ = int(_loc2_.distanceFromStartTime()[1]);
               _loc4_ = _loc2_.curTimeCanUpdateFightInfo(_loc3_);
               if(_loc4_[0] == 0)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("ServiceChallenge.27"),_loc3_ / 60),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(_loc4_[0] == -1)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("ServiceChallenge.71"),_loc4_[1] / 60),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               _loc2_.updateUserInfo();
               break;
            case NoticeConst.CS_GUILDSERVICEWAR_BUYMAXWINTIMES:
               _loc2_.buyMaxWinTimes();
         }
      }
   }
}

