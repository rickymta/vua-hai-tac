package peakedness.mvc.mediator
{
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import peakedness.mvc.proxy.PeakednessHireProxy;
   import peakedness.mvc.view.PeakednessHireWindow;
   
   public class PeakednessHireMediator extends PirateMediator
   {
      
      public static const NAME:String = "peakedness.mvc.mediator.PeakednessHireMediator";
      
      public function PeakednessHireMediator(param1:PeakednessHireWindow = null)
      {
         super(NAME,param1);
         this.view.showHander = this.showHander;
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new PeakednessHireProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(PeakednessHireProxy.NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PEAKEDNESS_HIRE_BUYNEWSLOT,NoticeConst.SC_PEAKEDNESS_HIRE_GETGUILDHEROINFO,NoticeConst.SC_PEAKEDNESS_HIRE_GETHERODETAILINFO,NoticeConst.SC_PEAKEDNESS_HIRE_GETHEROREWARD,NoticeConst.SC_PEAKEDNESS_HIRE_GETUSERUPLOADINFO,NoticeConst.SC_PEAKEDNESS_HIRE_RENTHERO,NoticeConst.SC_PEAKEDNESS_HIRE_REPLACEHERO,NoticeConst.SC_PEAKEDNESS_HIRE_SETMESSAGE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_PEAKEDNESS_HIRE_BUYNEWSLOT:
            case NoticeConst.SC_PEAKEDNESS_HIRE_GETGUILDHEROINFO:
            case NoticeConst.SC_PEAKEDNESS_HIRE_GETHERODETAILINFO:
            case NoticeConst.SC_PEAKEDNESS_HIRE_GETHEROREWARD:
            case NoticeConst.SC_PEAKEDNESS_HIRE_GETUSERUPLOADINFO:
            case NoticeConst.SC_PEAKEDNESS_HIRE_RENTHERO:
            case NoticeConst.SC_PEAKEDNESS_HIRE_REPLACEHERO:
            case NoticeConst.SC_PEAKEDNESS_HIRE_SETMESSAGE:
         }
      }
      
      private function showHander(param1:Object) : void
      {
         checkDataAvialable(this.showCallBack);
      }
      
      private function showCallBack() : void
      {
      }
      
      public function get view() : PeakednessHireWindow
      {
         return viewComponent as PeakednessHireWindow;
      }
   }
}

