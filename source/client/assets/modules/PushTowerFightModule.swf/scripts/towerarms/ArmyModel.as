package towerarms
{
   import com.greensock.TweenLite;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.ui.Mouse;
   import flash.ui.MouseCursor;
   import flash.ui.MouseCursorData;
   import flash.utils.getDefinitionByName;
   import game.behavior.BehaviorManager;
   import game.behavior.SetDisplayObjectGray;
   import game.manager.AssetManager;
   import mmo.ui.control.UISprite;
   
   public class ArmyModel extends BaseModel
   {
      
      public static const BORNED:String = "borned";
      
      public static const EFFECTS_BORN:int = 0;
      
      private var _topEffectsLayer:UISprite;
      
      private var _bottomEffectsLayer:UISprite;
      
      private var _isAttack:Boolean;
      
      private var _isMession:Boolean;
      
      private var _attackEffectsTop:MovieClip;
      
      private var _attackEffectsBottom:MovieClip;
      
      private var _messionEffectsTop:MovieClip;
      
      private var _messionEffectsBottom:MovieClip;
      
      private var _messionEffects:Boolean;
      
      private var _attackEffects:Boolean;
      
      public function ArmyModel(param1:String = "")
      {
         super(param1);
         this._bottomEffectsLayer = new UISprite();
         addChildAt(this._bottomEffectsLayer,0);
         this._topEffectsLayer = new UISprite();
         addChild(this._topEffectsLayer);
         addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         addEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
      }
      
      private function onRollOut(param1:MouseEvent) : void
      {
         Mouse.cursor = MouseCursor.AUTO;
      }
      
      private function onRollOver(param1:MouseEvent) : void
      {
         var _loc2_:MouseCursorData = new MouseCursorData();
         _loc2_.data = Vector.<BitmapData>([AssetManager.getImgData("copy_battle")]);
         Mouse.registerCursor("battle",_loc2_);
         Mouse.cursor = "battle";
      }
      
      override protected function onComplete(param1:Event) : void
      {
         var _loc2_:DisplayObject = $ldr.content;
         this._topEffectsLayer.y = -_loc2_.height;
      }
      
      public function get isAttack() : Boolean
      {
         return this._isAttack;
      }
      
      public function set isAttack(param1:Boolean) : void
      {
         this._isAttack = param1;
      }
      
      public function get isMession() : Boolean
      {
         return this._isMession;
      }
      
      public function set isMession(param1:Boolean) : void
      {
         this._isMession = param1;
      }
      
      public function playEffects(param1:int) : void
      {
         var effectsType:int = param1;
         switch(effectsType)
         {
            case 0:
               if(visible)
               {
                  alpha = 0;
                  TweenLite.to(this,2,{
                     "alpha":1,
                     "onComplete":function():void
                     {
                        dispatchEvent(new Event(BORNED));
                     }
                  });
               }
               else
               {
                  dispatchEvent(new Event(BORNED));
               }
         }
      }
      
      public function setState(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean) : void
      {
         if(param1)
         {
            if(param2)
            {
               visible = false;
               BehaviorManager.getInstance().removeBehavior(SetDisplayObjectGray,$ldr);
            }
            else
            {
               visible = true;
               this.setAttackEffects(false);
               this.setMessionEffects(param4);
               BehaviorManager.getInstance().removeBehavior(SetDisplayObjectGray,$ldr);
            }
            return;
         }
         if(param3)
         {
            if(param5)
            {
               this.setMessionEffects(param4);
               visible = true;
               this.setAttackEffects(param6);
               if(param6)
               {
                  BehaviorManager.getInstance().removeBehavior(SetDisplayObjectGray,$ldr);
               }
               else
               {
                  BehaviorManager.getInstance().addBehaviorAt(SetDisplayObjectGray,$ldr);
               }
               return;
            }
         }
         visible = false;
      }
      
      private function setMessionEffects(param1:Boolean) : void
      {
         if(this._messionEffects != param1)
         {
            this._messionEffects = param1;
            if(this._messionEffects)
            {
               this.addMessionEffects();
            }
            else
            {
               this.removeMessionEffects();
            }
         }
      }
      
      private function setAttackEffects(param1:Boolean) : void
      {
         if(this._attackEffects != param1)
         {
            this._attackEffects = param1;
            if(this._attackEffects)
            {
               this.addAttackEffects();
            }
            else
            {
               this.removeAttackEffects();
            }
         }
      }
      
      private function addAttackEffects() : void
      {
         this._attackEffectsTop = this._attackEffectsTop || new (getDefinitionByName("copy.BlueArrowEffects") as MovieClip)();
         this._attackEffectsTop.play();
         this._attackEffectsBottom = this._attackEffectsBottom || new (getDefinitionByName("copy.BlueCircleEffects") as MovieClip)();
         this._attackEffectsBottom.play();
         this._topEffectsLayer.addChild(this._attackEffectsTop);
         this._bottomEffectsLayer.addChild(this._attackEffectsBottom);
      }
      
      private function removeAttackEffects() : void
      {
         this._attackEffectsTop && this.disposeAndStop(this._attackEffectsTop);
         this._attackEffectsBottom && this.disposeAndStop(this._attackEffectsBottom);
      }
      
      private function addMessionEffects() : void
      {
         this._messionEffectsTop = this._messionEffectsTop || new (getDefinitionByName("copy.YellowArrowEffects") as MovieClip)();
         this._messionEffectsTop.play();
         this._messionEffectsBottom = this._messionEffectsBottom || new (getDefinitionByName("copy.YellowCircleEffects") as MovieClip)();
         this._messionEffectsBottom.play();
         this._topEffectsLayer.addChild(this._messionEffectsTop);
         this._bottomEffectsLayer.addChild(this._messionEffectsBottom);
      }
      
      private function removeMessionEffects() : void
      {
         this._messionEffectsTop && this.disposeAndStop(this._messionEffectsTop);
         this._messionEffectsBottom && this.disposeAndStop(this._messionEffectsBottom);
      }
      
      private function disposeAndStop(param1:MovieClip) : void
      {
         param1.stop();
         param1.parent && param1.parent.removeChild(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.removeAttackEffects();
         this.removeMessionEffects();
      }
   }
}

