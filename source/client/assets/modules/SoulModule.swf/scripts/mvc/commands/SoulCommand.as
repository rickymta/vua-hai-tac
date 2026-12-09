package mvc.commands
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mvc.proxys.SoulProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SoulCommand extends SimpleCommand
   {
      
      public static const NAME:String = "SoulCommand";
      
      public function SoulCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!AppFacade.instance.hasProxy(SoulProxy.NAME))
         {
            AppFacade.instance.registerProxy(new SoulProxy());
         }
         var _loc2_:SoulProxy = facade.retrieveProxy(SoulProxy.NAME) as SoulProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SOUL_SOULGROW:
               _loc2_.grow(int(_loc3_));
               break;
            case NoticeConst.SOUL_CONVERT:
               _loc2_.convert(int(_loc3_));
               break;
            case NoticeConst.SOUL_GENERATE:
               _loc2_.generate(_loc3_ as Array);
               break;
            case NoticeConst.SOUL_RECEIVE:
               _loc2_.receive();
               break;
            case NoticeConst.SOUL_INFO:
               _loc2_.info();
               break;
            case NoticeConst.CS_SOUL_ALL:
               _loc2_.creatAllSoul(_loc3_ as Array);
               break;
            case NoticeConst.CS_SOUL_GREENCONVERT:
               _loc2_.conGreenVert(int(_loc3_));
               break;
            case NoticeConst.CS_SOUL_LEVELUPSOUL:
               _loc2_.levelUpSoul();
               break;
            default:
               throw new Error("don\'t found [" + param1.getName()) + "] function";
         }
      }
   }
}

