package game.modules.guildClub.mediator
{
   import game.modules.guildClub.command.GuildClubCommand;
   import game.modules.guildClub.view.guildDefend.GuildDefendCdPane;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class GuildDefendCdMediator extends Mediator
   {
      
      public static const NAME:String = "game.modules.guildClub.mediator.GuildDefendCdMediator";
      
      private var _view:GuildDefendCdPane;
      
      public function GuildDefendCdMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._view = param1 as GuildDefendCdPane;
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GUILD_DEFEND_CLEAR_CD,GuildClubCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GUILD_DEFEND_CLEAR_CD);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_GUILD_DEFEND_MONSTER_ATTACK:
               this._view.updateCd();
               break;
            case NoticeConst.SC_GUILD_DEFEND_MONSTER_ROUND:
               this._view.updateRound();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GUILD_DEFEND_MONSTER_ATTACK,NoticeConst.SC_GUILD_DEFEND_MONSTER_ROUND];
      }
   }
}

