package digtreasuremodule.mvc.controller
{
   import digtreasuremodule.mvc.view.DigTreasureMediator;
   import digtreasuremodule.mvc.view.components.DigTreasureComp;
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
         facade.registerMediator(new DigTreasureMediator(param1.getBody() as DigTreasureComp));
      }
   }
}

