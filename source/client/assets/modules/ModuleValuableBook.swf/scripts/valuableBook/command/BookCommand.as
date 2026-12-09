package valuableBook.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import valuableBook.proxy.BookProxy;
   
   public class BookCommand extends SimpleCommand
   {
      
      public function BookCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:BookProxy = facade.retrieveProxy(BookProxy.NAME) as BookProxy;
         _loc2_.handlerCommand(param1.getName(),param1.getBody());
      }
   }
}

