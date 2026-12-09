package team.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import team.proxy.AbstractTeamChooserProxy;
   
   public class EnterRoomCommand extends SimpleCommand
   {
      
      public function EnterRoomCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         var _loc2_:Object = param1.getBody();
         var _loc3_:int = int(_loc2_.roomID);
         var _loc4_:AbstractTeamChooserProxy = _loc2_.proxy;
         var _loc5_:int = _loc2_.hasOwnProperty("autoJoinTeamId") ? int(_loc2_.autoJoinTeamId) : 0;
         _loc4_.enterTeamRoom(_loc3_,_loc2_.lastFlag,_loc5_);
      }
   }
}

