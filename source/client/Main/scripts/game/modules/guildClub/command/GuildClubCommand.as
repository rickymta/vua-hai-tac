package game.modules.guildClub.command
{
   import game.modules.guildClub.proxy.GuildClubProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GuildClubCommand extends SimpleCommand
   {
      
      public function GuildClubCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:GuildClubProxy = this.facade.retrieveProxy(GuildClubProxy.NAME) as GuildClubProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.GUILDCLUB_OPENBANQUET:
               _loc2_.checkBanquet();
               break;
            case NoticeConst.CS_GUILD_HOLDBANQUET:
               _loc2_.holdBanquet(_loc3_);
               break;
            case NoticeConst.CS_GUILD_ENDBANQUET:
               _loc2_.endBanquet();
               break;
            case NoticeConst.CS_GUILD_REFRESHBANQUET:
               _loc2_.refreshBanquet();
               break;
            case NoticeConst.CS_GUILD_CONTRIBUTEGOLD:
               _loc2_.contributeGold(_loc3_[0],_loc3_[1]);
               break;
            case NoticeConst.CS_GUILD_DEFEND_CLEAR_CD:
               _loc2_.clearGuildDefendCd();
               break;
            case NoticeConst.CS_GUILD_DEFEND_RANK:
               _loc2_.getGuildDefendRank();
         }
      }
   }
}

