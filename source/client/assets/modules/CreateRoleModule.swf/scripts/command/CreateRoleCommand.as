package command
{
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import proxy.CreateUserProxy;
   import util.Globalization;
   
   public class CreateRoleCommand extends SimpleCommand
   {
      
      public function CreateRoleCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         if(_loc2_.roleType == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("createRole.9"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         CreateUserProxy(facade.retrieveProxy(CreateUserProxy.NAME)).createRole(_loc2_);
      }
   }
}

