package mmo.ui.control.customTooltip
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import util.DisplayHelper;
   
   public class CustomToolTipManager extends EventDispatcher
   {
      
      private static var _instance:CustomToolTipManager;
      
      private var _mainContainer:DisplayObjectContainer;
      
      private var tipTargetDiction:Dictionary;
      
      private var tipTempleteDiction:Dictionary;
      
      private var currentTip:AbToolTipContainer;
      
      private var postionType:String = "rightTop";
      
      private var flag:int = 0;
      
      public function CustomToolTipManager()
      {
         super();
      }
      
      public static function get instance() : CustomToolTipManager
      {
         if(!_instance)
         {
            _instance = new CustomToolTipManager();
            _instance.ini();
         }
         return _instance;
      }
      
      public function ini() : void
      {
         if(!this.tipTargetDiction)
         {
            this.tipTargetDiction = new Dictionary(true);
         }
         if(!this.tipTempleteDiction)
         {
            this.tipTempleteDiction = new Dictionary(true);
         }
      }
      
      public function hasElement(param1:IToolTipAble) : Boolean
      {
         return this.tipTargetDiction[param1] != null;
      }
      
      public function add(param1:IToolTipAble, param2:int = 0) : void
      {
         this.flag = param2;
         var _loc3_:AbToolTipContainer = this.getTipInstance(param1);
         _loc3_.upCountNumber();
         this.tipTargetDiction[param1] = _loc3_;
         this.addListenerTotarget(param1 as DisplayObject);
      }
      
      public function remove(param1:IToolTipAble, param2:Boolean = true) : void
      {
         this.removeListenerTotarget(param1 as DisplayObject);
         var _loc3_:AbToolTipContainer = this.tipTargetDiction[param1];
         if(_loc3_)
         {
            _loc3_.downCountNumber();
            if(param2 && _loc3_.count <= 0)
            {
               (this.tipTargetDiction[param1] as AbToolTipContainer).dispose();
               delete this.tipTargetDiction[param1];
               delete this.tipTempleteDiction[param1.toolTipContentClass];
            }
         }
         this.removeTip();
      }
      
      public function removeTip() : void
      {
         if(Boolean(this.currentTip) && this.currentTip.parent != null)
         {
            DisplayHelper.removeFromStage(this.currentTip);
         }
      }
      
      public function dispose() : void
      {
         this.releaseTipData();
         this._mainContainer = null;
      }
      
      public function releaseTipData() : void
      {
         var _loc1_:* = undefined;
         if(this.currentTip)
         {
            DisplayHelper.removeFromStage(this.currentTip);
            this.currentTip = null;
         }
         for(_loc1_ in this.tipTargetDiction)
         {
            this.remove(_loc1_ as IToolTipAble,false);
         }
         this.tipTargetDiction = new Dictionary(true);
         this.tipTempleteDiction = new Dictionary(true);
         this.currentTip = null;
      }
      
      private function getTipInstance(param1:IToolTipAble) : AbToolTipContainer
      {
         if(Boolean(param1) && !this.tipTempleteDiction[param1.toolTipContentClass])
         {
            this.tipTempleteDiction[param1.toolTipContentClass] = new param1.toolTipContentClass();
         }
         return this.tipTempleteDiction[param1.toolTipContentClass];
      }
      
      private function addListenerTotarget(param1:DisplayObject) : void
      {
         if(param1)
         {
            param1.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
            param1.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
            if(this.flag != 1)
            {
               param1.addEventListener(Event.REMOVED_FROM_STAGE,this.onRemove);
            }
         }
      }
      
      protected function onRemove(param1:Event) : void
      {
         if(param1.target is IToolTipAble)
         {
            this.removeListenerTotarget(param1.target as DisplayObject);
            this.remove(param1.target as IToolTipAble);
         }
      }
      
      private function removeListenerTotarget(param1:DisplayObject) : void
      {
         if(param1)
         {
            param1.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
            param1.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
            if(param1.hasEventListener(Event.REMOVED_FROM_STAGE))
            {
               param1.removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemove);
            }
         }
      }
      
      private function getPostion(param1:DisplayObject, param2:DisplayObject) : Point
      {
         var _loc4_:Point = null;
         var _loc3_:Rectangle = param1.getBounds(this.mainContainer);
         switch(this.postionType)
         {
            case UISprite.LEFT_TOP:
               _loc4_ = _loc3_.topLeft;
               break;
            case UISprite.LEFT_BOTTOM:
               _loc4_ = _loc3_.bottomRight;
               _loc4_.x -= _loc3_.width;
               break;
            case UISprite.LEFT_MIDDLE:
               _loc4_ = _loc3_.topLeft;
               _loc4_.y += _loc3_.height / 2;
               break;
            case UISprite.CENTER_TOP:
               _loc4_ = _loc3_.topLeft;
               _loc4_.x += _loc3_.width / 2;
               break;
            case UISprite.CENTER_BOTTOM:
               _loc4_ = _loc3_.bottomRight;
               _loc4_.x -= _loc3_.width / 2;
               break;
            case UISprite.CENTER_MIDDLE:
               _loc4_ = _loc3_.topLeft;
               _loc4_.x += _loc3_.width / 2;
               _loc4_.y += _loc3_.height / 2;
               break;
            case UISprite.RIGHT_TOP:
               _loc4_ = _loc3_.topLeft;
               _loc4_.x += _loc3_.width;
               break;
            case UISprite.RIGHT_MIDDLE:
               _loc4_ = _loc3_.topLeft;
               _loc4_.x += _loc3_.width / 2;
               break;
            default:
               return new Point();
         }
         _loc4_.x > Core.stgW - param2.width - 3 && (_loc4_.x = Core.stgW - param2.width - 3);
         _loc4_.x < 0 && (_loc4_.x = 0);
         _loc4_.y > Core.stgH - param2.height && (_loc4_.y = Core.stgH - param2.height);
         return _loc4_;
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = param1.currentTarget as DisplayObject;
         var _loc3_:AbToolTipContainer = this.tipTargetDiction[_loc2_];
         var _loc4_:IToolTipAble = param1.currentTarget as IToolTipAble;
         if(!_loc3_)
         {
            PopUpCenter.alertWin("error::CustomToolTipManager:: line 275");
            return;
         }
         if(_loc4_)
         {
            if(!_loc3_.parent)
            {
               this.mainContainer.addChild(_loc3_);
            }
            if(this.tipTargetDiction[_loc2_])
            {
               (this.tipTargetDiction[_loc2_] as AbToolTipContainer).show(_loc4_.toolTipData);
            }
         }
         var _loc5_:Point = this.getPostion(_loc2_,_loc3_);
         _loc3_.x = _loc5_.x;
         _loc3_.y = _loc5_.y;
         if(this.currentTip != _loc3_)
         {
            DisplayHelper.removeFromStage(this.currentTip);
            this.currentTip = _loc3_;
         }
         if(!_loc2_.hasEventListener(MouseEvent.MOUSE_OUT))
         {
            _loc2_.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = param1.currentTarget as DisplayObject;
         var _loc3_:AbToolTipContainer = this.tipTargetDiction[_loc2_];
         DisplayHelper.removeFromStage(_loc3_);
      }
      
      public function get mainContainer() : DisplayObjectContainer
      {
         if(this._mainContainer == null)
         {
            if(Core.topView != null)
            {
               this._mainContainer = Core.topView;
            }
            else
            {
               if(Core.mainView == null)
               {
                  throw new Error("自定义tooltip未设置容器");
               }
               this._mainContainer = Core.mainView;
            }
         }
         return this._mainContainer;
      }
      
      public function set mainContainer(param1:DisplayObjectContainer) : void
      {
         this._mainContainer = param1;
      }
   }
}

