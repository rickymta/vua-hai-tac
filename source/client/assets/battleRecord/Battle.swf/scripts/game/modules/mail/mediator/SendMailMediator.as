package game.modules.mail.mediator
{
   import game.modules.mainUI.data.NoticeInfoLib;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class SendMailMediator extends Mediator
   {
      
      public static const NAME:String = "SendMailMediator";
      
      public var param:String;
      
      public function SendMailMediator()
      {
         super(NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SEND_MAIL,NoticeConst.NOTICE_IMG_CLICK];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:ModuleParams = null;
         var _loc4_:int = 0;
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SEND_MAIL:
               _loc3_ = new ModuleParams(ModuleName.module_Mail);
               this.param = String(_loc2_);
               if(_loc3_)
               {
                  if(PopUpCenter.containsWin(_loc3_.moduleName))
                  {
                     _loc3_.action = ModuleParams.act_Close;
                  }
                  AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc3_);
               }
               break;
            case NoticeConst.NOTICE_IMG_CLICK:
               _loc4_ = int(param1.getBody());
               if(_loc4_ == NoticeInfoLib.UNREAD_MAIL)
               {
                  if(ModuleManager.instance.chkModuleIsOpen(ModuleName.module_Mail))
                  {
                     sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Mail,ModuleParams.act_Close));
                  }
                  else
                  {
                     sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Mail,ModuleParams.act_Open,{"noRead":true}));
                  }
               }
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
   }
}

