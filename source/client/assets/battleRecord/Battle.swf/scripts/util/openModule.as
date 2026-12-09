package util
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.PopUpCenter;
   
   public function openModule(param1:String, param2:Boolean = true, param3:Object = null, param4:Boolean = true, param5:Boolean = false) : void
   {
      if(PopUpCenter.containsWin(param1) && param4)
      {
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(param1,ModuleParams.act_Close,param3,param2,param5));
      }
      else
      {
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(param1,ModuleParams.act_Open,param3,param2,param5));
      }
   }
}

