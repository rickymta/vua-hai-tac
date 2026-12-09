package servicechallengeworship.mediator
{
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import org.puremvc.as3.interfaces.INotification;
   import servicechallengeworship.view.ServiceChallengeWorshipComment;
   import util.Globalization;
   
   public class ServiceChallengeWorshipCommentMediator extends PirateMediator
   {
      
      public static const NAME:String = "ServiceChallengeWorshipCommentMediator";
      
      private var _ui:ServiceChallengeWorshipComment;
      
      private var index:int;
      
      public function ServiceChallengeWorshipCommentMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         this._ui = param2 as ServiceChallengeWorshipComment;
         this._ui.btnOk.addEventListener(MouseEvent.CLICK,this.onOk);
         this._ui.btnCacel.addEventListener(MouseEvent.CLICK,this.onCancel);
         this._ui.showHander = this.showHander;
      }
      
      protected function onChange(param1:TextEvent) : void
      {
      }
      
      private function showHander(param1:* = null) : void
      {
         this.index = param1 as int;
      }
      
      protected function onCancel(param1:MouseEvent) : void
      {
         this._ui.close();
      }
      
      protected function onOk(param1:MouseEvent) : void
      {
         var _loc3_:Point = null;
         if(this._ui.input.text == "")
         {
            _loc3_ = new Point(Core.stgW >> 1,Core.stgH >> 1);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("servicechallengeworship.25"),
               "point":_loc3_
            });
            return;
         }
         var _loc2_:String = this._ui.input.text;
         _loc2_ = _loc2_.replace("\n"," ");
         sendNotification(NoticeConst.CS_SERVICEOLYMPIC_LEAVEMSG,{
            "index":this.index,
            "msg":_loc2_
         });
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_SERVICEOLYMPIC_LEAVEMSG:
               this._ui.close();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SERVICEOLYMPIC_LEAVEMSG];
      }
      
      private function opTreat() : void
      {
         var _loc1_:ModuleParams = new ModuleParams(ModuleName.SERVICE_CHALLENGE_WORSHIP_TREAT);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc1_);
      }
   }
}

