package mvc.commands
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mvc.proxys.HolidayProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class HolidayCommand extends SimpleCommand
   {
      
      public static const NAME:String = "HolidayCommand";
      
      public function HolidayCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!AppFacade.instance.hasProxy(HolidayProxy.NAME))
         {
            AppFacade.instance.registerProxy(new HolidayProxy());
         }
         var _loc2_:HolidayProxy = facade.retrieveProxy(HolidayProxy.NAME) as HolidayProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.HOLIDAY_INFO:
               _loc2_.info();
               break;
            case NoticeConst.HOLIDAY_FLOPCARDS:
               _loc2_.flopCards(int(_loc3_));
               break;
            default:
               throw new Error("don\'t found [" + param1.getName()) + "] function";
         }
      }
   }
}

