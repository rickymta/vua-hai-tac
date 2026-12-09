package game.modules.town
{
   import game.modules.town.commands.TownMapCommand;
   import game.modules.town.proxys.TownMapProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   
   public class MapModule implements IModule
   {
      
      public function MapModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerMultiCommand(TownMapCommand,NoticeConst.ENTER_CLUB,NoticeConst.ENTER_TOWN,NoticeConst.ENTER_CLUBNOW,NoticeConst.TOWN_UPDATEPOS,NoticeConst.ENTER_WORLDBOSS,NoticeConst.ENTER_WORLDBOSS_NOW,NoticeConst.RETURN_GAMESCENE,NoticeConst.CS_TOWN_HIDE,NoticeConst.CS_USER_GETSETTINGS,NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_CLOSE,NoticeConst.CS_USER_SETVISIBLECOUNT,NoticeConst.CHECK_ENTER_PIRATE_ARENA);
         AppFacade.instance.registerProxy(new TownMapProxy());
      }
      
      public function dispose() : void
      {
      }
   }
}

