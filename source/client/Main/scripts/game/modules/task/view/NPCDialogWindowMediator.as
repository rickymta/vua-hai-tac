package game.modules.task.view
{
   import game.modules.task.events.CmdBtnEvent;
   import game.modules.task.model.CmdData;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class NPCDialogWindowMediator extends Mediator
   {
      
      public static var NAME:String = "NPCDialogWindowMediator";
      
      private var _view:NPCDialogWindow;
      
      public function NPCDialogWindowMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._view = param2 as NPCDialogWindow;
      }
      
      private function clickCmdHandler(param1:CmdBtnEvent) : void
      {
         var _loc2_:CmdData = param1.data as CmdData;
         _loc2_.moduleName = ModuleName.module_NPCDialog;
         this.sendNotification(NoticeConst.TASK_CLICKCMD,param1.data);
      }
      
      override public function onRegister() : void
      {
         this._view.addEventListener(CmdBtnEvent.clickCmdEvent,this.clickCmdHandler);
      }
      
      override public function onRemove() : void
      {
         this._view.removeEventListener(CmdBtnEvent.clickCmdEvent,this.clickCmdHandler);
         this._view = null;
      }
   }
}

