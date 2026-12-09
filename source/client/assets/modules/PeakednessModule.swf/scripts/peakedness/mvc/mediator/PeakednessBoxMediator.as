package peakedness.mvc.mediator
{
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import peakedness.mvc.view.PeakednessBoxWindow;
   import util.Globalization;
   
   public class PeakednessBoxMediator extends PirateMediator
   {
      
      public static const NAME:String = "peakedness.mvc.mediator.PeakednessBoxMediator";
      
      public function PeakednessBoxMediator(param1:PeakednessBoxWindow = null)
      {
         super(NAME,param1);
         this.view.showHander = this.showHander;
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PEAKEDNESS_OPENWIN_BOX];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_PEAKEDNESS_OPENWIN_BOX:
         }
      }
      
      private function showHander(param1:Object) : void
      {
         checkDataAvialable(this.showCallBack);
      }
      
      private function showCallBack() : void
      {
         this.initEvent();
      }
      
      private function initEvent() : void
      {
         this.view.btn_play.addEventListener(MouseEvent.CLICK,this.onPlayHandler);
         var _loc1_:int = int(XmlManager.pertner_challenge.mountain_second_challenge.@openLimit);
         var _loc2_:XMLList = XmlManager.mountain_challengeXml.mountain_challenge;
         var _loc3_:int = int(_loc2_[0].@levelLimit);
         if(MainData.getInstance().groupData.roleModle.level >= _loc1_)
         {
            this.view.btn_pertner.filters = null;
            this.view.btn_pertner.unSetToolTip();
            this.view.btn_pertner.addEventListener(MouseEvent.CLICK,this.onPertnerHandler);
         }
         else
         {
            this.view.btn_pertner.filters = [FilterLib.enbaleFilter];
            this.view.btn_pertner.setToolTip(StringUtil.substitute(Globalization.getString("pertnerOrdeal.37"),_loc1_));
            this.view.btn_pertner.removeEventListener(MouseEvent.CLICK,this.onPertnerHandler);
         }
         if(MainData.getInstance().groupData.roleModle.level < _loc3_)
         {
            this.view.btn_play.enabled = false;
         }
      }
      
      protected function onPertnerHandler(param1:MouseEvent) : void
      {
         GameScene.enterScene(GameScene.PERTNERORDEAL);
      }
      
      protected function onPlayHandler(param1:MouseEvent) : void
      {
         GameScene.enterScene(GameScene.PEAKEDNESS);
      }
      
      public function get view() : PeakednessBoxWindow
      {
         return viewComponent as PeakednessBoxWindow;
      }
   }
}

