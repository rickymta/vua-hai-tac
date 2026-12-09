package mmo.ui.control.progressBar
{
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class MaskProgressBar extends ProgressBarModel
   {
      
      protected var maskUI:UISprite;
      
      public function MaskProgressBar(param1:UISkin = null, param2:UISkin = null)
      {
         super();
         this.proSkin = proSkin;
         this.bgSkin = bgSkin;
         if(!this.proSkin)
         {
            this.proSkin = UIManager.getUISkin("pro_bosshp");
         }
         if(!this.bgSkin)
         {
            this.bgSkin = UIManager.getUISkin("probg_bosshp");
         }
         this.maskUI = new UISprite();
         this.maskUI.graphics.beginFill(0);
         this.maskUI.graphics.drawRect(0,0,1,1);
         this.maskUI.graphics.endFill();
         this.maskUI.height = this.proSkin.height;
         addChild(this.bgSkin);
         addChild(this.proSkin);
         addChild(this.maskUI);
         addChild(this.lblPro);
         this.proSkin.mask = this.maskUI;
         proSkin.x = this.bgSkin.width - this.proSkin.width >> 1;
         proSkin.y = this.bgSkin.height - this.proSkin.height >> 1;
         this.maskUI.x = proSkin.x;
         this.maskUI.y = proSkin.y;
         this.cueMaxLen = this.proSkin.width;
         this.updateProgress(0);
      }
      
      override protected function set proSize(param1:Number) : void
      {
         param1 >>= 0;
         this.maskUI.width = param1;
      }
      
      override protected function get proSize() : Number
      {
         return this.maskUI.width;
      }
   }
}

