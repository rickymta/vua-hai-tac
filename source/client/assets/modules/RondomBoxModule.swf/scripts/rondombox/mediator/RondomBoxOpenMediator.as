package rondombox.mediator
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import rondombox.proxy.RondomBoxProxy;
   import rondombox.view.RondomBoxOpenWindow;
   import util.Globalization;
   
   public class RondomBoxOpenMediator extends PirateMediator
   {
      
      public static const NAME:String = "rondombox.mediator.RondomBoxOpenMediator";
      
      private var _ui:RondomBoxOpenWindow;
      
      private var _type:int;
      
      public var keyCount:int;
      
      public function RondomBoxOpenMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._ui = param1 as RondomBoxOpenWindow;
         this.ui.showHander = this.showHander;
         this.ui.greenBox.visible = this.ui.purpleBox.visible = this.ui.orangeBox.visible = false;
         this.ui.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         this.ui.okBtn.addEventListener(MouseEvent.CLICK,this.onOk);
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         this.proxy.conrrectCount(this.ui.countInput);
         var _loc2_:int = int(this.ui.countInput.text);
         var _loc3_:Array = this.proxy.openNeed(_loc2_,this._type);
         this.ui.alertLabel.text = StringUtil.substitute(Globalization.getString("rondombox.21"),this.proxy.costLang(_loc3_[0],this._type,_loc3_[1]),_loc2_,this.proxy.boxNames[this._type]);
      }
      
      protected function onOk(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.ui.countInput.text);
         if(_loc2_ > 100)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("rondombox.20"),100)});
            return;
         }
         this.proxy.openBox(_loc2_,this._type,true);
      }
      
      private function showHander(param1:Object) : void
      {
         this._type = int(param1);
         var _loc2_:Array = this.proxy.config.@item.toString().split(",");
         this.keyCount = MainData.getInstance().bagData.userBag.numItems(int(_loc2_[this._type].split("|")[0]));
         switch(param1)
         {
            case 0:
               this.ui.greenBox.visible = true;
               break;
            case 1:
               this.ui.purpleBox.visible = true;
               break;
            case 2:
               this.ui.orangeBox.visible = true;
         }
         this.ui.countInput.text = "1";
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.RONDOM_BOX_SHOW_OPEN_MORE,NoticeConst.RONDOM_BOX_SHOW_OPEN_END];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [this.ui.greenBoxMc,this.ui.purpleBoxMc,this.ui.orangeBoxMc];
         var _loc4_:Array = [this.ui.greenBox,this.ui.purpleBox,this.ui.orangeBox];
         switch(param1.getName())
         {
            case NoticeConst.RONDOM_BOX_SHOW_OPEN_MORE:
               _loc2_ = int(param1.getBody());
               (_loc4_[_loc2_] as DisplayObject).visible = false;
               (_loc3_[_loc2_] as MovieClip).visible = true;
               (_loc3_[_loc2_] as MovieClip).gotoAndPlay(1);
               break;
            case NoticeConst.RONDOM_BOX_SHOW_OPEN_END:
               _loc2_ = int(param1.getBody());
               _loc2_ = int(param1.getBody());
               (_loc4_[_loc2_] as DisplayObject).visible = true;
               (_loc3_[_loc2_] as MovieClip).visible = false;
               (_loc3_[_loc2_] as MovieClip).gotoAndStop(1);
         }
      }
      
      public function get proxy() : RondomBoxProxy
      {
         return facade.retrieveProxy(RondomBoxProxy.NAME) as RondomBoxProxy;
      }
      
      override public function onRemove() : void
      {
         this.ui.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         this._ui = null;
      }
      
      public function get ui() : RondomBoxOpenWindow
      {
         return this._ui;
      }
   }
}

