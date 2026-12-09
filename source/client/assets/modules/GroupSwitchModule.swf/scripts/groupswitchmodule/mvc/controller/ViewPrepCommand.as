package groupswitchmodule.mvc.controller
{
   import groupswitchmodule.mvc.view.GroupSwitchWindowMediator;
   import groupswitchmodule.mvc.view.components.GroupSwitchWindowComp;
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
         facade.registerMediator(new GroupSwitchWindowMediator(param1.getBody() as GroupSwitchWindowComp));
      }
   }
}

