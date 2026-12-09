package game.modules.battle.commands
{
   import game.data.battle.TeamWarModuleParams;
   import game.modules.battle.BattleConst;
   import game.modules.battle.proxy.TeamWarPreloadProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.DisplayHelper;
   import util.Globalization;
   
   public final class TeamWarCommand extends SimpleCommand
   {
      
      public function TeamWarCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TeamWarModuleParams = null;
         var _loc3_:TeamWarPreloadProxy = null;
         switch(param1.getName())
         {
            case NoticeConst.ENTER_TEAM_WAR:
               if(!BattleConst.isTeamWarBattle)
               {
                  _loc2_ = param1.getBody() as TeamWarModuleParams;
                  if(_loc2_ == null)
                  {
                     throw new Error("团战没有参数....::bug id : 2012-4-8 15:05:16");
                  }
                  BattleConst.isTeamWarBattle = true;
                  _loc3_ = facade.retrieveProxy(TeamWarPreloadProxy.NAME) as TeamWarPreloadProxy;
                  _loc3_.preload(_loc2_);
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("battle.64"),
                     "textFormat":TextFormatLib.greenbig_14px
                  });
               }
               break;
            case NoticeConst.TEAM_WAR_PRELOAD_SOURCE_LOADER_ERROR:
               BattleConst.isTeamWarBattle = false;
               AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_END);
               DisplayHelper.removeFromStage(BattleConst.mask);
               PopUpCenter.alertWin(Globalization.getString("battle.56"),null,null,true);
               break;
            case NoticeConst.TEAM_WAR_SINGLE_SOURCE_LOADER_ERROR:
         }
      }
   }
}

