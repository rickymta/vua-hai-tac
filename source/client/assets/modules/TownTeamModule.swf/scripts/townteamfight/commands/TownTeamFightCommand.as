package townteamfight.commands
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import townteamfight.proxy.TownTeamFightProxy;
   
   public class TownTeamFightCommand extends SimpleCommand
   {
      
      public function TownTeamFightCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TownTeamFightProxy = facade.retrieveProxy(TownTeamFightProxy.NAME) as TownTeamFightProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_TOWN_TEAM_FIGHT_INIT:
               _loc2_.init(param1.getBody().id);
               break;
            case NoticeConst.CS_TOWN_TEAM_FIGHT_KICK:
               _loc2_.kick(param1.getBody().uid as int);
               break;
            case NoticeConst.TOWN_TEAM_BOX_VIEW_FIGHTING_END:
               _loc2_.battleEnd();
               break;
            case NoticeConst.CS_TOWNFIGHT_CARDINFO:
               _loc2_.initCardInfo(param1.getBody().id);
               break;
            case NoticeConst.CS_TOWNFIGHT_DIRECTLYPASSCOPY:
               _loc2_.directlypasscopy(param1.getBody().id);
               break;
            case NoticeConst.CS_TOWNFIGHT_KEYINFO:
               _loc2_.initKeyInfo(param1.getBody().id);
         }
      }
   }
}

