package mmo.ui.control.window
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   
   public class PopUpWindow extends ScaleWindow
   {
      
      protected var closeBtn:ImgButton;
      
      protected var lblTile:Label;
      
      protected var titleBmp:Bitmap;
      
      public function PopUpWindow(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = true)
      {
         super(param3 ? param3 : UIManager.getUISkin("win_bg"));
         this.lblTile = new Label("",TextFormatLib.format_0xFFF5CE_14px);
         this.lblTile.mouseEnabled = false;
         this.lblTile.mouseWheelEnabled = false;
         this.lblTile.y = 3;
         addChild(this.lblTile);
         this.titleBmp = new Bitmap();
         addChild(this.titleBmp);
         this.closeBtn = new ImgButton(UIManager.getMultiUISkin("btn_close2"));
         this.addChild(this.closeBtn);
         this.closeBtn.visible = param4;
         this.setSize(param1,param2);
         this.closeBtn.addEventListener(MouseEvent.CLICK,this.onExitBtnClick);
         this.setChildIndex(this.pane,this.numChildren - 1);
      }
      
      public function setTitleImageData(param1:BitmapData, param2:int = 0) : void
      {
         this.titleBmp.bitmapData = param1;
         this.titleBmp.x = (this.bg.width - this.titleBmp.width) / 2 >> 0;
         this.titleBmp.y = param2 ? param2 : -8;
      }
      
      public function get titleLabel() : Label
      {
         return this.lblTile;
      }
      
      override public function dispose() : void
      {
         if(Boolean(this.titleBmp) && Boolean(this.titleBmp.bitmapData))
         {
            this.titleBmp.bitmapData.dispose();
            this.titleBmp.bitmapData = null;
         }
         this.titleBmp = null;
         super.dispose();
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         super.setSize(param1,param2);
         this.updatePos();
      }
      
      public function get title() : String
      {
         return this.lblTile.text;
      }
      
      public function set title(param1:String) : void
      {
         this.lblTile.text = param1 || "";
         this.updatePos();
      }
      
      protected function updatePos() : void
      {
         this.pane.y = 36;
         this.pane.x = 5;
         this.closeBtn.x = this.bg.width - this.closeBtn.width - 3;
         this.lblTile.x = this.bg.width - this.lblTile.width >> 1;
         this.titleBmp.x = (this.bg.width - this.titleBmp.width) / 2 >> 0;
      }
      
      public function set closeBtnVisible(param1:Boolean) : void
      {
         this.closeBtn.visible = param1;
      }
      
      protected function onExitBtnClick(param1:Event) : void
      {
         this.close();
      }
   }
}

