package mmo.ui.control.label
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.ui.Mouse;
   import flash.ui.MouseCursor;
   import flash.utils.Dictionary;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.IDispose;
   
   public class Label extends TextField implements IDispose
   {
      
      private var _buttonMode:Boolean;
      
      private var dicEvent:Object = {};
      
      public function Label(param1:String = "", param2:TextFormat = null, param3:Array = null, param4:Boolean = true, param5:Boolean = false)
      {
         super();
         this.autoSize = param4 ? "left" : "none";
         this.defaultTextFormat = param2 || TextFormatLib.white_14px;
         this.filters = param3 || [FilterLib.glow_0x272727];
         this.selectable = param5;
         this.text = param1;
      }
      
      override public function set text(param1:String) : void
      {
         if(!param1)
         {
            param1 = "";
         }
         super.text = param1;
      }
      
      public function setText(param1:String, param2:uint = 0) : void
      {
         var _loc3_:Rectangle = null;
         this.text = param1;
         if(param2 == 0 || param1 == "")
         {
            return;
         }
         if(this.width > param2)
         {
            while(true)
            {
               this.height;
               _loc3_ = this.getCharBoundaries(param1.length - 1);
               if(!(Boolean(!_loc3_) && Boolean(param1.length) || Boolean(_loc3_) && Boolean(_loc3_.x > param2)))
               {
                  break;
               }
               param1 = param1.substr(0,param1.length - 1);
               this.text = param1;
            }
            this.text += "...";
         }
      }
      
      public function set buttonMode(param1:Boolean) : void
      {
         this._buttonMode = param1;
         if(this._buttonMode)
         {
            this.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
            this.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
         }
         else
         {
            this.removeEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
            this.removeEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
         }
      }
      
      private function mouseOver(param1:Event) : void
      {
         Mouse.cursor = MouseCursor.BUTTON;
      }
      
      private function mouseOut(param1:Event) : void
      {
         Mouse.cursor = MouseCursor.AUTO;
      }
      
      public function get buttonMode() : Boolean
      {
         return this._buttonMode;
      }
      
      override public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         var _loc6_:Dictionary = null;
         if(!this.dicEvent[param1])
         {
            this.dicEvent[param1] = {
               "useCap":new Dictionary(),
               "noCap":new Dictionary()
            };
         }
         _loc6_ = param3 ? this.dicEvent[param1].useCap : this.dicEvent[param1].noCap;
         _loc6_[param2] = true;
         super.addEventListener(param1,param2,param3,param4,param5);
      }
      
      override public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         if(!this.dicEvent[param1])
         {
            return;
         }
         var _loc4_:Dictionary = param3 ? this.dicEvent[param1].useCap : this.dicEvent[param1].noCap;
         delete _loc4_[param2];
         super.removeEventListener(param1,param2,param3);
      }
      
      public function clearAllEvent() : void
      {
         var _loc1_:String = null;
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         for(_loc1_ in this.dicEvent)
         {
            _loc2_ = this.dicEvent[_loc1_];
            for(_loc3_ in _loc2_.useCap)
            {
               delete _loc2_.useCap[_loc3_];
               super.removeEventListener(_loc1_,_loc3_ as Function,true);
            }
            for(_loc4_ in _loc2_.noCap)
            {
               delete _loc2_.noCap[_loc4_];
               super.removeEventListener(_loc1_,_loc4_ as Function,false);
            }
            delete this.dicEvent[_loc1_];
         }
      }
      
      public function dispose() : void
      {
         this.clearAllEvent();
         super.filters = null;
      }
      
      public function getWidth() : Number
      {
         return this.width;
      }
   }
}

