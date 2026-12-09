package game.modules.guildClub.view
{
   import game.core.scene.GameScene;
   import game.modules.guildClub.FeastUtil;
   import game.modules.guildClub.command.GuildClubCommand;
   import game.modules.guildClub.proxy.GuildClubProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ClubMediator extends Mediator
   {
      
      public static const NAME:String = "guildClub_ClubMediator";
      
      public function ClubMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GUILD_STARTBANQUET,NoticeConst.SC_GUILD_EXPEL,NoticeConst.GUILD_BANQUETREADY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ModuleParams = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_GUILD_STARTBANQUET:
               _loc2_ = new ModuleParams(ModuleName.module_FeastCountdown,0,param1.getBody());
               sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
               break;
            case NoticeConst.SC_GUILD_EXPEL:
               sendNotification(NoticeConst.SC_GUILD_ENDBANQUET);
               if(GameScene.getCurrentScene() == GameScene.CLUB)
               {
                  sendNotification(NoticeConst.ENTER_TOWN);
               }
               break;
            case NoticeConst.GUILD_BANQUETREADY:
               this.feastTimerChange();
         }
      }
      
      private function feastTimerChange() : void
      {
         if(FeastUtil.feastTime > 0)
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_guildFeastTip,ModuleParams.act_Open));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_guildFeastTip,ModuleParams.act_Close));
         }
      }
      
      override public function onRegister() : void
      {
         AppFacade(this.facade).registerMultiCommand(GuildClubCommand,NoticeConst.GUILDCLUB_OPENBANQUET,NoticeConst.CS_GUILD_HOLDBANQUET,NoticeConst.CS_GUILD_ENDBANQUET,NoticeConst.CS_GUILD_REFRESHBANQUET,NoticeConst.CS_GUILD_CONTRIBUTEGOLD);
         this.facade.registerProxy(new GuildClubProxy());
      }
      
      override public function onRemove() : void
      {
      }
   }
}

