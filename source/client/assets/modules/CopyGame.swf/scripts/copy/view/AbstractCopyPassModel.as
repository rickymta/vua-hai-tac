package copy.view
{
   import com.greensock.TweenLite;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.getDefinitionByName;
   
   public class AbstractCopyPassModel extends Sprite
   {
      
      protected var $ui:Object;
      
      private var _effect:MovieClip;
      
      public function AbstractCopyPassModel()
      {
         super();
         this.$ui = this.getUI();
         this._effect = new (getDefinitionByName("copy.CopyPassEffects") as Class)();
         var _loc1_:Point = this.getEffectPosition();
         this._effect.x = _loc1_.x;
         this._effect.y = _loc1_.y;
         addChild(this.$ui as DisplayObject);
         addChild(this._effect);
         this.$ui.confirmBtn.addEventListener(MouseEvent.CLICK,this.onClick);
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedFromStage);
      }
      
      public function getWidth() : Number
      {
         return this.$ui.width;
      }
      
      public function getHeight() : Number
      {
         return this.$ui.height;
      }
      
      protected function getEffectPosition() : Point
      {
         return new Point(179,71);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.$ui.mouseEnabled = this.$ui.mouseChildren = false;
         TweenLite.to(this.$ui,0.5,{
            "alpha":0,
            "onComplete":this.removeThis
         });
         TweenLite.to(this._effect,0.5,{
            "alpha":0,
            "onComplete":this.removeThis
         });
      }
      
      private function removeThis() : void
      {
         this.$ui.mouseEnabled = this.$ui.mouseChildren = true;
         TweenLite.killTweensOf(this.$ui);
         parent && parent.removeChild(this);
         this.$ui.alpha = 1;
         dispatchEvent(new Event("onConfiremed"));
      }
      
      private function onRemovedFromStage(param1:Event) : void
      {
         this.clear();
      }
      
      protected function clear() : void
      {
      }
      
      protected function getUI() : Sprite
      {
         return null;
      }
      
      public function setData(param1:Object) : void
      {
      }
   }
}

