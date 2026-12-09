package mmo.ui.control.progressBar
{
   import com.greensock.TweenMax;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class SkinableLabelProgressBar extends ProgressBar
   {
      
      protected var skin:UISkin;
      
      protected var skinFixPosition:Point;
      
      protected var label:Label;
      
      private var percent:Number;
      
      public function SkinableLabelProgressBar(param1:UISkin = null, param2:UISkin = null, param3:UISkin = null, param4:Point = null, param5:int = 120)
      {
         super(param1,param2,param5);
         this.skin = param3;
         if(this.skin != null)
         {
            this.addChildAt(this.skin,0);
         }
         this.skinFixPosition = param4;
         if(param4 == null)
         {
            param4 = new Point();
         }
         else
         {
            this.skin.width = param5 - this.skinFixPosition.x;
            this.skin.x = this.skinFixPosition.x;
            this.skin.y = this.skinFixPosition.y;
         }
         this.label = new Label();
         this.addChild(this.label);
      }
      
      override public function updateProgress(param1:Number, param2:Boolean = false) : void
      {
         this.nowPro = param1;
         if(this.nowPro <= 0)
         {
            this.proSkin.visible = false;
            this.proSkin.width = 0.01;
            return;
         }
         this.proSkin.visible = true;
         TweenMax.killTweensOf(this.proSkin);
         if(param2)
         {
            TweenMax.to(this.proSkin,this.cueSpeed,{"width":this.cueMaxLen * param1 - 4 >> 0});
         }
         else
         {
            this.proSkin.width = this.cueMaxLen * param1 - 4 >> 0;
         }
      }
      
      override public function updateProgressByVal(param1:int, param2:int, param3:Boolean = false) : void
      {
         if(param1 > param2)
         {
            param2 = param1;
         }
         var _loc4_:Number = param1 / param2;
         this.percent = _loc4_;
         _loc4_ = 0;
         param2 == 0 && (_loc4_);
         this.updateProgress(_loc4_,param3);
      }
      
      public function setLabelPara(param1:TextFormat, param2:Array) : void
      {
         this.label.defaultTextFormat = param1;
         this.label.filters = param2;
      }
      
      public function titleString(param1:String) : void
      {
         this.label.text = param1;
         this.label.x = this.proSkin.x + (this.width + this.skinFixPosition.x - this.label.width) / 2;
         this.label.y = this.proSkin.y + (this.proSkin.height - this.label.height) / 2 - 1;
      }
      
      public function get currentPencent() : Number
      {
         return this.percent;
      }
   }
}

