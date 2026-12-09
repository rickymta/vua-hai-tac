package manlymodule.mvc.controller
{
   import manlymodule.mvc.view.AdvancedLayerMediator;
   import manlymodule.mvc.view.AdvancedTwoManlyHeroWindowMediator;
   import manlymodule.mvc.view.ManlyMediator;
   import manlymodule.mvc.view.StrengthenLayerMediator;
   import manlymodule.mvc.view.TrialLayerMediator;
   import manlymodule.mvc.view.components.ManlyComp;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ViewPrepCommand extends SimpleCommand implements ICommand
   {
      
      public function ViewPrepCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ManlyComp = param1.getBody() as ManlyComp;
         facade.registerMediator(new ManlyMediator(_loc2_));
         facade.registerMediator(new TrialLayerMediator(_loc2_.trialLayer));
         facade.registerMediator(new StrengthenLayerMediator(_loc2_.strengthenLayer));
         facade.registerMediator(new AdvancedLayerMediator(_loc2_.advancedLayer));
         facade.registerMediator(new AdvancedTwoManlyHeroWindowMediator(_loc2_.advancedTwoManlyLayer));
      }
   }
}

