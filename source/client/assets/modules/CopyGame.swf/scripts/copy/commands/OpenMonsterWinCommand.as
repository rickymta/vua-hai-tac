package copy.commands
{
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenMonsterWinCommand extends SimpleCommand
   {
      
      public function OpenMonsterWinCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.COPY_ARMY);
         _loc2_.isCenter = true;
         _loc2_.data = param1.getBody();
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
   }
}

