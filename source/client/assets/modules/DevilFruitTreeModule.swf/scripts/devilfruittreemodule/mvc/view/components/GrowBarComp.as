package devilfruittreemodule.mvc.view.components
{
   import devilfruittreemodule.mvc.view.utils.GL;
   import devilfruittreemodule.mvc.view.utils.Texture;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class GrowBarComp extends UISprite
   {
      
      private var _scaleMask:Sprite;
      
      private var _percentage:Label;
      
      private var _ratio:Label;
      
      private var _scaleW:int = 120;
      
      public function GrowBarComp()
      {
         super();
         addChild(UIManager.getUISkin(Texture.GROW_BAR)) as UISkin;
         var _loc1_:Label = addChild(new Label(GL.GROW_TITLE,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc1_.x = 30;
         _loc1_.y = 6;
         this._percentage = addChild(new Label("",TextFormatLib.format_0x00FF00_12px)) as Label;
         this._percentage.x = 70;
         this._percentage.y = 7;
         var _loc2_:UISkin = addChild(UIManager.getUISkin(Texture.GROW_SCALE_BG)) as UISkin;
         _loc2_.setSize(122,17);
         _loc2_.x = 110;
         _loc2_.y = 7;
         var _loc3_:UISkin = addChild(UIManager.getUISkin(Texture.GROW_SCALE)) as UISkin;
         _loc3_.setSize(this._scaleW,15);
         this._scaleMask = addChild(new Sprite()) as Sprite;
         this._scaleMask.graphics.beginFill(16711680);
         this._scaleMask.graphics.drawRect(0,0,this._scaleW,15);
         _loc3_.x = this._scaleMask.x = 111;
         _loc3_.y = this._scaleMask.y = 8;
         _loc3_.mask = this._scaleMask;
         this._ratio = addChild(new Label("",TextFormatLib.format_0xFFFFFF_12px)) as Label;
         this._ratio.y = 6;
         this._ratio.visible = false;
         addEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         addEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         switch(param1.type)
         {
            case MouseEvent.MOUSE_OVER:
               this._ratio.visible = true;
               break;
            case MouseEvent.MOUSE_OUT:
               this._ratio.visible = false;
         }
      }
      
      public function update(param1:int, param2:int) : void
      {
         if(param2 == -1)
         {
            this._ratio.text = param1 + "/max";
            param2 = param1;
         }
         else
         {
            this._ratio.text = param1 + "/" + param2;
         }
         var _loc3_:Number = param1 / param2;
         this._scaleMask.width = this._scaleW * _loc3_;
         this._percentage.text = int(_loc3_ * 100) + "%";
         this._ratio.x = this._scaleMask.x + (this._scaleW - this._ratio.textWidth >> 1);
      }
      
      override public function dispose() : void
      {
         removeEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         removeEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
         super.dispose();
      }
   }
}

