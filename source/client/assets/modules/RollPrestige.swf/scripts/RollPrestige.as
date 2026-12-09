package
{
   import flash.display.Sprite;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import rollprestige.command.RollPrestigeCommand;
   import rollprestige.proxy.RollPrestigeProxy;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class RollPrestige extends Sprite implements IModule
   {
      
      public function RollPrestige()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new RollPrestigeProxy(RollPrestigeProxy.NAME));
         AppFacade.instance.registerMultiCommand(RollPrestigeCommand,NoticeConst.CS_ROLL_PRESTIGE_GET_INIT_INFO,NoticeConst.CS_ROLL_PRESTIGE_START,NoticeConst.CS_ROLL_PRESTIGE_RECIEVE_EXP,NoticeConst.CS_ROLL_PRESTIGE_BATCH);
      }
      
      public function dispose() : void
      {
      }
   }
}

