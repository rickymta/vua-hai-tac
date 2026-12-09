package user.mediator.achievement
{
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mmo.ui.event.TreeEvent;
   import org.puremvc.as3.interfaces.INotification;
   import user.commands.achievement.CmdAchieveGetEnemiesDefeatNum;
   import user.commands.achievement.CmdDelShowAchievements;
   import user.commands.achievement.CmdGetAchievementsByIDs;
   import user.commands.achievement.CmdGetAchievementsPointsByType;
   import user.commands.achievement.CmdGetLatestAchievements;
   import user.commands.achievement.CmdGetShowAchievements;
   import user.commands.achievement.CmdSetShowAchievements;
   import user.proxy.achievement.AchievementProxy;
   import user.view.achievement.AchievementMain;
   
   public class AchievementMediator extends PirateMediator
   {
      
      public static const NAME:String = "AchievementMediator";
      
      private var _vc:AchievementMain = null;
      
      public function AchievementMediator(param1:AchievementMain)
      {
         super(NAME,param1);
         this._vc = param1;
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new AchievementProxy());
         facade.registerCommand(NoticeConst.CS_GET_SHOW_ACHIEVEMENTS,CmdGetShowAchievements);
         facade.registerCommand(NoticeConst.CS_GET_ACHIEVEMENTS_BY_IDS,CmdGetAchievementsByIDs);
         facade.registerCommand(NoticeConst.CS_GET_LATEST_ACHIEVEMENTS,CmdGetLatestAchievements);
         facade.registerCommand(NoticeConst.CS_GET_ACHIEVEMENTS_POINTS_BY_TYPE,CmdGetAchievementsPointsByType);
         facade.registerCommand(NoticeConst.CS_SET_SHOW_ACHIEVEMENTS,CmdSetShowAchievements);
         facade.registerCommand(NoticeConst.CS_DEL_SHOW_ACHIEVEMENTS,CmdDelShowAchievements);
         facade.registerCommand(NoticeConst.CS_ACHIEVE_GET_ENEMIESDEFEATNUM,CmdAchieveGetEnemiesDefeatNum);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_SHOW_ACHIEVEMENTS,NoticeConst.SC_GET_ACHIEVEMENTS_BY_IDS,NoticeConst.SC_GET_LATEST_ACHIEVEMENTS,NoticeConst.SC_GET_ACHIEVEMENTS_POINTS_BY_TYPE,NoticeConst.SC_SET_SHOW_ACHIEVEMENTS,NoticeConst.SC_DEL_SHOW_ACHIEVEMENTS,NoticeConst.SC_ACHIEVE_GET_ENEMIESDEFEATNUM];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         var _loc2_:AchievementProxy = facade.retrieveProxy(AchievementProxy.NAME) as AchievementProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_SET_SHOW_ACHIEVEMENTS:
               this._vc.sendCmdCheckBox.isCheck = true;
               break;
            case NoticeConst.SC_DEL_SHOW_ACHIEVEMENTS:
               _loc3_ = param1.getBody() as Boolean;
               if(_loc3_)
               {
                  this._vc.setShowAchievement(_loc2_.showAchievementIDs);
               }
               else
               {
                  this._vc.sendCmdCheckBox.isCheck = false;
               }
               break;
            case NoticeConst.SC_GET_SHOW_ACHIEVEMENTS:
               this._vc.setShowAchievement(_loc2_.showAchievementIDs);
               break;
            case NoticeConst.SC_GET_LATEST_ACHIEVEMENTS:
               this._vc.setRecentlyAchieve(_loc2_.recentlyAchievementIDs);
               break;
            case NoticeConst.SC_GET_ACHIEVEMENTS_POINTS_BY_TYPE:
               this._vc.setParentTypeScore(_loc2_.parentScoreMap);
               break;
            case NoticeConst.SC_GET_ACHIEVEMENTS_BY_IDS:
               _loc4_ = int(param1.getBody());
               if(_loc4_ == 6)
               {
                  this._vc.setHideMenu(_loc2_.modelParentTypeMap[_loc4_]);
               }
               else
               {
                  this._vc.setSubTypeProgresses(_loc2_.modelParentTypeMap[_loc4_]);
               }
               break;
            case NoticeConst.SC_ACHIEVE_GET_ENEMIESDEFEATNUM:
               this._vc.ui.tree.dispatchEvent(new TreeEvent(TreeEvent.TreeGpBtn_Click,this._vc.ui.tree.allGpNode));
               break;
            default:
               throw new Error("错误的消息名称!");
         }
      }
   }
}

