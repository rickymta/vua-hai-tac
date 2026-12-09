package command
{
   import game.modules.formation.commands.FormationCommands;
   import game.modules.formation.proxy.FormationNetProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mediator.TowerFightMainMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import proxy.TowerFightProxy;
   
   public class TowerFightIniCommand extends SimpleCommand
   {
      
      public function TowerFightIniCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         AppFacade.instance.registerCommand(TowerFightNotifications.REQUEST_REFRESH_SMALL_LEVEL_NPC_LIST,Request_refresh_small_level_npc_list_command);
         AppFacade.instance.registerCommand(TowerFightNotifications.TOWER_FIGHT_ATTACK,Request_tower_fight_command);
         AppFacade.instance.registerCommand(TowerFightNotifications.TOWER_FIGHT_SHOW_GET_REWARD_RESULT_WINDOW,tower_fight_show_get_reward_result_window_command);
         var _loc2_:TowerFightProxy = new TowerFightProxy();
         AppFacade.instance.registerProxy(_loc2_);
         var _loc3_:TowerFightMainMediator = new TowerFightMainMediator(param1.getBody());
         AppFacade.instance.registerMediator(_loc3_);
         if(!facade.hasCommand(NoticeConst.CS_FORMATION_INCREASELV))
         {
            AppFacade.instance.registerMultiCommand(FormationCommands,NoticeConst.CS_FORMATION_INCREASELV,NoticeConst.CS_FORMATION_USE,NoticeConst.CS_FORMATION_UPDATE,NoticeConst.CS_FORMATION_GETCD_ENDTIME);
         }
         if(!AppFacade.instance.hasProxy(FormationNetProxy.NAME))
         {
            AppFacade.instance.registerProxy(new FormationNetProxy());
         }
         _loc2_.requestTowerInfo();
      }
   }
}

