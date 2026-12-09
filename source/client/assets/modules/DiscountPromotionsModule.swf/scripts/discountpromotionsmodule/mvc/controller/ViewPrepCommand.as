package discountpromotionsmodule.mvc.controller
{
   import discountpromotionsmodule.mvc.view.DiscountPromotionsMediator;
   import discountpromotionsmodule.mvc.view.components.DiscountPromotionsComp;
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
         facade.registerMediator(new DiscountPromotionsMediator(param1.getBody() as DiscountPromotionsComp));
      }
   }
}

