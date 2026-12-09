package
{
   import astrolabe.commands.AstrolabeCommand;
   import astrolabe.proxy.AstrolabeProxy;
   import flash.display.Sprite;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class Astrolabe extends Sprite implements IModule
   {
      
      public function Astrolabe()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new AstrolabeProxy(AstrolabeProxy.NAME));
         AppFacade.instance.registerMultiCommand(AstrolabeCommand,NoticeConst.CS_ASTROLABE_INIT,NoticeConst.CS_ASTROLABE_UPGRADE_MAIN,NoticeConst.CS_ASTROLABE_UPGRADE_DOWER,NoticeConst.CS_ASTROLABE_CHANAGE_TRAY,NoticeConst.CS_ASTROLABE_MOUNT,NoticeConst.CS_ASTROLABE_DEMOUNT,NoticeConst.CS_ASTROLABE_BUY,NoticeConst.CS_ASTROLABE_TAKE,NoticeConst.CS_ASTROLABE_RESET_TALEN_AST);
      }
      
      public function dispose() : void
      {
         AppFacade.instance.removeProxy(AstrolabeProxy.NAME);
         AppFacade.instance.removeMultiCommand(AstrolabeCommand,NoticeConst.CS_ASTROLABE_INIT,NoticeConst.CS_ASTROLABE_UPGRADE_MAIN,NoticeConst.CS_ASTROLABE_UPGRADE_DOWER,NoticeConst.CS_ASTROLABE_CHANAGE_TRAY,NoticeConst.CS_ASTROLABE_MOUNT,NoticeConst.CS_ASTROLABE_DEMOUNT,NoticeConst.CS_ASTROLABE_BUY,NoticeConst.CS_ASTROLABE_TAKE,NoticeConst.CS_ASTROLABE_RESET_TALEN_AST);
      }
   }
}

