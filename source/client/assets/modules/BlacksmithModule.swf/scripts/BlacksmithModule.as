package
{
   import blacksmith.command.EquipHammeringCommand;
   import blacksmith.proxy.BlacksmithProxy;
   import blacksmith.proxy.EquipHammeringProxy;
   import flash.display.Sprite;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class BlacksmithModule extends Sprite implements IModule
   {
      
      public function BlacksmithModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new BlacksmithProxy());
         AppFacade.instance.registerProxy(new EquipHammeringProxy());
         AppFacade.instance.registerCommand(NoticeConst.CS_MATERIAL_EXCHANGE,EquipHammeringCommand);
      }
      
      public function dispose() : void
      {
         AppFacade.instance.removeProxy(BlacksmithProxy.NAME);
         AppFacade.instance.removeProxy(EquipHammeringProxy.NAME);
         AppFacade.instance.removeCommand(NoticeConst.CS_MATERIAL_EXCHANGE);
      }
   }
}

