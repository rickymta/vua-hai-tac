package ServiceChallengeGuildWorship.command
{
   import ServiceChallengeGuildWorship.proxy.CrossServiceChallengeGuildWorshipProxy;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class CrossGuildWorshipTreatCommand extends SimpleCommand
   {
      
      public function CrossGuildWorshipTreatCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:XML = null;
         var _loc2_:CrossServiceChallengeGuildWorshipProxy = facade.retrieveProxy(CrossServiceChallengeGuildWorshipProxy.NAME) as CrossServiceChallengeGuildWorshipProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_CROSSTEAM_WORSHIPADDFEEL:
               _loc2_.wordshipFeel();
               break;
            case NoticeConst.CS_CROSSTEAM_WORSHIPGUESTS:
               _loc3_ = param1.getBody();
               _loc4_ = int(_loc3_.type);
               _loc5_ = XmlManager.worship.children()[_loc4_ - 1];
               if(_loc5_.@costBellyBase.toString() != "" && int(_loc5_.@costBellyBase.toString()) != 0)
               {
                  if(MainData.getInstance().userData.belly_num >= _loc5_.@costBellyBase)
                  {
                     _loc2_.worshipGuest(_loc3_);
                     return;
                  }
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ChallageGuildMatch.25"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(_loc5_.@costGold.toString() != "" && int(_loc5_.@costGold.toString()) != 0)
               {
                  if(MainData.getInstance().userData.gold_num >= _loc5_.@costGold)
                  {
                     _loc2_.worshipGuest(_loc3_);
                     return;
                  }
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ChallageGuildMatch.26"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               break;
            default:
               throw new Error("don\'t find [" + param1.getName() + "] function");
         }
      }
   }
}

