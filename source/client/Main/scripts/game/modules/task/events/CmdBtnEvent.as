package game.modules.task.events
{
   import game.events.BaseEvent;
   
   public class CmdBtnEvent extends BaseEvent
   {
      
      public static var clickCmdEvent:String = "CmdBtnEvent_clickCmdEvent";
      
      public function CmdBtnEvent(param1:String, param2:Object = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
      }
   }
}

