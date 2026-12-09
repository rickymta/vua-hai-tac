package game.modules.world.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.events.PageNavigatorEvent;
   import game.modules.world.view.OrderWindow;
   import game.modules.world.view.com.OrderItem;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class OrderWindowMediator extends Mediator
   {
      
      public static const NAME:String = "world_OrderWindowMediator";
      
      public var _view:OrderWindow;
      
      public function OrderWindowMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._view = param2 as OrderWindow;
         this._view.page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.pageChange);
         this._view.btnFast.addEventListener(MouseEvent.CLICK,this.clickfast);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PORT_LOOKKITCHENINFO,NoticeConst.SC_PORT_LOOKORDERIFNO,NoticeConst.SC_PORT_PLACEORDER,NoticeConst.SC_PORT_CLEARORDERCD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:OrderItem = null;
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_PORT_LOOKORDERIFNO:
               if(_loc2_.uid == this._view.uid)
               {
                  this._view.refreshTarget(_loc2_);
               }
               else
               {
                  this._view.refreshSelf(_loc2_);
               }
               break;
            case NoticeConst.SC_PORT_PLACEORDER:
               this._view.orderReturn(_loc2_);
               break;
            case NoticeConst.SC_PORT_CLEARORDERCD:
               this._view.clearCD();
               if(OrderWindow.autoOrderItem)
               {
                  _loc3_ = OrderWindow.autoOrderItem;
                  OrderWindow.autoOrderItem = null;
                  _loc3_.dispatchEvent(new Event(OrderItem.OrderButtonEvent));
               }
         }
      }
      
      override public function onRegister() : void
      {
      }
      
      private function clickfast(param1:Event) : void
      {
         var mValue:int = 0;
         var _confirmCallback:Function = null;
         var event:Event = param1;
         _confirmCallback = function():void
         {
            if(MainData.getInstance().userData.gold_num < mValue)
            {
               OrderWindow.autoOrderItem = null;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.230")});
               return;
            }
            sendNotification(NoticeConst.CS_PORT_CLEARORDERCD);
         };
         var value:Number = this._view.myOrder_time - TimeManager.getInstance().getTime() / 1000;
         if(value <= 0)
         {
            OrderWindow.autoOrderItem = null;
            return;
         }
         mValue = Math.ceil(value / 60);
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_OrderCD))
         {
            _confirmCallback();
         }
         else
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("Globalization.229"),mValue),_confirmCallback,null,0,true);
         }
      }
      
      private function pageChange(param1:PageNavigatorEvent) : void
      {
         this._view.refreshPage(param1.currentPage);
      }
   }
}

