package matchBall.view
{
   import flash.display.*;
   import flash.events.*;
   import flash.text.*;
   import flash.utils.Timer;
   import game.manager.AssetManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   
   public class PointBurst extends Sprite
   {
      
      private static const fontFace:String = "Arial";
      
      private static const fontSize:int = 20;
      
      private static const fontBold:Boolean = false;
      
      private static const fontColor:Number = 16777215;
      
      private static const animSteps:int = 10;
      
      private static const animStepTime:int = 50;
      
      private static const startScale:Number = 0;
      
      private static const endScale:Number = 2;
      
      private var tField:Label;
      
      private var burstSprite:Sprite;
      
      private var parentMC:*;
      
      private var animTimer:Timer;
      
      private var burnMC:MovieClip;
      
      public function PointBurst(param1:*, param2:Object, param3:Number, param4:Number, param5:int)
      {
         super();
         var _loc6_:TextFormat = new TextFormat();
         _loc6_.font = fontFace;
         _loc6_.size = fontSize;
         _loc6_.bold = fontBold;
         _loc6_.color = fontColor;
         _loc6_.align = "center";
         this.tField = new Label("",TextFormatLib.format_0xFF0000_14px);
         this.tField.text = String(param2);
         this.tField.x = -(this.tField.width / 2);
         this.tField.y = -(this.tField.height / 2);
         this.burnMC = new MovieClip();
         this.burnMC = AssetManager.getMc("elementBurn" + param5);
         this.burnMC.visible = false;
         this.burnMC.gotoAndStop(1);
         this.burnMC.addEventListener(Event.COMPLETE,this.onPlayComplete);
         this.burstSprite = new Sprite();
         this.burstSprite.x = param3;
         this.burstSprite.y = param4;
         this.burstSprite.alpha = 0;
         this.burstSprite.addChild(this.burnMC);
         this.parentMC = param1;
         this.parentMC.addChild(this.burstSprite);
         this.animTimer = new Timer(animStepTime,animSteps);
         this.animTimer.addEventListener(TimerEvent.TIMER,this.rescaleBurst);
         this.animTimer.addEventListener(TimerEvent.TIMER_COMPLETE,this.removeBurst);
         this.animTimer.start();
         this.burnMC.visible = true;
         this.burnMC.gotoAndPlay(1);
      }
      
      private function onPlayComplete(param1:Event) : void
      {
         this.burnMC.visible = false;
         this.burnMC.gotoAndStop(1);
      }
      
      public function rescaleBurst(param1:TimerEvent) : void
      {
         var _loc2_:Number = param1.target.currentCount / animSteps;
         this.burstSprite.scaleX = (1 - _loc2_) * startScale + _loc2_ * endScale;
         this.burstSprite.scaleY = (1 - _loc2_) * startScale + _loc2_ * endScale;
         this.burstSprite.alpha = 1 - _loc2_;
      }
      
      public function removeBurst(param1:TimerEvent) : void
      {
         if(Boolean(this.burstSprite) && Boolean(this.burstSprite.parent))
         {
            this.burstSprite.parent.removeChild(this.burstSprite);
         }
         this.tField = null;
         this.burstSprite = null;
         delete global[this];
      }
   }
}

