package game.modules.task.model
{
   import game.core.scene.GameScene;
   import game.modules.task.autoway.MapLine;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import util.Globalization;
   
   public class TeamTools
   {
      
      public function TeamTools()
      {
         super();
      }
      
      public static function isMopup() : Boolean
      {
         if(PopUpCenter.containsWin(ModuleName.module_mopup_attack_Team))
         {
            if(MapLine.instance.isRun)
            {
               AppFacade.instance.sendNotification(NoticeConst.AUTOWAY_CLEAR);
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("teamModule.52"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         return false;
      }
      
      public static function checkTeamModuleOpen() : Boolean
      {
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.COPY_HOOKON_ATTACK))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copyOnHook.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         if(TeamTools.isMopup())
         {
            return true;
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.BLOODY_WAR_MODULE))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamExclusionTips.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.TOWN_TEAM_FIGHT))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamExclusionTips.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.Battle))
         {
            return true;
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.teamWar))
         {
            return true;
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.module_Team))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamExclusionTips.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.TEAM_CHALLENGE_TEAM_OPERATION_MODULE))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamExclusionTips.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.BLOODY_BATTLE_PREPARE_TEAM_MODULE))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamExclusionTips.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.ATTACK_ON_GENERALS_TEAM_MODULE))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamExclusionTips.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.ATTACK_ON_GENERALS_FIGHT_MODULE))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackOnGenerals.47"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.CROSS_SERVER_TEAMCOMP_MODULE))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("corssServerTeamTips.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.CROSS_SERVER_DEPLOYCOMP_MODULE))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamExclusionTips.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         if(GameScene.getCurrentScene() == GameScene.PIRATE_ARENA_BATTLE)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("arenasTips.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         return false;
      }
   }
}

