package pet.mvc.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import pet.mvc.proxy.DeputyPetProxy;
   
   public class FusePetCommand extends SimpleCommand
   {
      
      public function FusePetCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:DeputyPetProxy = facade.retrieveProxy(DeputyPetProxy.NAME) as DeputyPetProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_SWALLOWALL:
               _loc2_.swallowAll(int(_loc3_));
         }
      }
   }
}

