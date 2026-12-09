package game.modules.dayTask.command
{
   import game.data.MainData;
   import game.modules.dayTask.proxy.DayTaskProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class DayTaskCommand extends SimpleCommand
   {
      
      public function DayTaskCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:DayTaskProxy = AppFacade.instance.retrieveProxy(DayTaskProxy.NAME) as DayTaskProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_DAYTASK_ACCEPT:
               _loc2_.acceptTask(_loc3_[0],_loc3_[1]);
               break;
            case NoticeConst.CS_DAYTASK_FINISH:
               _loc2_.finishTask(_loc3_[0],_loc3_[1]);
               break;
            case NoticeConst.CS_DAYTASK_FREE:
               _loc2_.freeTask(_loc3_[0],_loc3_[1]);
               break;
            case NoticeConst.CS_DAYTASK_REFRESHTASKFORGOLD:
               this.refreshTaskForGold();
               break;
            case NoticeConst.CS_DAYTASK_GETREWARD:
               _loc2_.getReward(int(_loc3_));
               break;
            case NoticeConst.CS_DAYTASK_UPLEVEL:
               _loc2_.upLevel();
               break;
            case NoticeConst.CS_DAYTASK_GETINFO:
               _loc2_.getInfo();
               break;
            case NoticeConst.CS_DAYTASK_NOWFINISH:
               _loc2_.nowFinish(_loc3_[0],_loc3_[1]);
         }
      }
      
      public function refreshTaskForGold() : void
      {
         if(MainData.getInstance().userData.gold_num < 5 && MainData.getInstance().dayTaskData.freeCount == 0 && MainData.getInstance().bagData.getNumItemByItemTemplate(120036) <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.28")});
            return;
         }
         var _loc1_:DayTaskProxy = AppFacade.instance.retrieveProxy(DayTaskProxy.NAME) as DayTaskProxy;
         _loc1_.refreshTask();
      }
   }
}

