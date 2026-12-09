package newHappybigwheelmodule.mvc.view
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import newHappybigwheelmodule.mvc.controller.NewHappyBigWheelCommand;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NewHappyBigWheelMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "Newhappybigwheelmodule.mvc.view.NewHappyBigWheelMediator";
      
      public static var rotation1:int = 15;
      
      public static var rotation2:int = 15;
      
      public function NewHappyBigWheelMediator(param1:NewHappyBigWheelWindow)
      {
         var viewComponent:NewHappyBigWheelWindow = param1;
         super(NAME,viewComponent);
         checkDataAvialable(function():void
         {
         });
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.R_HAPPYBIGWHEELINFO + "new",NoticeConst.R_HAPPYBIGWHEELREFLESH + "new",NoticeConst.R_HAPPYBIGWHEELROLL + "new",NoticeConst.SC_NEWHAPPYWHEEL_GETAWARDLIST + "new",NoticeConst.SC_NEWHAPPYWHEEL_REFRESHGOLD + "new"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.R_HAPPYBIGWHEELINFO + "new":
               this.view.returnInFo(param1.getBody());
               break;
            case NoticeConst.R_HAPPYBIGWHEELREFLESH + "new":
               this.view.returnReflesh(param1.getBody());
               break;
            case NoticeConst.R_HAPPYBIGWHEELROLL + "new":
               this.view.returnRoll(param1.getBody());
               break;
            case NoticeConst.SC_NEWHAPPYWHEEL_GETAWARDLIST + "new":
               this.view.getAwardList(param1.getBody());
               break;
            case NoticeConst.SC_NEWHAPPYWHEEL_REFRESHGOLD + "new":
               this.view.refreshGold(param1.getBody());
         }
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerCommand(NoticeConst.CS_NEWHAPPYWHEEL_GETAWARDLIST + "new",NewHappyBigWheelCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_NEWHAPPYWHEEL_REFRESHGOLD + "new",NewHappyBigWheelCommand);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeCommand(NoticeConst.CS_NEWHAPPYWHEEL_GETAWARDLIST + "new");
         AppFacade.instance.removeCommand(NoticeConst.CS_NEWHAPPYWHEEL_REFRESHGOLD + "new");
      }
      
      public function get view() : NewHappyBigWheelWindow
      {
         return viewComponent as NewHappyBigWheelWindow;
      }
   }
}

