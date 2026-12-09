package activity.command
{
   import activity.manager.ActivityConfigs;
   import activity.proxy.ActivityCommonProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ActivityCommonCommand extends SimpleCommand
   {
      
      public function ActivityCommonCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Boolean = false;
         var _loc7_:int = 0;
         if(!facade.hasProxy(ActivityCommonProxy.NAME))
         {
            facade.registerProxy(new ActivityCommonProxy());
         }
         var _loc2_:ActivityCommonProxy = facade.retrieveProxy(ActivityCommonProxy.NAME) as ActivityCommonProxy;
         _loc3_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_CANRECIEVE_SHIP:
               _loc2_.getPrizePerDayInfo(String(param1.getBody()));
               break;
            case NoticeConst.CS_RECIEVE_CARDSHIP:
               _loc2_.getPrizePerDay(ActivityConfigs.CARD_SHOP);
               break;
            case NoticeConst.CS_OPEN_BLACK_SHOPVIP:
               _loc4_ = int(_loc3_.cost);
               _loc5_ = int(_loc3_.type);
               _loc2_.openBlackVip(_loc4_,_loc5_);
               break;
            case NoticeConst.CS_SET_BLACKSHOP_MC_SHOW:
               _loc6_ = Boolean(_loc3_.isOpen);
               if(_loc6_)
               {
                  _loc7_ = 1;
               }
               else
               {
                  _loc7_ = 0;
               }
               _loc2_.setBlackShopMC(_loc7_);
               break;
            case NoticeConst.CS_BLACKSHOP_ACITIVYT_OPEN:
               _loc2_.getBlackShopInfo();
               break;
            case NoticeConst.CS_GET_WORLDFIGHT_SIGNUP_ADANCE:
               _loc2_.getSignUpAdanceData();
               break;
            case NoticeConst.CS_GET_WORLDFIGHT_SIGNUP_NORMAL:
               _loc2_.getSignUpNormalData();
               break;
            case NoticeConst.CS_WORLDFIGHT_GETSELECT_INFO:
               _loc2_.getPeakFightUserAuditionsData();
               break;
            case NoticeConst.CS_WORLDFIGHT_GETUSER_PEAKINFO:
               _loc2_.getPeakFightUserInfo();
               break;
            case NoticeConst.CS_WORLDFIGHT_UPDATE_SIGNUPINFO:
               _loc2_.updatePeakFightBattleIbfo();
               break;
            case NoticeConst.CS_GUILD_DEFEND_INIT:
               _loc2_.getGuildDefendInfo(_loc3_);
               break;
            case NoticeConst.CS_SET_GUILD_DEFEND_AUTO:
               _loc2_.setGuildDefendAutoJoin(_loc3_);
         }
      }
   }
}

