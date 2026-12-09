package game.modules.user.command
{
   import game.modules.user.mediator.HeroPreciouseInheriteMediator;
   import game.modules.user.model.HeroPreciouseInheritProxy;
   import game.mvc.AppFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenHeroPreciouseInheritModuleCommand extends SimpleCommand
   {
      
      public function OpenHeroPreciouseInheritModuleCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:HeroPreciouseInheriteMediator = null;
         var _loc3_:HeroPreciouseInheritProxy = null;
         if(!AppFacade.instance.hasMediator(HeroPreciouseInheriteMediator.NAME))
         {
            _loc2_ = new HeroPreciouseInheriteMediator();
            AppFacade.instance.registerMediator(_loc2_);
         }
         else
         {
            _loc2_ = AppFacade.instance.retrieveMediator(HeroPreciouseInheriteMediator.NAME) as HeroPreciouseInheriteMediator;
         }
         if(!AppFacade.instance.hasMediator(HeroPreciouseInheriteMediator.NAME))
         {
            AppFacade.instance.registerMediator(new HeroPreciouseInheriteMediator());
         }
         if(!AppFacade.instance.hasProxy(HeroPreciouseInheritProxy.NAME))
         {
            _loc3_ = new HeroPreciouseInheritProxy();
            AppFacade.instance.registerProxy(_loc3_);
         }
         else
         {
            _loc3_ = AppFacade.instance.retrieveProxy(HeroPreciouseInheritProxy.NAME) as HeroPreciouseInheritProxy;
         }
         var _loc4_:uint = param1.getBody() as uint;
         _loc2_.ini(_loc4_);
      }
   }
}

