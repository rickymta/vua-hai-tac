package mmo.ui.control.itemEffect
{
   import com.greensock.TweenLite;
   import flash.geom.Point;
   import game.modules.mainUI.mediator.BottomCapabilityMediator;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.SlotTemplete;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ItemEffectMediator extends Mediator
   {
      
      public static const NAME:String = "ItemEffectMediator";
      
      private var _time:Number = 1;
      
      private var _scaleX:Number = 0.3;
      
      private var _scaleY:Number = 0.3;
      
      private var _visible:Boolean = false;
      
      private var _alpha:Number = 1;
      
      private var _bagPoint:Point;
      
      public function ItemEffectMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      private function itemToBag(param1:Array, param2:Point) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Slot = null;
         var _loc5_:SlotItem = null;
         this._bagPoint = BottomCapabilityMediator(facade.retrieveMediator(BottomCapabilityMediator.NAME)).getBagPoint();
         for each(_loc3_ in param1)
         {
            if(_loc3_.item != null)
            {
               _loc4_ = new Slot();
               _loc4_.mouseEnabled = false;
               _loc4_.mouseChildren = false;
               _loc5_ = new SlotItem();
               _loc5_.item = _loc3_.item;
               _loc4_.setItem(_loc5_,false,false,false,false);
               this.handlerPoint(_loc4_,_loc3_.point,param2);
            }
         }
      }
      
      private function completeHandler(param1:Slot) : void
      {
         Core.topView && Core.topView.removeChild(param1);
         param1.dispose();
         param1 = null;
      }
      
      private function itemToBagEffect(param1:Array, param2:Point) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Slot = null;
         var _loc5_:SlotTemplete = null;
         this._bagPoint = BottomCapabilityMediator(facade.retrieveMediator(BottomCapabilityMediator.NAME)).getBagPoint();
         if(param1 != null && param1.length != 0)
         {
            for each(_loc3_ in param1)
            {
               if(_loc3_.tempId != null)
               {
                  _loc4_ = new Slot();
                  _loc5_ = new SlotTemplete();
                  _loc5_.tempID = _loc3_.tempId;
                  _loc4_.setItem(_loc5_,false,false,false,false);
                  this.handlerPoint(_loc4_,_loc3_.point,param2);
               }
            }
         }
      }
      
      private function handlerPoint(param1:Slot, param2:Point, param3:Point) : void
      {
         if(param2 != null)
         {
            param1.x = param2.x;
            param1.y = param2.y;
         }
         else
         {
            param1.x = Core.stgW - param1.width >> 1;
            param1.y = Core.stgH - param1.height >> 1;
         }
         if(param3 != null)
         {
            this._bagPoint.x = param3.x;
            this._bagPoint.y = param3.y;
         }
         Core.topView.addChild(param1);
         TweenLite.to(param1,this._time,{
            "delay":0.5,
            "x":this._bagPoint.x,
            "y":this._bagPoint.y,
            "scaleX":this._scaleX,
            "scaleY":this._scaleY,
            "visible":this._visible,
            "alpha":this._alpha,
            "onComplete":this.completeHandler,
            "onCompleteParams":[param1]
         });
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.ITEM_EFFECT:
               if(param1.getBody() != null)
               {
                  this.itemToBag(param1.getBody().itemInfo,param1.getBody().bagPoint);
               }
               break;
            case NoticeConst.ITEM_EFFECT_CHIP:
               if(param1.getBody() != null)
               {
                  this.itemToBagEffect(param1.getBody().itemInfo,param1.getBody().bagPoint);
               }
               break;
            case NoticeConst.STAGE_RESIZE:
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.ITEM_EFFECT,NoticeConst.STAGE_RESIZE,NoticeConst.ITEM_EFFECT_CHIP];
      }
   }
}

