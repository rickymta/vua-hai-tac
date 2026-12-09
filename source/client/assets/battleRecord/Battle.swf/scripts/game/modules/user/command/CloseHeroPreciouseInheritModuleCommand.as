package game.modules.user.command
{
   import game.modules.user.mediator.HeroPreciouseInheriteMediator;
   import game.modules.user.model.HeroPreciouseInheritProxy;
   import game.mvc.AppFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CloseHeroPreciouseInheritModuleCommand extends SimpleCommand
   {
      
      public function CloseHeroPreciouseInheritModuleCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:HeroPreciouseInheriteMediator = null;
         if(AppFacade.instance.hasMediator(HeroPreciouseInheriteMediator.NAME))
         {
            AppFacade.instance.removeMediator(HeroPreciouseInheriteMediator.NAME);
         }
         if(AppFacade.instance.hasProxy(HeroPreciouseInheritProxy.NAME))
         {
            AppFacade.instance.removeProxy(HeroPreciouseInheritProxy.NAME);
         }
      }
   }
}

