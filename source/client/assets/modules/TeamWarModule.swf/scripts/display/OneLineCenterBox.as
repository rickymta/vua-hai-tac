package display
{
   import flash.display.DisplayObject;
   import mmo.ui.container.UIBox;
   
   public class OneLineCenterBox extends UIBox
   {
      
      private var maxHeightTarget:DisplayObject;
      
      public function OneLineCenterBox()
      {
         super();
      }
      
      protected function getMaxHeightTarget() : void
      {
         var _loc2_:DisplayObject = null;
         var _loc1_:int = int(this.numChildren);
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_)
         {
            this.getChildAt(_loc3_);
            this.checkMaxtarget(_loc2_);
            _loc3_++;
         }
      }
      
      protected function checkMaxtarget(param1:DisplayObject) : void
      {
         if(this.maxHeightTarget == null)
         {
            this.maxHeightTarget = param1;
         }
         else if(this.maxHeightTarget.height < param1.height)
         {
            this.maxHeightTarget = param1;
         }
      }
      
      override protected function refreshByLineStyle() : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:DisplayObject = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:int = int(this.numChildren);
         var _loc6_:uint = 0;
         while(_loc6_ < _loc1_)
         {
            _loc2_ = this.getChildAt(_loc6_);
            if(_loc6_ > 0)
            {
               _loc3_ = this.getChildAt(_loc6_ - 1);
            }
            if(_loc3_ != null)
            {
               _loc4_ = this.leftSpace + _loc3_.x + _loc3_.width + this.rowSpace;
            }
            else
            {
               _loc4_ = this.leftSpace + _loc6_ * (_loc2_.width + this.rowSpace);
            }
            if(_loc2_ != this.maxHeightTarget)
            {
               _loc5_ = this.topSpace + (this.maxHeightTarget.height - _loc2_.height) / 2;
            }
            else
            {
               _loc5_ = int(this.topSpace);
            }
            if(_loc4_ != _loc2_.x || _loc5_ != _loc2_.y)
            {
               _loc2_.x = _loc4_;
               _loc2_.y = _loc5_;
            }
            _loc6_++;
         }
      }
      
      override public function addChild(param1:DisplayObject) : DisplayObject
      {
         super.addChild(param1);
         this.checkMaxtarget(param1);
         return param1;
      }
      
      override public function removeChild(param1:DisplayObject) : DisplayObject
      {
         super.removeChild(param1);
         if(this.maxHeightTarget == param1)
         {
            this.maxHeightTarget = null;
            this.getMaxHeightTarget();
         }
         return param1;
      }
      
      override public function addChildAt(param1:DisplayObject, param2:int) : DisplayObject
      {
         super.addChildAt(param1,param2);
         this.checkMaxtarget(param1);
         return param1;
      }
      
      override public function removeChildAt(param1:int) : DisplayObject
      {
         var _loc2_:DisplayObject = super.removeChildAt(param1);
         if(this.maxHeightTarget == _loc2_)
         {
            this.maxHeightTarget = null;
            this.getMaxHeightTarget();
         }
         return _loc2_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.maxHeightTarget = null;
      }
   }
}

