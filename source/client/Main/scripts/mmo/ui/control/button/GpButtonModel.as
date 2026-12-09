package mmo.ui.control.button
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mmo.ui.event.ButtonEvent;
   
   public class GpButtonModel extends ButtonModel
   {
      
      internal static var gpDict:Object = {};
      
      protected var _gpName:String;
      
      protected var _isCheck:Boolean;
      
      protected var selfClose:Boolean;
      
      public function GpButtonModel(param1:String = null, param2:Boolean = false)
      {
         super();
         this._gpName = param1;
         this._gpName && this.addTogpDict(this._gpName);
         this.selfClose = param2;
         this.init();
      }
      
      private function init() : void
      {
         this.addEventListener(MouseEvent.MOUSE_OVER,this.gpBtn_MouseOver);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.gpBtn_MouseOut);
         this.addEventListener(MouseEvent.CLICK,this.gpBtn_MouseClick);
      }
      
      protected function gpBtn_MouseOver(param1:MouseEvent) : void
      {
      }
      
      protected function gpBtn_MouseOut(param1:MouseEvent) : void
      {
      }
      
      protected function gpBtn_MouseClick(param1:MouseEvent) : void
      {
         if(this.selfClose)
         {
            if(this._isCheck)
            {
               this.turnOff();
            }
            else
            {
               this.turnOn();
            }
         }
         else
         {
            !this._isCheck && this.turnOn();
         }
      }
      
      protected function turnOn(param1:Boolean = true) : void
      {
         this._isCheck = true;
         this.updateGp();
         param1 && this.dispatchEvent(new Event(ButtonEvent.Button_turnOn));
      }
      
      protected function turnOff(param1:Boolean = true) : void
      {
         this._isCheck = false;
         param1 && this.dispatchEvent(new Event(ButtonEvent.Button_turnOff));
      }
      
      private function updateGp() : void
      {
         var _loc1_:GpButtonModel = null;
         if(!this._gpName)
         {
            return;
         }
         for each(_loc1_ in GpButtonModel.gpDict[this._gpName])
         {
            _loc1_ != this && (_loc1_.isCheck = false);
         }
      }
      
      public function set gpName(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         if(this._gpName)
         {
            _loc2_ = GpButtonModel.gpDict[this._gpName];
            _loc3_ = _loc2_.indexOf(this);
            if(_loc3_ != -1)
            {
               _loc2_.splice(_loc3_,1);
            }
            !_loc2_.length && delete GpButtonModel.gpDict[this._gpName];
         }
         this._gpName = param1;
         this.addTogpDict(this._gpName);
      }
      
      public function get isCheck() : Boolean
      {
         return this._isCheck;
      }
      
      public function set isCheck(param1:Boolean) : void
      {
         if(!param1)
         {
            this.turnOff();
         }
         else
         {
            this.turnOn();
         }
      }
      
      public function get gpName() : String
      {
         return this._gpName;
      }
      
      private function addTogpDict(param1:String) : void
      {
         if(!GpButtonModel.gpDict[param1])
         {
            GpButtonModel.gpDict[param1] = [this];
         }
         else
         {
            GpButtonModel.gpDict[param1].push(this);
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = GpButtonModel.gpDict[this._gpName];
         if(_loc1_)
         {
            _loc2_ = _loc1_.indexOf(this);
            if(_loc2_ != -1)
            {
               _loc1_.splice(_loc2_,1);
            }
            !_loc1_.length && delete GpButtonModel.gpDict[this._gpName];
         }
         super.dispose();
      }
   }
}

