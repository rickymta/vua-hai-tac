package mmo.ui.control.progressBar
{
   import com.greensock.TweenMax;
   import flash.text.TextFormat;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class ProgressBarModel extends UISprite
   {
      
      protected var bgSkin:UISkin;
      
      protected var proSkin:UISkin;
      
      protected var cueMaxLen:int;
      
      protected var cueSpeed:Number = 0.6;
      
      protected var nowPro:Number = 0;
      
      protected var maxValue:Number;
      
      protected var curValue:Number;
      
      protected var lblPro:Label;
      
      public var size:Number;
      
      public function ProgressBarModel()
      {
         super();
         this.mouseEnabled = false;
         this.mouseChildren = false;
         this.lblPro = new Label();
         addChild(this.lblPro);
      }
      
      public function updateProgress(param1:Number, param2:Boolean = false) : void
      {
         var pro:Number = param1;
         var ani:Boolean = param2;
         this.nowPro = pro;
         this.nowPro > 1 && (this.nowPro = 1);
         this.nowPro < 0 && (this.nowPro = 0);
         TweenMax.killTweensOf(this);
         if(ani)
         {
            this.size = this.proSize;
            TweenMax.to(this,this.cueSpeed,{
               "size":this.cueMaxLen * this.nowPro,
               "onUpdate":function():void
               {
                  proSize = size;
               }
            });
         }
         else
         {
            this.proSize = this.cueMaxLen * this.nowPro;
         }
      }
      
      public function set labelText(param1:String) : void
      {
         this.lblPro.text = param1;
         this.updatelabelPos();
      }
      
      public function get labelText() : String
      {
         return this.lblPro.text;
      }
      
      public function set labelTextFormat(param1:TextFormat) : void
      {
         this.lblPro.defaultTextFormat = param1;
         this.lblPro.text = this.lblPro.text;
      }
      
      protected function updatelabelPos() : void
      {
         this.lblPro.x = this.width - this.lblPro.width >> 1;
         this.lblPro.y = this.height - this.lblPro.height >> 1;
      }
      
      protected function set proSize(param1:Number) : void
      {
         param1 >>= 0;
         if(!this.proSkin.getOriginalBitmapData() || param1 < this.proSkin.getOriginalBitmapData().width - this.proSkin.scale9Grid.width)
         {
            this.proSkin.visible = false;
         }
         else
         {
            !this.proSkin.visible && (this.proSkin.visible = true);
            if(this.proSkin.width != param1)
            {
               this.proSkin.width = param1;
            }
         }
      }
      
      protected function get proSize() : Number
      {
         if(!this.proSkin.visible)
         {
            return 0;
         }
         return this.proSkin.width;
      }
      
      public function updateProgressByVal(param1:int, param2:int, param3:Boolean = false) : void
      {
         this.curValue = param1;
         this.maxValue = param2;
         var _loc4_:Number = this.curValue / this.maxValue;
         this.updateProgress(_loc4_,param3);
      }
      
      override public function dispose() : void
      {
         TweenMax.killTweensOf(this.proSkin);
         super.dispose();
      }
   }
}

