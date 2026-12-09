package
{
   import flash.display.Sprite;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import rondombox.commands.RondomBoxCommand;
   import rondombox.proxy.RondomBoxProxy;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class RondomBoxModule extends Sprite implements IModule
   {
      
      public function RondomBoxModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new RondomBoxProxy());
         AppFacade.instance.registerMultiCommand(RondomBoxCommand,NoticeConst.CS_RONDOM_BOX_OPEN,NoticeConst.CS_RONDOM_BOX_EXCHANGE);
      }
      
      public function dispose() : void
      {
      }
   }
}

