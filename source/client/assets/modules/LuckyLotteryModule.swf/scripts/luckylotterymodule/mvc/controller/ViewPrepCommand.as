package luckylotterymodule.mvc.controller
{
   import luckylotterymodule.mvc.view.LuckyLotteryMediator;
   import luckylotterymodule.mvc.view.components.LuckyLotteryComp;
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
         facade.registerMediator(new LuckyLotteryMediator(param1.getBody() as LuckyLotteryComp));
      }
   }
}

