package user.commands
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import user.proxy.UserNetProxy;
   
   public class UnameChangeCommand extends SimpleCommand
   {
      
      public function UnameChangeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:int = int(_loc2_.type);
         var _loc4_:String = _loc2_.nName;
         var _loc5_:int = int(_loc2_.gNum);
         var _loc6_:UserNetProxy = facade.retrieveProxy(UserNetProxy.NAME) as UserNetProxy;
         _loc6_.changeName(_loc3_,_loc4_,_loc5_);
      }
   }
}

