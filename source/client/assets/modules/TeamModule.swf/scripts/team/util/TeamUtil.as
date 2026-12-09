package team.util
{
   import game.data.MainData;
   import game.data.user.UserData;
   import game.modules.vassal.proxy.ConquerVassalProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.copy.CopyTeam;
   import team.proxy.TeamModel;
   import team.proxy.TeamProxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class TeamUtil
   {
      
      public function TeamUtil()
      {
         super();
      }
      
      public static function joinTeam(param1:int, param2:int = -1, param3:Boolean = false) : void
      {
         var _loc4_:TeamProxy = AppFacade.instance.retrieveProxy(TeamProxy.NAME) as TeamProxy;
         var _loc5_:TeamModel = _loc4_.findTeamById(param1);
         if(_loc5_ == null)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.81")});
            MainData.getInstance().userData.autoJoinTeamLock = false;
            AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_JOIN_END,0);
            if(param3)
            {
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Team,ModuleParams.act_Close));
            }
            return;
         }
         if(_loc5_.memberNumber >= _loc4_.getCurrentCopyTeam().maxPlayerNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.34")});
            MainData.getInstance().userData.autoJoinTeamLock = false;
            AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_JOIN_END,0);
            if(param3)
            {
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Team,ModuleParams.act_Close));
            }
            return;
         }
         if(!isCanJoinOrCreateTeamAndAlertMsg())
         {
            MainData.getInstance().userData.autoJoinTeamLock = false;
            AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_JOIN_END,0);
            if(param3)
            {
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Team,ModuleParams.act_Close));
            }
            return;
         }
         if(_loc5_.limitType == TeamConstants.LIMIT_SAME_GROUP)
         {
            if(_loc5_.groupId != MainData.getInstance().userData.group_id)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.35")});
               MainData.getInstance().userData.autoJoinTeamLock = false;
               AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_JOIN_END,0);
               if(param3)
               {
                  AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Team,ModuleParams.act_Close));
               }
               return;
            }
         }
         if(_loc5_.limitType == TeamConstants.LIMIT_SAME_GUILD)
         {
            if(_loc5_.guildId != MainData.getInstance().userData.guild_id)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.36")});
               MainData.getInstance().userData.autoJoinTeamLock = false;
               AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_JOIN_END,0);
               if(param3)
               {
                  AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Team,ModuleParams.act_Close));
               }
               return;
            }
         }
         if(param2 == -1)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_JOIN,{
               "proxy":_loc4_,
               "teamId":param1,
               "roomId":_loc4_.roomID
            });
         }
         else
         {
            if(param2 == MainData.getInstance().userData.uid)
            {
               MainData.getInstance().userData.autoJoinTeamLock = false;
               AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_DISMISS,{
                  "teamId":param1,
                  "proxy":_loc4_
               });
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_QUIT,{
                  "proxy":_loc4_,
                  "teamId":param1
               });
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_JOIN_END);
         }
      }
      
      public static function isCanJoinOrCreateTeamAndAlertMsg() : Boolean
      {
         var _loc1_:TeamProxy = AppFacade.instance.retrieveProxy(TeamProxy.NAME) as TeamProxy;
         var _loc2_:ConquerVassalProxy = ConquerVassalProxy(AppFacade.instance.retrieveProxy(ConquerVassalProxy.NAME));
         var _loc3_:UserData = MainData.getInstance().userData;
         var _loc4_:CopyTeam = _loc1_.getCurrentCopyTeam();
         var _loc5_:int = int(_loc4_.numLimitType);
         if(_loc3_.cur_execution < _loc4_.consumeAction && _loc5_ != 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.37")});
            return false;
         }
         var _loc6_:Number = (TimeManager.getInstance().getTime() / 1000 >> 0) - _loc3_.fight_cdtime;
         if(_loc6_ < 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.38")});
            return false;
         }
         return true;
      }
   }
}

