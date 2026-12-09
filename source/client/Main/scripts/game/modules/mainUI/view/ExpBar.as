package game.modules.mainUI.view
{
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class ExpBar extends UISprite
   {
      
      public var bg:UISkin;
      
      public var barSp:Sprite;
      
      public var bar:UISkin;
      
      public var maskMC:UISkin;
      
      public var cursor:UISkin;
      
      public var label:Label;
      
      public var lbl2:Label;
      
      private var maxLen:Number;
      
      public function ExpBar()
      {
         super();
         this.maxLen = 580;
         this.bg = UIManager.getUISkin("exp_bg");
         this.bg.setSize(this.maxLen,9);
         this.bg.x = 12;
         this.bg.y = 2;
         addChild(this.bg);
         this.barSp = new Sprite();
         this.barSp.x = 12;
         this.barSp.y = 2;
         addChild(this.barSp);
         this.bar = UIManager.getUISkin("exp_bar");
         this.bar.setSize(this.maxLen,9);
         this.barSp.addChild(this.bar);
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginBitmapFill(this.bar.bitmapData.clone());
         _loc1_.graphics.drawRoundRect(0,0,this.maxLen,9,4,4);
         _loc1_.graphics.endFill();
         this.barSp.addChild(_loc1_);
         this.barSp.mask = _loc1_;
         this.maskMC = UIManager.getUISkin("exp_mask");
         addChild(this.maskMC);
         this.cursor = UIManager.getUISkin("exp_cursor");
         addChild(this.cursor);
         this.cursor.x = 12;
         this.cursor.y = 2;
         this.label = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727_3px]);
         addChild(this.label);
         this.label.x = 16;
         this.label.y = -2;
         this.lbl2 = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727_3px]);
         this.lbl2.autoSize = "center";
         this.lbl2.x = 50;
         this.lbl2.y = -2;
         this.lbl2.width = 320;
         addChild(this.lbl2);
         this.lbl2.visible = false;
         addEventListener(MouseEvent.ROLL_OVER,this.rollHandler);
         addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         this.lbl2.visible = false;
      }
      
      private function rollHandler(param1:MouseEvent) : void
      {
         this.lbl2.visible = true;
      }
      
      public function updateProgress(param1:int, param2:int, param3:Boolean) : void
      {
         var _loc4_:int = 0;
         if(param3 || param2 == 0)
         {
            this.cursor.visible = false;
            this.lbl2.visible = true;
         }
         else
         {
            this.cursor.visible = true;
            this.lbl2.visible = false;
            _loc4_ = param2 / param1 * this.maxLen;
         }
         this.bar.width = _loc4_;
         if(this.bar.width > _loc4_)
         {
            this.bar.x = _loc4_ - this.bar.width;
         }
         else
         {
            this.bar.x = 0;
         }
         this.cursor.x = _loc4_ + this.barSp.x - this.cursor.width / 2;
         if(param3)
         {
            this.label.text = "EXP          0%";
            this.lbl2.text = "MAX ";
         }
         else
         {
            this.label.text = "EXP          " + Math.floor(param2 / param1 * 100) + "%";
            this.lbl2.text = param2 + "  /  " + param1;
         }
      }
   }
}

