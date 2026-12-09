package spirit.mvc.view.scene
{
   import com.greensock.TweenMax;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SceneLeftPane extends UISprite
   {
      
      private var container:UISprite;
      
      private var text_huntNum:Label;
      
      private var btn_hide:ImgButton;
      
      private var btn_open:ImgButton;
      
      public function SceneLeftPane()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.container = new UISprite();
         addChild(this.container);
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginBitmapFill(new BitmapData(1,1,true,855638016));
         _loc1_.graphics.drawRoundRect(0,0,190,230,10,10);
         _loc1_.graphics.endFill();
         var _loc2_:UISkin = new UISkin(new BitmapData(_loc1_.width,_loc1_.height,true,0));
         _loc2_.bitmapData.draw(_loc1_);
         _loc2_.setSize(170,50);
         this.container.addChild(_loc2_);
         this.text_huntNum = new Label("",TextFormatLib.format_Verdana_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.text_huntNum.x = 31;
         this.text_huntNum.y = 8;
         this.container.addChild(this.text_huntNum);
         this.btn_hide = new ImgButton(UIManager.getMultiUISkin("btn_packUp"));
         this.btn_hide.buttonMode = true;
         this.btn_hide.x = 1;
         this.btn_hide.y = 4;
         addChild(this.btn_hide);
         this.btn_open = new ImgButton(UIManager.getMultiUISkin("btn_openUp"));
         this.btn_open.buttonMode = true;
         this.btn_open.visible = false;
         this.btn_open.x = 1;
         this.btn_open.y = 4;
         addChild(this.btn_open);
         this.btn_hide.addEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
         this.btn_open.addEventListener(MouseEvent.CLICK,this.showPanel_Handler);
      }
      
      private function hidePanel_Handler(param1:MouseEvent) : void
      {
         this.btn_hide.removeEventListener(MouseEvent.CLICK,this.showPanel_Handler);
         TweenMax.allTo([this.container],0.2,{
            "x":-200,
            "onComplete":this.tweenHidePanel
         });
      }
      
      private function showPanel_Handler(param1:MouseEvent) : void
      {
         this.btn_open.removeEventListener(MouseEvent.CLICK,this.showPanel_Handler);
         TweenMax.allTo([this.container],0.2,{
            "x":0,
            "onComplete":this.tweenShowPanel
         });
      }
      
      private function tweenHidePanel() : void
      {
         this.btn_hide.visible = false;
         this.btn_open.visible = true;
         this.btn_open.addEventListener(MouseEvent.CLICK,this.showPanel_Handler);
      }
      
      private function tweenShowPanel() : void
      {
         this.btn_open.visible = false;
         this.btn_hide.visible = true;
         this.btn_hide.addEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
      }
      
      public function setData(param1:Array, param2:Array) : void
      {
         this.text_huntNum.text = StringUtil.substitute(Globalization.getString("spirit.45"),param1.length,param2.length);
      }
   }
}

