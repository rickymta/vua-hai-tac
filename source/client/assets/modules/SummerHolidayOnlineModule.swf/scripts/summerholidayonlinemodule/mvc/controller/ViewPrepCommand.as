package summerholidayonlinemodule.mvc.controller
{
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import summerholidayonlinemodule.mvc.view.SummerHolidayOnlineMediator;
   import summerholidayonlinemodule.mvc.view.components.SummerHolidayOnlineComp;
   
   public class ViewPrepCommand extends SimpleCommand implements ICommand
   {
      
      public function ViewPrepCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         facade.registerMediator(new SummerHolidayOnlineMediator(param1.getBody() as SummerHolidayOnlineComp));
      }
   }
}

