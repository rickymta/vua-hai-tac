package cruise.view.mc.component
{
   import cruise.manager.CruiseManager;
   import flash.display.Sprite;
   import flash.events.Event;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   
   public class WheelPointer extends Sprite
   {
      
      private static const perTurnRadiusMax:Number = 27.5;
      
      private static const minSpeed:int = 3;
      
      private var perTurnRadius:Number = 2;
      
      private var endRadiusValue:Number;
      
      private var currentRadiusValue:Number = 0;
      
      private var _turner:Sprite;
      
      private var _beginEnd:Boolean = false;
      
      private var _playFrames:int = 0;
      
      public var endDirection:Number;
      
      public function WheelPointer()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("cruisePointerBg");
         this.addChild(_loc1_);
         this._turner = new Sprite();
         this._turner.x = _loc1_.width / 2;
         this._turner.y = _loc1_.height / 2;
         this.addChild(this._turner);
         var _loc2_:UISkin = UIManager.getUISkin("cruisePointer");
         _loc2_.x = -(_loc2_.width >> 1);
         _loc2_.y = -(_loc2_.height >> 1) - 10;
         this._turner.addChild(_loc2_);
      }
      
      public function beginTurn(param1:Number) : void
      {
         this.perTurnRadius = perTurnRadiusMax;
         this.endRadiusValue = -1;
         this.currentRadiusValue = this._turner.rotation = 0;
         this._beginEnd = false;
         this._playFrames = 0;
         this.endDirection = param1;
         this.addEventListener(Event.ENTER_FRAME,this.doTurn);
      }
      
      public function endTurn(param1:int, param2:Boolean = false) : void
      {
         if(param2)
         {
            this.endRadiusValue = -1;
            this._beginEnd = false;
            if(param1 != -1)
            {
               this._turner.rotation = param1;
            }
            this.removeEventListener(Event.ENTER_FRAME,this.doTurn);
            this.parent && this.parent.removeChild(this);
            return;
         }
         this._beginEnd = true;
         this.endRadiusValue = param1;
      }
      
      private function doTurn(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         ++this._playFrames;
         if(this._playFrames == 30)
         {
            this.endTurn(this.endDirection);
         }
         this.currentRadiusValue += this.perTurnRadius;
         this.currentRadiusValue %= 360;
         if(this._beginEnd && this.perTurnRadius > 1)
         {
            this.perTurnRadius -= 0.4;
            this.perTurnRadius = Math.max(this.perTurnRadius,minSpeed);
            _loc3_ = this.perTurnRadius == minSpeed;
            _loc4_ = int(this.endRadiusValue + 360 - this.currentRadiusValue) % 360;
            if(_loc3_ && _loc4_ < 30)
            {
               this.perTurnRadius = 1;
            }
         }
         this._turner.rotation = this.currentRadiusValue;
         if(this.endRadiusValue == -1)
         {
            return;
         }
         var _loc2_:Number = Math.abs(this.currentRadiusValue - this.endRadiusValue);
         if(this.perTurnRadius == 1 && _loc2_ <= 1)
         {
            this._turner.rotation = this.endRadiusValue;
            this.endRadiusValue = -1;
            this._beginEnd = false;
            this.currentRadiusValue = (this.currentRadiusValue >> 0) % 360;
            this.removeEventListener(Event.ENTER_FRAME,this.doTurn);
            this.dispatchEvent(new Event(CruiseManager.POINTER_MOVE_COMPLETE));
            this.parent && this.parent.removeChild(this);
         }
      }
      
      public function dispose() : void
      {
         this.removeEventListener(Event.ENTER_FRAME,this.doTurn);
      }
   }
}

