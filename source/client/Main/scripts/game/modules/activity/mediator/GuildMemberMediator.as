package game.modules.activity.mediator
{
   import game.data.PirateMediator;
   import game.modules.activity.command.ActivityGuildCommand;
   import game.modules.activity.dataVo.GuildMemberDataVo;
   import game.modules.activity.proxy.ActivityGuildProxy;
   import game.modules.activity.view.win.guildBattle.GuildMemberWin;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class GuildMemberMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.activity.mediator.GuildMemberMediator";
      
      private var _guildMemeberWin:GuildMemberWin;
      
      private var _hasOpponent:Boolean;
      
      public function GuildMemberMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._guildMemeberWin = param1 as GuildMemberWin;
         this._guildMemeberWin.showHander = this.showHandler;
         this._guildMemeberWin.guildMemberUI.buyWinTimesFun = this.buyWinTimesHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         this._hasOpponent = Boolean(param1);
         sendNotification(NoticeConst.CS_GUILDCHALLENGE_PLAYERS);
      }
      
      private function buyWinTimesHandler(param1:int) : void
      {
         var cost:int = param1;
         if(!this._hasOpponent)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("guildChallenge.49"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("guildChallenge.44"),cost),function():void
         {
            sendNotification(NoticeConst.CS_GUILDSERVICEWAR_BUYMAXWINTIMES);
         },null,0,true);
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(ActivityGuildProxy.NAME))
         {
            facade.registerProxy(new ActivityGuildProxy());
         }
         facade.registerCommand(NoticeConst.CS_GUILDCHALLENGE_PLAYERS,ActivityGuildCommand);
         facade.registerCommand(NoticeConst.CS_GUILDCHALLENGE_ALL,ActivityGuildCommand);
         facade.registerCommand(NoticeConst.CS_GUILDCHALLENGE_FIGHTFORCE,ActivityGuildCommand);
         facade.registerCommand(NoticeConst.CS_GUILDCHALLENGE_ADJUSTPLAYER,ActivityGuildCommand);
         facade.registerCommand(NoticeConst.CS_GUILDSERVICEWAR_CLEARCD,ActivityGuildCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GUILDCHALLENGE_PLAYERS);
         facade.removeCommand(NoticeConst.CS_GUILDCHALLENGE_ALL);
         facade.removeCommand(NoticeConst.CS_GUILDCHALLENGE_FIGHTFORCE);
         facade.removeCommand(NoticeConst.CS_GUILDCHALLENGE_ADJUSTPLAYER);
         facade.removeCommand(NoticeConst.CS_GUILDSERVICEWAR_CLEARCD);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ActivityGuildProxy = facade.retrieveProxy(ActivityGuildProxy.NAME) as ActivityGuildProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_GUILDCHALLENGE_PLAYERS:
               this._guildMemeberWin.enterSetData(_loc2_.playersArr);
               break;
            case NoticeConst.SC_GUILDCHALLENGE_ALL:
               this._guildMemeberWin.guildMemberAdjustWin.freshMemberList(_loc2_.membersArr,_loc2_.myGuildMembers);
               break;
            case NoticeConst.SC_GUILDCHALLENGE_FIGHTFORCE:
               this._guildMemeberWin.guildMemberAdjustWin.addPlayer(GuildMemberDataVo(param1.getBody()));
               break;
            case NoticeConst.SC_GUILDSERVICEWAR_CLEARCD:
            case NoticeConst.SC_GUILDSERVICEWAR_UPDATEUSERFIGHTINFO:
               this._guildMemeberWin.guildMemberUI.setFightCd();
               break;
            case NoticeConst.SC_GUILDSERVICEWAR_BUYMAXWINTIMES:
               this._guildMemeberWin.guildMemberUI.updateWinning();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GUILDCHALLENGE_PLAYERS,NoticeConst.SC_GUILDCHALLENGE_ALL,NoticeConst.SC_GUILDCHALLENGE_FIGHTFORCE,NoticeConst.SC_GUILDSERVICEWAR_CLEARCD,NoticeConst.SC_GUILDSERVICEWAR_BUYMAXWINTIMES,NoticeConst.SC_GUILDSERVICEWAR_UPDATEUSERFIGHTINFO];
      }
   }
}

