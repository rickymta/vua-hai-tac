package happybigwheelmodule.mvc.view
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HappyBigWheelMediator extends PirateMediator implements IMediator
   {
      
      public static var rotation1:int;
      
      public static var rotation2:int;
      
      public static const NAME:String = "happybigwheelmodule.mvc.view.HappyBigWheelMediator";
      
      public function HappyBigWheelMediator(param1:HappyBigWheelWindow)
      {
         var viewComponent:HappyBigWheelWindow = param1;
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
         return [NoticeConst.R_HAPPYBIGWHEELINFO,NoticeConst.R_HAPPYBIGWHEELREFLESH,NoticeConst.R_HAPPYBIGWHEELROLL];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.R_HAPPYBIGWHEELINFO:
               this.view.returnInFo(param1.getBody());
               break;
            case NoticeConst.R_HAPPYBIGWHEELREFLESH:
               this.view.returnReflesh(param1.getBody());
               break;
            case NoticeConst.R_HAPPYBIGWHEELROLL:
               this.view.returnRoll(param1.getBody());
         }
      }
      
      public function get view() : HappyBigWheelWindow
      {
         return viewComponent as HappyBigWheelWindow;
      }
   }
}

