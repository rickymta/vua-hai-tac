package mmo.ui.control.progressBar
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class VProgressBar extends ProgressBarModel
   {
      
      private var _paddingBottom_Pro:int;
      
      private var _paddingBottom_Lbl:int;
      
      private var maskUI:UISprite;
      
      public function VProgressBar(param1:UISkin = null, param2:UISkin = null, param3:Number = 80, param4:Number = 118)
      {
         super();
         this.proSkin = param1;
         this.bgSkin = param2;
         if(!this.proSkin)
         {
            this.proSkin = UIManager.getUISkin("proV_red");
         }
         if(!this.bgSkin)
         {
            this.bgSkin = UIManager.getUISkin("pro_max");
         }
         this.proSkin.height = param3;
         this.bgSkin.height = param4;
         this.createMask();
         this.addChild(this.bgSkin);
         this.addChild(this.proSkin);
         this.addChild(this.maskUI);
         this.addChild(lblPro);
         this.maskUI.width = param1.width;
         this.proSkin.mask = this.maskUI;
         this.lblPro.defaultTextFormat = TextFormatLib.format_0x00FF00_12px;
         this._paddingBottom_Pro = 19;
         this._paddingBottom_Lbl = 2;
         this.cueMaxLen = param3;
         this.updateProPos();
         this.updatelabelPos();
         updateProgress(0);
      }
      
      private function createMask() : void
      {
         this.maskUI = new UISprite();
         this.maskUI.graphics.beginFill(0);
         this.maskUI.graphics.drawRect(0,0,1,1);
         this.maskUI.graphics.endFill();
      }
      
      public function set paddingBottom_Lbl(param1:int) : void
      {
         this._paddingBottom_Lbl = param1;
         this.updatelabelPos();
      }
      
      public function set paddingBottom_Pro(param1:int) : void
      {
         this._paddingBottom_Pro = param1;
         this.updateProPos();
      }
      
      override protected function set proSize(param1:Number) : void
      {
         param1 >>= 0;
         this.maskUI.height = param1;
         this.updateProPos();
      }
      
      override protected function get proSize() : Number
      {
         return this.maskUI.height;
      }
      
      override protected function updatelabelPos() : void
      {
         this.lblPro.x = this.bgSkin.width - this.lblPro.width >> 1;
         this.lblPro.y = this.bgSkin.height - this.lblPro.height - this._paddingBottom_Lbl >> 0;
      }
      
      protected function updateProPos() : void
      {
         this.proSkin.x = this.bgSkin.width - this.proSkin.width >> 1;
         this.proSkin.y = this.bgSkin.height - this.proSkin.height - this._paddingBottom_Pro;
         this.maskUI.y = this.proSkin.height - this.maskUI.height + this.proSkin.y;
         this.maskUI.x = this.proSkin.x;
      }
   }
}

