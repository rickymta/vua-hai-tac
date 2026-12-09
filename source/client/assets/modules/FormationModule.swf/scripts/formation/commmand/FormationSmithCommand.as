package formation.commmand
{
   import formation.proxy.FormationSmithProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FormationSmithCommand extends SimpleCommand
   {
      
      public function FormationSmithCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!facade.hasProxy(FormationSmithProxy.NAME))
         {
            facade.registerProxy(new FormationSmithProxy());
         }
         var _loc2_:FormationSmithProxy = facade.retrieveProxy(FormationSmithProxy.NAME) as FormationSmithProxy;
         _loc2_.handNotice(param1.getName(),param1.getBody());
      }
   }
}

