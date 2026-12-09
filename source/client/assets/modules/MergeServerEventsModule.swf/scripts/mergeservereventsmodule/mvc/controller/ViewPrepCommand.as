package mergeservereventsmodule.mvc.controller
{
   import mergeservereventsmodule.mvc.view.MergeServerEventsWindowMediator;
   import mergeservereventsmodule.mvc.view.components.MergeServerEventsWindowComp;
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
         facade.registerMediator(new MergeServerEventsWindowMediator(param1.getBody() as MergeServerEventsWindowComp));
      }
   }
}

