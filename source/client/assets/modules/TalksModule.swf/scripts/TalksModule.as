package
{
   import flash.display.Sprite;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import talks.command.GetHeroListCommand;
   import talks.command.GetUserTalksInfoCommand;
   import talks.command.OpenFreeModeCommand;
   import talks.command.RefreshAllCommand;
   import talks.command.RefreshCommand;
   import talks.command.StartTalksCommand;
   import talks.proxy.TalksModuleProxy;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class TalksModule extends Sprite implements IModule
   {
      
      public function TalksModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new TalksModuleProxy());
         AppFacade.instance.registerCommand(NoticeConst.CS_TALKS_GETUSERTALKSINFO,GetUserTalksInfoCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TALKS_REFRESH,RefreshCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TALKS_REFRESH_ALL,RefreshAllCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TALKS_START,StartTalksCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TALKS_OPENFREEMODE,OpenFreeModeCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TALKS_GETHEROLIST,GetHeroListCommand);
      }
      
      public function dispose() : void
      {
      }
   }
}

